<?php

declare(strict_types=1);
namespace App\Auth;

use LDAP\Connection;
use RuntimeException;

final class LdapService
{
    private string $host;
    private int $port;
    private string $base;
    private string $bindDn;
    private string $password;
    private int $timeout;

    private static function env(string $key, string $default = ''): string
    {
        $value = getenv($key);
        return $value !== false ? $value : ($_ENV[$key] ?? $default);
    }

    public function __construct()
    {
        $this->host = self::env('LDAP_HOST', 'gc01.ad.brazilianscriptguy.com');
        $port = filter_var(self::env('LDAP_PORT', '3268'), FILTER_VALIDATE_INT);
        $timeout = filter_var(self::env('LDAP_TIMEOUT', '5'), FILTER_VALIDATE_INT);
        if (!preg_match('/^[a-z0-9](?:[a-z0-9-]*[a-z0-9])?(?:\.[a-z0-9](?:[a-z0-9-]*[a-z0-9])?)+$/iD', $this->host)
            || filter_var($this->host, FILTER_VALIDATE_IP)) {
            throw new RuntimeException('LDAP_HOST must be a GC DNS FQDN');
        }
        if (!in_array($port, [3268, 3269], true) || $timeout === false || $timeout < 1 || $timeout > 30) {
            throw new RuntimeException('Invalid GC port or timeout');
        }
        $this->port = $port;
        $this->timeout = $timeout;
        $this->base = self::env('LDAP_BASE_DN');
        $this->bindDn = self::env('LDAP_BIND_DN');
        $this->password = self::env('LDAP_PASSWORD');
        if (trim($this->bindDn) === '' || trim($this->password) === '' || str_contains($this->password, "\0")) {
            throw new RuntimeException('Missing service credentials');
        }
        // Configure OpenLDAP trust globally before opening either connection.
        if (!defined('LDAP_OPT_X_TLS_REQUIRE_CERT') || !defined('LDAP_OPT_X_TLS_DEMAND')
            || !ldap_set_option(null, LDAP_OPT_X_TLS_REQUIRE_CERT, LDAP_OPT_X_TLS_DEMAND)) {
            throw new RuntimeException('Certificate validation cannot be enforced');
        }
        $ca = self::env('LDAP_CA_FILE');
        if ($ca !== '' && (!is_readable($ca) || !ldap_set_option(null, LDAP_OPT_X_TLS_CACERTFILE, $ca))) {
            throw new RuntimeException('Invalid CA trust bundle');
        }
        if (!defined('LDAP_OPT_X_TLS_PROTOCOL_MIN') || !defined('LDAP_OPT_X_TLS_PROTOCOL_TLS1_2')
            || !ldap_set_option(null, LDAP_OPT_X_TLS_PROTOCOL_MIN, LDAP_OPT_X_TLS_PROTOCOL_TLS1_2)) {
            throw new RuntimeException('TLS 1.2 minimum cannot be enforced');
        }
    }

    public static function validCredentials(string $username, string $password): bool
    {
        return $username !== '' && strlen($username) <= 254 && $username === trim($username)
            && !preg_match('/[\x00-\x1f\x7f\\\\]/', $username)
            && (!str_contains($username, '@') || preg_match('/^[^@]+@[^@]+$/D', $username))
            && $password !== '' && strlen($password) <= 1024 && !str_contains($password, "\0");
    }

    private function open(): Connection
    {
        $scheme = $this->port === 3269 ? 'ldaps' : 'ldap';
        $conn = ldap_connect("$scheme://{$this->host}:{$this->port}");
        if (!$conn) throw new RuntimeException('Directory unavailable');
        try {
            if (!ldap_set_option($conn, LDAP_OPT_PROTOCOL_VERSION, 3)
                || !ldap_set_option($conn, LDAP_OPT_REFERRALS, 0)
                || !ldap_set_option($conn, LDAP_OPT_NETWORK_TIMEOUT, $this->timeout)
                || !ldap_set_option($conn, LDAP_OPT_TIMELIMIT, $this->timeout)) {
                throw new RuntimeException('LDAP options unavailable');
            }
            if ($this->port === 3268 && !@ldap_start_tls($conn)) {
                throw new RuntimeException('TLS negotiation failed');
            }
            return $conn;
        } catch (\Throwable $e) {
            @ldap_unbind($conn);
            throw $e;
        }
    }

    private function lookup(string $username): ?array
    {
        $conn = $this->open();
        try {
            if (!@ldap_bind($conn, $this->bindDn, $this->password)) {
                throw new RuntimeException('Directory unavailable');
            }
            $attr = str_contains($username, '@') ? 'userPrincipalName' : 'sAMAccountName';
            $escaped = ldap_escape($username, '', LDAP_ESCAPE_FILTER);
            $filter = "(&(objectCategory=person)(objectClass=user)($attr=$escaped))";
            $result = @ldap_search($conn, $this->base, $filter,
                ['sAMAccountName', 'userPrincipalName', 'displayName', 'mail'],
                0, 2, $this->timeout, LDAP_DEREF_NEVER);
            if ($result === false || !ldap_parse_result($conn, $result, $code, $matched, $message, $referrals)) {
                throw new RuntimeException('Directory search unavailable');
            }
            if ($code === 4 || !empty($referrals) || ldap_first_reference($conn, $result) !== false) return null;
            if ($code !== 0) throw new RuntimeException('Directory search unavailable');
            $entries = ldap_get_entries($conn, $result);
            if ($entries === false || $entries['count'] !== 1) return null;
            $user = $entries[0];
            if (empty($user['dn']) || empty($user['samaccountname'][0])) return null;
            return ['dn' => $user['dn'], 'profile' => [
                'username' => $user['samaccountname'][0],
                'upn' => $user['userprincipalname'][0] ?? '',
                'name' => $user['displayname'][0] ?? '',
                'email' => $user['mail'][0] ?? '',
            ]];
        } finally { @ldap_unbind($conn); }
    }

    public function authenticate(string $username, string $password): ?array
    {
        if (!self::validCredentials($username, $password)) return null;
        $match = $this->lookup($username);
        if ($match === null) return null;
        $conn = $this->open();
        try {
            if (!@ldap_bind($conn, $match['dn'], $password)) {
                if (ldap_errno($conn) === 49) return null;
                throw new RuntimeException('Directory unavailable');
            }
            return $match['profile'];
        } finally { @ldap_unbind($conn); }
    }

    // Only call after trusted server-side integrated authentication of the exact UPN.
    public function lookupTrustedUpn(string $upn): ?array
    {
        if (!str_contains($upn, '@') || !self::validCredentials($upn, 'validation-only')) return null;
        $match = $this->lookup($upn);
        return $match['profile'] ?? null;
    }
}

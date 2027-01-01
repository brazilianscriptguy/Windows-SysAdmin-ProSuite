<?php

declare(strict_types=1);
require_once __DIR__ . '/bootstrap.php';

use App\Auth\LdapService;

if (!empty($_SESSION['user'])) {
    header('Location: dashboard.php');
    exit;
}
// Trust only a web server that sets REMOTE_USER after authenticating the exact UPN.
// Never map a client-controlled HTTP header to REMOTE_USER.
$trusted = getenv('LDAP_TRUST_REMOTE_USER');
$trusted = $trusted !== false ? $trusted : ($_ENV['LDAP_TRUST_REMOTE_USER'] ?? 'false');
if ($trusted === 'true' && !empty($_SERVER['REMOTE_USER']) && is_string($_SERVER['REMOTE_USER'])) {
    try {
        $profile = (new LdapService())->lookupTrustedUpn($_SERVER['REMOTE_USER']);
        if ($profile !== null) {
            establishSession($profile);
            header('Location: dashboard.php');
            exit;
        }
    } catch (\Throwable) {
        http_response_code(503);
        exit('Directory unavailable.');
    }
}
header('Location: login.php');
exit;

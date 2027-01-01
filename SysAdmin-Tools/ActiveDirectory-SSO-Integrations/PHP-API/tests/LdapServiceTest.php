<?php
declare(strict_types=1);
namespace Tests;
use App\Auth\LdapService;
use PHPUnit\Framework\TestCase;

final class LdapServiceTest extends TestCase
{
    public function testCredentialValidation(): void
    {
        self::assertTrue(LdapService::validCredentials('alice@example.test', 'fixture'));
        self::assertFalse(LdapService::validCredentials('alice', ''));
        self::assertFalse(LdapService::validCredentials('DOMAIN\\alice', 'fixture'));
        self::assertFalse(LdapService::validCredentials('alice', "a\0b"));
    }
}

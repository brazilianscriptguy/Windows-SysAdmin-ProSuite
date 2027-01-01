<?php

declare(strict_types=1);
require_once __DIR__ . '/../vendor/autoload.php';
\Dotenv\Dotenv::createImmutable(dirname(__DIR__))->safeLoad();

ini_set('session.use_only_cookies', '1');
session_start([
    'cookie_secure' => true,
    'cookie_httponly' => true,
    'cookie_samesite' => 'Strict',
    'use_strict_mode' => true,
]);
header('Cache-Control: no-store');

function establishSession(array $user): void
{
    session_regenerate_id(true);
    $_SESSION = ['user' => $user, 'csrf_token' => bin2hex(random_bytes(32))];
}

function csrfValid(mixed $token): bool
{
    return is_string($token) && isset($_SESSION['csrf_token'])
        && hash_equals($_SESSION['csrf_token'], $token);
}

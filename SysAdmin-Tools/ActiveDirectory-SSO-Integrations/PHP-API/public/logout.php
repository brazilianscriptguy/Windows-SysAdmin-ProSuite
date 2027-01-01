<?php

declare(strict_types=1);
require_once __DIR__ . '/bootstrap.php';

if ($_SERVER['REQUEST_METHOD'] !== 'POST' || !csrfValid($_POST['csrf_token'] ?? null)) {
    http_response_code(403);
    exit('Forbidden.');
}
$_SESSION = [];
$params = session_get_cookie_params();
setcookie(session_name(), '', [
    'expires' => time() - 3600,
    'path' => $params['path'],
    'domain' => $params['domain'],
    'secure' => true,
    'httponly' => true,
    'samesite' => 'Strict',
]);
session_destroy();
header('Location: login.php');
exit;

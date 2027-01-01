<?php

declare(strict_types=1);
require_once __DIR__ . '/bootstrap.php';
use App\Auth\LdapService;

if (!empty($_SESSION['user'])) {
    header('Location: dashboard.php');
    exit;
}
$_SESSION['csrf_token'] ??= bin2hex(random_bytes(32));
$error = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $username = $_POST['username'] ?? null;
    $password = $_POST['password'] ?? null;
    if (!csrfValid($_POST['csrf_token'] ?? null)) {
        http_response_code(400);
        $error = 'Invalid CSRF token.';
    } elseif (!is_string($username) || !is_string($password) || !LdapService::validCredentials($username, $password)) {
        http_response_code(400);
        $error = 'Invalid or missing credentials.';
    } else {
        try {
            $profile = (new LdapService())->authenticate($username, $password);
            if ($profile !== null) {
                establishSession($profile);
                header('Location: dashboard.php');
                exit;
            }
            http_response_code(401);
            $error = 'Authentication failed.';
        } catch (\Throwable) {
            http_response_code(503);
            $error = 'Directory unavailable.';
        }
    }
}
?>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - SSO</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 400px; margin: 80px auto; padding: 20px; }
        .error { color: #d32f2f; }
        form { display: flex; flex-direction: column; gap: 16px; }
        label { display: flex; flex-direction: column; gap: 6px; }
        input { padding: 10px; font-size: 16px; }
        button { padding: 12px; background: #1976d2; color: white; border: none; cursor: pointer; }
        button:hover { background: #1565c0; }
    </style>
</head>
<body>
    <h2>Autenticação Manual</h2>

    <?php if ($error): ?>
        <p class="error"><?= htmlspecialchars($error) ?></p>
    <?php endif; ?>

    <form method="post" action="login.php">
        <input type="hidden" name="csrf_token" value="<?= htmlspecialchars($_SESSION['csrf_token']) ?>">
        
        <label>
            Usuário (UPN ou sAMAccountName):
            <input type="text" name="username" required autofocus autocomplete="username" maxlength="254">
        </label>

        <label>
            Senha:
            <input type="password" name="password" required autocomplete="current-password" maxlength="1024">
        </label>

        <button type="submit">Entrar</button>
    </form>
</body>
</html>

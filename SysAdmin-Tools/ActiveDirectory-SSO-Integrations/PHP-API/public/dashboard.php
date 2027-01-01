<?php

declare(strict_types=1);
require_once __DIR__ . '/bootstrap.php';

if (empty($_SESSION['user'])) {
    header('Location: login.php');
    exit;
}
$user = $_SESSION['user'];
?>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 800px; margin: 40px auto; padding: 20px; }
        .card { border: 1px solid #ddd; padding: 20px; border-radius: 8px; }
        a { color: #1976d2; text-decoration: none; }
        a:hover { text-decoration: underline; }
    </style>
</head>
<body>
    <div class="card">
        <h1>Bem-vindo, <?= htmlspecialchars($user['name'] ?: $user['username']) ?></h1>
        
        <p><strong>Usuário:</strong> <?= htmlspecialchars($user['username']) ?></p>
        <p><strong>E-mail:</strong> <?= htmlspecialchars($user['email'] ?: 'Não informado') ?></p>
        
        <form method="post" action="logout.php"><input type="hidden" name="csrf_token" value="<?= htmlspecialchars($_SESSION['csrf_token']) ?>"><button type="submit">Sair (Logout)</button></form>
    </div>
</body>
</html>

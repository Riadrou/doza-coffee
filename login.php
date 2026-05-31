<?php
// ============================================================
//  POST /auth/login.php
//  Body: { email, password }
//  Returns: { success, data: { id, name, email, role, points } }
// ============================================================
require_once __DIR__ . '/../config.php';
allow('POST');

$body     = json_body();
$email    = strtolower(trim(get($body, 'email', '')));
$password = get($body, 'password', '');

if (!$email || !$password) json_error('Email and password are required.');

// ── Fetch user ───────────────────────────────────────────────
$stmt = db()->prepare(
    'SELECT id, name, email, password, role, points FROM users WHERE email = ?'
);
$stmt->execute([$email]);
$row = $stmt->fetch();

if (!$row || !password_verify($password, $row['password'])) {
    json_error('Invalid email or password.');
}

// ── Start session ────────────────────────────────────────────
$user = [
    'id'     => (int) $row['id'],
    'name'   => $row['name'],
    'email'  => $row['email'],
    'role'   => $row['role'],
    'points' => (int) $row['points'],
];
$_SESSION['user'] = $user;

json_ok($user);

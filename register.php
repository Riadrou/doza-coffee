<?php
// ============================================================
//  POST /auth/register.php
//  Body: { name, email, phone, password }
//  Returns: { success, data: { id, name, email, role, points } }
// ============================================================
require_once __DIR__ . '/../config.php';
allow('POST');

$body    = json_body();
$name    = trim(get($body, 'name', ''));
$email   = strtolower(trim(get($body, 'email', '')));
$phone   = trim(get($body, 'phone', ''));
$password = get($body, 'password', '');

// ── Validate ─────────────────────────────────────────────────
if (!$name)                        json_error('Name is required.');
if (!filter_var($email, FILTER_VALIDATE_EMAIL)) json_error('Invalid email address.');
if (strlen($password) < 6)        json_error('Password must be at least 6 characters.');

// ── Check duplicate email ────────────────────────────────────
$stmt = db()->prepare('SELECT id FROM users WHERE email = ?');
$stmt->execute([$email]);
if ($stmt->fetch()) json_error('This email is already registered.');

// ── Insert ───────────────────────────────────────────────────
$hash = password_hash($password, PASSWORD_BCRYPT);
$stmt = db()->prepare(
    'INSERT INTO users (name, email, phone, password, role, points)
     VALUES (?, ?, ?, ?, "customer", 0)'
);
$stmt->execute([$name, $email, $phone, $hash]);
$userId = (int) db()->lastInsertId();

// ── Start session ────────────────────────────────────────────
$user = [
    'id'    => $userId,
    'name'  => $name,
    'email' => $email,
    'role'  => 'customer',
    'points'=> 0,
];
$_SESSION['user'] = $user;

json_ok($user, 201);

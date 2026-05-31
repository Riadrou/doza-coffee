<?php
// ============================================================
//  GET /auth/me.php
//  Returns the currently logged-in user from session.
//  Used by pages on load to check if user is still logged in.
// ============================================================
require_once __DIR__ . '/../config.php';
allow('GET');

$user = current_user();
if (!$user) json_error('Not logged in.', 401);

// Re-fetch fresh data from DB (points may have changed)
$stmt = db()->prepare('SELECT id, name, email, role, points FROM users WHERE id = ?');
$stmt->execute([$user['id']]);
$row = $stmt->fetch();

if (!$row) {
    session_destroy();
    json_error('User not found.', 404);
}

json_ok([
    'id'     => (int) $row['id'],
    'name'   => $row['name'],
    'email'  => $row['email'],
    'role'   => $row['role'],
    'points' => (int) $row['points'],
]);

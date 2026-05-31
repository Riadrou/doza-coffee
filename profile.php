<?php
// ============================================================
//  GET  /api/profile.php        → get profile + history
//  POST /api/profile.php        → update name / phone
//  Login required.
// ============================================================
require_once __DIR__ . '/../config.php';

$pdo  = db();
$user = require_login();

// ── UPDATE profile ───────────────────────────────────────────
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $body  = json_body();
    $name  = trim(get($body, 'name', ''));
    $phone = trim(get($body, 'phone', ''));

    if (!$name) json_error('Name is required.');

    $pdo->prepare(
        'UPDATE users SET name = ?, phone = ? WHERE id = ?'
    )->execute([$name, $phone ?: null, $user['id']]);

    $_SESSION['user']['name'] = $name;
    json_ok(['name' => $name, 'phone' => $phone]);
}

// ── GET profile ──────────────────────────────────────────────
allow('GET', 'POST');

// User info
$stmt = $pdo->prepare(
    'SELECT id, name, email, phone, role, points, created_at FROM users WHERE id = ?'
);
$stmt->execute([$user['id']]);
$profile = $stmt->fetch();
if (!$profile) json_error('User not found.', 404);
$profile['id']     = (int)   $profile['id'];
$profile['points'] = (int)   $profile['points'];

// Order history (last 20)
$stmt = $pdo->prepare(
    "SELECT
        o.id, o.table_number, o.total, o.status,
        o.points_earned, o.created_at,
        GROUP_CONCAT(oi.item_emoji, ' ', oi.item_name ORDER BY oi.id SEPARATOR ' · ')
            AS items_summary
     FROM orders o
     LEFT JOIN order_items oi ON oi.order_id = o.id
     WHERE o.user_id = ?
     GROUP BY o.id
     ORDER BY o.created_at DESC
     LIMIT 20"
);
$stmt->execute([$user['id']]);
$orders = $stmt->fetchAll();
foreach ($orders as &$o) {
    $o['id']            = (int)   $o['id'];
    $o['total']         = (float) $o['total'];
    $o['points_earned'] = (int)   $o['points_earned'];
    $o['table_number']  = (int)   $o['table_number'];
}

// Points log (last 15)
$stmt = $pdo->prepare(
    'SELECT type, points, note, created_at
     FROM points_log
     WHERE user_id = ?
     ORDER BY created_at DESC
     LIMIT 15'
);
$stmt->execute([$user['id']]);
$pointsLog = $stmt->fetchAll();
foreach ($pointsLog as &$p) $p['points'] = (int) $p['points'];

json_ok([
    'profile'    => $profile,
    'orders'     => $orders,
    'points_log' => $pointsLog,
]);

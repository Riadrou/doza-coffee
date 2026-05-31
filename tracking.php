<?php
// ============================================================
//  GET /api/tracking.php?id=42          → single order by ID
//  GET /api/tracking.php?mine=1         → all orders for logged-in user
//  Public for order lookup, login required for "mine".
// ============================================================
require_once __DIR__ . '/../config.php';
allow('GET');

$pdo = db();

// ── My orders ────────────────────────────────────────────────
if (!empty($_GET['mine'])) {
    $user = require_login();

    $stmt = $pdo->prepare(
        "SELECT
            o.id, o.customer_name, o.table_number, o.note,
            o.total, o.status, o.points_earned, o.created_at,
            COUNT(oi.id)     AS item_lines,
            SUM(oi.quantity) AS total_qty
         FROM orders o
         LEFT JOIN order_items oi ON oi.order_id = o.id
         WHERE o.user_id = ?
         GROUP BY o.id
         ORDER BY o.created_at DESC
         LIMIT 30"
    );
    $stmt->execute([$user['id']]);
    $orders = $stmt->fetchAll();
    foreach ($orders as &$o) {
        $o['id']           = (int)   $o['id'];
        $o['total']        = (float) $o['total'];
        $o['points_earned']= (int)   $o['points_earned'];
        $o['item_lines']   = (int)   $o['item_lines'];
        $o['total_qty']    = (int)   $o['total_qty'];
    }
    json_ok($orders);
}

// ── Single order by ID ───────────────────────────────────────
$orderId = (int)($_GET['id'] ?? 0);
if ($orderId < 1) json_error('Order ID is required.');

// Order header
$stmt = $pdo->prepare(
    'SELECT id, customer_name, table_number, note, total, status,
            points_earned, created_at, updated_at
     FROM orders WHERE id = ?'
);
$stmt->execute([$orderId]);
$order = $stmt->fetch();

if (!$order) json_error('Order not found.', 404);

// Order items
$stmt = $pdo->prepare(
    'SELECT item_name, item_emoji, unit_price, quantity, subtotal
     FROM order_items WHERE order_id = ?'
);
$stmt->execute([$orderId]);
$lines = $stmt->fetchAll();

foreach ($lines as &$l) {
    $l['unit_price'] = (float) $l['unit_price'];
    $l['quantity']   = (int)   $l['quantity'];
    $l['subtotal']   = (float) $l['subtotal'];
}

json_ok([
    'order' => [
        'id'            => (int)   $order['id'],
        'customer_name' => $order['customer_name'],
        'table_number'  => (int)   $order['table_number'],
        'note'          => $order['note'],
        'total'         => (float) $order['total'],
        'status'        => $order['status'],
        'points_earned' => (int)   $order['points_earned'],
        'created_at'    => $order['created_at'],
        'updated_at'    => $order['updated_at'],
        'items'         => $lines,
    ]
]);

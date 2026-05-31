<?php
// ============================================================
//  GET  /admin/orders.php                  → list all orders
//  GET  /admin/orders.php?status=pending   → filter by status
//  GET  /admin/orders.php?id=42            → single order detail
//  POST /admin/orders.php                  → update order status
//       Body: { id, status }
//  Admin only.
// ============================================================
require_once __DIR__ . '/../config.php';

$pdo = db();
require_admin();

// ── UPDATE status ────────────────────────────────────────────
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $body    = json_body();
    $orderId = (int) get($body, 'id', 0);
    $status  = get($body, 'status', '');

    $allowed = ['pending', 'preparing', 'ready', 'delivered', 'cancelled'];
    if ($orderId < 1)               json_error('Order ID is required.');
    if (!in_array($status, $allowed)) json_error('Invalid status.');

    $stmt = $pdo->prepare('UPDATE orders SET status = ? WHERE id = ?');
    $stmt->execute([$status, $orderId]);

    if ($stmt->rowCount() === 0) json_error('Order not found.', 404);

    json_ok(['id' => $orderId, 'status' => $status]);
}

allow('GET', 'POST');

// ── Single order detail ──────────────────────────────────────
if (!empty($_GET['id'])) {
    $orderId = (int) $_GET['id'];

    $stmt = $pdo->prepare(
        'SELECT o.*, u.email AS user_email
         FROM orders o
         LEFT JOIN users u ON u.id = o.user_id
         WHERE o.id = ?'
    );
    $stmt->execute([$orderId]);
    $order = $stmt->fetch();
    if (!$order) json_error('Order not found.', 404);

    $stmt = $pdo->prepare(
        'SELECT item_name, item_emoji, unit_price, quantity, subtotal
         FROM order_items WHERE order_id = ?'
    );
    $stmt->execute([$orderId]);
    $order['items'] = $stmt->fetchAll();

    json_ok($order);
}

// ── List orders ──────────────────────────────────────────────
$where  = [];
$params = [];

$status = $_GET['status'] ?? '';
$q      = trim($_GET['q'] ?? '');

$validStatuses = ['pending','preparing','ready','delivered','cancelled'];
if ($status && in_array($status, $validStatuses)) {
    $where[]  = 'o.status = ?';
    $params[] = $status;
}
if ($q) {
    $where[]  = '(o.customer_name LIKE ? OR o.id = ?)';
    $params[] = '%' . $q . '%';
    $params[] = (int) $q;
}

$whereSQL = $where ? 'WHERE ' . implode(' AND ', $where) : '';

$stmt = $pdo->prepare(
    "SELECT
        o.id, o.customer_name, o.table_number, o.order_type,
        o.delivery_address, o.delivery_fee, o.note,
        o.total, o.status, o.points_earned,
        o.created_at, o.updated_at,
        u.email AS user_email,
        COUNT(oi.id)     AS item_lines,
        SUM(oi.quantity) AS total_qty
     FROM orders o
     LEFT JOIN users u       ON u.id       = o.user_id
     LEFT JOIN order_items oi ON oi.order_id = o.id
     {$whereSQL}
     GROUP BY o.id
     ORDER BY o.created_at DESC
     LIMIT 100"
);
$stmt->execute($params);
$orders = $stmt->fetchAll();

// Cast types
foreach ($orders as &$o) {
    $o['id']            = (int)   $o['id'];
    $o['total']         = (float) $o['total'];
    $o['points_earned'] = (int)   $o['points_earned'];
    $o['item_lines']    = (int)   $o['item_lines'];
    $o['total_qty']     = (int)   $o['total_qty'];
    $o['table_number']  = (int)   $o['table_number'];
}

// Stats for dashboard
$stats = $pdo->query(
    "SELECT
        COUNT(*)                                       AS total,
        SUM(status = 'pending')                        AS pending,
        SUM(status = 'preparing')                      AS preparing,
        SUM(status = 'ready')                          AS ready,
        SUM(status = 'delivered')                      AS delivered,
        SUM(status = 'cancelled')                      AS cancelled,
        COALESCE(SUM(CASE WHEN status='delivered' THEN total ELSE 0 END), 0) AS revenue
     FROM orders"
)->fetch();

foreach ($stats as $k => $v) $stats[$k] = (float) $v;

json_ok([
    'orders' => $orders,
    'stats'  => $stats,
]);

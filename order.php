<?php
// ============================================================
//  POST /api/order.php
//  Body: {
//    name, note, items: [{id, qty}],
//    order_type: 'dine-in' | 'pickup' | 'delivery',
//    table_number: int        (required for dine-in)
//    delivery_address: string (required for delivery)
//    delivery_phone: string   (required for delivery)
//  }
// ============================================================
require_once __DIR__ . '/../config.php';
allow('POST');

// ── Require login — guests cannot order ──────────────────────
$user = current_user();
if (!$user) json_error('You must be signed in to place an order.', 401);

$body        = json_body();
$name        = trim(get($body, 'name', ''));
$note        = trim(get($body, 'note', ''));
$items       = get($body, 'items', []);
$orderType   = get($body, 'order_type', 'dine-in');
$tableNumber = (int) get($body, 'table_number', 0);
$address     = trim(get($body, 'delivery_address', ''));
$phone       = trim(get($body, 'delivery_phone', ''));

define('DELIVERY_FEE', 200.00); // 200 DA — change to your real fee

// ── Validate ─────────────────────────────────────────────────
if (!$name) json_error('Customer name is required.');

if (!in_array($orderType, ['dine-in', 'pickup', 'delivery']))
    json_error('Invalid order type.');

if ($orderType === 'dine-in' && $tableNumber < 1)
    json_error('Table number is required for dine-in.');

if ($orderType === 'delivery' && !$address)
    json_error('Delivery address is required.');

if ($orderType === 'delivery' && !$phone)
    json_error('Phone number is required for delivery.');

if (empty($items) || !is_array($items))
    json_error('Order must have at least one item.');

// ── Verify items exist in DB ─────────────────────────────────
$pdo = db();
$ids = array_filter(array_map(fn($i) => (int)($i['id'] ?? 0), $items), fn($id) => $id > 0);
if (empty($ids)) json_error('No valid item IDs.');

$placeholders = implode(',', array_fill(0, count($ids), '?'));
$stmt = $pdo->prepare(
    "SELECT id, name, emoji, price FROM menu_items
     WHERE id IN ({$placeholders}) AND is_available = 1"
);
$stmt->execute(array_values($ids));
$dbItems = $stmt->fetchAll(PDO::FETCH_UNIQUE);

// ── Calculate totals ─────────────────────────────────────────
$subtotal   = 0.0;
$orderLines = [];

foreach ($items as $line) {
    $itemId = (int)($line['id'] ?? 0);
    $qty    = max(1, (int)($line['qty'] ?? 1));
    if (!isset($dbItems[$itemId])) continue;

    $unit      = (float) $dbItems[$itemId]['price'];
    $lineSub   = $unit * $qty;
    $subtotal += $lineSub;

    $orderLines[] = [
        'menu_item_id' => $itemId,
        'item_name'    => $dbItems[$itemId]['name'],
        'item_emoji'   => $dbItems[$itemId]['emoji'],
        'unit_price'   => $unit,
        'quantity'     => $qty,
        'subtotal'     => $lineSub,
    ];
}

if (empty($orderLines)) json_error('None of the requested items are available.');

$deliveryFee  = $orderType === 'delivery' ? DELIVERY_FEE : 0.00;
$total        = $subtotal + $deliveryFee;
$pointsEarned = $user ? (int) floor($subtotal / POINTS_PER_DA) : 0;

// ── Save to DB (transaction) ─────────────────────────────────
try {
    $pdo->beginTransaction();

    $stmt = $pdo->prepare(
        'INSERT INTO orders
            (user_id, customer_name, table_number, order_type,
             delivery_address, delivery_fee, note, total, status, points_earned)
         VALUES (?, ?, ?, ?, ?, ?, ?, ?, "pending", ?)'
    );
    $stmt->execute([
        $user['id'] ?? null,
        $name,
        $orderType === 'dine-in' ? $tableNumber : null,
        $orderType,
        $orderType === 'delivery' ? $address . ' | ' . $phone : null,
        $deliveryFee,
        $note ?: null,
        $total,
        $pointsEarned,
    ]);
    $orderId = (int) $pdo->lastInsertId();

    $ls = $pdo->prepare(
        'INSERT INTO order_items
            (order_id, menu_item_id, item_name, item_emoji, unit_price, quantity, subtotal)
         VALUES (?, ?, ?, ?, ?, ?, ?)'
    );
    foreach ($orderLines as $l) {
        $ls->execute([
            $orderId, $l['menu_item_id'], $l['item_name'],
            $l['item_emoji'], $l['unit_price'], $l['quantity'], $l['subtotal'],
        ]);
    }

    if ($user && $pointsEarned > 0) {
        $pdo->prepare('UPDATE users SET points = points + ? WHERE id = ?')
            ->execute([$pointsEarned, $user['id']]);

        $pdo->prepare(
            'INSERT INTO points_log (user_id, order_id, type, points, note)
             VALUES (?, ?, "earned", ?, ?)'
        )->execute([
            $user['id'], $orderId, $pointsEarned, 'Earned from order #' . $orderId
        ]);

        $_SESSION['user']['points'] = ($_SESSION['user']['points'] ?? 0) + $pointsEarned;
    }

    $pdo->commit();

} catch (Exception $e) {
    $pdo->rollBack();
    json_error('Failed to place order. Please try again.', 500);
}

json_ok([
    'order_id'      => $orderId,
    'order_type'    => $orderType,
    'subtotal'      => $subtotal,
    'delivery_fee'  => $deliveryFee,
    'total'         => $total,
    'points_earned' => $pointsEarned,
    'item_count'    => array_sum(array_column($orderLines, 'quantity')),
], 201);

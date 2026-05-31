<?php
// ============================================================
//  GET /api/menu.php               → all available items
//  GET /api/menu.php?cat=hot-coffee → filtered by category slug
//  GET /api/menu.php?q=latte        → search by name
//  Public — no login required.
// ============================================================
require_once __DIR__ . '/../config.php';
allow('GET');

$cat = trim($_GET['cat'] ?? '');
$q   = trim($_GET['q']   ?? '');

// ── Build query ──────────────────────────────────────────────
$where  = ['mi.is_available = 1'];
$params = [];

if ($cat !== '') {
    $where[]  = 'c.slug = ?';
    $params[] = $cat;
}
if ($q !== '') {
    $where[]  = 'mi.name LIKE ?';
    $params[] = '%' . $q . '%';
}

$whereSQL = 'WHERE ' . implode(' AND ', $where);

$sql = "
    SELECT
        mi.id,
        mi.name,
        mi.emoji,
        mi.price,
        mi.tag,
        c.id   AS category_id,
        c.slug AS category_slug,
        c.name AS category_name,
        c.emoji AS category_emoji
    FROM menu_items mi
    JOIN categories c ON c.id = mi.category_id
    {$whereSQL}
    ORDER BY c.sort_order, mi.name
";

$stmt = db()->prepare($sql);
$stmt->execute($params);
$items = $stmt->fetchAll();

// Cast types
foreach ($items as &$item) {
    $item['id']          = (int)   $item['id'];
    $item['category_id'] = (int)   $item['category_id'];
    $item['price']       = (float) $item['price'];
}

// ── Also return categories list ──────────────────────────────
$cats = db()->query(
    'SELECT id, slug, name, emoji FROM categories ORDER BY sort_order'
)->fetchAll();

foreach ($cats as &$c) $c['id'] = (int) $c['id'];

json_ok([
    'items'      => $items,
    'categories' => $cats,
]);

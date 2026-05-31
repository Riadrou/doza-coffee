<?php
// ============================================================
//  CoffeeDoza — config.php
//  Include this file at the top of every PHP file.
//  Place this file in the ROOT of your project folder.
// ============================================================

session_start();

// ── Database credentials ─────────────────────────────────────
define('DB_HOST', 'localhost');
define('DB_NAME', 'coffeedoza');
define('DB_USER', 'root');        // XAMPP default
define('DB_PASS', '');            // XAMPP default (no password)
define('DB_CHARSET', 'utf8mb4');

// ── Points rule ──────────────────────────────────────────────
// 1 point awarded for every X DA spent
define('POINTS_PER_DA', 10);   // e.g. 500 DA order = 50 points

// ── Connect to MySQL ─────────────────────────────────────────
function db(): PDO {
    static $pdo = null;
    if ($pdo !== null) return $pdo;

    $dsn = sprintf(
        'mysql:host=%s;dbname=%s;charset=%s',
        DB_HOST, DB_NAME, DB_CHARSET
    );
    try {
        $pdo = new PDO($dsn, DB_USER, DB_PASS, [
            PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
            PDO::ATTR_EMULATE_PREPARES   => false,
        ]);
    } catch (PDOException $e) {
        // Never expose DB errors to the browser in production
        json_error('Database connection failed.', 500);
    }
    return $pdo;
}

// ── JSON helpers ─────────────────────────────────────────────
function json_ok(mixed $data = null, int $code = 200): never {
    http_response_code($code);
    header('Content-Type: application/json; charset=utf-8');
    echo json_encode(['success' => true, 'data' => $data], JSON_UNESCAPED_UNICODE);
    exit;
}

function json_error(string $message, int $code = 400): never {
    http_response_code($code);
    header('Content-Type: application/json; charset=utf-8');
    echo json_encode(['success' => false, 'error' => $message], JSON_UNESCAPED_UNICODE);
    exit;
}

// ── Auth helpers ─────────────────────────────────────────────
function current_user(): array|null {
    return $_SESSION['user'] ?? null;
}

function require_login(): array {
    $user = current_user();
    if (!$user) json_error('You must be logged in.', 401);
    return $user;
}

function require_admin(): array {
    $user = require_login();
    if ($user['role'] !== 'admin') json_error('Admin access required.', 403);
    return $user;
}

// ── Request helpers ──────────────────────────────────────────

// Read JSON body sent from fetch()
function json_body(): array {
    $raw = file_get_contents('php://input');
    $data = json_decode($raw, true);
    return is_array($data) ? $data : [];
}

// Safely get a value from an array, with optional default
function get(array $arr, string $key, mixed $default = null): mixed {
    return isset($arr[$key]) && $arr[$key] !== '' ? $arr[$key] : $default;
}

// Only allow specific HTTP methods
function allow(string ...$methods): void {
    if (!in_array($_SERVER['REQUEST_METHOD'], $methods, true)) {
        json_error('Method not allowed.', 405);
    }
}

// ── CORS header (for local development) ──────────────────────
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Headers: Content-Type');
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') { http_response_code(204); exit; }

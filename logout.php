<?php
// ============================================================
//  POST /auth/logout.php
//  Destroys the session and returns success.
// ============================================================
require_once __DIR__ . '/../config.php';
allow('POST');

$_SESSION = [];
session_destroy();

json_ok('Logged out successfully.');

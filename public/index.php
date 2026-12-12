<?php

/**
 * public/index.php
 * ─────────────────────────────────────────────────────────────────────────────
 * FRONT CONTROLLER  –  Single Entry Point Aplikasi PHP Native
 *
 * Semua HTTP request diarahkan ke file ini melalui:
 *   php -S localhost:PORT -t public
 *
 * Flow eksekusi (urutan WAJIB, jangan diubah):
 *
 *   Request
 *     ↓
 *   [0] guard error HTTP          → warning masuk log, bukan body JSON
 *     ↓
 *   [1] define BASE_PATH          → root folder `backend-php/`
 *     ↓
 *   [2] load config/env.php       → baca .env, isi $_ENV
 *     ↓
 *   [3] load config/cors.php      → kirim header CORS
 *                                   jika OPTIONS → exit() langsung
 *     ↓
 *   [4] load utils/Response.php   → class helper Response tersedia
 *     ↓
 *   [5] load config/database.php  → fungsi getDB() tersedia
 *     ↓
 *   [6] parse JSON body           → $GLOBALS['body'] = array dari php://input
 *     ↓
 *   [7] load routes/Router.php    → class Router tersedia
 *     ↓
 *   [8] new Router()              → buat instance router
 *     ↓
 *   [9] load routes/api.php + routes/mcp.php → daftarkan route API dan MCP
 *     ↓
 *  [10] $router->dispatch()       → cocokkan URI + method → jalankan handler
 *     ↓
 *   Response JSON ke client
 *
 * ─────────────────────────────────────────────────────────────────────────────
 */

declare(strict_types=1);

// ── [0] Guard error HTTP ──────────────────────────────────────────────────────
// Warning, notice, dan deprecation PHP harus masuk log server, bukan body
// respons. Body API selalu JSON; satu baris HTML saja cukup untuk membuat
// JSON.parse di frontend gagal. Guard ini hanya dipasang entrypoint HTTP,
// script CLI dan test tetap menampilkan error seperti biasa.
require_once dirname(__DIR__) . '/config/http_errors.php';
configureHttpErrorHandling();

// ── [1] Konstanta Base Path ───────────────────────────────────────────────────
// BASE_PATH menunjuk ke folder root backend-php/ (satu level di atas public/)
// Digunakan oleh semua file lain sebagai anchor path agar tidak ada hard-coded path.
define('BASE_PATH', dirname(__DIR__));

// ── [2] Load environment variables ───────────────────────────────────────────
// Membaca .env dan mengisi $_ENV sehingga konfigurasi tersedia di seluruh aplikasi.
// Harus dipanggil pertama kali sebelum komponen lain yang butuh env var.
require_once BASE_PATH . '/config/env.php';

// ── [3] Handle CORS ───────────────────────────────────────────────────────────
// Mengirim header CORS ke setiap response.
// Jika request adalah OPTIONS (browser preflight), langsung balas 200 dan exit().
// Harus dipanggil sebelum output apapun ke client.
require_once BASE_PATH . '/config/cors.php';

// ── [4] Load Response helper ─────────────────────────────────────────────────
// Class Response::json(), Response::success(), Response::error()
// Tersedia untuk digunakan oleh route handler dan error handler.
require_once BASE_PATH . '/utils/Response.php';

// ── [5] Load database helper ──────────────────────────────────────────────────
// Fungsi getDB() tersedia — membuat koneksi PDO ke MySQL.
// Koneksi belum dibuat di sini; hanya fungsinya yang di-load.
// Koneksi baru dibuat saat pertama kali getDB() dipanggil oleh route handler.
require_once BASE_PATH . '/config/database.php';

// ── [6] Parse JSON request body ───────────────────────────────────────────────
//
// ALASAN PENTING:
// PHP Native TIDAK otomatis mem-parse `Content-Type: application/json`.
// $_POST hanya ter-populate untuk form-urlencoded dan multipart/form-data.
// Frontend mengirim JSON payload → wajib baca dari php://input secara manual.
//
// $GLOBALS['body'] tersedia sebagai associative array di semua handler.
// Untuk request tanpa body (GET, DELETE), $GLOBALS['body'] = [].
//
$GLOBALS['body'] = [];
$GLOBALS['raw_body_bytes'] = 0;
$GLOBALS['body_too_large'] = false;
// Endpoint MCP punya cap body 131072 byte (McpSecurityService).
// Baca paling banyak cap+1 byte untuk path itu supaya body raksasa
// tidak pernah dimuat penuh ke memori; McpController yang menjawab
// 413-nya. Path lain tetap dibaca seperti sebelumnya.
$requestPath = rtrim((string) parse_url((string) ($_SERVER['REQUEST_URI'] ?? '/'), PHP_URL_PATH), '/') ?: '/';
if ($requestPath === '/mcp' || str_starts_with($requestPath, '/oauth/') || str_starts_with($requestPath, '/api/oauth/')) {
    $rawInput = file_get_contents('php://input', false, null, 0, 131073);
    $GLOBALS['raw_body_bytes'] = is_string($rawInput) ? strlen($rawInput) : 0;
    $GLOBALS['body_too_large'] = $GLOBALS['raw_body_bytes'] > 131072;
    if ($GLOBALS['body_too_large']) {
        $rawInput = '';
    }
} else {
    $rawInput = file_get_contents('php://input');
    $GLOBALS['raw_body_bytes'] = is_string($rawInput) ? strlen($rawInput) : 0;
}
if (!empty($rawInput)) {
    $decoded = json_decode($rawInput, true);
    if (json_last_error() === JSON_ERROR_NONE && is_array($decoded)) {
        $GLOBALS['body'] = $decoded;
    }
}

// ── [7] Load Router class ─────────────────────────────────────────────────────
require_once BASE_PATH . '/routes/Router.php';

// ── [8] Buat instance Router ──────────────────────────────────────────────────
$router = new Router();

// ── [9] Load route registration ───────────────────────────────────────────────
// routes/api.php mendaftarkan semua route ke $router.
// $router tersedia karena berada di scope yang sama (bukan di dalam function/class).
require_once BASE_PATH . '/routes/api.php';
require_once BASE_PATH . '/routes/mcp.php';

// ── [10] Dispatch request ────────────────────────────────────────────────────
// Router memeriksa $_SERVER['REQUEST_METHOD'] dan $_SERVER['REQUEST_URI'],
// mencocokkan dengan tabel route yang sudah terdaftar,
// mengekstrak path params (misal :postId, :userId, :id),
// dan memanggil handler yang sesuai.
// Jika tidak ada route yang cocok → 404 JSON.
$router->dispatch();

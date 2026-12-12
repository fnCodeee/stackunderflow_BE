<?php

declare(strict_types=1);

/**
 * config/http_errors.php
 *
 * Guard error untuk entrypoint HTTP.
 *
 * API ini selalu membalas JSON. Warning, notice, dan deprecation PHP tidak
 * boleh ikut tercetak ke body respons, karena frontend akan gagal parse JSON.
 * Error tetap dicatat ke log PHP agar diagnosis dev dan production bisa
 * dilakukan dari log server.
 *
 * Fungsi ini hanya dipanggil public/index.php. Script CLI dan test tidak
 * memanggilnya, jadi error di terminal tetap terlihat seperti biasa.
 */
function configureHttpErrorHandling(): void
{
    error_reporting(E_ALL);
    ini_set('display_errors', '0');
    ini_set('display_startup_errors', '0');
    ini_set('log_errors', '1');
}

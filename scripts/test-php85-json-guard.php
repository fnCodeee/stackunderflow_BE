<?php

declare(strict_types=1);

/**
 * scripts/test-php85-json-guard.php
 * Regression test: deprecation PHP 8.5 dan warning HTTP tidak boleh
 * mencemari body JSON API.
 * Jalankan dari root repo: php scripts/test-php85-json-guard.php
 */

$root = dirname(__DIR__);
$passed = 0;
$failed = 0;

function check(string $label, bool $condition, string $detail = ''): void
{
    global $passed, $failed;
    if ($condition) {
        $passed++;
        echo "PASS: {$label}" . PHP_EOL;
        return;
    }
    $failed++;
    echo "FAIL: {$label}" . ($detail !== '' ? " -- {$detail}" : '') . PHP_EOL;
}

$needle = 'curl_' . 'close(';
$runtimeDirs = ['controllers', 'models', 'utils', 'config', 'routes', 'mcp', 'public', 'scripts'];
$offenders = [];

foreach ($runtimeDirs as $dir) {
    $base = $root . DIRECTORY_SEPARATOR . $dir;
    if (!is_dir($base)) {
        continue;
    }
    $iterator = new RecursiveIteratorIterator(
        new RecursiveDirectoryIterator($base, FilesystemIterator::SKIP_DOTS)
    );
    foreach ($iterator as $file) {
        if (!$file->isFile() || strtolower($file->getExtension()) !== 'php') {
            continue;
        }
        if ($file->getPathname() === __FILE__) {
            continue;
        }
        $contents = file_get_contents($file->getPathname());
        if (is_string($contents) && str_contains($contents, $needle)) {
            $offenders[] = str_replace($root . DIRECTORY_SEPARATOR, '', $file->getPathname());
        }
    }
}

check(
    'tidak ada pemanggilan curl close deprecated di kode PHP',
    $offenders === [],
    implode(', ', $offenders)
);

$guardFile = $root . '/config/http_errors.php';
check('config guard error HTTP tersedia', is_file($guardFile));

if (is_file($guardFile)) {
    require_once $guardFile;
    check(
        'fungsi guard error HTTP tersedia',
        function_exists('configureHttpErrorHandling')
    );

    if (function_exists('configureHttpErrorHandling')) {
        $previousDisplay = ini_get('display_errors');
        $previousStartup = ini_get('display_startup_errors');
        $previousLog = ini_get('log_errors');
        $previousReporting = error_reporting();

        try {
            configureHttpErrorHandling();
            check('display_errors mati untuk respons HTTP', ini_get('display_errors') === '0');
            check('display_startup_errors mati untuk respons HTTP', ini_get('display_startup_errors') === '0');
            check('log_errors menyala untuk diagnosis', ini_get('log_errors') === '1');
            check('error_reporting tetap E_ALL', error_reporting() === E_ALL);
        } finally {
            ini_set('display_errors', (string) $previousDisplay);
            ini_set('display_startup_errors', (string) $previousStartup);
            ini_set('log_errors', (string) $previousLog);
            error_reporting($previousReporting);
        }
    }

    $entrypoint = file_get_contents($root . '/public/index.php');
    check(
        'entrypoint HTTP memasang guard sebelum env dan CORS',
        is_string($entrypoint)
            && str_contains($entrypoint, "require_once dirname(__DIR__) . '/config/http_errors.php'")
            && strpos($entrypoint, "require_once dirname(__DIR__) . '/config/http_errors.php'") < strpos($entrypoint, "require_once BASE_PATH . '/config/env.php'")
            && strpos($entrypoint, "require_once dirname(__DIR__) . '/config/http_errors.php'") < strpos($entrypoint, "require_once BASE_PATH . '/config/cors.php'")
    );
}

echo "Hasil: {$passed} lolos, {$failed} gagal" . PHP_EOL;
exit($failed === 0 ? 0 : 1);

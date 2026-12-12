<?php

declare(strict_types=1);

/**
 * scripts/test-database-php85.php
 * Regression test: atribut init command MySQL tidak boleh memicu
 * deprecation PHP 8.5 yang mencemari body JSON API.
 * Jalankan dari root repo: php scripts/test-database-php85.php
 */

require_once dirname(__DIR__) . '/config/database.php';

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

check('helper atribut init command tersedia', function_exists('mysqlInitCommandAttribute'));

if (function_exists('mysqlInitCommandAttribute')) {
    $deprecations = [];
    set_error_handler(static function (int $severity, string $message) use (&$deprecations): bool {
        if ($severity === E_DEPRECATED || $severity === E_USER_DEPRECATED) {
            $deprecations[] = $message;
            return true;
        }
        return false;
    });

    try {
        $attribute = mysqlInitCommandAttribute();
    } finally {
        restore_error_handler();
    }

    $expected = defined('Pdo\\Mysql::ATTR_INIT_COMMAND')
        ? constant('Pdo\\Mysql::ATTR_INIT_COMMAND')
        : 1002;

    check('atribut init command sesuai versi PHP', $attribute === $expected, "dapat {$attribute}, harap {$expected}");
    check('tidak ada deprecation saat memilih atribut', $deprecations === [], implode('; ', $deprecations));
}

echo "Hasil: {$passed} lolos, {$failed} gagal" . PHP_EOL;
exit($failed === 0 ? 0 : 1);

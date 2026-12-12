<?php
declare(strict_types=1);
// Regression: edit .env harus efektif tanpa restart proses, dan key
// duplikat terakhir menang. Loader lama first-wins + putenv membuat
// nilai lama nempel di environment proses php -S.
define('BASE_PATH', sys_get_temp_dir() . '/env-loader-test-' . getmypid());
@mkdir(BASE_PATH, 0777, true);
file_put_contents(BASE_PATH . '/.env', "MCP_WRITE_ENABLED=0\nMCP_WRITE_ENABLED=1\n");
require dirname(__DIR__) . '/config/env.php';
$fail = 0;
$check = static function (string $name, bool $ok) use (&$fail): void {
    echo ($ok ? 'PASS' : 'FAIL') . " $name\n";
    if (!$ok) $fail++;
};
$check('duplicate last wins', ($_ENV['MCP_WRITE_ENABLED'] ?? '') === '1');
$check('getenv duplicate last wins', getenv('MCP_WRITE_ENABLED') === '1');
// Simulasi request berikutnya setelah .env diedit, proses sama.
file_put_contents(BASE_PATH . '/.env', "MCP_WRITE_ENABLED=0\n");
loadEnv(BASE_PATH . '/.env');
$check('edit effective without restart', ($_ENV['MCP_WRITE_ENABLED'] ?? '') === '0');
$check('getenv edit effective', getenv('MCP_WRITE_ENABLED') === '0');
@unlink(BASE_PATH . '/.env');
@rmdir(BASE_PATH);
exit($fail === 0 ? 0 : 1);

<?php

declare(strict_types=1);

/**
 * scripts/test-race-worker.php
 * ────────────────────────────────────────────────────────────────────────────
 * Worker untuk test balapan (scripts/test-inbox-dedup-kick.php slice 2):
 * menunggu file barrier, lalu memanggil
 * InboxModel::createPairConversation untuk satu pasangan dan menulis
 * hasilnya ke file result. Dijalankan dua proses sekaligus oleh test
 * induk; kalau dedup atomik bekerja, kedua worker mengembalikan room
 * yang sama dan hanya satu room yang tercipta.
 *
 * Cara pakai:
 *   php scripts/test-race-worker.php <userA> <userB> <barrier> <result>
 * ─────────────────────────────────────────────────────────────────────────────
 */

define('BASE_PATH', dirname(__DIR__));
require_once BASE_PATH . '/config/env.php';
require_once BASE_PATH . '/models/InboxModel.php';

$userA = $argv[1];
$userB = $argv[2];
$barrier = $argv[3];
$result = $argv[4];

$wait = 0;
while (!file_exists($barrier) && $wait < 100) {
    usleep(100000);
    $wait++;
}

try {
    $id = InboxModel::createPairConversation(getDB(), $userA, $userB, null);
    file_put_contents($result, "OK:$id");
} catch (Throwable $e) {
    file_put_contents($result, 'ERR:' . get_class($e) . ':' . $e->getMessage());
}

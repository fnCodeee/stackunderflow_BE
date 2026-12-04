<?php

declare(strict_types=1);

/**
 * scripts/merge-dup-rooms-alifah-alvina.php
 * ────────────────────────────────────────────────────────────────────────────
 * ONE-OFF, sudah dijalankan 2026-12-03. Jangan dijalankan ulang tanpa
 * membaca ulang isi DB (aman dihapus dari repo setelah merge terverifikasi).
 *
 * Menggabungkan dua room duplikat alifah22 <-> alvina.puri.fict:
 *   - SURVIVOR 371c9840-5214-44b5-a447-c48be0bc9db4 (11 pesan, aplikasi
 *     4e6ea00e-... status accepted, collab 'inofest')
 *   - DOOMED   a9ccd556-215b-4151-9597-87dcc3403472 (1 pesan, aplikasi
 *     09d442cb-... status rejected, collab 'uiux')
 *
 * Langkah (satu transaksi): pindahkan pesan dari room doomed ke survivor
 * (id + created_at dipertahankan, urutan kronologis tetap), perbarui
 * updated_at survivor, hapus peserta + room doomed. Klaim application_id
 * di survivor (accepted) tidak disentuh.
 *
 * Safety check di dalam transaksi: peserta kedua room harus pasangan
 * yang sama, status aplikasi survivor harus accepted, status aplikasi
 * doomed harus rejected. Kalau satu saja tidak cocok: rollback, exit 1.
 *
 * Cara pakai (dari root repo backend):
 *   php scripts/merge-dup-rooms-alifah-alvina.php
 * ─────────────────────────────────────────────────────────────────────────────
 */

define('BASE_PATH', dirname(__DIR__));
require_once BASE_PATH . '/config/env.php';
require_once BASE_PATH . '/config/database.php';

$survivor = '371c9840-5214-44b5-a447-c48be0bc9db4';
$doomed = 'a9ccd556-215b-4151-9597-87dcc3403472';

$pdo = getDB();
$pdo->beginTransaction();
try {
    $fetchRoom = static function (string $id) use ($pdo): ?array {
        $stmt = $pdo->prepare("SELECT id, application_id, kind, created_at FROM dm_conversations WHERE id = ?");
        $stmt->execute([$id]);
        $row = $stmt->fetch(PDO::FETCH_ASSOC);
        return $row ?: null;
    };
    $fetchParts = static function (string $id) use ($pdo): array {
        $stmt = $pdo->prepare("SELECT user_id FROM dm_participants WHERE conversation_id = ? ORDER BY user_id");
        $stmt->execute([$id]);
        return $stmt->fetchAll(PDO::FETCH_COLUMN);
    };
    $fetchAppStatus = static function (?string $appId) use ($pdo): ?string {
        if ($appId === null) {
            return null;
        }
        $stmt = $pdo->prepare("SELECT status FROM collaboration_applications WHERE id = ?");
        $stmt->execute([$appId]);
        $s = $stmt->fetchColumn();
        return $s === false ? null : (string) $s;
    };

    $sRoom = $fetchRoom($survivor);
    $dRoom = $fetchRoom($doomed);
    if ($sRoom === null || $dRoom === null) {
        throw new RuntimeException('salah satu room tidak ditemukan (mungkin merge sudah jalan)');
    }
    $sParts = $fetchParts($survivor);
    $dParts = $fetchParts($doomed);
    if ($sParts !== $dParts || count($sParts) !== 2) {
        throw new RuntimeException('peserta kedua room tidak sama / bukan pasangan: survivor=[' . implode(',', $sParts) . '] doomed=[' . implode(',', $dParts) . ']');
    }
    $sStatus = $fetchAppStatus($sRoom['application_id']);
    $dStatus = $fetchAppStatus($dRoom['application_id']);
    if ($sStatus !== 'accepted') {
        throw new RuntimeException("status aplikasi survivor bukan accepted: $sStatus");
    }
    if ($dStatus !== 'rejected') {
        throw new RuntimeException("status aplikasi doomed bukan rejected: $dStatus");
    }

    $stmt = $pdo->prepare("SELECT COUNT(*) FROM dm_messages WHERE conversation_id = ?");
    $stmt->execute([$doomed]);
    $moved = (int) $stmt->fetchColumn();
    $stmt->execute([$survivor]);
    $kept = (int) $stmt->fetchColumn();

    $pdo->prepare("UPDATE dm_messages SET conversation_id = ? WHERE conversation_id = ?")
        ->execute([$survivor, $doomed]);
    $pdo->prepare("UPDATE dm_conversations SET updated_at = (SELECT MAX(created_at) FROM dm_messages WHERE conversation_id = ?) WHERE id = ?")
        ->execute([$survivor, $survivor]);
    $pdo->prepare("DELETE FROM dm_participants WHERE conversation_id = ?")->execute([$doomed]);
    $pdo->prepare("DELETE FROM dm_conversations WHERE id = ?")->execute([$doomed]);

    // Verifikasi di dalam transaksi yang sama.
    $stmt = $pdo->prepare("SELECT COUNT(*) FROM dm_conversations WHERE id = ?");
    $stmt->execute([$doomed]);
    if ((int) $stmt->fetchColumn() !== 0) {
        throw new RuntimeException('room doomed masih ada setelah delete');
    }
    $stmt = $pdo->prepare("SELECT COUNT(*) FROM dm_messages WHERE conversation_id = ?");
    $stmt->execute([$survivor]);
    if ((int) $stmt->fetchColumn() !== $kept + $moved) {
        throw new RuntimeException('jumlah pesan survivor tidak cocok setelah pindah');
    }
    $stmt = $pdo->prepare("SELECT application_id FROM dm_conversations WHERE id = ?");
    $stmt->execute([$survivor]);
    if ((string) $stmt->fetchColumn() !== (string) $sRoom['application_id']) {
        throw new RuntimeException('application_id survivor berubah');
    }

    $pdo->commit();
    echo "MERGED: $moved pesan pindah dari $doomed ke $survivor (survivor sekarang " . ($kept + $moved) . " pesan, application_id tetap {$sRoom['application_id']})." . PHP_EOL;
    exit(0);
} catch (Throwable $e) {
    if ($pdo->inTransaction()) {
        $pdo->rollBack();
    }
    echo 'MERGE GAGAL: ' . $e->getMessage() . PHP_EOL;
    exit(1);
}

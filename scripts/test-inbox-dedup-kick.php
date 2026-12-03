<?php

declare(strict_types=1);

/**
 * scripts/test-inbox-dedup-kick.php
 * ────────────────────────────────────────────────────────────────────────────
 * Test inbox dedup + kick member (2026-12-03).
 *
 * Slice 1 (model): ensureForApplication memakai ulang room pasangan —
 * lamaran kedua dari pasangan yang sama (collab berbeda) tidak boleh
 * membuat room kedua.
 *
 * Slice 2 (model + DB): pair_hash deterministik + UNIQUE di
 * dm_conversations; dua proses yang membuat room pasangan yang sama
 * bersamaan hanya menghasilkan satu room.
 *
 * Slice 3 (HTTP): POST /api/collab/:id/members/:userId/kick — happy
 * path (DM masuk room yang sudah ada, member dihapus, task kehilangan
 * assignee tapi tetap ada, aplikasi jadi withdrawn, bisa re-apply),
 * 403 bukan owner / tendang diri sendiri, 400 pesan kosong, 404 bukan
 * member (termasuk pelamar pending / ditolak yang tidak pernah jadi
 * member), 409 sudah bukan member (sudah pernah dikeluarkan).
 *
 * Server test jalan di port 18765 (bukan server user) dan dimatikan
 * lagi di finally.
 *
 * Cara pakai (dari root repo backend):
 *   php scripts/test-inbox-dedup-kick.php
 *
 * Membuat user + collab test lalu membersihkannya lagi (finally), jadi
 * tidak ada data test yang tertinggal di DB dev. Keluar 0 bila semua
 * assertion lolos, 1 bila ada yang gagal.
 * ─────────────────────────────────────────────────────────────────────────────
 */

define('BASE_PATH', dirname(__DIR__));
require_once BASE_PATH . '/config/env.php';
require_once BASE_PATH . '/models/CollabModel.php';
require_once BASE_PATH . '/models/InboxModel.php';
require_once BASE_PATH . '/models/PlannerModel.php';
require_once BASE_PATH . '/utils/JWT.php';

$passed = 0;
$failed = 0;

function check(string $label, bool $cond): void
{
    global $passed, $failed;
    if ($cond) {
        $passed++;
        echo "PASS: $label" . PHP_EOL;
    } else {
        $failed++;
        echo "FAIL: $label" . PHP_EOL;
    }
}

function uuid(): string
{
    $bytes = random_bytes(16);
    $bytes[6] = chr((ord($bytes[6]) & 0x0f) | 0x40);
    $bytes[8] = chr((ord($bytes[8]) & 0x3f) | 0x80);
    $hex = bin2hex($bytes);
    return implode('-', [
        substr($hex, 0, 8), substr($hex, 8, 4), substr($hex, 12, 4),
        substr($hex, 16, 4), substr($hex, 20, 12),
    ]);
}

/** Satu request HTTP JSON ke server test; kembalikan [status, body, raw]. */
function httpJson(string $method, string $url, ?string $token, array $body = []): array
{
    $ch = curl_init($url);
    $headers = ['Content-Type: application/json'];
    if ($token !== null) {
        $headers[] = 'Authorization: Bearer ' . $token;
    }
    curl_setopt_array($ch, [
        CURLOPT_CUSTOMREQUEST => $method,
        CURLOPT_RETURNTRANSFER => true,
        CURLOPT_HTTPHEADER => $headers,
        CURLOPT_POSTFIELDS => $body === [] ? null : json_encode($body),
        CURLOPT_TIMEOUT => 10,
    ]);
    $raw = curl_exec($ch);
    $status = (int) curl_getinfo($ch, CURLINFO_HTTP_CODE);
    curl_close($ch);
    $decoded = is_string($raw) ? json_decode($raw, true) : null;
    return ['status' => $status, 'body' => is_array($decoded) ? $decoded : null, 'raw' => $raw];
}

/** Jumlah room non-system antara dua user. */
function countPairRooms(PDO $db, string $a, string $b): int
{    $stmt = $db->prepare("
        SELECT COUNT(*)
        FROM dm_participants p1
        JOIN dm_participants p2 ON p2.conversation_id = p1.conversation_id
        JOIN dm_conversations c ON c.id = p1.conversation_id
        WHERE p1.user_id = :a AND p2.user_id = :b AND c.kind != 'system'
    ");
    $stmt->execute([':a' => $a, ':b' => $b]);
    return (int) $stmt->fetchColumn();
}

$suffix = substr(bin2hex(random_bytes(3)), 0, 6);
$ownerId = uuid();
$applicantId = uuid();
$collabAId = uuid();
$collabBId = uuid();

$db = getDB();

try {
    // ── Setup: owner + pelamar + 2 collab milik owner ──
    $hash = password_hash('dedup-test', PASSWORD_BCRYPT);
    $stmt = $db->prepare("INSERT INTO users (id, username, password, email, is_active, created_at) VALUES (:id, :u, :p, :e, 1, NOW())");
    $stmt->execute([':id' => $ownerId, ':u' => "dedup-owner-$suffix", ':p' => $hash, ':e' => "dedup-owner-$suffix@example.test"]);
    $stmt->execute([':id' => $applicantId, ':u' => "dedup-applicant-$suffix", ':p' => $hash, ':e' => "dedup-applicant-$suffix@example.test"]);
    $stmt = $db->prepare("INSERT INTO collaborations (id, user_id, title, description, required_member, communication_url, status) VALUES (:id, :uid, :t, 'collab test dedup', 2, NULL, 'open')");
    $stmt->execute([':id' => $collabAId, ':uid' => $ownerId, ':t' => "Dedup A $suffix"]);
    $stmt->execute([':id' => $collabBId, ':uid' => $ownerId, ':t' => "Dedup B $suffix"]);

    // ── Slice 1: lamaran pertama → satu room ──
    $appA = CollabModel::createApplication($collabAId, $applicantId, 'lamaran pertama');
    InboxModel::ensureForApplication($appA, $ownerId, $applicantId, 'lamaran pertama');
    $room1 = InboxModel::findPairConversation($db, $ownerId, $applicantId);
    check('lamaran pertama membuat satu room', $room1 !== null && countPairRooms($db, $ownerId, $applicantId) === 1);

    // ── Slice 1: lamaran kedua (collab lain, pasangan sama) → room yang sama ──
    $appB = CollabModel::createApplication($collabBId, $applicantId, 'lamaran kedua');
    InboxModel::ensureForApplication($appB, $ownerId, $applicantId, 'lamaran kedua');
    $room2 = InboxModel::findPairConversation($db, $ownerId, $applicantId);
    check('lamaran kedua memakai ulang room pasangan', $room2 !== null && $room2 === $room1);
    check('tetap satu room setelah dua lamaran', countPairRooms($db, $ownerId, $applicantId) === 1);

    // ── Slice 1: kedua pesan lamaran ada di room yang sama ──
    $messages = InboxModel::messagesForUser((string) $room1, $applicantId);
    $bodies = array_column($messages ?? [], 'body');
    check('pesan lamaran pertama ada di room', in_array('lamaran pertama', $bodies, true));
    check('pesan lamaran kedua ada di room yang sama', in_array('lamaran kedua', $bodies, true));

    // ── Slice 2: pair_hash deterministik + UNIQUE di DB ──
    check(
        'pairHash tidak peduli urutan',
        method_exists(InboxModel::class, 'pairHash')
            && InboxModel::pairHash($ownerId, $applicantId) === InboxModel::pairHash($applicantId, $ownerId)
    );
    $otherId = uuid();
    check(
        'pairHash beda untuk pasangan beda',
        method_exists(InboxModel::class, 'pairHash')
            && InboxModel::pairHash($ownerId, $applicantId) !== InboxModel::pairHash($ownerId, $otherId)
    );
    $cols = $db->query("SHOW COLUMNS FROM dm_conversations LIKE 'pair_hash'")->fetchAll();
    check('kolom pair_hash ada', count($cols) === 1);
    $idx = $db->query("SHOW INDEX FROM dm_conversations WHERE Key_name = 'uq_dm_conversations_pair_hash'")->fetchAll();
    check('UNIQUE uq_dm_conversations_pair_hash ada', count($idx) > 0);

    // INSERT mentah dengan pair_hash yang sama harus ditolak DB (23000).
    $dupRejected = false;
    try {
        $existingHash = $db->query("SELECT pair_hash FROM dm_conversations WHERE id = '" . $room1 . "'")->fetchColumn();
        if (is_string($existingHash) && $existingHash !== '') {
            $db->prepare("INSERT INTO dm_conversations (id, application_id, pair_hash) VALUES (?, NULL, ?)")
                ->execute([uuid(), $existingHash]);
        }
    } catch (PDOException $e) {
        $dupRejected = ((string) $e->getCode() === '23000');
    }
    check('INSERT duplikat pair_hash ditolak (23000)', $dupRejected);

    // ── Slice 2: dua proses membuat room pasangan yang sama bersamaan ──
    $raceA = uuid();
    $raceB = uuid();
    $stmt = $db->prepare("INSERT INTO users (id, username, password, email, is_active, created_at) VALUES (:id, :u, :p, :e, 1, NOW())");
    $stmt->execute([':id' => $raceA, ':u' => "dedup-race-a-$suffix", ':p' => $hash, ':e' => "dedup-race-a-$suffix@example.test"]);
    $stmt->execute([':id' => $raceB, ':u' => "dedup-race-b-$suffix", ':p' => $hash, ':e' => "dedup-race-b-$suffix@example.test"]);
    $tmpDir = sys_get_temp_dir();
    $barrier = $tmpDir . DIRECTORY_SEPARATOR . "dedup-race-barrier-$suffix";
    $res1 = $tmpDir . DIRECTORY_SEPARATOR . "dedup-race-res1-$suffix";
    $res2 = $tmpDir . DIRECTORY_SEPARATOR . "dedup-race-res2-$suffix";
    @unlink($barrier);
    @unlink($res1);
    @unlink($res2);
    $spec = [0 => ['pipe', 'r'], 1 => ['file', 'NUL', 'w'], 2 => ['file', 'NUL', 'w']];
    // Path temp bisa mengandung spasi (C:\Users\Raka Alfarezi\...) —
    // harus dikutip supaya cmd tidak memecah argv worker.
    $cmd1 = 'php scripts/test-race-worker.php ' . $raceA . ' ' . $raceB . ' "' . $barrier . '" "' . $res1 . '"';
    $cmd2 = 'php scripts/test-race-worker.php ' . $raceA . ' ' . $raceB . ' "' . $barrier . '" "' . $res2 . '"';
    $p1 = proc_open($cmd1, $spec, $pipes1, BASE_PATH);
    $p2 = proc_open($cmd2, $spec, $pipes2, BASE_PATH);
    if ($p1 === false || $p2 === false) {
        check('dua worker balapan bisa dijalankan', false);
    } else {
        fclose($pipes1[0]);
        fclose($pipes2[0]);
        usleep(500000); // beri waktu kedua worker sampai di barrier
        touch($barrier);
        proc_close($p1);
        proc_close($p2);
        $r1 = is_file($res1) ? (string) file_get_contents($res1) : '';
        $r2 = is_file($res2) ? (string) file_get_contents($res2) : '';
        check('kedua worker balapan mengembalikan room yang sama', str_starts_with($r1, 'OK:') && $r1 === $r2);
        check('balapan hanya membuat satu room', countPairRooms($db, $raceA, $raceB) === 1);
        if ($r1 === '' || $r2 === '') {
            echo "  race results: r1='$r1' r2='$r2'" . PHP_EOL;
        }
    }
    @unlink($barrier);
    @unlink($res1);
    @unlink($res2);
    // Bersihkan room balapan + user balapan.
    $stmt = $db->prepare("SELECT c.id FROM dm_conversations c JOIN dm_participants p1 ON p1.conversation_id = c.id JOIN dm_participants p2 ON p2.conversation_id = c.id WHERE p1.user_id = ? AND p2.user_id = ?");
    $stmt->execute([$raceA, $raceB]);
    foreach ($stmt->fetchAll(PDO::FETCH_COLUMN) as $rid) {
        $db->prepare("DELETE FROM dm_messages WHERE conversation_id = ?")->execute([$rid]);
        $db->prepare("DELETE FROM dm_participants WHERE conversation_id = ?")->execute([$rid]);
        $db->prepare("DELETE FROM dm_conversations WHERE id = ?")->execute([$rid]);
    }
    $db->prepare("DELETE FROM users WHERE id IN (?, ?)")->execute([$raceA, $raceB]);

    // ── Slice 3: kick member lewat HTTP ──
    $kickOwner = uuid();
    $kickA = uuid();
    $kickB = uuid();
    $kickStranger = uuid();
    $kickC = uuid();
    $kickD = uuid();
    $kickE = uuid();
    $kickF = uuid();
    $kickCollab = uuid();
    $kickTaskId = null;
    $stmt = $db->prepare("INSERT INTO users (id, username, password, email, is_active, created_at) VALUES (:id, :u, :p, :e, 1, NOW())");
    foreach ([
        [$kickOwner, "kick-owner-$suffix"],
        [$kickA, "kick-a-$suffix"],
        [$kickB, "kick-b-$suffix"],
        [$kickStranger, "kick-stranger-$suffix"],
        [$kickC, "kick-c-$suffix"],
        [$kickD, "kick-d-$suffix"],
        [$kickE, "kick-e-$suffix"],
        [$kickF, "kick-f-$suffix"],
    ] as [$uid, $uname]) {
        $stmt->execute([':id' => $uid, ':u' => $uname, ':p' => $hash, ':e' => "$uname@example.test"]);
    }
    $stmt = $db->prepare("INSERT INTO collaborations (id, user_id, title, description, required_member, communication_url, status) VALUES (:id, :uid, 'Kick test', 'collab test kick', 3, NULL, 'open')");
    $stmt->execute([':id' => $kickCollab, ':uid' => $kickOwner]);
    // A + B jadi member (lamaran diterima).
    foreach ([$kickA, $kickB] as $mid) {
        $app = CollabModel::createApplication($kickCollab, $mid, 'mau gabung');
        CollabModel::acceptApplicationRow($db, $kickCollab, (string) $app['id']);
        CollabModel::insertMember($db, $kickCollab, $mid);
    }
    PlannerModel::setEnabled($kickCollab, true);
    $kickTask = PlannerModel::createTask([
        'collab_id' => $kickCollab,
        'section_id' => null,
        'title' => 'Tugas A',
        'assignee_id' => $kickA,
        'created_by' => $kickOwner,
        'due_date' => '2026-12-10',
        'start_date' => null,
        'icon' => null,
        'blocks_json' => null,
        'pencilled' => 0,
        'follows_task_id' => null,
        'gap_days' => null,
    ]);
    $kickTaskId = (string) $kickTask['id'];
    // Room DM owner <-> A sudah ada sebelum kick (1 pesan).
    $kickRoom = InboxModel::ensureDirect($kickOwner, $kickA);
    InboxModel::insertMessage($db, $kickRoom, $kickOwner, 'halo sebelum kick');

    // Server test di port sendiri (bukan server user).
    $kickPort = 18765;
    $kickBase = "http://127.0.0.1:$kickPort";
    $serverSpec = [0 => ['pipe', 'r'], 1 => ['file', 'NUL', 'w'], 2 => ['file', 'NUL', 'w']];
    $server = proc_open("php -S 127.0.0.1:$kickPort -t public", $serverSpec, $serverPipes, BASE_PATH);
    $serverUp = false;
    for ($i = 0; $i < 50 && !$serverUp; $i++) {
        $fp = @fsockopen('127.0.0.1', $kickPort, $errno, $errstr, 0.2);
        if ($fp) {
            fclose($fp);
            $serverUp = true;
        } else {
            usleep(200000);
        }
    }
    check('server test jalan di port 18765', $serverUp && $server !== false);
    if ($serverUp) {
        $token = static fn(string $uid): string => JWT::encode(['id' => $uid]);
        $kickUrl = "$kickBase/api/collab/$kickCollab/members/$kickA/kick";
        $kickMsg = 'Kamu dikeluarkan karena tidak aktif selama dua minggu.';

        $r = httpJson('POST', "$kickBase/api/collab/$kickCollab/members/$kickA/kick", $token($kickB), ['message' => $kickMsg]);
        check('kick 403 kalau bukan owner (member lain)', ($r['status'] ?? 0) === 403);
        $r = httpJson('POST', $kickUrl, $token($kickStranger), ['message' => $kickMsg]);
        check('kick 403 kalau bukan owner (orang luar)', ($r['status'] ?? 0) === 403);
        $r = httpJson('POST', $kickUrl, $token($kickOwner), ['message' => '   ']);
        check('kick 400 kalau pesan kosong', ($r['status'] ?? 0) === 400);
        $r = httpJson('POST', $kickUrl, $token($kickOwner), []);
        check('kick 400 kalau pesan tidak dikirim', ($r['status'] ?? 0) === 400);
        $r = httpJson('POST', "$kickBase/api/collab/$kickCollab/members/$kickStranger/kick", $token($kickOwner), ['message' => $kickMsg]);
        check('kick 404 kalau target bukan member', ($r['status'] ?? 0) === 404);
        $r = httpJson('POST', "$kickBase/api/collab/$kickCollab/members/$kickOwner/kick", $token($kickOwner), ['message' => $kickMsg]);
        check('kick 403 kalau owner menendang diri sendiri', ($r['status'] ?? 0) === 403);

        // Happy path.
        $roomsBefore = countPairRooms($db, $kickOwner, $kickA);
        $r = httpJson('POST', $kickUrl, $token($kickOwner), ['message' => $kickMsg]);
        check('kick happy path 200', ($r['status'] ?? 0) === 200);
        check('kick menghapus member dari user_collaboration', !CollabModel::isMember($kickCollab, $kickA));
        $taskAfter = PlannerModel::findTask($kickTaskId);
        check('kick membiarkan task tetap ada', $taskAfter !== null);
        // Catatan: jangan pakai ?? di sini — ?? mengubah NULL jadi
        // fallback sehingga assignee yang sudah kosong terbaca gagal.
        check('kick mengosongkan assignee task', $taskAfter !== null && array_key_exists('assignee_id', $taskAfter) && $taskAfter['assignee_id'] === null);
        check('kick tidak membuat room DM kedua', countPairRooms($db, $kickOwner, $kickA) === $roomsBefore && $roomsBefore === 1);
        // Pesan dicari kehadirannya, bukan posisi terakhir: messagesForUser
        // mengurutkan created_at ASC, id ASC; created_at beresolusi 1 detik
        // dan id UUID acak, jadi dua pesan dalam detik yang sama urutannya acak.
        $msgsAfter = InboxModel::messagesForUser($kickRoom, $kickOwner) ?? [];
        $kickMsgFound = false;
        foreach ($msgsAfter as $m) {
            if (($m['body'] ?? '') === $kickMsg && ($m['sender_id'] ?? '') === $kickOwner) {
                $kickMsgFound = true;
                break;
            }
        }
        check('pesan kick masuk ke room yang sudah ada', $kickMsgFound);
        $appAfter = CollabModel::findApplication($kickCollab, $kickA);
        check('aplikasi member jadi withdrawn setelah kick', $appAfter !== null && ($appAfter['status'] ?? '') === 'withdrawn');

        $r = httpJson('POST', $kickUrl, $token($kickOwner), ['message' => $kickMsg]);
        check('kick 409 kalau sudah bukan member', ($r['status'] ?? 0) === 409);

        // Bisa apply lagi setelah kick (sama seperti setelah decline).
        $r = httpJson('POST', "$kickBase/api/collab/$kickCollab/apply", $token($kickA), ['message' => 'boleh gabung lagi?']);
        check('re-apply 201 setelah kick', ($r['status'] ?? 0) === 201);
        $appReapply = CollabModel::findApplication($kickCollab, $kickA);
        check('aplikasi kembali pending setelah re-apply', $appReapply !== null && ($appReapply['status'] ?? '') === 'pending');

        // 404/409: pelamar yang tidak pernah jadi member -> 404,
        // bukan 409. C lamarannya ditolak owner, D masih pending.
        $appC = CollabModel::createApplication($kickCollab, $kickC, 'mau gabung');
        CollabModel::declineApplicationRow($kickCollab, (string) $appC['id']);
        $r = httpJson('POST', "$kickBase/api/collab/$kickCollab/members/$kickC/kick", $token($kickOwner), ['message' => $kickMsg]);
        check('kick 404 kalau target pelamar yang ditolak', ($r['status'] ?? 0) === 404);

        $appD = CollabModel::createApplication($kickCollab, $kickD, 'mau gabung');
        $r = httpJson('POST', "$kickBase/api/collab/$kickCollab/members/$kickD/kick", $token($kickOwner), ['message' => $kickMsg]);
        check('kick 404 kalau target masih pending (belum pernah jadi member)', ($r['status'] ?? 0) === 404);

        // 409 terdokumentasi: pelamar yang menarik sendiri lamarannya saat
        // masih pending (withdrawn) tidak bisa dibedakan dari yang sudah
        // pernah jadi member — skema tidak punya kolom withdrawn_by — jadi
        // kick mengembalikan 409, bukan 404. Test ini mengunci perilaku itu.
        $appE = CollabModel::createApplication($kickCollab, $kickE, 'mau gabung');
        CollabModel::withdrawApplicationRow($kickCollab, $kickE);
        $r = httpJson('POST', "$kickBase/api/collab/$kickCollab/members/$kickE/kick", $token($kickOwner), ['message' => $kickMsg]);
        check('kick 409 kalau target menarik sendiri lamarannya (withdrawn)', ($r['status'] ?? 0) === 409);

        // Rollback kalau DM gagal: pesan 70.000 karakter ditolak DB dev
        // (22001 Data too long for column 'body') — kick harus 500 dan
        // tidak mengubah apa pun, termasuk tidak meninggalkan room baru.
        $appF = CollabModel::createApplication($kickCollab, $kickF, 'mau gabung');
        CollabModel::acceptApplicationRow($db, $kickCollab, (string) $appF['id']);
        CollabModel::insertMember($db, $kickCollab, $kickF);
        $kickTaskF = PlannerModel::createTask([
            'collab_id' => $kickCollab,
            'section_id' => null,
            'title' => 'Tugas F',
            'assignee_id' => $kickF,
            'created_by' => $kickOwner,
            'due_date' => '2026-12-10',
            'start_date' => null,
            'icon' => null,
            'blocks_json' => null,
            'pencilled' => 0,
            'follows_task_id' => null,
            'gap_days' => null,
        ]);
        $kickTaskFId = (string) $kickTaskF['id'];
        $hugeMsg = str_repeat('x', 70000);
        $r = httpJson('POST', "$kickBase/api/collab/$kickCollab/members/$kickF/kick", $token($kickOwner), ['message' => $hugeMsg]);
        check('kick 500 kalau DM gagal (pesan terlalu panjang)', ($r['status'] ?? 0) === 500);
        check('kick gagal tidak menghapus member', CollabModel::isMember($kickCollab, $kickF));
        $taskFAfter = PlannerModel::findTask($kickTaskFId);
        check('kick gagal tidak mengubah task', $taskFAfter !== null && array_key_exists('assignee_id', $taskFAfter) && $taskFAfter['assignee_id'] === $kickF);
        $appFAfter = CollabModel::findApplication($kickCollab, $kickF);
        check('kick gagal tidak mengubah aplikasi', $appFAfter !== null && ($appFAfter['status'] ?? '') === 'accepted');
        check('kick gagal tidak meninggalkan room baru', countPairRooms($db, $kickOwner, $kickF) === 0);

        if (is_resource($server)) {
            fclose($serverPipes[0]);
            proc_terminate($server);
            proc_close($server);
        }
    }
} finally {
    // ── Cleanup: hapus semua baris test ──
    $stmt = $db->prepare("SELECT c.id FROM dm_conversations c JOIN dm_participants p1 ON p1.conversation_id = c.id JOIN dm_participants p2 ON p2.conversation_id = c.id WHERE p1.user_id = ? AND p2.user_id = ?");
    $stmt->execute([$ownerId, $applicantId]);
    $roomIds = $stmt->fetchAll(PDO::FETCH_COLUMN);
    foreach ($roomIds as $rid) {
        $db->prepare("DELETE FROM dm_messages WHERE conversation_id = ?")->execute([$rid]);
        $db->prepare("DELETE FROM dm_participants WHERE conversation_id = ?")->execute([$rid]);
        $db->prepare("DELETE FROM dm_conversations WHERE id = ?")->execute([$rid]);
    }
    $db->prepare("DELETE FROM collaboration_applications WHERE collab_id IN (?, ?)")->execute([$collabAId, $collabBId]);
    $db->prepare("DELETE FROM user_collaboration WHERE collaboration_id IN (?, ?)")->execute([$collabAId, $collabBId]);
    $db->prepare("DELETE FROM collaborations WHERE id IN (?, ?)")->execute([$collabAId, $collabBId]);
    $db->prepare("DELETE FROM users WHERE id IN (?, ?)")->execute([$ownerId, $applicantId]);

    // ── Cleanup slice 3 (kick) ──
    if (isset($kickOwner, $kickA, $kickCollab)) {
        $stmt = $db->prepare("SELECT c.id FROM dm_conversations c JOIN dm_participants p1 ON p1.conversation_id = c.id JOIN dm_participants p2 ON p2.conversation_id = c.id WHERE p1.user_id = ? AND p2.user_id = ?");
        $stmt->execute([$kickOwner, $kickA]);
        foreach ($stmt->fetchAll(PDO::FETCH_COLUMN) as $rid) {
            $db->prepare("DELETE FROM dm_messages WHERE conversation_id = ?")->execute([$rid]);
            $db->prepare("DELETE FROM dm_participants WHERE conversation_id = ?")->execute([$rid]);
            $db->prepare("DELETE FROM dm_conversations WHERE id = ?")->execute([$rid]);
        }
        // E tidak pernah punya room (409 sebelum DM), F tidak boleh punya
        // room (kick gagal rollback) — bersihkan kalau test gagal dan ada
        // yang tertinggal.
        foreach ([$kickE, $kickF] as $otherId) {
            $stmt->execute([$kickOwner, $otherId]);
            foreach ($stmt->fetchAll(PDO::FETCH_COLUMN) as $rid) {
                $db->prepare("DELETE FROM dm_messages WHERE conversation_id = ?")->execute([$rid]);
                $db->prepare("DELETE FROM dm_participants WHERE conversation_id = ?")->execute([$rid]);
                $db->prepare("DELETE FROM dm_conversations WHERE id = ?")->execute([$rid]);
            }
        }
        $db->prepare("DELETE FROM collab_tasks WHERE collab_id = ?")->execute([$kickCollab]);
        $db->prepare("DELETE FROM collab_planner_job_roles WHERE collab_id = ?")->execute([$kickCollab]);
        $db->prepare("DELETE FROM collab_planner_roles WHERE collab_id = ?")->execute([$kickCollab]);
        $db->prepare("DELETE FROM collaboration_applications WHERE collab_id = ?")->execute([$kickCollab]);
        $db->prepare("DELETE FROM user_collaboration WHERE collaboration_id = ?")->execute([$kickCollab]);
        $db->prepare("DELETE FROM collaborations WHERE id = ?")->execute([$kickCollab]);
        $db->prepare("DELETE FROM users WHERE id IN (?, ?, ?, ?, ?, ?, ?, ?)")->execute([$kickOwner, $kickA, $kickB, $kickStranger, $kickC, $kickD, $kickE, $kickF]);
    }
    if (isset($server) && is_resource($server)) {
        proc_terminate($server);
        proc_close($server);
    }
}

echo PHP_EOL . "Hasil: $passed lolos, $failed gagal." . PHP_EOL;
exit($failed === 0 ? 0 : 1);

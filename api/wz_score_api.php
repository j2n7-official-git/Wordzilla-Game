<?php
/**
 * ============================================================================
 * @file        api/wz_score_api.php
 * @project     WORDZILLA (Web Component - Đồ Án Cơ Sở)
 * @module      WordzillaScoreAPI
 * @doclogger   - Mục đích: Nhận dữ liệu JSON từ Frontend (wz_main.js) qua HTTP POST
 *                và lưu kết quả ván chơi vào bảng `wz_game_sessions` (MySQL).
 *              - Hỗ trợ linh hoạt cả Laragon (127.0.0.1) lẫn Docker (biến môi trường DB_HOST).
 * ============================================================================
 */

// [CỤM 1 - CẤU HÌNH HEADER JSON & CHẶN REQUEST SAI PHƯƠNG THỨC]:
// - Ép kiểu trả về application/json chuẩn UTF-8 để JS đọc qua response.json() không lỗi font.
// - Chỉ cho phép phương thức POST; nếu truy cập trực tiếp bằng GET trên trình duyệt sẽ trả mã 405.
header('Content-Type: application/json; charset=utf-8');
date_default_timezone_set('Asia/Ho_Chi_Minh');

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    http_response_code(405);
    echo json_encode(['status' => 'error', 'message' => 'Method Not Allowed']);
    exit;
}

$rawInput = file_get_contents('php://input');
$data = json_decode($rawInput, true);

if (!is_array($data)) {
    http_response_code(400);
    echo json_encode(['status' => 'error', 'message' => 'Invalid JSON payload']);
    exit;
}

$playerName  = trim((string)($data['player_name'] ?? 'Player'));
$difficulty  = in_array($data['difficulty'] ?? '', ['easy', 'medium', 'hard'], true) ? $data['difficulty'] : 'easy';
$playStatus  = ($data['play_status'] ?? 'gameover') === 'abandoned' ? 'abandoned' : 'gameover';
$score       = ($playStatus === 'abandoned' || !isset($data['score'])) ? null : (int)$data['score'];
$wordsSolved = max(0, (int)($data['words_solved'] ?? 0));
$debugTrace  = (string)($data['debug_trace'] ?? '');

// @doclogger Tự động nhận diện Docker (qua biến môi trường DB_HOST) hoặc Laragon (127.0.0.1)
$isDocker = getenv('DB_HOST') !== false && getenv('DB_HOST') !== '';
$runtimeEnv = $isDocker ? 'DOCKER' : 'LARAGON';

$dbHost = $isDocker ? getenv('DB_HOST') : '127.0.0.1';
$dbPort = $isDocker ? (getenv('DB_PORT') ?: '3306') : '3306';
$dbName = $isDocker ? (getenv('DB_NAME') ?: 'wordzilla_db') : 'wordzilla_db';
$dbUser = $isDocker ? (getenv('DB_USER') ?: 'root') : 'root';
$dbPass = $isDocker ? (getenv('DB_PASS') !== false ? getenv('DB_PASS') : 'root') : '';

$sessionId = null;
$dbError   = null;

try {
    $dsn = "mysql:host={$dbHost};port={$dbPort};dbname={$dbName};charset=utf8mb4";
    $pdo = new PDO($dsn, $dbUser, $dbPass, [
        PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    ]);

    $stmt = $pdo->prepare(
        "INSERT INTO wz_game_sessions (player_name, difficulty, score, words_solved, play_status)
         VALUES (:player_name, :difficulty, :score, :words_solved, :play_status)"
    );
    $stmt->bindValue(':player_name', $playerName, PDO::PARAM_STR);
    $stmt->bindValue(':difficulty', $difficulty, PDO::PARAM_STR);
    $stmt->bindValue(':score', $score, $score === null ? PDO::PARAM_NULL : PDO::PARAM_INT);
    $stmt->bindValue(':words_solved', $wordsSolved, PDO::PARAM_INT);
    $stmt->bindValue(':play_status', $playStatus, PDO::PARAM_STR);
    $stmt->execute();

    $sessionId = $pdo->lastInsertId();
} catch (Throwable $e) {
    $dbError = $e->getMessage();
}

// @doclogger Luôn ghi file log ra thư mục logs/ (đã mount volume trực tiếp với Windows)
$logDir = dirname(__DIR__) . '/logs';
if (!is_dir($logDir)) {
    @mkdir($logDir, 0777, true);
}
$logFile = $logDir . '/wz_debug_' . date('Y-m-d') . '.txt';
$timestamp = date('d/m/Y H:i:s');
$dbStatusLine = $dbError === null ? "DB=OK (ID #{$sessionId})" : "DB=FAIL ({$dbError})";

$logBlock  = "========================================================================\n";
$logBlock .= "[{$timestamp}] [ENV: {$runtimeEnv}] {$dbStatusLine}\n";
$logBlock .= "Player: {$playerName} | Diff: {$difficulty} | Status: {$playStatus} | Score: " . ($score ?? 'NULL') . " | Words: {$wordsSolved}\n";
$logBlock .= "------------------------------------------------------------------------\n";
$logBlock .= ($debugTrace !== '' ? $debugTrace . "\n" : "(No trace)\n");
$logBlock .= "========================================================================\n\n";

@file_put_contents($logFile, $logBlock, FILE_APPEND | LOCK_EX);

if ($dbError !== null) {
    http_response_code(500);
    echo json_encode([
        'status'  => 'error',
        'env'     => $runtimeEnv,
        'message' => $dbError
    ]);
    exit;
}

echo json_encode([
    'status'     => 'ok',
    'env'        => $runtimeEnv,
    'session_id' => $sessionId
]);
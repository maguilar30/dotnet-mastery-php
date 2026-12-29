<?php
declare(strict_types=1);

header('Content-Type: application/json; charset=utf-8');
header('Cache-Control: private, no-store');
header('X-Content-Type-Options: nosniff');

function failRequest(int $status): never
{
    http_response_code($status);
    exit('{"error":"Learning request failed."}');
}

try {
    require dirname(__DIR__, 2) . '/private/database.php';
    $db = database();
    $token = $_COOKIE['learning_profile'] ?? '';
    $valid = is_string($token) && preg_match('/^[a-f0-9]{64}$/D', $token);
    if ($_SERVER['REQUEST_METHOD'] === 'GET') {
        if (!$valid) {
            $token = bin2hex(random_bytes(32));
        }
        setcookie('learning_profile', $token, [
            'expires' => time() + 31536000, 'path' => dirname($_SERVER['SCRIPT_NAME']) . '/',
            'secure' => !empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off',
            'httponly' => true, 'samesite' => 'Lax',
        ]);
        $read = $db->prepare('SELECT state_json FROM learner_progress WHERE token_hash = ?');
        $read->execute([hash('sha256', $token, true)]);
        $state = $read->fetchColumn();
        echo json_encode([...course($db), $state === false ? null : json_decode($state, false, 32, JSON_THROW_ON_ERROR)], JSON_THROW_ON_ERROR);
        exit;
    }
    if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
        header('Allow: GET, POST');
        failRequest(405);
    }
    if (!$valid || ($_SERVER['HTTP_X_LEARNING'] ?? '') !== 'save') {
        failRequest(403);
    }
    $raw = file_get_contents('php://input', false, null, 0, 1048577);
    if (strlen($raw) > 1048576) {
        failRequest(413);
    }
    $state = json_decode($raw, false, 32);
    if (!is_array($state->done ?? null) || !is_array($state->attempts ?? null)
        || !is_object($state->drafts ?? null)) {
        failRequest(400);
    }
    $write = $db->prepare('INSERT INTO learner_progress (token_hash,state_json) VALUES (?,?)
        ON DUPLICATE KEY UPDATE state_json = ?');
    $write->execute([hash('sha256', $token, true), $raw, $raw]);
    http_response_code(204);
} catch (Throwable $error) {
    error_log('Learning API failure: ' . $error->getMessage());
    failRequest(500);
}

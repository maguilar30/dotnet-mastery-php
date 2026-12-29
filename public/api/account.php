<?php
declare(strict_types=1);

ini_set('display_errors', '0');
header('Content-Type: application/json; charset=utf-8');
header('Cache-Control: no-store');

function reject(int $status, string $message): never
{
    http_response_code($status);
    exit(json_encode(['error' => $message]));
}

try {
    $private = dirname(__DIR__, 2) . '/private';
    require $private . '/database.php';
    if ($_SERVER['REQUEST_METHOD'] !== 'POST' || ($_SERVER['HTTP_X_LEARNING'] ?? '') !== 'account') {
        reject(403, 'Invalid account request.');
    }
    $data = json_decode(file_get_contents('php://input', false, null, 0, 4096), true);
    $action = $data['action'] ?? '';
    if ($action === 'logout') {
        requireLearner();
        $_SESSION = [];
        session_destroy();
        http_response_code(204);
        exit;
    }
    $email = strtolower(trim(is_string($data['email'] ?? null) ? $data['email'] : ''));
    $password = $data['password'] ?? null;
    startLearnerSession();
    $db = database();
    $scope = 'auth-' . substr(hash('sha256', $_SERVER['REMOTE_ADDR']), 0, 19);
    if (!consumeQuota($db, $scope, gmdate('YmdHi'), 15)) {
        reject(429, 'Too many attempts. Try again in a minute.');
    }
    if ($action === 'forgot') {
        if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            reject(422, 'Enter a valid email.');
        }
        $config = require $private . '/config.php';
        $origin = $config['app_origin'] ?? '';
        if (!preg_match('~^(?:https://[a-zA-Z0-9.-]+|http://(?:localhost|127\.0\.0\.1))(?::[0-9]+)?$~D', $origin)) {
            reject(503, 'Password recovery is unavailable.');
        }
        $from = $config['reset_from'] ?? (str_starts_with($origin, 'http://')
            ? 'no-reply@example.test' : 'no-reply@' . parse_url($origin, PHP_URL_HOST));
        if (!filter_var($from, FILTER_VALIDATE_EMAIL) || !function_exists('mail')) {
            reject(503, 'Password recovery is unavailable.');
        }
        $token = bin2hex(random_bytes(32));
        $digest = hash('sha256', $token, true);
        // Allow one message per account per minute, even across different IPs.
        $issue = $db->prepare('UPDATE learners SET reset_hash = ?, reset_expires = UTC_TIMESTAMP() + INTERVAL 30 MINUTE
            WHERE email = ? AND (reset_expires IS NULL OR reset_expires <= UTC_TIMESTAMP() + INTERVAL 29 MINUTE)');
        $issue->execute([$digest, $email]);
        if ($issue->rowCount() === 1) {
            $base = rtrim(str_replace('\\', '/', dirname($_SERVER['SCRIPT_NAME'], 2)), '/');
            $url = $origin . $base . '/#reset=' . $token;
            $body = "Use this link once within 30 minutes to change your DotNet Mastery password:\r\n\r\n"
                . $url . "\r\n\r\nIf you did not request this, ignore this email.";
            if (!@mail($email, 'Reset your DotNet Mastery password', $body, ['From' => $from])) {
                error_log('Password reset email could not be handed to the mail server.');
                $db->prepare('UPDATE learners SET reset_hash = NULL, reset_expires = NULL WHERE reset_hash = ?')
                    ->execute([$digest]);
            }
        }
        http_response_code(204);
        exit;
    }
    if (!is_string($password) || str_contains($password, chr(0)) || strlen($password) > 72) {
        reject(422, 'Enter a password of up to 72 bytes.');
    }
    if ($action === 'reset') {
        $token = $data['token'] ?? '';
        if (!preg_match('/^.{12,}$/usD', $password)) {
            reject(422, 'Use at least 12 characters.');
        }
        if (!is_string($token) || !preg_match('/^[a-f0-9]{64}$/D', $token)) {
            reject(400, 'Invalid reset link. Request a new one.');
        }
        // Check expiry and consume the token in the same write.
        $change = $db->prepare('UPDATE learners SET password_hash = ?, password_version = password_version + 1,
            reset_hash = NULL, reset_expires = NULL WHERE reset_hash = ? AND reset_expires > UTC_TIMESTAMP()');
        $change->execute([password_hash($password, PASSWORD_DEFAULT), hash('sha256', $token, true)]);
        if (!$change->rowCount()) {
            reject(400, 'This link is invalid or expired. Request a new one.');
        }
        session_destroy();
        http_response_code(204);
        exit;
    }
    if (!in_array($action, ['login', 'register'], true) || !filter_var($email, FILTER_VALIDATE_EMAIL)) {
        reject(422, 'Enter a valid email.');
    }
    if ($action === 'register') {
        $name = is_string($data['name'] ?? null) ? trim($data['name']) : '';
        if (!preg_match('/^.{1,100}$/uD', $name) || !preg_match('/^.{12,}$/usD', $password)) {
            reject(422, 'Enter your name and a password of at least 12 characters.');
        }
        $country = $data['country'] ?? null;
        if (!is_string($country) || !preg_match('/^[A-Z]{2}$/D', $country)) {
            $country = null;
        }
        $key = random_bytes(32);
        $insert = $db->prepare('INSERT INTO learners (progress_key,name,email,password_hash,country) VALUES (?,?,?,?,?)');
        try {
            $insert->execute([$key, $name, $email, password_hash($password, PASSWORD_DEFAULT), $country]);
        } catch (PDOException $e) {
            if (($e->errorInfo[1] ?? null) === 1062) {
                reject(409, 'Email already registered. Please sign in.');
            }
            throw $e;
        }
    } else {
        $read = $db->prepare('SELECT * FROM learners WHERE email = ?');
        $read->execute([$email]);
        $row = $read->fetch();
        if (!$row || !password_verify($password, $row['password_hash'])) {
            reject(401, 'Incorrect email or password.');
        }
        $key = $row['progress_key'];
        $name = $row['name'];
        $country = $row['country'];
    }
    if (!session_regenerate_id(true)) {
        reject(503, 'Unable to start a session.');
    }
    $_SESSION = [
        'learner' => compact('name', 'email', 'country'),
        'version' => (int)($row['password_version'] ?? 0), 'key' => $key, 'nonce' => bin2hex(random_bytes(24)),
    ];
    http_response_code(204);
} catch (Throwable $e) {
    error_log('Account request failed: ' . $e->getCode());
    reject(500, 'Account service unavailable. Please try again.');
}

<?php
declare(strict_types=1);

function database(): PDO
{
    $config = require __DIR__ . '/config.php';
    $db = $config['db'];
    $dsn = "mysql:host={$db['host']};port={$db['port']};dbname={$db['name']};charset={$db['charset']}";
    return new PDO($dsn, $db['user'], $db['pass'], [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        PDO::ATTR_EMULATE_PREPARES => false,
    ]);
}

function course(PDO $db): array
{
    $modules = [];
    foreach ($db->query('SELECT id,title,description,icon,source FROM modules ORDER BY position') as $row) {
        $modules[$row['id']] = $row + ['lessons' => []];
    }
    foreach ($db->query('SELECT module_id,id,title,html,notes AS `text`,minutes FROM lessons ORDER BY module_id,position') as $row) {
        $module = $row['module_id'];
        unset($row['module_id']);
        $row['minutes'] = (int)$row['minutes'];
        $modules[$module]['lessons'][] = $row;
    }
    $wrong = [];
    foreach ($db->query('SELECT question_id,answer FROM wrong_answers ORDER BY question_id,position') as $row) {
        $wrong[$row['question_id']][] = $row['answer'];
    }
    $questions = [];
    foreach ($db->query('SELECT id,module_id AS module,question,correct,explanation FROM questions ORDER BY id') as $row) {
        $questions[] = [
            'module' => $row['module'], 'question' => $row['question'],
            'correct' => $row['correct'], 'wrong' => $wrong[$row['id']] ?? [],
            'explanation' => $row['explanation'],
        ];
    }
    return [array_values($modules), $questions];
}

function consumeQuota(PDO $db, string $scope, string $window, int $limit): bool
{
    // Lock the scope until the conditional increment commits.
    $db->beginTransaction();
    try {
        $reset = $db->prepare('INSERT INTO review_quotas VALUES (?, ?, 0)
            ON DUPLICATE KEY UPDATE used_count = IF(window_id = ?, used_count, 0), window_id = ?');
        $reset->execute([$scope, $window, $window, $window]);
        $use = $db->prepare('UPDATE review_quotas SET used_count = used_count + 1
            WHERE scope_name = ? AND used_count < ?');
        $use->execute([$scope, $limit]);
        $allowed = $use->rowCount() === 1;
        $db->commit();
        return $allowed;
    } catch (Throwable $error) {
        $db->rollBack();
        throw $error;
    }
}

function startLearnerSession(): void
{
    ini_set('session.use_strict_mode', '1');
    ini_set('session.use_only_cookies', '1');
    session_name('DOTNETLEARNER');
    session_set_cookie_params([
        'path' => dirname($_SERVER['SCRIPT_NAME']) . '/',
        'secure' => !empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off',
        'httponly' => true, 'samesite' => 'Lax',
    ]);
    if (!session_start()) {
        throw new RuntimeException('Session unavailable');
    }
}

function requireLearner(): PDO
{
    startLearnerSession();
    if (!isset($_SESSION['learner'], $_SESSION['version']) || ($_SERVER['REQUEST_METHOD'] === 'POST'
        && !hash_equals($_SESSION['nonce'], $_SERVER['HTTP_X_SESSION'] ?? ''))) {
        http_response_code(401);
        exit('{"error":"Sign in again.","expired":true}');
    }
    $db = database();
    $check = $db->prepare('SELECT password_version FROM learners WHERE progress_key = ?');
    $check->execute([$_SESSION['key']]);
    $version = $check->fetchColumn();
    if ($version === false || (int)$version !== $_SESSION['version']) {
        session_destroy();
        http_response_code(401);
        exit('{"error":"Sign in again.","expired":true}');
    }
    return $db;
}

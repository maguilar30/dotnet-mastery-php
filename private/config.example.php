<?php
declare(strict_types=1);

// Copy this file to config.php, then edit only the copy.
// Keep the private folder outside every web document root.
return [
    // Local XAMPP defaults. Use a dedicated account on a hosted server.
    'db' => [
        'host' => '127.0.0.1', 'port' => 3306, 'name' => 'learning',
        'user' => 'root', 'pass' => '', 'charset' => 'utf8mb4',
    ],
    // Exact browser origin, including scheme. No trailing slash or path.
    'app_origin' => 'https://learning.example.com',
    // Sender accepted by the host's PHP mail transport.
    'reset_from' => 'no-reply@learning.example.com',
    'openai_api_key' => '',
    'openai_model' => 'gpt-4.1-mini',
    // Set a unique, randomly generated password of at least 16 characters.
    // This password unlocks paid AI review; never reuse an account password.
    // Alternatively, set review_password_hash to a password_hash() result.
    'review_password' => '',
    'review_password_hash' => '',
    'daily_review_limit' => 30,
];

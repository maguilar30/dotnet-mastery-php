# DotNet Mastery — PHP edition for shared hosting

Same learning interface and curriculum as the Node.js edition: 13 learning paths, 205 lesson sections, 56 authored multiple-choice questions and 650 illustrations. The frontend remains HTML, CSS and JavaScript. The optional AI review endpoint now uses PHP and cURL instead of Node.js.

## Requirements

- PHP 8.5 (the code uses standard PHP 8.x constructs).
- PHP extensions: cURL, JSON and sessions.
- HTTPS certificate for live hosting. Outbound HTTPS from PHP to api.openai.com if using AI.
- A web server that serves HTML/JS/CSS and executes PHP.
- An OpenAI API key and separate API billing only for optional automatic grading.
- No Node.js, npm, Composer or database is required on the server.

## Deploy on WebHostingPad/cPanel

1. In File Manager, open your account home directory (e.g. /home/yourusername).
2. Upload the ZIP there and extract it. **Do not extract the complete project under public_html.**
3. Under Domains, create a separate subdomain, e.g. learning.digitalizarcr.com, and set its document root to the extracted dotnet-mastery-php/public directory (relative to your account home). Do not let it share the main website's document root. The private sibling directory MUST remain outside every public web root.
4. If your plan forces all web roots under public_html, instead copy ONLY the contents of the public folder to the new subdomain's document root. Keep private in a separate folder outside public_html and change the single $privateDir line in api/review.php to its absolute path, e.g.:

   ```php
   $privateDir = '/home/yourusername/dotnet-mastery-php/private';
   ```

5. Select PHP 8.5 for the subdomain using cPanel's PHP version selector/MultiPHP Manager if the host provides it. Make sure cURL and sessions are enabled. Enable SSL and Force HTTPS Redirect for the subdomain.
6. Visit the HTTPS subdomain. All core lessons, images, quizzes and local progress work immediately. No database or process needs to be started.

You can also use cPanel Directory Privacy to restrict the entire learning website to you. The application itself protects only the optional paid AI review endpoint; course materials are otherwise publicly accessible to anyone who knows the URL. If the supplied public/.htaccess leads to HTTP 500 because your provider restricts Options, remove the Options -Indexes line and use cPanel's indexes setting instead.

## Enable automatic AI review (optional)

In the private directory, copy config.example.php to config.php. Modify only config.php:

```php
<?php
return [
    'app_origin' => 'https://learning.digitalizarcr.com',
    'openai_api_key' => 'your_api_key_here',
    'openai_model' => 'gpt-4.1-mini',
    'review_password' => 'replace-with-a-unique-long-random-password',
    'review_password_hash' => '',
    'daily_review_limit' => 30,
];
```

- app_origin: the exact origin shown in your browser, **no path or trailing slash**. If the site is at /learning/, use only the scheme and hostname here. The frontend uses relative paths so a subdirectory is supported.
- review_password: use a unique, randomly generated password of at least 16 characters. Never reuse your cPanel or ChatGPT password. Do not share the file. For better password-at-rest protection, set review_password_hash (a hash created using PHP password_hash()) and leave review_password empty. The hash takes precedence.
- Set private/config.php permissions to 600 (or the minimum permissions that let your PHP process read it). Set private/data permissions to 700 or the minimum needed for PHP to write it. Do not use 777.
- Confirm that private/config.php and private/data are NOT reachable via HTTP. Never place them in a served directory.
- Review is disabled if either key or access password is missing. The quota defaults to 30 outbound requests per UTC day across all sessions (failed upstream calls count too). The quota is a request cap, not a monetary budget; set OpenAI project limits separately.
- Use an API key obtained at https://platform.openai.com/api-keys. ChatGPT subscriptions and API usage are separate.
- In a lesson, select Written practice, provide an answer, then select Review with AI. On first use, unlock with your review password. The browser session is valid for up to eight hours. Click Review with AI again to submit the answer.

The backend sends the answer and the current lesson's text to the OpenAI Responses API with store:false; the secret remains on the server. Avoid including confidential data. In-site evaluation is independent of Open in ChatGPT, which copies a prompt for manual review.

## Local testing (Windows)

Install PHP 8.5 CLI with cURL and sessions enabled. In PowerShell from the extracted project folder:

```powershell
php -v
php -m
php -l public/api/review.php
php -l private/config.example.php
php -S 127.0.0.1:8000 -t public
```

Open http://127.0.0.1:8000. For optional local API review set app_origin to http://127.0.0.1:8000 in config.php. The server is for development only. Press Ctrl+C to stop.

## Project structure

```text
dotnet-mastery-php/
├── public/                 # Only this directory is served
│   ├── index.html
│   ├── app.js
│   ├── style.css
│   ├── curriculum.json
│   ├── questions.json
│   ├── assets/
│   ├── .htaccess
│   └── api/
│       └── review.php       # AI review and session unlock endpoint
├── private/                # Never publicly served
│   ├── config.example.php  # Copy to config.php and edit
│   ├── .htaccess            # Defense in depth, not a replacement for private placement
│   └── data/                # Rate-limit files, generated on use
├── .gitignore
└── README.md
```

## Troubleshooting

- Page works, review does not: check config.php, HTTPS, PHP cURL and PHP session support.
- 403: verify app_origin matches your browser's actual origin and HTTPS is on. Never bypass the origin check.
- 401: unlock the review with the dedicated password. If unlock fails after repeated attempts, wait for the limit window to reset.
- 429: request cap reached. Adjust daily_review_limit only if appropriate for your API budget.
- 502: check API billing, model access and whether the hosting firewall allows outbound HTTPS requests.
- Hosting PHP restrictions can differ; ask WebHostingPad support whether outbound HTTPS/cURL and private files outside the web root are allowed.
- The learning progress, quiz scores and drafts are stored in the browser; the new domain has separate progress from the hosted or Node.js version.

## Verification

The frontend JavaScript passed syntax checking, all 650 asset references exist, and the 13 modules/205 sections/56 quiz records were retained. The authoring environment did not include PHP CLI, so the PHP endpoint and live OpenAI review still require testing on a PHP 8.5 environment; the command above checks PHP syntax. This package is for private single-user study, not a commercial multi-user platform.

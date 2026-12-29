# DotNet Mastery — PHP edition for shared hosting

Same learning interface and curriculum as the Node.js edition: 13 learning paths, 205 lesson sections, 56 authored multiple-choice questions and 650 illustrations. The frontend remains HTML, CSS and JavaScript. The optional AI review endpoint now uses PHP and cURL instead of Node.js.

## Requirements

- PHP 8.5 (the code uses standard PHP 8.x constructs).
- PHP extensions: PDO MySQL, JSON, cURL and sessions.
- HTTPS certificate for live hosting. Outbound HTTPS from PHP to api.openai.com if using AI.
- A web server that serves HTML/JS/CSS and executes PHP.
- An OpenAI API key and separate API billing only for optional automatic grading.
- MySQL 8 or MariaDB 10.4+ with InnoDB.

## Database setup

Start MySQL in XAMPP. For a fresh installation, open phpMyAdmin, create an empty database named learning using utf8mb4_unicode_ci, then import private/schema.sql followed by private/seed.sql into it. Run these imports once. The seed contains the original curriculum and quiz bank. Back up the live database separately to retain edits, progress and quotas.

Copy private/config.example.php to private/config.php if absent. The db settings default to 127.0.0.1 port 3306, database learning, root with an empty password and utf8mb4 for local XAMPP. On hosting, use the actual database name and a dedicated account with SELECT on the course tables and SELECT, INSERT and UPDATE on learner_progress and review_quotas. Keep private outside the document root. Only trusted authors should edit lesson HTML.

Existing databases need a one-time import of private/accounts.sql before updating the app. Fresh installations already include this table in schema.sql. Grant SELECT, INSERT and UPDATE on learners. The account endpoint uses review_quotas for per-IP attempt limits even when AI review is disabled.

Register with a name, email (case-insensitive username) and password. Passwords are hashed. Country is an optional two-letter browser locale region, which may differ from physical location. Select the avatar to view your profile or sign out. AI review still requires its separate unlock password.

Progress follows the account across devices (1 MiB limit, last write wins). Old anonymous cookie and local storage records remain unassigned to avoid exposing drafts on shared browsers.

## Password recovery

If the learners table predates recovery, import private/password-reset.sql once. Fresh imports of schema.sql or accounts.sql already include the reset columns. Existing sessions require a new sign-in after this upgrade.

Set app_origin to the trusted HTTPS origin without a path and reset_from to a sender authorized by your hosting provider. The app adds its installation directory to the link. Configure PHP mail() for outgoing mail and verify delivery to a test inbox. On XAMPP use a local SMTP capture service and set SMTP and smtp_port in php.ini. Check the PHP error log for transport failures. The public confirmation is identical for registered and unknown addresses.

Select Forgot password on the sign-in screen. The newest issued link works once for 30 minutes. Requests for the same account within a minute are suppressed. A successful reset signs out existing sessions and retains progress.

## Deploy to WebHostingPad

Run deploy.py with Python 3.10+ from the project directory. It uses explicit FTPS on port 21 with certificate checks and encrypted passive transfers. Use the FTP server hostname from your hosting panel and an account rooted at the digitalizarcr.com domain directory. The account must allow writes to both locations below and support SIZE and rename over an existing file.

- Public files go to /public_html/Mastery-Learning/dotnet-mastery-php
- PHP database code and production settings go to /mastery-learning-private

The script adjusts PHP include paths in memory. XAMPP files stay unchanged. It excludes local config.php, SQL, Git metadata and unrelated files.

### First deployment

1. Enable HTTPS and PHP with PDO MySQL for digitalizarcr.com. Create the hosted database and user. Import schema.sql and seed.sql once as described above. Existing installations should back up their files and database before updating.
2. Run the following PowerShell commands once. Use the hostname matching the FTPS certificate.

```powershell
$env:WHP_HOST = 'digitalizarcr.com'
$env:WHP_USER = 'your-ftp-username'
Copy-Item private/config.example.php private/config.production.php -NoClobber
```

3. Edit the ignored private/config.production.php. Enter the hosted database credentials, replace the XAMPP root account and set app_origin to https://digitalizarcr.com with no path. Configure optional AI settings in this same file.
4. Validate and upload. The script prompts for the FTPS password or reads WHP_PASSWORD from a secret supplied by your deployment environment.

```powershell
python deploy.py --dry-run --include-config
python deploy.py --include-config
```

5. Open https://digitalizarcr.com/Mastery-Learning/dotnet-mastery-php/ and confirm lessons load and progress survives a refresh. The API is at api/learning.php under that URL. Check PHP logs if the hosting account restricts PHP access outside public_html.

### Updates

Set WHP_HOST and WHP_USER again in a new shell, or supply --host and --user. Run `python deploy.py` to preserve the remote config. Every deployment excludes `public/assets` and leaves existing remote assets untouched. Upload images separately on first setup or when they change. Use --include-config only to intentionally install or replace production settings.

Uploads are staged and size-checked per file before renaming. A failed run may leave a mix of versions. Fix the reported problem and rerun. The script never prunes obsolete files or imports SQL. If replacing an older public installation, check for leftover JSON files, configuration and backups.

## Enable automatic AI review (optional)

Edit the AI settings in private/config.php, preserving the db section.

- app_origin: the exact origin shown in your browser, **no path or trailing slash**. If the site is at /learning/, use only the scheme and hostname here. The frontend uses relative paths so a subdirectory is supported.
- review_password: use a unique, randomly generated password of at least 16 characters. Never reuse your cPanel or ChatGPT password. Do not share the file. For better password-at-rest protection, set review_password_hash (a hash created using PHP password_hash()) and leave review_password empty. The hash takes precedence.
- Set private/config.php permissions to 600 (or the minimum permissions that let your PHP process read it).
- Confirm that private/config.php and private/*.sql are NOT reachable via HTTP. Never place them in a served directory.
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
│   ├── assets/
│   ├── .htaccess
│   └── api/
?   ?   ??? learning.php     # Course and progress API
?   ?   ??? review.php       # AI review and session unlock endpoint
├── private/                # Never publicly served
│   ├── config.example.php  # Copy to config.php and edit
│   ├── .htaccess            # Defense in depth, not a replacement for private placement
?   ??? database.php         # PDO queries and quotas
?   ??? schema.sql
?   ??? seed.sql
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
- If the curriculum fails to load, check PDO MySQL, private/config.php, the database imports and the PHP error log.

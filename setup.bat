@echo off
setlocal

:: Paperclip Setup Script for Windows
:: This script initializes Paperclip with the state from this repository.

echo Starting Paperclip initialization...

:: 1. Check for Node.js
where node >nul 2>nul
if %ERRORLEVEL% neq 0 (
    echo Error: Node.js is not installed. Please install Node.js first.
    exit /b 1
)

echo Installing paperclipai CLI...
call npm install -g paperclipai

:: 2. Create directory structure
set "PAPERCLIP_DIR=%USERPROFILE%\.paperclip\instances\default"
echo Creating Paperclip directory structure at %PAPERCLIP_DIR%...

if not exist "%PAPERCLIP_DIR%\db" mkdir "%PAPERCLIP_DIR%\db"
if not exist "%PAPERCLIP_DIR%\data\storage" mkdir "%PAPERCLIP_DIR%\data\storage"
if not exist "%PAPERCLIP_DIR%\data\backups" mkdir "%PAPERCLIP_DIR%\data\backups"
if not exist "%PAPERCLIP_DIR%\logs" mkdir "%PAPERCLIP_DIR%\logs"
if not exist "%PAPERCLIP_DIR%\secrets" mkdir "%PAPERCLIP_DIR%\secrets"
if not exist "%PAPERCLIP_DIR%\workspaces" mkdir "%PAPERCLIP_DIR%\workspaces"

:: 3. Copy files
echo Copying configuration files...
set "SCRIPT_DIR=%~dp0"

copy /Y "%SCRIPT_DIR%config\.env" "%PAPERCLIP_DIR%\.env"
copy /Y "%SCRIPT_DIR%config\master.key" "%PAPERCLIP_DIR%\secrets\master.key"
xcopy /E /I /Y "%SCRIPT_DIR%workspaces" "%PAPERCLIP_DIR%\workspaces"
copy /Y "%SCRIPT_DIR%data\latest.sql" "%PAPERCLIP_DIR%\data\backups\latest.sql"

:: 4. Patch config.json (using PowerShell for string replacement)
echo Patching config.json...
powershell -Command "(Get-Content '%SCRIPT_DIR%config\config.json') -replace '{{HOME}}', '%USERPROFILE:\=/%' | Set-Content '%PAPERCLIP_DIR%\config.json'"

echo Initialization complete!
echo.
echo To start Paperclip, run:
echo   paperclipai run
echo.
echo To restore the database state, you can use the SQL file at:
echo   %PAPERCLIP_DIR%\data\backups\latest.sql

pause

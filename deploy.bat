@echo off
REM WebDropDead - School Server Deployment Script (Windows)
REM Run this script on the school server to automatically deploy your app

setlocal enabledelayedexpansion

echo.
echo ============================================================
echo   WebDropDead - Automatic School Server Deployment
echo ============================================================
echo.

REM Check if student ID is provided
if "%1"=="" (
    echo ERROR: Usage: deploy.bat ^<your_student_id^>
    echo Example: deploy.bat 1214720
    exit /b 1
)

set STUDENT_ID=%1
set PROJECT_DIR=cis3260_webdropdead
set PORT=33000

echo Configuration:
echo    Student ID: %STUDENT_ID%
echo    Project Directory: %PROJECT_DIR%
echo    Port: %PORT%
echo.

REM Step 1: Create project directory
echo Step 1: Creating project directory...
if not exist "%PROJECT_DIR%" (
    mkdir %PROJECT_DIR%
)
cd /d %PROJECT_DIR%
echo [OK] Created %PROJECT_DIR%
echo.

REM Step 2: Clone repository
echo Step 2: Cloning GitHub repository...
if exist "cis3260-A2" (
    echo    Repository already exists, pulling latest changes...
    cd /d cis3260-A2
    git pull origin master
    cd /d ..
) else (
    git clone https://github.com/Yuvan44/cis3260-A2.git
)
cd /d cis3260-A2
echo [OK] Repository ready
echo.

REM Step 3: Configure bundler
echo Step 3: Configuring bundler...
call bundle config set --local path "vendor/bundle"
echo [OK] Bundler configured
echo.

REM Step 4: Install gems
echo Step 4: Installing gems (this may take several minutes^)...
call bundle install --jobs 4
if errorlevel 1 (
    echo [ERROR] Bundle install failed
    exit /b 1
)
echo [OK] Gems installed
echo.

REM Step 5: Configure Rails server
echo Step 5: Configuring Rails for school server...
findstr /M "config.hosts.*cis3260.socs.uoguelph.ca" config\environments\development.rb >nul
if errorlevel 1 (
    REM Use PowerShell to add the line
    powershell -Command "Add-Content -Path 'config\environments\development.rb' -Value '  config.hosts << \"cis3260.socs.uoguelph.ca\"' -Encoding UTF8"
    echo [OK] Server configuration added
) else (
    echo [OK] Server already configured
)
echo.

REM Step 6: Stop any existing Rails server
echo Step 6: Stopping any existing Rails servers...
taskkill /IM ruby.exe /F 2>nul || true
timeout /t 2 /nobreak
echo [OK] Old servers stopped
echo.

REM Step 7: Start Rails server
echo Step 7: Starting Rails server on port %PORT%...
start /B bundle exec rails server -p %PORT% -b 0.0.0.0

REM Wait for server to start
timeout /t 3 /nobreak

REM Check if server is running
tasklist /FI "IMAGENAME eq ruby.exe" 2>NUL | find /I /N "ruby.exe">NUL
if "%ERRORLEVEL%"=="0" (
    echo [OK] Rails server started!
    echo.
    echo ============================================================
    echo                   DEPLOYMENT COMPLETE
    echo ============================================================
    echo.
    echo Access your app at:
    echo    http://cis3260.socs.uoguelph.ca:%PORT%
    echo.
    echo Useful Commands:
    echo    View logs:    tail -f log/development.log
    echo    Stop server:  taskkill /IM ruby.exe /F
    echo    Update code:  git pull origin master ^& bundle install
    echo.
    echo Ready for submission!
) else (
    echo [ERROR] Server failed to start
    echo Check logs: type log\development.log
    exit /b 1
)

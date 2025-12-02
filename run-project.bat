@echo off
echo ========================================
echo Cognitive Assessment System Launcher
echo ========================================
echo.

:: Check if Node.js is installed
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Node.js is not installed or not in PATH
    echo Please install Node.js from https://nodejs.org/
    pause
    exit /b 1
)

:: Check if MongoDB is running
echo Checking MongoDB connection...
mongosh --eval "db.runCommand('ping')" >nul 2>&1
if %errorlevel% neq 0 (
    echo WARNING: MongoDB might not be running
    echo Please ensure MongoDB is installed and running
    echo You can start MongoDB with: mongod
    echo.
)

:: Set project directory
set PROJECT_DIR=%~dp0
set BACKEND_DIR=%PROJECT_DIR%server
set FRONTEND_DIR=%PROJECT_DIR%frontend

echo Project Directory: %PROJECT_DIR%
echo Backend Directory: %BACKEND_DIR%
echo Frontend Directory: %FRONTEND_DIR%
echo.

:: Function to check if port is in use
:check_port
set port=%1
netstat -an | find ":%port% " >nul
if %errorlevel% equ 0 (
    echo Port %port% is already in use. Attempting to free it...
    for /f "tokens=5" %%a in ('netstat -ano ^| find ":%port% "') do (
        taskkill /PID %%a /F >nul 2>&1
    )
    timeout /t 2 >nul
)

:: Check and free ports 3000 and 3001
call :check_port 3000
call :check_port 3001

echo.
echo ========================================
echo Installing Dependencies
echo ========================================

:: Install backend dependencies
echo Installing backend dependencies...
cd /d "%BACKEND_DIR%"
if not exist "node_modules" (
    echo Installing backend packages...
    npm install
    if %errorlevel% neq 0 (
        echo ERROR: Failed to install backend dependencies
        pause
        exit /b 1
    )
) else (
    echo Backend dependencies already installed
)

:: Install frontend dependencies
echo Installing frontend dependencies...
cd /d "%FRONTEND_DIR%"
if not exist "node_modules" (
    echo Installing frontend packages...
    npm install
    if %errorlevel% neq 0 (
        echo ERROR: Failed to install frontend dependencies
        pause
        exit /b 1
    )
) else (
    echo Frontend dependencies already installed
)

echo.
echo ========================================
echo Seeding Database
echo ========================================

:: Seed the database
echo Seeding database with dummy accounts...
cd /d "%BACKEND_DIR%"
npm run seed:enhanced
if %errorlevel% neq 0 (
    echo WARNING: Database seeding failed, but continuing...
)

echo.
echo ========================================
echo Starting Servers
echo ========================================

:: Start backend server
echo Starting backend server on port 3001...
cd /d "%BACKEND_DIR%"
start "Backend Server" cmd /k "npm run dev"

:: Wait a moment for backend to start
timeout /t 3 >nul

:: Start frontend server
echo Starting frontend server on port 3000...
cd /d "%FRONTEND_DIR%"
start "Frontend Server" cmd /k "npm run dev"

:: Wait a moment for frontend to start
timeout /t 5 >nul

echo.
echo ========================================
echo Project Started Successfully!
echo ========================================
echo.
echo Backend Server:  http://localhost:3001
echo Frontend App:    http://localhost:3000
echo API Docs:        http://localhost:3001/api/docs
echo.
echo ========================================
echo Login Credentials
echo ========================================
echo.
echo ADMIN ACCOUNTS:
echo   admin@cognitiveschool.edu / admin123
echo   principal@cognitiveschool.edu / admin123
echo.
echo TEACHER ACCOUNTS:
echo   emily.rodriguez@cognitiveschool.edu / teacher123
echo   david.thompson@cognitiveschool.edu / teacher123
echo   lisa.wang@cognitiveschool.edu / teacher123
echo.
echo STUDENT ACCOUNTS:
echo   emma.davis@cognitiveschool.edu / student123
echo   alex.johnson@cognitiveschool.edu / student123
echo   sophia.martinez@cognitiveschool.edu / student123
echo.
echo ========================================
echo.
echo Opening browser...
start http://localhost:3000

echo.
echo Press any key to stop all servers and exit...
pause >nul

echo.
echo Stopping servers...
taskkill /F /IM node.exe >nul 2>&1
taskkill /F /IM cmd.exe /FI "WINDOWTITLE eq Backend Server*" >nul 2>&1
taskkill /F /IM cmd.exe /FI "WINDOWTITLE eq Frontend Server*" >nul 2>&1

echo.
echo Project stopped. Goodbye!
timeout /t 2 >nul

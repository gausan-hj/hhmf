@echo off
title YC LEE Architect - Setup
echo ============================================
echo   YC LEE Architect - One-time Setup
echo ============================================
echo.
echo [1/5] Installing dependencies...
call pnpm install
if errorlevel 1 (
  echo [ERROR] pnpm install failed. Run: npm install -g pnpm
  pause
  exit /b 1
)
echo [2/5] Starting database (Docker)...
call docker compose up -d
if errorlevel 1 (
  echo [ERROR] Docker failed. Open Docker Desktop and wait until it is green.
  pause
  exit /b 1
)
timeout /t 3 /nobreak >nul
echo [3/5] Setting up database...
if exist backup.sql (
  echo   Found backup.sql - restoring your data...
  type backup.sql | docker exec -i yclee-postgres psql -U postgres yclee
  if errorlevel 1 (
    echo   [WARN] Restore failed, will create fresh data instead.
    call pnpm db:migrate
    call pnpm db:seed
  )
) else (
  echo   No backup found - creating fresh data...
  call pnpm db:migrate
  call pnpm db:seed
)
echo [4/5] Generating database client...
call pnpm db:generate
echo [5/5] Building...
call pnpm --filter api build
call pnpm --filter web build
echo.
echo ============================================
echo   DONE! Now double-click the START script.
echo ============================================
pause

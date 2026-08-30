@echo off
title YC LEE Architect - Start
echo Starting database...
call docker compose up -d
timeout /t 3 /nobreak >nul

echo Starting API (backend) in a new window...
start "YCLEE-API" cmd /k "cd /d %~dp0apps\api && node dist\main.js"

echo Starting Web (frontend) in a new window...
start "YCLEE-WEB" cmd /k "cd /d %~dp0apps\web && call pnpm start"

echo.
echo ============================================
echo   Site: http://localhost:3002
echo   Login: admin@yclee.local / ChangeMe123!
echo ============================================
timeout /t 4 /nobreak >nul
start http://localhost:3002
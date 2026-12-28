@echo off
title Czedr - Authorize Cloud Agent on OneVPS
cd /d "%~dp0"
echo.
echo  This will add the current cloud agent SSH key to your OneVPS root authorized_keys.
echo  After this, the cloud agent can deploy to your existing server setup.
echo.
echo  Requirement: this PC already has working OneVPS key login.
echo  If not, run MAKE-VPS-WORK.cmd first.
echo.
pause
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\authorize-cloud-agent-onevps.ps1"
echo.
if errorlevel 1 (
  echo  Authorization failed.
  echo  Try CONNECT-TO-VPS.cmd, then run this again.
  echo  Help: docs\ONEVPS-SSH-LOGIN.md
)
pause

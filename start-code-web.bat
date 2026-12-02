@echo off
title VS Code Web Server (127.0.0.1:8000)
powershell -NoProfile -NoExit -ExecutionPolicy Bypass -File "%~dp0start-code-web.ps1" %*

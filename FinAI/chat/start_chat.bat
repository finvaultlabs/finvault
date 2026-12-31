@echo off
title FinAI chat
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0serve_chat.ps1"
pause

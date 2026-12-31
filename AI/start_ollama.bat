@echo off
setlocal
title Ollama server

if not exist "%~dp0ollama\ollama.exe" (
  echo ollama\ollama.exe was not found. Extract the Ollama ZIP into the "ollama" folder first.
  pause
  exit /b 1
)

rem A second server on 0.0.0.0 can start without a port error, so check the port first.
netstat -ano | findstr /r /c:":11434 .*:0 " >nul
if not errorlevel 1 (
  echo Port 11434 is already in use. Stop the other Ollama server first.
  pause
  exit /b 1
)

if not exist "%~dp0models" mkdir "%~dp0models"
if not exist "%~dp0home" mkdir "%~dp0home"

rem These variables apply to this window only.
set "OLLAMA_HOST=127.0.0.1:11434"
set "OLLAMA_MODELS=%~dp0models"
set "OLLAMA_NO_CLOUD=1"

rem Reduce the memory used by the context.
set "OLLAMA_FLASH_ATTENTION=1"
set "OLLAMA_KV_CACHE_TYPE=q8_0"

rem Ollama writes its key and settings under the user profile. Keep them in "home".
set "USERPROFILE=%~dp0home"
set "LOCALAPPDATA=%~dp0home"

"%~dp0ollama\ollama.exe" serve
pause

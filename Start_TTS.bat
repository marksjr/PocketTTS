@echo off
setlocal enabledelayedexpansion
title Kyutai Pocket TTS - Portable Launcher

:: Set colors (Green on Black)
color 0A

echo =======================================================
echo          Kyutai Pocket TTS - Portable Launcher
echo =======================================================
echo.
echo Checking system requirements...
echo.

:: Step 1: Internet Connection Check
echo [Step 1/4] Checking internet connection...
ping -n 1 8.8.8.8 >nul 2>&1
if !errorlevel! neq 0 (
    color 0C
    echo [ERROR] No internet connection detected.
    echo Please connect to the internet to download required components.
    pause
    exit /b
)
echo [OK] Internet connection detected.
echo.

:: Step 2: Portable Package Manager (uv)
echo [Step 2/4] Checking for portable engine (uv)...
if not exist "uv.exe" (
    echo [INFO] Portable engine not found. Downloading 'uv' ^(Python package manager^)...
    powershell -Command "Invoke-WebRequest -Uri 'https://github.com/astral-sh/uv/releases/latest/download/uv-x86_64-pc-windows-msvc.zip' -OutFile 'uv.zip'"
    if !errorlevel! neq 0 (
        color 0C
        echo [ERROR] Failed to download uv engine.
        pause
        exit /b
    )
    echo [INFO] Extracting engine...
    powershell -Command "Expand-Archive -Path 'uv.zip' -DestinationPath '.' -Force"
    move uv-x86_64-pc-windows-msvc\uv.exe . >nul
    rmdir /S /Q uv-x86_64-pc-windows-msvc
    del uv.zip
    echo [OK] Engine installed successfully.
) else (
    echo [OK] Portable engine is already present.
)
echo.

:: Step 3: Hardware Check (CUDA)
echo [Step 3/4] Scanning hardware for AI acceleration...
set HAS_NVIDIA=0
for /f "tokens=*" %%i in ('wmic path win32_VideoController get name ^| findstr /i "NVIDIA"') do (
    set HAS_NVIDIA=1
)

if "!HAS_NVIDIA!"=="1" (
    echo [OK] NVIDIA Graphics Card detected. Configuring PyTorch for CUDA ^(GPU^)...
    set TORCH_URL=--extra-index-url https://download.pytorch.org/whl/cu121
) else (
    echo [INFO] No NVIDIA GPU detected. Configuring PyTorch for CPU fallback...
    set TORCH_URL=--extra-index-url https://download.pytorch.org/whl/cpu
)
echo.

:: Step 4: Python Environment & Dependencies
echo [Step 4/4] Setting up portable Python environment...
if not exist ".venv" (
    echo [INFO] Creating isolated Python environment. The engine will download a portable Python version automatically...
    uv.exe venv >nul
    if !errorlevel! neq 0 (
        color 0C
        echo [ERROR] Failed to create virtual environment.
        pause
        exit /b
    )
) else (
    echo [OK] Virtual environment already exists.
)

echo [INFO] Verifying and installing dependencies. This may take a while on the first run...
uv.exe pip install -e . !TORCH_URL! torch torchvision torchaudio psutil
if !errorlevel! neq 0 (
    color 0C
    echo [ERROR] Failed to install dependencies. Please check your internet connection and try again.
    pause
    exit /b
)
echo [OK] Dependencies are fully installed!
echo.

:: Restore color to default terminal text
color 07

echo =======================================================
echo    Initialization Complete! Starting Local Server...
echo =======================================================
echo.
echo - A browser window will open automatically in a few seconds.
echo - Keep this black window open while you want to use the TTS.
echo - To stop the server, just close this window or press CTRL+C.
echo.

uv.exe run --no-sync pocket-tts serve --open-browser

pause

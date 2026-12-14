@echo off
setlocal

REM Default path to Kip Irvine's Irvine32 library (override via IRVINE_DIR env var)
if "%IRVINE_DIR%"=="" set "IRVINE_DIR=C:\Irvine"

where ml >nul 2>&1
if errorlevel 1 (
    echo [ERROR] MASM assembler ^(ml.exe^) was not found in PATH.
    echo Run this script from a "x86 Native Tools Command Prompt for VS" or Developer Command Prompt.
    exit /b 1
)

if not exist "%IRVINE_DIR%\Irvine32.inc" (
    echo [ERROR] Irvine32.inc not found in "%IRVINE_DIR%".
    echo Set IRVINE_DIR to your Irvine32 folder, e.g.: set IRVINE_DIR=C:\Irvine
    exit /b 1
)

if not exist build mkdir build

echo Assembling src\TicTacToe.asm...
ml /c /coff /Zi /I "%IRVINE_DIR%" /Fo build\TicTacToe.obj src\TicTacToe.asm
if errorlevel 1 exit /b 1

echo Linking build\TicTacToe.exe...
link /SUBSYSTEM:CONSOLE /DEBUG /LIBPATH:"%IRVINE_DIR%" /OUT:build\TicTacToe.exe build\TicTacToe.obj Irvine32.lib Kernel32.lib User32.lib
if errorlevel 1 exit /b 1

echo Build succeeded: build\TicTacToe.exe
endlocal

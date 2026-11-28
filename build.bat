@echo off
setlocal
echo ========================================================
echo           BIEN DICH GAME AURA BIRD (C++)
echo ========================================================
echo.

:: 1. Kiem tra neu cl.exe da co san trong PATH
where cl.exe >nul 2>&1
if %ERRORLEVEL% EQU 0 goto COMPILE_MSVC

:: 2. Tim kiem Visual Studio vcvars64.bat
set "VS_PATH=C:\Program Files\Microsoft Visual Studio\18\Community\VC\Auxiliary\Build\vcvars64.bat"
if exist "%VS_PATH%" (
    call "%VS_PATH%"
    goto COMPILE_MSVC
)

set "VS_PATH=C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars64.bat"
if exist "%VS_PATH%" (
    call "%VS_PATH%"
    goto COMPILE_MSVC
)

set "VS_PATH=C:\Program Files\Microsoft Visual Studio\2022\BuildTools\VC\Auxiliary\Build\vcvars64.bat"
if exist "%VS_PATH%" (
    call "%VS_PATH%"
    goto COMPILE_MSVC
)

:: 3. Kiem tra neu co g++ (MinGW)
where g++ >nul 2>&1
if %ERRORLEVEL% EQU 0 goto COMPILE_GCC

echo [!] Khong tim thay trinh bien dich MSVC hoac MinGW.
echo Vui long mo Developer Command Prompt roi chay lai script!
if "%1" neq "nopause" pause
exit /b 1

:COMPILE_MSVC
echo [*] Dang bien dich AuraBird.exe (Do hoa Windows Win32)...
cl /nologo /O2 /EHsc /std:c++20 /utf-8 /Fe:AuraBird.exe src\main.cpp user32.lib gdi32.lib winmm.lib msimg32.lib /link /SUBSYSTEM:WINDOWS
if %ERRORLEVEL% NEQ 0 (
    echo [!] Loi khi bien dich AuraBird.exe!
    if "%1" neq "nopause" pause
    exit /b %ERRORLEVEL%
)

echo [*] Dang bien dich AuraBird_Console.exe (Console terminal)...
cl /nologo /O2 /EHsc /std:c++20 /utf-8 /Fe:AuraBird_Console.exe src\console_bird.cpp user32.lib
if %ERRORLEVEL% NEQ 0 (
    echo [!] Loi khi bien dich AuraBird_Console.exe!
    if "%1" neq "nopause" pause
    exit /b %ERRORLEVEL%
)

del /q *.obj >nul 2>&1
echo.
echo [V] THANH CONG! Da tao xong AuraBird.exe va AuraBird_Console.exe
echo.
if "%1" neq "nopause" pause
exit /b 0

:COMPILE_GCC
echo [*] Dang bien dich voi g++ (MinGW)...
g++ -O2 -std=c++20 src/main.cpp -o AuraBird.exe -mwindows -luser32 -lgdi32 -lwinmm -lmsimg32
g++ -O2 -std=c++20 src/console_bird.cpp -o AuraBird_Console.exe
echo.
echo [V] THANH CONG! Da tao xong AuraBird.exe va AuraBird_Console.exe
echo.
if "%1" neq "nopause" pause
exit /b 0

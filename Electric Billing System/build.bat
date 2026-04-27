@echo off
REM ══════════════════════════════════════════════════════════════════════════════
REM Build Script - Electric Billing System
REM ══════════════════════════════════════════════════════════════════════════════

echo.
echo ══════════════════════════════════════════════════════════════════════════════
echo  Building Electric Billing System
echo ══════════════════════════════════════════════════════════════════════════════
echo.

REM Change to script directory
cd /d "%~dp0"

REM Clean old build
if exist out rmdir /s /q out
mkdir out

REM Build classpath with quotes
set "CP=lib\commons-collections4-4.4.jar;lib\commons-compress-1.24.0.jar;lib\commons-io-2.15.1.jar;lib\itextpdf-5.5.13.3.jar;lib\javax.mail-1.6.2.jar;lib\log4j-api-2.21.1.jar;lib\mysql-connector-j-9.6.0.jar;lib\poi-5.2.5.jar;lib\poi-ooxml-5.2.5.jar;lib\xmlbeans-5.1.1.jar"

echo [1/3] Compiling Java source files...

REM Compile all packages
javac -encoding UTF-8 -cp "%CP%" -d out src\main\java\Main.java src\main\java\db\*.java src\main\java\models\*.java src\main\java\utils\*.java src\main\java\ai\*.java src\main\java\gui\*.java 2>build_errors.txt

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo [ERROR] Compilation failed!
    type build_errors.txt
    echo.
    pause
    exit /b 1
)

del build_errors.txt 2>nul

echo    ✓ Compilation successful
echo.

echo [2/3] Copying resources...
if exist resources xcopy /E /I /Y resources out\resources >nul 2>&1
echo    ✓ Resources copied
echo.

echo [3/3] Build complete!
echo.
echo ══════════════════════════════════════════════════════════════════════════════
echo  ✓ Build Successful!
echo ══════════════════════════════════════════════════════════════════════════════
echo.
echo Output directory: out\
echo.
echo To run the application:
echo   run.bat
echo.
pause

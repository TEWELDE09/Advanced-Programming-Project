@echo off
REM ══════════════════════════════════════════════════════════════════════════════
REM Run Script - Electric Billing System
REM ══════════════════════════════════════════════════════════════════════════════

REM Change to script directory (important for finding config/db.properties)
cd /d "%~dp0"

REM Build classpath
set CP=out
set CP=%CP%;lib\commons-collections4-4.4.jar
set CP=%CP%;lib\commons-compress-1.24.0.jar
set CP=%CP%;lib\commons-io-2.15.1.jar
set CP=%CP%;lib\itextpdf-5.5.13.3.jar
set CP=%CP%;lib\javax.mail-1.6.2.jar
set CP=%CP%;lib\log4j-api-2.21.1.jar
set CP=%CP%;lib\mysql-connector-j-9.6.0.jar
set CP=%CP%;lib\poi-5.2.5.jar
set CP=%CP%;lib\poi-ooxml-5.2.5.jar
set CP=%CP%;lib\xmlbeans-5.1.1.jar

echo.
echo ══════════════════════════════════════════════════════════════════════════════
echo  Starting Electric Billing System
echo ══════════════════════════════════════════════════════════════════════════════
echo.
echo Working Directory: %CD%
echo.

REM Run the application
java -cp "%CP%" Main

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo [ERROR] Application failed to start!
    echo.
    pause
)

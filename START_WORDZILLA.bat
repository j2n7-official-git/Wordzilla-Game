@echo off
chcp 65001 >nul
title WORDZILLA LAUNCHER - CHON CHE DO CHAY (LARAGON / DOCKER)
color 0B

:: ============================================================================
:: @file        START_WORDZILLA.bat
:: @project     WORDZILLA (Web Component - Do An Co So)
:: @doclogger   - Muc dich: Menu chon 1 trong 2 moi truong (Laragon hoac Docker),
::                tu dong tat moi truong con lai de triet tieu xung dot cong.
:: ============================================================================

:MENU
cls
echo ============================================================================
echo               WORDZILLA - TRINH KHOI DONG HE THONG (RTM)
echo ============================================================================
echo   [1] Chay ban LOCAL (Laragon: Apache + MySQL 8.4.3) -> Port 80
echo   [2] Chay ban DONG GOI (Docker: PHP 8.3 + MySQL 8.0) -> Port 8080
echo   [0] Tat ca hai ^& Thoat
echo ============================================================================
set /p CHOICE="Nhap lua chon cua ban (1, 2 hoac 0): "

if "%CHOICE%"=="1" goto :MODE_LARAGON
if "%CHOICE%"=="2" goto :MODE_DOCKER
if "%CHOICE%"=="0" goto :STOP_ALL
goto :MENU

:: ============================================================================
:: [CHE DO 1 - LARAGON (APACHE + MYSQL 8.4.3)]
:: @doclogger - Ha Docker truoc -> diet tien trinh treo -> bat Laragon -> mo web.
:: ============================================================================
:MODE_LARAGON
color 0A
echo.
echo [1/4] Dang tat Docker (neu co) ^& don dep cong 80 / 3306...
where docker >nul 2>&1
if %errorlevel%==0 docker compose -f "%~dp0docker-compose.yml" down >nul 2>&1
taskkill /F /IM httpd.exe >nul 2>&1
taskkill /F /IM mysqld.exe >nul 2>&1
timeout /t 1 /nobreak >nul

set "LARAGON_DIR="
if exist "F:\john-j2n7-storre\Software_2\laragon\laragon\laragon.exe" (
    set "LARAGON_DIR=F:\john-j2n7-storre\Software_2\laragon\laragon"
    goto :FOUND_LARAGON
)
for %%D in (C D E F) do (
    if exist "%%D:\laragon\laragon.exe" (
        set "LARAGON_DIR=%%D:\laragon"
        goto :FOUND_LARAGON
    )
)
echo [LOI] Khong tim thay laragon.exe tren may!
pause
exit /b

:FOUND_LARAGON
echo [2/4] Dang khoi dong Laragon tai: %LARAGON_DIR%
start "" "%LARAGON_DIR%\laragon.exe"

set /a RETRY=0
:WAIT_MYSQL
netstat -ano | findstr ":3306 " | findstr "LISTENING" >nul
if %errorlevel%==0 goto :MYSQL_READY
set /a RETRY+=1
if %RETRY% GEQ 20 (
    echo [CANH BAO] Hay bam nut "Start All" tren cua so Laragon roi nhan Enter...
    pause >nul
    goto :MYSQL_READY
)
timeout /t 1 /nobreak >nul
goto :WAIT_MYSQL

:MYSQL_READY
echo [3/4] Dang dong bo CSDL sql\wz_sql_TableInitiation.sql...
set "MYSQL_EXE="
for /f "delims=" %%F in ('dir /b /s "%LARAGON_DIR%\bin\mysql\mysql.exe" 2^>nul') do set "MYSQL_EXE=%%F"
set "SQL_FILE=%~dp0sql\wz_sql_TableInitiation.sql"
if defined MYSQL_EXE if exist "%SQL_FILE%" "%MYSQL_EXE%" -u root < "%SQL_FILE%" >nul 2>&1

echo [4/4] Mo trinh duyet: http://localhost/wordzilla_main.html
start "" "http://localhost/wordzilla_main.html"
timeout /t 2 /nobreak >nul
exit

:: ============================================================================
:: [CHE DO 2 - DOCKER COMPOSE (PHP 8.3-APACHE + MYSQL 8.0)]
:: @doclogger - Tat Laragon truoc -> kiem tra Docker Engine -> up container -> mo web.
:: ============================================================================
:MODE_DOCKER
color 0E
echo.
echo [1/3] Dang tat Laragon (neu dang chay) de tranh xung dot tai nguyen...
taskkill /F /IM laragon.exe >nul 2>&1
taskkill /F /IM httpd.exe >nul 2>&1
taskkill /F /IM mysqld.exe >nul 2>&1

echo [2/3] Dang khoi dong container Docker (wordzilla_db + wordzilla_web)...
docker info >nul 2>&1
if not %errorlevel%==0 (
    echo [LOI] Docker Desktop chua bat! Hay mo Docker Desktop cho xanh "Engine running" roi thu lai.
    pause
    goto :MENU
)
docker compose -f "%~dp0docker-compose.yml" up -d
if not %errorlevel%==0 (
    echo [LOI] Khoi dong Docker that bai! Kiem tra lai Docker Desktop.
    pause
    exit /b
)

echo [3/3] Mo trinh duyet: http://localhost:8080/wordzilla_main.html
timeout /t 2 /nobreak >nul
start "" "http://localhost:8080/wordzilla_main.html"
timeout /t 2 /nobreak >nul
exit

:: ============================================================================
:: [CHE DO 0 - TAT TAT CA DICH VU DE GIAI PHONG RAM]
:: ============================================================================
:STOP_ALL
echo.
echo Dang tat ca Docker va Laragon...
where docker >nul 2>&1
if %errorlevel%==0 docker compose -f "%~dp0docker-compose.yml" down >nul 2>&1
taskkill /F /IM laragon.exe >nul 2>&1
taskkill /F /IM httpd.exe >nul 2>&1
taskkill /F /IM mysqld.exe >nul 2>&1
echo Da tat sach se!
timeout /t 2 /nobreak >nul
exit
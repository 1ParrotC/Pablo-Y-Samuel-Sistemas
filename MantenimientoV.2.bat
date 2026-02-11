@echo off
:: MantenimientoV.2.bat - Suite Profesional Standalone
:: Autor: Pablo & Samuel
setlocal enabledelayedexpansion

:admin_check
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo ======================================================
    echo           ERROR: PRIVILEGIOS REQUERIDOS
    echo ======================================================
    echo Este script debe ejecutarse como ADMINISTRADOR.
    echo Por favor, haga click derecho y seleccione 
    echo 'Ejecutar como administrador'.
    echo.
    pause
    exit /b
)

:menu
cls
color 0b
echo ======================================================
echo           SUITE DE MANTENIMIENTO: PABLO Y SAMUEL
echo ======================================================
echo.
echo 1. Scanner de Archivos (SFC)
echo 2. Reparacion de Imagen (DISM)
echo 3. Inspeccion de Red (Netstat)
echo 4. Guardar Log de Sistema
echo 5. Juego Matematico (Extra)
echo 6. Salir
echo.
echo ======================================================
set /p opt="Seleccione una opcion [1-6]: "

if "%opt%"=="1" goto run_scanner
if "%opt%"=="2" goto run_dism
if "%opt%"=="3" goto run_netstat
if "%opt%"=="4" goto run_log
if "%opt%"=="5" goto run_juego
if "%opt%"=="6" goto salir

echo.
echo [OPCION NO VALIDA] Por favor, intente de nuevo.
timeout /t 2 > nul
goto menu

:run_scanner
cls
echo [%date% %time%] Iniciando SFC >> maintenance_log.txt
echo ======================================================
echo           SCANNER DE ARCHIVOS DE SISTEMA
echo ======================================================
echo.
echo Ejecutando sfc /scannow... por favor espere.
sfc /scannow
echo.
echo Operacion finalizada.
pause
goto menu

:run_dism
cls
echo [%date% %time%] Iniciando DISM >> maintenance_log.txt
echo ======================================================
echo           MODULO DISM (Reparacion de Imagen)
echo ======================================================
echo.
echo DISM repara la salud de la imagen de Windows.
echo Ejecutando RestoreHealth... (Esto puede tardar)
dism /online /cleanup-image /restorehealth
echo.
echo Operacion finalizada.
pause
goto menu

:run_netstat
cls
echo [%date% %time%] Iniciando Netstat >> maintenance_log.txt
echo ======================================================
echo           MODULO DE INSPECCION DE RED
echo ======================================================
echo.
netstat -ano
echo.
echo Analisis de red finalizado.
pause
goto menu

:run_log
cls
echo Generando log detallado...
echo =============================== > system_info.txt
echo INFORMACION DEL SISTEMA >> system_info.txt
echo =============================== >> system_info.txt
systeminfo | findstr /B /C:"OS Name" /C:"OS Version" >> system_info.txt
echo. >> system_info.txt
tasklist >> system_info.txt
echo.
echo [OK] Log guardado en system_info.txt
pause
goto menu

:run_juego
cls
echo ======================================================
echo           EL DESAFIO MATEMATICO (EXTRA)
echo ======================================================
set /a score=0
set /a num1=%random% %% 10 + 1
set /a num2=%random% %% 10 + 1
set /a res=%num1% + %num2%
echo Cuanto es %num1% + %num2%?
set /p ans="Respuesta: "
if "%ans%"=="%res%" (echo [CORRECTO!] & set /a score+=1) else (echo [ERROR])

set /a num1=%random% %% 20 + 1
set /a res=%num1% - 5
echo Cuanto es %num1% - 5?
set /p ans="Respuesta: "
if "%ans%"=="%res%" (echo [CORRECTO!] & set /a score+=1) else (echo [ERROR])

echo.
echo Puntuacion final: %score% / 2
pause
goto menu

:salir
cls
echo Gracias por usar la Suite de Pablo y Samuel.
timeout /t 2 > nul
exit /b

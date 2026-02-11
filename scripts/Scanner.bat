@echo off
title Scanner de Sistema - Mantenimiento Pro
echo ======================================================
echo           SCANNER DE ARCHIVOS DE SISTEMA
echo ======================================================
echo.
echo Este modulo ejecutara SFC /SCANNOW para verificar la 
echo integridad de los archivos protegidos del sistema.
echo.
echo Ejecutando... por favor espere.
echo.

sfc /scannow

if %errorlevel% neq 0 (
    echo.
    echo [ERROR] Se han encontrado problemas o el comando no pudo completarse.
    echo Revise los logs en C:\Windows\Logs\CBS\CBS.log
) else (
    echo.
    echo [OK] Operacion completada exitosamente.
)

echo.
echo Presione cualquier tecla para volver al menu principal...
pause > nul
exit

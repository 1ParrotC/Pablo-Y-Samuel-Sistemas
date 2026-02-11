@echo off
title Reparacion DISM - Mantenimiento Pro
echo ======================================================
echo           MODULO DISM (Deployment Image Servicing)
echo ======================================================
echo.
echo Definicion: DISM es una herramienta de linea de comandos
echo que se usa para preparar, modificar y reparar imagenes
echo de Windows (WIM), incluyendo la imagen de recuperacion.
echo.
echo Ejecutando RestoreHealth... (Esto puede tardar unos minutos)
echo.

dism /online /cleanup-image /restorehealth

if %errorlevel% neq 0 (
    echo.
    echo [ERROR] No se pudo completar la reparacion DISM.
) else (
    echo.
    echo [OK] Imagen de sistema reparada correctamente.
)

echo.
echo Presione cualquier tecla para volver al menu principal...
pause > nul
exit

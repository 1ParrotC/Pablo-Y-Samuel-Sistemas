@echo off
title Inspeccion de Red - Netstat
echo ======================================================
echo           MODULO DE INSPECCION DE RED (Netstat)
echo ======================================================
echo.
echo Mostrando conexiones activas y procesos asociados...
echo.

netstat -ano

echo.
echo ======================================================
echo Analisis de red finalizado.
echo ======================================================
echo.
echo Presione cualquier tecla para volver al menu principal...
pause > nul
exit

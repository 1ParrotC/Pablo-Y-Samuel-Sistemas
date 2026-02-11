@echo off
title El Desafio Matematico - Juego BAT
setlocal enabledelayedexpansion

:inicio
cls
color 0a
echo ======================================================
echo           EL DESAFIO MATEMATICO (JUEGO BAT)
echo ======================================================
echo.
echo Bienvenido. Tienes que adivinar el resultado de 
echo 3 operaciones para ganar el "Diploma Digital".
echo.
set /a score=0

:pregunta1
set /a num1=%random% %% 10 + 1
set /a num2=%random% %% 10 + 1
set /a res=%num1% + %num2%
echo Pregunta 1: Cuanto es %num1% + %num2%?
set /p ans="Respuesta: "
if "%ans%"=="%res%" (
    echo [CORRECTO!]
    set /a score+=1
) else (
    echo [INCORRECTO] Era %res%
)
echo.

:pregunta2
set /a num1=%random% %% 20 + 1
set /a num2=%random% %% 10 + 1
set /a res=%num1% - %num2%
echo Pregunta 2: Cuanto es %num1% - %num2%?
set /p ans="Respuesta: "
if "%ans%"=="%res%" (
    echo [CORRECTO!]
    set /a score+=1
) else (
    echo [INCORRECTO] Era %res%
)
echo.

:pregunta3
set /a num1=%random% %% 10 + 1
set /a num2=%random% %% 5 + 1
set /a res=%num1% * %num2%
echo Pregunta 3: Cuanto es %num1% * %num2%?
set /p ans="Respuesta: "
if "%ans%"=="%res%" (
    echo [CORRECTO!]
    set /a score+=1
) else (
    echo [INCORRECTO] Era %res%
)
echo.

:fin
cls
echo ======================================================
echo           RESULTADOS DEL JUEGO
echo ======================================================
echo.
echo Tu puntuacion final es: %score% / 3
echo.
if %score%==3 (
    echo EXCELENTE! Has demostrado gran habilidad.
) else if %score% geq 1 (
    echo No esta mal, pero puedes mejorar.
) else (
    echo Necesitas practicar mas!
)
echo.
echo Presione cualquier tecla para volver al menu principal...
pause > nul
exit

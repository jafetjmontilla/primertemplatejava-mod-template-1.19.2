@echo off
echo ========================================
echo    Monitor de Logs Avanzado
echo ========================================

:menu
echo.
echo Selecciona una opcion:
echo 1. Ver todos los logs
echo 2. Ver solo errores
echo 3. Ver solo warnings
echo 4. Ver solo logs de tu mod
echo 5. Ver logs con colores
echo 6. Filtrar por texto especifico
echo 7. Salir
echo.

set /p choice="Ingresa tu opcion (1-7): "

if "%choice%"=="1" goto all
if "%choice%"=="2" goto errors
if "%choice%"=="3" goto warnings
if "%choice%"=="4" goto mod
if "%choice%"=="5" goto colors
if "%choice%"=="6" goto filter
if "%choice%"=="7" goto exit
goto menu

:all
echo.
echo Monitoreando todos los logs...
echo Presiona Ctrl+C para salir
echo.
powershell -Command "Get-Content 'run\logs\latest.log' -Wait -Tail 50"
goto menu

:errors
echo.
echo Monitoreando solo errores...
echo Presiona Ctrl+C para salir
echo.
powershell -Command "Get-Content 'run\logs\latest.log' -Wait -Tail 50 | Select-String 'ERROR'"
goto menu

:warnings
echo.
echo Monitoreando solo warnings...
echo Presiona Ctrl+C para salir
echo.
powershell -Command "Get-Content 'run\logs\latest.log' -Wait -Tail 50 | Select-String 'WARN'"
goto menu

:mod
echo.
echo Monitoreando logs de tu mod...
echo Presiona Ctrl+C para salir
echo.
powershell -Command "Get-Content 'run\logs\latest.log' -Wait -Tail 50 | Select-String 'primertemplatejava-mod'"
goto menu

:colors
echo.
echo Monitoreando logs con colores...
echo Presiona Ctrl+C para salir
echo.
powershell -Command "Get-Content 'run\logs\latest.log' -Wait -Tail 50 | ForEach-Object { if ($_ -match 'ERROR') { Write-Host $_ -ForegroundColor Red } elseif ($_ -match 'WARN') { Write-Host $_ -ForegroundColor Yellow } elseif ($_ -match 'INFO') { Write-Host $_ -ForegroundColor Green } else { Write-Host $_ } }"
goto menu

:filter
echo.
set /p filter_text="Ingresa el texto a filtrar: "
echo.
echo Monitoreando logs que contengan: %filter_text%
echo Presiona Ctrl+C para salir
echo.
powershell -Command "Get-Content 'run\logs\latest.log' -Wait -Tail 50 | Select-String '%filter_text%'"
goto menu

:exit
echo.
echo Saliendo...
exit

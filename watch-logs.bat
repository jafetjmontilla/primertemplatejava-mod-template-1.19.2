@echo off
echo ========================================
echo    Visualizador de Logs en Tiempo Real
echo ========================================

echo.
echo Selecciona una opcion:
echo 1. Ver logs del cliente (Minecraft)
echo 2. Ver logs del servidor
echo 3. Ver logs generales
echo 4. Monitorear todos los logs
echo.

set /p choice="Ingresa tu opcion (1-4): "

if "%choice%"=="1" goto client
if "%choice%"=="2" goto server
if "%choice%"=="3" goto general
if "%choice%"=="4" goto all
goto menu

:client
echo.
echo Monitoreando logs del cliente...
echo Presiona Ctrl+C para salir
echo.
if exist "run\logs\latest.log" (
    powershell -Command "Get-Content 'run\logs\latest.log' -Wait -Tail 50"
) else (
    echo No se encontraron logs del cliente.
)
pause
goto menu

:server
echo.
echo Monitoreando logs del servidor...
echo Presiona Ctrl+C para salir
echo.
if exist "run\logs\latest.log" (
    powershell -Command "Get-Content 'run\logs\latest.log' -Wait -Tail 50 | Select-String 'server'"
) else (
    echo No se encontraron logs del servidor.
)
pause
goto menu

:general
echo.
echo Monitoreando logs generales...
echo Presiona Ctrl+C para salir
echo.
if exist "run\logs\latest.log" (
    powershell -Command "Get-Content 'run\logs\latest.log' -Wait -Tail 30"
) else (
    echo No se encontraron logs.
)
pause
goto menu

:all
echo.
echo Monitoreando todos los logs...
echo Presiona Ctrl+C para salir
echo.
if exist "run\logs\" (
    powershell -Command "Get-ChildItem 'run\logs\*.log' | Sort-Object LastWriteTime -Descending | Select-Object -First 1 | ForEach-Object { Get-Content $_.FullName -Wait -Tail 50 }"
) else (
    echo No se encontraron logs.
)
pause
goto menu

:menu
echo.
echo Selecciona una opcion:
echo 1. Ver logs del cliente (Minecraft)
echo 2. Ver logs del servidor
echo 3. Ver logs generales
echo 4. Monitorear todos los logs
echo.

set /p choice="Ingresa tu opcion (1-4): "

if "%choice%"=="1" goto client
if "%choice%"=="2" goto server
if "%choice%"=="3" goto general
if "%choice%"=="4" goto all
goto menu

@echo off
echo ========================================
echo    Herramientas de Desarrollo del Mod
echo ========================================

:menu
echo.
echo Selecciona una opcion:
echo 1. Compilar el mod
echo 2. Ejecutar cliente (Minecraft)
echo 3. Ejecutar servidor de prueba
echo 4. Limpiar compilaciones
echo 5. Generar JAR del mod
echo 6. Ver logs
echo 7. Monitorear logs en tiempo real
echo 8. Salir
echo.

set /p choice="Ingresa tu opcion (1-8): "

if "%choice%"=="1" goto compile
if "%choice%"=="2" goto runclient
if "%choice%"=="3" goto runserver
if "%choice%"=="4" goto clean
if "%choice%"=="5" goto jar
if "%choice%"=="6" goto logs
if "%choice%"=="7" goto logmonitor
if "%choice%"=="8" goto exit
goto menu

:compile
echo.
echo Compilando el mod...
call .\gradlew build
if %errorlevel% equ 0 (
    echo Compilacion exitosa!
) else (
    echo Error en la compilacion!
)
pause
goto menu

:runclient
echo.
echo Ejecutando Minecraft con el mod...
call .\gradlew runClient
goto menu

:runserver
echo.
echo Ejecutando servidor de prueba...
call .\gradlew runServer
goto menu

:clean
echo.
echo Limpiando compilaciones anteriores...
call .\gradlew clean
echo Limpieza completada!
pause
goto menu

:jar
echo.
echo Generando JAR del mod...
call .\gradlew remapJar
if %errorlevel% equ 0 (
    echo JAR generado exitosamente en build/libs/
) else (
    echo Error al generar JAR!
)
pause
goto menu

:logs
echo.
echo Mostrando logs recientes...
if exist "run\logs\latest.log" (
    type "run\logs\latest.log" | more
) else (
    echo No se encontraron logs.
)
pause
goto menu

:logmonitor
echo.
echo Monitoreando logs en tiempo real...
echo Presiona Ctrl+C para salir
echo.
if exist "run\logs\latest.log" (
    powershell -Command "Get-Content 'run\logs\latest.log' -Wait -Tail 50 | ForEach-Object { if ($_ -match 'ERROR') { Write-Host $_ -ForegroundColor Red } elseif ($_ -match 'WARN') { Write-Host $_ -ForegroundColor Yellow } elseif ($_ -match 'INFO') { Write-Host $_ -ForegroundColor Green } else { Write-Host $_ } }"
) else (
    echo No se encontraron logs.
)
pause
goto menu

:exit
echo.
echo Saliendo...
exit

@echo off
echo ========================================
echo    Configurando entorno de desarrollo
echo ========================================

echo.
echo Verificando Java...
java -version

echo.
echo Limpiando compilaciones anteriores...
call .\gradlew clean

echo.
echo Compilando el mod...
call .\gradlew build

echo.
echo Ejecutando Minecraft con el mod...
call .\gradlew runClient

pause

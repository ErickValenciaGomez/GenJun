@echo off
:: Cambiar la codificación de la consola a UTF-8
chcp 65001

@echo off
rem Ejecutar todos los SCRIPTS SQL en orden para la base de datos Test
rem Ajuste SERVER si tu instancia no es (local)
set local
set "SERVER=."
set "AUTH=-E"
set "SQLCMD=sqlcmd"
set "SCRIPT_DIR=%~dp0"

echo.
echo Ejecutando script 1: Crear base de datos...
%SQLCMD% -S "%SERVER%" %AUTH% -d master -f 65001 -i "%SCRIPT_DIR%P20R01_1_CreateDatabase.sql" -b
if errorlevel 1 goto error

set "DB=Test"
echo Ejecutando script 2: Crear tablas...
%SQLCMD% -S "%SERVER%" %AUTH% -d "%DB%" -f 65001 -i "%SCRIPT_DIR%P20R01_2_CreateTables.sql" -b
if errorlevel 1 goto error

echo Ejecutando script 3: Carga inicial de datos...
%SQLCMD% -S "%SERVER%" %AUTH% -d "%DB%" -f 65001 -i "%SCRIPT_DIR%P20R01_3_InitialCharge.sql" -b
if errorlevel 1 goto error

echo.
echo Todos los scripts se ejecutaron correctamente.
echo Presiona Enter para cerrar.
pause > nul
goto end

:error
    echo.
    echo ERROR: Fallo en la ejecución de los scripts.
    echo Revisa el mensaje anterior para obtener detalles.
    echo Presion Enter para cerrar.
    pause > nul
:end

endlocal
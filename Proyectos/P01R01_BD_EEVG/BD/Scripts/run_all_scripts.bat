@echo off
rem Ejecutar todos los SCRIPTS SQL en orden para la base de datos GenJun
rem Ajuste SERVER si tu instancia no es (local)
set local
set "SERVER=DESKTOP-44GFDV4"
set "AUTH=-E"
set "SQLCMD=sqlcmd"
set "SCRIPT_DIR=%~dp0"

echo.
echo Ejecutando script 1: Crear base de datos...
%SQLCMD% -S "%SERVER%" %AUTH% -d master -i "%SCRIPT_DIR%P01R01_1_BD_CreateDatabase.sql" -b
if errorlevel 1 goto error

set "DB=GenJun"
echo Ejecutando script 2: Crear tablas...
%SQLCMD% -S "%SERVER%" %AUTH% -d "%DB%" -i "%SCRIPT_DIR%P01R01_2_BD_CreateTables.sql" -b
if errorlevel 1 goto error

echo Ejecutando script 3: Carga inicial de datos...
%SQLCMD% -S "%SERVER%" %AUTH% -d "%DB%" -i "%SCRIPT_DIR%P01R01_3_BD_InitialCharge.sql" -b
if errorlevel 1 goto error

echo Ejecutando script 4: Crear procedimientos almacenados...
%SQLCMD% -S "%SERVER%" %AUTH% -d "%DB%" -i "%SCRIPT_DIR%P01R01_4_BD_StoreProcedures.sql" -b
if errorlevel 1 goto error

echo Ejecutando script 5: Crear triggers...
%SQLCMD% -S "%SERVER%" %AUTH% -d "%DB%" -i "%SCRIPT_DIR%P01R01_5_BD_Triggers.sql" -b
if errorlevel 1 goto error

echo Ejecutando script 6: Crear vistas...
%SQLCMD% -S "%SERVER%" %AUTH% -d "%DB%" -i "%SCRIPT_DIR%P01R01_6_BD_Views.sql" -b
if errorlevel 1 goto error

echo Ejecutando script 7: Crear pruebas unitarias...
%SQLCMD% -S "%SERVER%" %AUTH% -d "%DB%" -i "%SCRIPT_DIR%P01R01_7_BD_PU.sql" -b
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
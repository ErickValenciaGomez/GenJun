@echo off
rem Ejecutar todos los SCRIPTS SQL en orden para la base de datos GenJun
rem Ajuste SERVER si tu instancia no es (local)
set local
set "SERVER=DESKTOP-44GFDV4"
set "AUTH=-E"
set "SQLCMD=sqlcmd"
set "SCRIPT_DIR=%~dp0"

echo.
echo Ejecutando script A: Eliminar vistas...
%SQLCMD% -S "%SERVER%" %AUTH% -d master -i "%SCRIPT_DIR%P01R01_BD_A_DropView.sql" -b
if errorlevel 1 goto error

set "DB=GenJun"
echo Ejecutando script B: Eliminar triggers...
%SQLCMD% -S "%SERVER%" %AUTH% -d "%DB%" -i "%SCRIPT_DIR%P01R01_BD_B_DropTrigger.sql" -b
if errorlevel 1 goto error

echo Ejecutando script C: Eliminar procedimientos almacenados...
%SQLCMD% -S "%SERVER%" %AUTH% -d "%DB%" -i "%SCRIPT_DIR%P01R01_BD_C_DropStoreProcedure.sql" -b
if errorlevel 1 goto error

echo Ejecutando script D: Truncar tablas...
%SQLCMD% -S "%SERVER%" %AUTH% -d "%DB%" -i "%SCRIPT_DIR%P01R01_BD_D_TruncateTable.sql" -b
if errorlevel 1 goto error

echo Ejecutando script E: Eliminar tablas...
%SQLCMD% -S "%SERVER%" %AUTH% -d "%DB%" -i "%SCRIPT_DIR%P01R01_BD_E_DropTable.sql" -b
if errorlevel 1 goto error

echo Ejecutando script F: Eliminar base de datos...
%SQLCMD% -S "%SERVER%" %AUTH% -d "%DB%" -i "%SCRIPT_DIR%P01R01_BD_F_DropDatabase.sql" -b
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
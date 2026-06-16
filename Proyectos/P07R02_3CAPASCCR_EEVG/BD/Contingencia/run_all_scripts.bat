@echo off
rem Ejecutar todos los SCRIPTS SQL en orden para la base de datos GenJun
rem Ajuste SERVER si tu instancia no es (local)
set local
set "SERVER=."
set "AUTH=-E"
set "SQLCMD=sqlcmd"
set "SCRIPT_DIR=%~dp0"


set "DB=GenJunCCR"

echo.
echo Ejecutando script A: Eliminar vistas...
%SQLCMD% -S "%SERVER%" %AUTH% -d master -i "%SCRIPT_DIR%P07R02_BD_A_DropView.sql" -b
if errorlevel 1 goto error

echo Ejecutando script C: Eliminar procedimientos almacenados...
%SQLCMD% -S "%SERVER%" %AUTH% -d "%DB%" -i "%SCRIPT_DIR%P07R02_BD_B_DropStoreProcedure.sql" -b
if errorlevel 1 goto error

echo Ejecutando script D: Truncar tablas...
%SQLCMD% -S "%SERVER%" %AUTH% -d "%DB%" -i "%SCRIPT_DIR%P07R02_BD_C_TruncateTable.sql" -b
if errorlevel 1 goto error

echo Ejecutando script E: Eliminar tablas...
%SQLCMD% -S "%SERVER%" %AUTH% -d "%DB%" -i "%SCRIPT_DIR%P07R02_BD_D_DropTable.sql" -b
if errorlevel 1 goto error

echo Ejecutando script F: Eliminar base de datos...
%SQLCMD% -S "%SERVER%" %AUTH% -d "%DB%" -i "%SCRIPT_DIR%P07R02_BD_E_DropDatabase.sql" -b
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
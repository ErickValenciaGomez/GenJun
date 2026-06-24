@echo off
rem Ejecutar todos los SCRIPTS SQL en orden para la base de datos GenJun
rem Ajuste SERVER si tu instancia no es (local)
set local
set "SERVER=."
set "AUTH=-E"
set "SQLCMD=sqlcmd"
set "SCRIPT_DIR=%~dp0"

set "DB=Test"

echo.
echo Ejecutando script A: Truncar tablas...
%SQLCMD% -S "%SERVER%" %AUTH% -d "%DB%" -i "%SCRIPT_DIR%P20R01_A_TruncateTable.sql" -b
if errorlevel 1 goto error

echo Ejecutando script B: Eliminar tablas...
%SQLCMD% -S "%SERVER%" %AUTH% -d "%DB%" -i "%SCRIPT_DIR%P20R01_B_DropTable.sql" -b
if errorlevel 1 goto error

echo Ejecutando script C: Eliminar base de datos...
%SQLCMD% -S "%SERVER%" %AUTH% -d "%DB%" -i "%SCRIPT_DIR%P20R01_C_DropDatabase.sql" -b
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
USE master
GO

-- ===============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Creación: 20260623
-- Descripción: Drop Database - Contingencia
-- P20R01_BD_EEVG: Contingencia C
-- ==============================================

-- SIN BEGIN TRANSACTION: ALTER DATABASE Y DROP DATABASE
-- No se permiten transacciones explicitas en SQL Server
-- No se usa BEGIN TRAN aquí para evitar bloquear las tablas del sistema de la BD master.

BEGIN TRY
	--VALIDACIONES
	IF EXISTS(SELECT 1 FROM sys.databases WHERE name = 'Test')
		BEGIN
			USE master -- Asegurarse de no estar dentro de la BD a eliminar

			-- EXPULSAR USUARIOS: Cambiar a modo usuario único y cerrar conexiones existentes inmediatamente.
			ALTER DATABASE Test SET SINGLE_USER WITH ROLLBACK IMMEDIATE
			DROP DATABASE Test

			PRINT 'Base de datos Test eliminada correctamente'
		END
	ELSE
		BEGIN
			PRINT 'La base de datos Test no existe'
		END
END TRY
BEGIN CATCH
	-- Intentar restaurar acceso multi-usuario si algo falló
	IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'Test')
		ALTER DATABASE Test SET MULTI_USER ;
	THROW;
END CATCH
GO
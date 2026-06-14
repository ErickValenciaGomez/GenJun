USE GenJunCCRCCR
GO

-- ===============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Creación: 20260603
-- Descripcioon: Drop Database - Contingencia
-- P01R01_BD_EEVG: F Contingencia
-- ==============================================

-- SIN BEGIN TRANSACTION: ALTER DATABASE Y DROP DATABASE
-- No se permiten transacciones explicitas en SQL Server
-- No se usa BEGIN TRAN aquí para evitar bloquear las tablas del sistema de la BD master.

BEGIN TRY
	--VALIDACIONES
	IF EXISTS(SELECT 1 FROM sys.databases WHERE name = 'GenJun')
		BEGIN
			USE master -- Asegurarse de no estar dentro de la BD a eliminar

			-- EXPULSAR USUARIOS: Cambiar a modo usuario único y cerrar conexiones existentes inmediatamente.
			ALTER DATABASE GenJun SET SINGLE_USER WITH ROLLBACK IMMEDIATE
			DROP DATABASE GenJun

			PRINT 'Base de datos GenJun eliminada correctamente'
		END
	ELSE
		BEGIN
			PRINT 'La base de datos GenJun no existe'
		END
END TRY
BEGIN CATCH
	-- Intentar restaurar acceso multi-usuario si algo falló
	IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'GenJun')
		ALTER DATABASE GenJun SET MULTI_USER ;
	THROW;
END CATCH
GO
USE GenJunCCR
GO

-- ===============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Modificación: 20260615
-- Descripción: Drop Database - Contingencia
-- P07R02_BD_EEVG: E Contingencia
-- ==============================================

-- SIN BEGIN TRANSACTION: ALTER DATABASE Y DROP DATABASE
-- No se permiten transacciones explicitas en SQL Server
-- No se usa BEGIN TRAN aquí para evitar bloquear las tablas del sistema de la BD master.

BEGIN TRY
	--VALIDACIONES
	IF EXISTS(SELECT 1 FROM sys.databases WHERE name = 'GenJunCCR')
		BEGIN
			USE master -- Asegurarse de no estar dentro de la BD a eliminar

			-- EXPULSAR USUARIOS: Cambiar a modo usuario único y cerrar conexiones existentes inmediatamente.
			ALTER DATABASE GenJunCCR SET SINGLE_USER WITH ROLLBACK IMMEDIATE
			DROP DATABASE GenJunCCR

			PRINT 'Base de datos GenJunCCR eliminada correctamente'
		END
	ELSE
		BEGIN
			PRINT 'La base de datos GenJunCCR no existe'
		END
END TRY
BEGIN CATCH
	-- Intentar restaurar acceso multi-usuario si algo falló
	IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'GenJunCCR')
		ALTER DATABASE GenJunCCR SET MULTI_USER ;
	THROW;
END CATCH
GO
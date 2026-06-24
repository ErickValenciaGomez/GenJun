USE Papeleria
GO

-- ===============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Creación: 20260619
-- Descripción: Drop Database - Contingencia
-- P09R01_BD_EEVG: Contingencia E
-- ==============================================

-- SIN BEGIN TRANSACTION: ALTER DATABASE Y DROP DATABASE
-- No se permiten transacciones explicitas en SQL Server
-- No se usa BEGIN TRAN aquí para evitar bloquear las tablas del sistema de la BD master.

BEGIN TRY
	--VALIDACIONES
	IF EXISTS(SELECT 1 FROM sys.databases WHERE name = 'Papeleria')
		BEGIN
			USE master -- Asegurarse de no estar dentro de la BD a eliminar

			-- EXPULSAR USUARIOS: Cambiar a modo usuario único y cerrar conexiones existentes inmediatamente.
			ALTER DATABASE Papeleria SET SINGLE_USER WITH ROLLBACK IMMEDIATE
			DROP DATABASE Papeleria

			PRINT 'Base de datos Papeleria eliminada correctamente'
		END
	ELSE
		BEGIN
			PRINT 'La base de datos Papeleria no existe'
		END
END TRY
BEGIN CATCH
	-- Intentar restaurar acceso multi-usuario si algo falló
	IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'Papeleria')
		ALTER DATABASE Papeleria SET MULTI_USER ;
	THROW;
END CATCH
GO
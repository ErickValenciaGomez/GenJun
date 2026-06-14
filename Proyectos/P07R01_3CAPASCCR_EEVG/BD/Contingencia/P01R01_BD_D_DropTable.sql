USE GenJunCCR
GO

-- ===============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Creación: 20260603
-- Descripcioon: DropTable - Contingencia
-- P01R01_BD_EEVG: E Contingencia
-- ==============================================

--COMMIT Y ROLLBACK
BEGIN TRANSACTION;
	BEGIN TRY
		--VALIDACIONES
		IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'AuditoriaProductos'
					AND TABLE_SCHEMA = 'dbo')
			BEGIN
				DROP TABLE dbo.AuditoriaProductos
				PRINT 'Tabla AuditoriaProductos eliminada correctamente'
			END
		ELSE
			BEGIN
				PRINT 'La tabla [dbo].[AuditoriaProductos] no existe'
			END
		COMMIT TRANSACTION; -- Confirmar cambios
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW;
	END CATCH
GO


--COMMIT Y ROLLBACK
BEGIN TRANSACTION;
	BEGIN TRY
		--VALIDACIONES
		IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'DetallesPedido'
					AND TABLE_SCHEMA = 'dbo')
			BEGIN
				DROP TABLE dbo.DetallesPedido
				PRINT 'Tabla DetallesPedido eliminada correctamente'
			END
		ELSE
			BEGIN
				PRINT 'La tabla [dbo].[DetallesPedido] no existe'
			END
		COMMIT TRANSACTION; -- Confirmar cambios
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW;
	END CATCH
GO


--COMMIT Y ROLLBACK
BEGIN TRANSACTION;
	BEGIN TRY
		--VALIDACIONES
		IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'Pedidos'
					AND TABLE_SCHEMA = 'dbo')
			BEGIN
				DROP TABLE dbo.Pedidos
				PRINT 'Tabla Pedidos eliminada correctamente'
			END
		ELSE
			BEGIN
				PRINT 'La tabla [dbo].[Pedidos] no existe'
			END
		COMMIT TRANSACTION; -- Confirmar cambios
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW;
	END CATCH
GO


--COMMIT Y ROLLBACK
BEGIN TRANSACTION;
	BEGIN TRY
		--VALIDACIONES
		IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'Clientes'
					AND TABLE_SCHEMA = 'dbo')
			BEGIN
				DROP TABLE dbo.Clientes
				PRINT 'Tabla Clientes eliminada correctamente'
			END
		ELSE
			BEGIN
				PRINT 'La tabla [dbo].[Clientes] no existe'
			END
		COMMIT TRANSACTION; -- Confirmar cambios
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW;
	END CATCH
GO


--COMMIT Y ROLLBACK
BEGIN TRANSACTION;
	BEGIN TRY
		--VALIDACIONES
		IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'Productos'
					AND TABLE_SCHEMA = 'dbo')
			BEGIN
				DROP TABLE dbo.Productos
				PRINT 'Tabla Productos eliminada correctamente'
			END
		ELSE
			BEGIN
				PRINT 'La tabla [dbo].[Productos] no existe'
			END
		COMMIT TRANSACTION; -- Confirmar cambios
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW;
	END CATCH
GO
USE GenJunCCR
GO

-- ===============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Creación: 20260603
-- Descripcioon: TruncateTable - Contingencia
-- P01R01_BD_EEVG: D Contingencia
-- ==============================================

--COMMIT Y ROLLBACK
BEGIN TRANSACTION;
	BEGIN TRY
		--VALIDACIONES
		IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'AuditoriaProductos' 
					AND TABLE_SCHEMA = 'dbo')
			BEGIN
				TRUNCATE TABLE dbo.AuditoriaProductos;
				PRINT 'Datos de la tabla AuditoriaProductos eliminados correctamente';
			END
		ELSE
			BEGIN
				PRINT 'La tabla [dbo].[AuditoriaProductos] no existe';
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
				ALTER TABLE dbo.DetallesPedido 
					DROP CONSTRAINT FK_DetallesPedido_Pedidos;
				ALTER TABLE dbo.DetallesPedido 
					DROP CONSTRAINT FK_DetallesPedido_Productos;
				TRUNCATE TABLE dbo.DetallesPedido;
				PRINT 'Datos de la tabla DetallesPedido eliminados correctamente';
			END
		ELSE
			BEGIN
				PRINT 'La tabla [dbo].[DetallesPedido] no existe';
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
				ALTER TABLE dbo.Pedidos	
					DROP CONSTRAINT FK_Pedidos_Clientes;
				TRUNCATE TABLE dbo.Pedidos;
				PRINT 'Datos de la tabla Pedidos eliminados correctamente';
			END
		ELSE
			BEGIN
				PRINT 'La tabla [dbo].[Pedidos] no existe';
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
				TRUNCATE TABLE dbo.Clientes;
				PRINT 'Datos de la tabla Clientes eliminados correctamente';
			END
		ELSE
			BEGIN
				PRINT 'La tabla [dbo].[Clientes] no existe';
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
				TRUNCATE TABLE dbo.Productos;
				PRINT 'Datos de la tabla Productos eliminados correctamente';
			END
		ELSE
			BEGIN
				PRINT 'La tabla [dbo].[Productos] no existe';
			END
		COMMIT TRANSACTION; -- Confirmar cambios
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW;
	END CATCH
GO
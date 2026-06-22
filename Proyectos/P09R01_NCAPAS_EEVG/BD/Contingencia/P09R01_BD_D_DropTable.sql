USE Papeleria
GO

-- ===============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Creación: 20260619
-- Descripción: DropTable - Contingencia
-- P09R01_BD_EEVG: Contingencia D
-- ==============================================

--COMMIT Y ROLLBACK
BEGIN TRANSACTION;
	BEGIN TRY
		--VALIDACIONES
		IF OBJECT_ID('dbo.VentaProducto', 'U') IS NOT NULL
			BEGIN
				DROP TABLE dbo.VentaProducto
				PRINT 'Tabla dbo.VentaProducto eliminada correctamente'
			END
		ELSE
			BEGIN
				PRINT 'La tabla dbo.VentaProducto no existe'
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
		IF OBJECT_ID('dbo.Venta', 'U') IS NOT NULL
			BEGIN
				DROP TABLE dbo.Venta
				PRINT 'Tabla dbo.Venta eliminada correctamente'
			END
		ELSE
			BEGIN
				PRINT 'La tabla dbo.Venta no existe'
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
		IF OBJECT_ID('dbo.VentaEstado', 'U') IS NOT NULL
			BEGIN
				DROP TABLE dbo.VentaEstado
				PRINT 'Tabla dbo.VentaEstado eliminada correctamente'
			END
		ELSE
			BEGIN
				PRINT 'La tabla dbo.VentaEstado no existe'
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
		IF OBJECT_ID('dbo.Producto', 'U') IS NOT NULL
			BEGIN
				DROP TABLE dbo.Producto
				PRINT 'Tabla dbo.Producto eliminada correctamente'
			END
		ELSE
			BEGIN
				PRINT 'La tabla dbo.Producto no existe'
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
		IF OBJECT_ID('dbo.Categoria', 'U') IS NOT NULL
			BEGIN
				DROP TABLE dbo.Categoria
				PRINT 'Tabla dbo.Categoria eliminada correctamente'
			END
		ELSE
			BEGIN
				PRINT 'La tabla dbo.Categoria no existe'
			END
		COMMIT TRANSACTION; -- Confirmar cambios
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW;
	END CATCH
GO
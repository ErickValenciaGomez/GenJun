USE Papeleria
GO

-- ===============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Creación: 20260619
-- Descripción: TruncateTable - Contingencia
-- P09R01_BD_EEVG: Contingencia C
-- ==============================================

--COMMIT Y ROLLBACK
BEGIN TRANSACTION;
	BEGIN TRY
		--VALIDACIONES
		IF OBJECT_ID('dbo.VentaProducto', 'U') IS NOT NULL
			BEGIN
				IF OBJECT_ID('dbo.FK_VentaProducto_Producto', 'F') IS NOT NULL
					ALTER TABLE dbo.VentaProducto
					DROP CONSTRAINT FK_VentaProducto_Producto;
				IF OBJECT_ID('dbo.FK_VentaProducto_Venta', 'F') IS NOT NULL
					ALTER TABLE dbo.VentaProducto 
					DROP CONSTRAINT FK_VentaProducto_Venta;
				TRUNCATE TABLE dbo.VentaProducto;
				PRINT 'Datos de la tabla dbo.VentaProducto eliminados correctamente';
			END
		ELSE
			BEGIN
				PRINT 'La tabla dbo.VentaProducto no existe';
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
				IF OBJECT_ID('dbo.FK_Venta_VentaEstado', 'F') IS NOT NULL
					ALTER TABLE dbo.Venta
					DROP CONSTRAINT FK_Venta_VentaEstado;
				TRUNCATE TABLE dbo.Venta;
				PRINT 'Datos de la tabla dbo.Venta eliminados correctamente';
			END
		ELSE
			BEGIN
				PRINT 'La tabla dbo.Venta no existe';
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
				TRUNCATE TABLE dbo.VentaEstado;
				PRINT 'Datos de la tabla dbo.VentaEstado eliminados correctamente';
			END
		ELSE
			BEGIN
				PRINT 'La tabla dbo.VentaEstado no existe';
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
				IF OBJECT_ID('dbo.FK_Producto_Categoria', 'F') IS NOT NULL
					ALTER TABLE dbo.Producto
					DROP CONSTRAINT FK_Producto_Categoria;
				TRUNCATE TABLE dbo.Producto;
				PRINT 'Datos de la tabla dbo.Producto eliminados correctamente';
			END
		ELSE
			BEGIN
				PRINT 'La tabla dbo.Producto no existe';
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
				TRUNCATE TABLE dbo.Categoria;
				PRINT 'Datos de la tabla dbo.Categoria eliminados correctamente';
			END
		ELSE
			BEGIN
				PRINT 'La tabla dbo.Categoria no existe';
			END
		COMMIT TRANSACTION; -- Confirmar cambios
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW;
	END CATCH
GO
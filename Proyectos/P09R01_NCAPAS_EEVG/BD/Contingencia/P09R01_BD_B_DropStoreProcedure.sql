USE Papeleria
GO

-- ===============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Creación: 20260619
-- Descripcioon: DropProcedure - Contingencia
-- P09R01_BD_EEVG: Contingencia C
-- ==============================================

--COMMIT Y ROLLBACK
BEGIN TRANSACTION;
	BEGIN TRY
		--VALIDACIONES
		IF OBJECT_ID('dbo.spObtenerCategoria', 'P') IS NOT NULL
			BEGIN
				DROP PROCEDURE dbo.spObtenerCategoria
				PRINT 'Procedimiento dbo.spObtenerCategoria eliminado correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El procedimiento dbo.spObtenerCategoria no existe.'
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
		IF OBJECT_ID('dbo.spInsertarCategoria', 'P') IS NOT NULL
			BEGIN
				DROP PROCEDURE dbo.spInsertarCategoria
				PRINT 'Procedimiento dbo.spInsertarCategoria eliminado correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El procedimiento dbo.spInsertarCategoria no existe.'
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
		IF OBJECT_ID('dbo.spActualizarCategoria', 'P') IS NOT NULL
			BEGIN
				DROP PROCEDURE dbo.spActualizarCategoria
				PRINT 'Procedimiento dbo.spActualizarCategoria eliminado correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El procedimiento dbo.spActualizarCategoria no existe.'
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
		IF OBJECT_ID('dbo.spEliminarCategoria', 'P') IS NOT NULL
			BEGIN
				DROP PROCEDURE dbo.spEliminarCategoria
				PRINT 'Procedimiento dbo.spEliminarCategoria eliminado correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El procedimiento dbo.spEliminarCategoria no existe.'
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
		IF OBJECT_ID('dbo.spObtenerProducto', 'P') IS NOT NULL
			BEGIN
				DROP PROCEDURE dbo.spObtenerProducto
				PRINT 'Procedimiento dbo.spObtenerProducto eliminado correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El procedimiento dbo.spObtenerProducto no existe.'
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
		IF OBJECT_ID('dbo.spInsertarProducto', 'P') IS NOT NULL
			BEGIN
				DROP PROCEDURE dbo.spInsertarProducto
				PRINT 'Procedimiento dbo.spInsertarProducto eliminado correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El procedimiento dbo.spInsertarProducto no existe.'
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
		IF OBJECT_ID('dbo.spActualizarProducto', 'P') IS NOT NULL
			BEGIN
				DROP PROCEDURE dbo.spActualizarProducto
				PRINT 'Procedimiento dbo.spActualizarProducto eliminado correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El procedimiento dbo.spActualizarProducto no existe.'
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
		IF OBJECT_ID('dbo.spEliminarProducto', 'P') IS NOT NULL
			BEGIN
				DROP PROCEDURE dbo.spEliminarProducto
				PRINT 'Procedimiento dbo.spEliminarProducto eliminado correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El procedimiento dbo.spEliminarProducto no existe.'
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
		IF OBJECT_ID('dbo.spObtenerVentaEstado', 'P') IS NOT NULL
			BEGIN
				DROP PROCEDURE dbo.spObtenerVentaEstado
				PRINT 'Procedimiento dbo.spObtenerVentaEstado eliminado correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El procedimiento dbo.spObtenerVentaEstado no existe.'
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
		IF OBJECT_ID('dbo.spInsertarVentaEstado', 'P') IS NOT NULL
			BEGIN
				DROP PROCEDURE dbo.spInsertarVentaEstado
				PRINT 'Procedimiento dbo.spInsertarVentaEstado eliminado correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El procedimiento dbo.spInsertarVentaEstado no existe.'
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
		IF OBJECT_ID('dbo.spActualizarVentaEstado', 'P') IS NOT NULL
			BEGIN
				DROP PROCEDURE dbo.spActualizarVentaEstado
				PRINT 'Procedimiento dbo.spActualizarVentaEstado eliminado correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El procedimiento dbo.spActualizarVentaEstado no existe.'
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
		IF OBJECT_ID('dbo.spEliminarVentaEstado', 'P') IS NOT NULL
			BEGIN
				DROP PROCEDURE dbo.spEliminarVentaEstado
				PRINT 'Procedimiento dbo.spEliminarVentaEstado eliminado correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El procedimiento dbo.spEliminarVentaEstado no existe.'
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
		IF OBJECT_ID('dbo.spObtenerVenta', 'P') IS NOT NULL
			BEGIN
				DROP PROCEDURE dbo.spObtenerVenta
				PRINT 'Procedimiento dbo.spObtenerVenta eliminado correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El procedimiento dbo.spObtenerVenta no existe.'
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
		IF OBJECT_ID('dbo.spInsertarVenta', 'P') IS NOT NULL
			BEGIN
				DROP PROCEDURE dbo.spInsertarVenta
				PRINT 'Procedimiento dbo.spInsertarVenta eliminado correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El procedimiento dbo.spInsertarVenta no existe.'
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
		IF OBJECT_ID('dbo.spActualizarVenta', 'P') IS NOT NULL
			BEGIN
				DROP PROCEDURE dbo.spActualizarVenta
				PRINT 'Procedimiento dbo.spActualizarVenta eliminado correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El procedimiento dbo.spActualizarVenta no existe.'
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
		IF OBJECT_ID('dbo.spEliminarVenta', 'P') IS NOT NULL
			BEGIN
				DROP PROCEDURE dbo.spEliminarVenta
				PRINT 'Procedimiento dbo.spEliminarVenta eliminado correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El procedimiento dbo.spEliminarVenta no existe.'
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
		IF OBJECT_ID('dbo.spObtenerVentaProducto', 'P') IS NOT NULL
			BEGIN
				DROP PROCEDURE dbo.spObtenerVentaProducto
				PRINT 'Procedimiento dbo.spObtenerVentaProducto eliminado correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El procedimiento dbo.spObtenerVentaProducto no existe.'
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
		IF OBJECT_ID('dbo.spInsertarVentaProducto', 'P') IS NOT NULL
			BEGIN
				DROP PROCEDURE dbo.spInsertarVentaProducto
				PRINT 'Procedimiento dbo.spInsertarVentaProducto eliminado correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El procedimiento dbo.spInsertarVentaProducto no existe.'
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
		IF OBJECT_ID('dbo.spActualizarVentaProducto', 'P') IS NOT NULL
			BEGIN
				DROP PROCEDURE dbo.spActualizarVentaProducto
				PRINT 'Procedimiento dbo.spActualizarVentaProducto eliminado correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El procedimiento dbo.spActualizarVentaProducto no existe.'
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
		IF OBJECT_ID('dbo.spEliminarVentaProducto', 'P') IS NOT NULL
			BEGIN
				DROP PROCEDURE dbo.spEliminarVentaProducto
				PRINT 'Procedimiento dbo.spEliminarVentaProducto eliminado correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El procedimiento dbo.spEliminarVentaProducto no existe.'
			END
		COMMIT TRANSACTION; -- Confirmar cambios
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW;
	END CATCH
GO
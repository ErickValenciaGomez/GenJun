USE Papeleria
GO

-- ===============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Creación: 20260619
-- Descripcioon: DropView - Contingencia
-- P09R01_BD_EEVG: Contingencia A
-- ==============================================

--COMMIT Y ROLLBACK
BEGIN TRANSACTION;
	BEGIN TRY
		--VALIDACIONES
		IF OBJECT_ID('dbo.vwProductoPersonalizado', 'V') IS NOT NULL
			BEGIN
				DROP VIEW dbo.vwProductoPersonalizado
				PRINT 'Vista dbo.vwProductoPersonalizado eliminada correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'La vista dbo.vwProductoPersonalizado no existe.'
			END
		COMMIT TRANSACTION; -- Confirmar cambios
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW;
	END CATCH
GO


BEGIN TRANSACTION;
	BEGIN TRY
		--VALIDACIONES
		IF OBJECT_ID('dbo.vwVentaCerrada', 'V') IS NOT NULL
			BEGIN
				DROP VIEW dbo.vwVentaCerrada
				PRINT 'Vista dbo.vwVentaCerrada eliminada correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'La vista dbo.vwVentaCerrada no existe.'
			END
		COMMIT TRANSACTION; -- Confirmar cambios
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW;
	END CATCH
GO
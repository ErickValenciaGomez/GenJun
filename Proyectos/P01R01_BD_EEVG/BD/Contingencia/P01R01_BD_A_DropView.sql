USE GenJun
GO

-- ===============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Creación: 20260603
-- Descripcioon: DropView - Contingencia
-- P01R01_BD_EEVG: A Contingencia
-- ==============================================

--COMMIT Y ROLLBACK
BEGIN TRANSACTION;
	BEGIN TRY
		--VALIDACIONES
		IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.VIEWS WHERE TABLE_NAME = 'VistaResumenVentas' 
					AND TABLE_SCHEMA = 'dbo')
			BEGIN
				DROP VIEW dbo.VistaResumenVentas
				PRINT 'Vista VistaResumenVentas eliminada correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'La tabla [dbo].[VistaResumenVentas] no existe.'
			END
		COMMIT TRANSACTION; -- Confirmar cambios
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW;
	END CATCH
GO
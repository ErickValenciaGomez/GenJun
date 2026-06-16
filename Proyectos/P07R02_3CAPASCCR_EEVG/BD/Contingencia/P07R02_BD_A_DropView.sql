USE GenJunCCR
GO

-- ===============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Modificación: 20260615
-- Descripción: DropView - Contingencia
-- P07R02_BD_EEVG: A Contingencia
-- ==============================================

--COMMIT Y ROLLBACK
BEGIN TRANSACTION;
	BEGIN TRY
		--VALIDACIONES
		IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.VIEWS WHERE TABLE_NAME = 'VWCamiones' 
					AND TABLE_SCHEMA = 'dbo')
			BEGIN
				DROP VIEW dbo.VWCamiones
				PRINT 'Vista VWCamiones eliminada correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'La tabla [dbo].[VWCamiones] no existe.'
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
		IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.VIEWS WHERE TABLE_NAME = 'VWChoferes' 
					AND TABLE_SCHEMA = 'dbo')
			BEGIN
				DROP VIEW dbo.VWChoferes
				PRINT 'Vista VWChoferes eliminada correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'La tabla [dbo].[VWChoferes] no existe.'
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
		IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.VIEWS WHERE TABLE_NAME = 'VWRutas' 
					AND TABLE_SCHEMA = 'dbo')
			BEGIN
				DROP VIEW dbo.VWRutas
				PRINT 'Vista VWRutas eliminada correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'La tabla [dbo].[VWRutas] no existe.'
			END
		COMMIT TRANSACTION; -- Confirmar cambios
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW;
	END CATCH
GO
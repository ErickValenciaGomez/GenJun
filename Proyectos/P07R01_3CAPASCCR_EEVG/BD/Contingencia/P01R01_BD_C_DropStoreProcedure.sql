USE GenJun
GO

-- ===============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Creación: 20260603
-- Descripcioon: DropProcedure - Contingencia
-- P01R01_BD_EEVG: C Contingencia
-- ==============================================

--COMMIT Y ROLLBACK
BEGIN TRANSACTION;
	BEGIN TRY
		--VALIDACIONES
		IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_NAME = 'spObtenerClientePorID' 
					AND ROUTINE_SCHEMA = 'dbo')
			BEGIN
				DROP PROCEDURE dbo.spObtenerClientePorID
				PRINT 'Procedimiento spObtenerClientePorID eliminado correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El procedimiento [dbo].[spObtenerClientePorID] no existe.'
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
		IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_NAME = 'spInsertPedido' 
					AND ROUTINE_SCHEMA = 'dbo')
			BEGIN
				DROP PROCEDURE dbo.spInsertPedido
				PRINT 'Procedimiento spInsertPedido eliminado correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El procedimiento [dbo].[spInsertPedido] no existe.'
			END
		COMMIT TRANSACTION; -- Confirmar cambios
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW;
	END CATCH
GO
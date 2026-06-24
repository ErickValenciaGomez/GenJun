USE Test
GO

-- ===============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Creación: 20260623
-- Descripción: DropTable - Contingencia
-- P20R01_BD_EEVG: Contingencia B
-- ==============================================

--COMMIT Y ROLLBACK
BEGIN TRANSACTION;
	BEGIN TRY
		--VALIDACIONES
		IF OBJECT_ID('dbo.Gestores_BD', 'U') IS NOT NULL
			BEGIN
				DROP TABLE dbo.Gestores_BD
				PRINT 'Tabla dbo.Gestores_BD eliminada correctamente'
			END
		ELSE
			BEGIN
				PRINT 'La tabla dbo.Gestores_BD no existe'
			END
		COMMIT TRANSACTION; -- Confirmar cambios
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW;
	END CATCH
GO
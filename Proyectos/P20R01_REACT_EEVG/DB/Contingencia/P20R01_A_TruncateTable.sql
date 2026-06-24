USE Test
GO

-- ===============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Creación: 20260623
-- Descripción: TruncateTable - Contingencia
-- P20R01_BD_EEVG: Contingencia A
-- ==============================================

--COMMIT Y ROLLBACK
BEGIN TRANSACTION;
	BEGIN TRY
		--VALIDACIONES
		IF OBJECT_ID('dbo.Gestores_BD', 'U') IS NOT NULL
			BEGIN
				TRUNCATE TABLE dbo.Gestores_BD;
				PRINT 'Datos de la tabla dbo.Gestores_BD eliminados correctamente';
			END
		ELSE
			BEGIN
				PRINT 'La tabla dbo.Gestores_BD no existe';
			END
		COMMIT TRANSACTION; -- Confirmar cambios
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW;
	END CATCH
GO
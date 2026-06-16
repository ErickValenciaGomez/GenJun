USE GenJunCCR
GO

-- ===============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Modificación: 20260615
-- Descripción: DropTable - Contingencia
-- P07R02_BD_EEVG: D Contingencia
-- ==============================================

--COMMIT Y ROLLBACK
BEGIN TRANSACTION;
	BEGIN TRY
		--VALIDACIONES
		IF OBJECT_ID('dbo.Rutas', 'U') IS NOT NULL
			BEGIN
				DROP TABLE dbo.Rutas
				PRINT 'Tabla Rutas eliminada correctamente'
			END
		ELSE
			BEGIN
				PRINT 'La tabla [dbo].[Rutas] no existe'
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
		IF OBJECT_ID('dbo.Camiones', 'U') IS NOT NULL
			BEGIN
				DROP TABLE dbo.Camiones
				PRINT 'Tabla Camiones eliminada correctamente'
			END
		ELSE
			BEGIN
				PRINT 'La tabla [dbo].[Camiones] no existe'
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
		IF OBJECT_ID('dbo.Choferes', 'U') IS NOT NULL
			BEGIN
				DROP TABLE dbo.Choferes
				PRINT 'Tabla Choferes eliminada correctamente'
			END
		ELSE
			BEGIN
				PRINT 'La tabla [dbo].[Choferes] no existe'
			END
		COMMIT TRANSACTION; -- Confirmar cambios
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW;
	END CATCH
GO
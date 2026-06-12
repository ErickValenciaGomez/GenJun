USE GenJun
GO

-- ===============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Creación: 20260603
-- Descripcioon: DropTrigger - Contingencia
-- P01R01_BD_EEVG: B Contingencia
-- ==============================================

--COMMIT Y ROLLBACK
BEGIN TRANSACTION;
	BEGIN TRY
		--VALIDACIONES
		IF EXISTS(SELECT 1 FROM sys.objects WHERE name = 'trg_AfterUpdate_AuditarCambioPrecio' 
					AND type = 'TR' AND SCHEMA_NAME(schema_id) = 'dbo')
			BEGIN
				DROP TRIGGER dbo.trg_AfterUpdate_AuditarCambioPrecio
				PRINT 'Trigger trg_AfterUpdate_AuditarCambioPrecio eliminada correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El trigger [dbo].[trg_AfterUpdate_AuditarCambioPrecio] no existe.'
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
		IF EXISTS(SELECT 1 FROM sys.objects WHERE name = 'trg_AfterInsert_Producto' 
					AND type = 'TR' AND SCHEMA_NAME(schema_id) = 'dbo')
			BEGIN
				DROP TRIGGER dbo.trg_AfterInsert_Producto
				PRINT 'Trigger trg_AfterInsert_Producto eliminada correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El trigger [dbo].[trg_AfterInsert_Producto] no existe.'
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
		IF EXISTS(SELECT 1 FROM sys.objects WHERE name = 'trg_AfterDelete_Producto' 
					AND type = 'TR' AND SCHEMA_NAME(schema_id) = 'dbo')
			BEGIN
				DROP TRIGGER dbo.trg_AfterDelete_Producto
				PRINT 'Trigger trg_AfterDelete_Producto eliminada correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El trigger [dbo].[trg_AfterDelete_Producto] no existe.'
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
		IF EXISTS(SELECT 1 FROM sys.objects WHERE name = 'trg_InsteadOfUpdate_Producto' 
					AND type = 'TR' AND SCHEMA_NAME(schema_id) = 'dbo')
			BEGIN
				DROP TRIGGER dbo.trg_InsteadOfUpdate_Producto
				PRINT 'Trigger trg_InsteadOfUpdate_Producto eliminada correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El trigger [dbo].[trg_InsteadOfUpdate_Producto] no existe.'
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
		IF EXISTS(SELECT 1 FROM sys.objects WHERE name = 'trg_InsteadOfInsert_Producto' 
					AND type = 'TR' AND SCHEMA_NAME(schema_id) = 'dbo')
			BEGIN
				DROP TRIGGER dbo.trg_InsteadOfInsert_Producto
				PRINT 'Trigger trg_InsteadOfInsert_Producto eliminada correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El trigger [dbo].[trg_InsteadOfInsert_Producto] no existe.'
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
		IF EXISTS(SELECT 1 FROM sys.objects WHERE name = 'trg_InsteadOfDelete_Producto' 
					AND type = 'TR' AND SCHEMA_NAME(schema_id) = 'dbo')
			BEGIN
				DROP TRIGGER dbo.trg_InsteadOfDelete_Producto
				PRINT 'Trigger trg_InsteadOfDelete_Producto eliminada correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El trigger [dbo].[trg_InsteadOfDelete_Producto] no existe.'
			END
		COMMIT TRANSACTION; -- Confirmar cambios
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW;
	END CATCH
GO
USE GenJunCCR
GO

-- ===============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Modificación: 20260615
-- Descripción: DropProcedure - Contingencia
-- P07R02_BD_EEVG: B Contingencia
-- ==============================================

--COMMIT Y ROLLBACK
BEGIN TRANSACTION;
	BEGIN TRY
		--VALIDACIONES
		IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_NAME = 'Insert_Camion' 
					AND ROUTINE_SCHEMA = 'dbo')
			BEGIN
				DROP PROCEDURE dbo.Insert_Camion
				PRINT 'Procedimiento Insert_Camion eliminado correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El procedimiento [dbo].[Insert_Camion] no existe.'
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
		IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_NAME = 'Select_Camion' 
					AND ROUTINE_SCHEMA = 'dbo')
			BEGIN
				DROP PROCEDURE dbo.Select_Camion
				PRINT 'Procedimiento Select_Camion eliminado correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El procedimiento [dbo].[Select_Camion] no existe.'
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
		IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_NAME = 'Update_Camion' 
					AND ROUTINE_SCHEMA = 'dbo')
			BEGIN
				DROP PROCEDURE dbo.Update_Camion
				PRINT 'Procedimiento Update_Camion eliminado correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El procedimiento [dbo].[Update_Camion] no existe.'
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
		IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_NAME = 'Delete_Camion' 
					AND ROUTINE_SCHEMA = 'dbo')
			BEGIN
				DROP PROCEDURE dbo.Delete_Camion
				PRINT 'Procedimiento Delete_Camion eliminado correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El procedimiento [dbo].[Delete_Camion] no existe.'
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
		IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_NAME = 'Insert_Chofer' 
					AND ROUTINE_SCHEMA = 'dbo')
			BEGIN
				DROP PROCEDURE dbo.Insert_Chofer
				PRINT 'Procedimiento Insert_Chofer eliminado correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El procedimiento [dbo].[Insert_Chofer] no existe.'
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
		IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_NAME = 'Select_Chofer' 
					AND ROUTINE_SCHEMA = 'dbo')
			BEGIN
				DROP PROCEDURE dbo.Select_Chofer
				PRINT 'Procedimiento Select_Chofer eliminado correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El procedimiento [dbo].[Select_Chofer] no existe.'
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
		IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_NAME = 'Update_Chofer' 
					AND ROUTINE_SCHEMA = 'dbo')
			BEGIN
				DROP PROCEDURE dbo.Update_Chofer
				PRINT 'Procedimiento Update_Chofer eliminado correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El procedimiento [dbo].[Update_Chofer] no existe.'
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
		IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_NAME = 'Delete_Chofer' 
					AND ROUTINE_SCHEMA = 'dbo')
			BEGIN
				DROP PROCEDURE dbo.Delete_Chofer
				PRINT 'Procedimiento Delete_Chofer eliminado correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El procedimiento [dbo].[Delete_Chofer] no existe.'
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
		IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_NAME = 'Insert_Ruta' 
					AND ROUTINE_SCHEMA = 'dbo')
			BEGIN
				DROP PROCEDURE dbo.Insert_Ruta
				PRINT 'Procedimiento Insert_Ruta eliminado correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El procedimiento [dbo].[Insert_Ruta] no existe.'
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
		IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_NAME = 'Select_Ruta' 
					AND ROUTINE_SCHEMA = 'dbo')
			BEGIN
				DROP PROCEDURE dbo.Select_Ruta
				PRINT 'Procedimiento Select_Ruta eliminado correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El procedimiento [dbo].[Select_Ruta] no existe.'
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
		IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_NAME = 'Update_Ruta' 
					AND ROUTINE_SCHEMA = 'dbo')
			BEGIN
				DROP PROCEDURE dbo.Update_Ruta
				PRINT 'Procedimiento Update_Ruta eliminado correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El procedimiento [dbo].[Update_Ruta] no existe.'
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
		IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_NAME = 'Delete_Ruta' 
					AND ROUTINE_SCHEMA = 'dbo')
			BEGIN
				DROP PROCEDURE dbo.Delete_Ruta
				PRINT 'Procedimiento Delete_Ruta eliminado correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El procedimiento [dbo].[Delete_Ruta] no existe.'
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
		IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_NAME = 'Select_Rutas_Detalle' 
					AND ROUTINE_SCHEMA = 'dbo')
			BEGIN
				DROP PROCEDURE dbo.Select_Rutas_Detalle
				PRINT 'Procedimiento Select_Rutas_Detalle eliminado correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El procedimiento [dbo].[Select_Rutas_Detalle] no existe.'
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
		IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_NAME = 'Existe_Licencia' 
					AND ROUTINE_SCHEMA = 'dbo')
			BEGIN
				DROP PROCEDURE dbo.Existe_Licencia
				PRINT 'Procedimiento Existe_Licencia eliminado correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El procedimiento [dbo].[Existe_Licencia] no existe.'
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
		IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_NAME = 'Obtener_Camion_ID' 
					AND ROUTINE_SCHEMA = 'dbo')
			BEGIN
				DROP PROCEDURE dbo.Obtener_Camion_ID
				PRINT 'Procedimiento Obtener_Camion_ID eliminado correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El procedimiento [dbo].[Obtener_Camion_ID] no existe.'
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
		IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_NAME = 'Existe_Matricula' 
					AND ROUTINE_SCHEMA = 'dbo')
			BEGIN
				DROP PROCEDURE dbo.Existe_Matricula
				PRINT 'Procedimiento Existe_Matricula eliminado correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El procedimiento [dbo].[Existe_Matricula] no existe.'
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
		IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_NAME = 'Listar_Camiones' 
					AND ROUTINE_SCHEMA = 'dbo')
			BEGIN
				DROP PROCEDURE dbo.Listar_Camiones
				PRINT 'Procedimiento Listar_Camiones eliminado correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'El procedimiento [dbo].[Listar_Camiones] no existe.'
			END
		COMMIT TRANSACTION; -- Confirmar cambios
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW;
	END CATCH
GO
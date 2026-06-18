USE [Papeleria]
GO

-- ===============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Creación: 20260618
-- Descripción: Insert Into
-- P07R02_BD_EEVG: Scripts #3
-- ===============================================

BEGIN TRANSACTION;
BEGIN TRY	
	-- Carga de datos en Camiones
	MERGE INTO dbo.Categoria AS Target
	USING (VALUES 
		('Copias'), 
		('Impresiones'), 
		('Trámites'), 
		('Enmicados'), 
		('Engargolados'), 
		('Papelería'), 
		('Personalizados')
	) AS Source (Nombre)
	ON Target.Nombre = Source.Nombre
	-- Si no existe la Categoría, se inserta
	WHEN NOT MATCHED THEN
		INSERT (Nombre)
		VALUES (Source.Nombre);

	-- Carga de datos en VentaEstado
	MERGE INTO dbo.VentaEstado AS Target
	USING (VALUES 
		('Creada'), 
		('Por cobrar'), 
		('Cerrada'),
		('Entregada'),
		('Cancelada')
	) AS Source (Nombre)
	ON Target.Nombre = Source.Nombre
	-- Si no existe el Estado de Venta, se inserta
	WHEN NOT MATCHED THEN
		INSERT (Nombre)
		VALUES (Source.Nombre);

	-- Confirmar todos los inserts
	COMMIT TRANSACTION;
	PRINT 'Carga inicial completada correctamente.';
END TRY
BEGIN CATCH
	-- Si hay algún error, deshacer todo
	IF @@TRANCOUNT > 0
		ROLLBACK TRANSACTION;
	THROW; -- Re-lanzar el error para que sea visible
END CATCH;
GO
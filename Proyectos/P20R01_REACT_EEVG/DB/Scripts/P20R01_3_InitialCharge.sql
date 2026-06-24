USE [Test]
GO

-- ===============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Creación: 20260622
-- Descripción: Insert Into
-- P20R01_BD_EEVG: Scripts #3
-- ===============================================

BEGIN TRANSACTION;
BEGIN TRY	
	-- Carga de datos en Gestores	
	MERGE INTO dbo.Gestores_BD AS Target
	USING (VALUES 		
		('PostgreSQL', 1996, 'PostgreSQL Global Development Group'),
		('MySQL', 1995, 'Oracle Corporation'),
		('Microsoft SQL Server', 1989, 'Microsoft'),
		('MongoDB', 2009, 'MongoDB Inc.'),
		('Oracle Database', 1979, 'Oracle Corporation'),
		('Redis', 2009, 'Redis Labs')
	) AS Source (Nombre, Lanzamiento, Desarrollador)
	ON Target.Nombre = Source.Nombre

	-- Si no existe el Gestor, se inserta
	WHEN NOT MATCHED THEN
		INSERT (Nombre, Lanzamiento, Desarrollador)
		VALUES (Source.Nombre, Source.Lanzamiento, Source.Desarrollador);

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
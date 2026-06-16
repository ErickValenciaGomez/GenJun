USE [GenJunCCR]
GO

-- ===============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Modificación: 20260615
-- Descripción: Insert Into
-- P07R02_BD_EEVG: Scripts #3
-- ===============================================

BEGIN TRANSACTION;
BEGIN TRY	
	-- Insertar datos en Camiones
	INSERT INTO dbo.Camiones (Matricula, TipoCamion, Modelo, Marca, Capacidad, Kilometraje, Disponibilidad, UrlFoto)
	VALUES 
	('ABC-1234', 'Tractocamión', 2022, 'Kenworth', 15, 45200.5, 1, 'http://example.com/fotos/camion1.jpg'),
	('DEF-5678', 'Tractocamión', 2020, 'Freightliner', 18, 120300.2, 1, 'http://example.com/fotos/camion2.jpg'),
	('GHI-9012', 'Torton', 2019, 'International', 12, 185000.0, 1, 'http://example.com/fotos/camion3.jpg'),
	('JKL-3456', 'Caja Cerrada 53ft', 2023, 'Volvo', 25, 15400.8, 1, 'http://example.com/fotos/camion4.jpg'),
	('MNO-7890', 'Refrigerado', 2021, 'Peterbilt', 20, 89100.3, 0, 'http://example.com/fotos/camion5.jpg'),
	('PQR-1122', 'Plataforma', 2018, 'Kenworth', 16, 210450.6, 1, 'http://example.com/fotos/camion6.jpg'),
	('STU-3344', 'Tributo/Rabón', 2017, 'Isuzu', 8, 235000.1, 1, 'http://example.com/fotos/camion7.jpg'),
	('VWX-5566', 'Caja Cerrada 48ft', 2024, 'Freightliner', 22, 5300.0, 1, 'http://example.com/fotos/camion8.jpg'),
	('YZA-7788', 'Torton', 2020, 'Volvo', 14, 98400.4, 0, 'http://example.com/fotos/camion9.jpg'),
	('BCD-9900', 'Tractocamión', 2022, 'International', 15, 62150.9, 1, 'http://example.com/fotos/camion10.jpg');


	-- Insertar datos en Choferes
	INSERT INTO dbo.Choferes (Nombre, ApPaterno, ApMaterno, Telefono, FechaNacimiento, Licencia, UrlFoto, Disponibilidad, FechaRegistro)
	VALUES 
	('Juan', 'Pérez', 'García', '5551234567', '1985-04-12', 'LIC-A-98765', 'http://example.com/fotos/chofer1.jpg', 1, GETDATE()),
	('Carlos', 'López', 'Martínez', '5552345678', '1990-08-22', 'LIC-B-12345', NULL, 1, GETDATE()),
	('Luis', 'Rodríguez', 'Sánchez', '5553456789', '1978-11-05', 'LIC-A-54321', 'http://example.com/fotos/chofer3.jpg', 1, GETDATE()),
	('José', 'Gómez', 'Fernández', '5554567890', '1982-01-30', 'LIC-A-67890', NULL, 1, GETDATE()),
	('Miguel', 'Hernández', 'Díaz', '5555678901', '1993-06-15', 'LIC-B-11223', 'http://example.com/fotos/chofer5.jpg', 0, GETDATE()),
	('Alejandro', 'Álvarez', 'Torres', '5556789012', '1988-09-18', 'LIC-A-44556', 'http://example.com/fotos/chofer6.jpg', 1, GETDATE()),
	('Jorge', 'Vázquez', 'Ramírez', '5557890123', '1975-03-25', 'LIC-A-77889', NULL, 1, GETDATE()),
	('Ricardo', 'Castillo', 'Flores', '5558901234', '1991-12-02', 'LIC-B-99001', 'http://example.com/fotos/chofer8.jpg', 0, GETDATE()),
	('Francisco', 'Mendoza', 'Cruz', '5559012345', '1980-07-14', 'LIC-A-33445', NULL, 1, GETDATE()),
	('Roberto', 'Ruiz', 'Morales', '5550123456', '1987-02-28', 'LIC-A-55667', 'http://example.com/fotos/chofer10.jpg', 1, GETDATE());


	-- Insertar datos en Rutas
	INSERT INTO dbo.Rutas (IdChofer, IdCamion, Origen, Destino, FechaSalida, FechaLlegada, ATiempo, Distancia, FechaRegistro)
	VALUES 
	(1, 1, 'Ciudad de México', 'Guadalajara', '2026-06-01 08:00:00', '2026-06-01 15:30:00', 1, 535.5, GETDATE()),
	(2, 2, 'Monterrey', 'Nuevo Laredo', '2026-06-02 06:00:00', '2026-06-02 09:15:00', 1, 220.2, GETDATE()),
	(3, 3, 'Veracruz', 'Puebla', '2026-06-02 22:00:00', '2026-06-03 02:45:00', 1, 280.0, GETDATE()),
	(4, 4, 'Guadalajara', 'Manzanillo', '2026-06-03 09:00:00', '2026-06-03 14:20:00', 0, 295.8, GETDATE()),
	(6, 6, 'Querétaro', 'San Luis Potosí', '2026-06-04 11:30:00', '2026-06-04 14:00:00', 1, 205.1, GETDATE()),
	(7, 7, 'Mérida', 'Cancún', '2026-06-04 05:00:00', '2026-06-04 09:45:00', 1, 310.4, GETDATE()),
	(9, 8, 'Toluca', 'Acapulco', '2026-06-05 04:00:00', '2026-06-05 11:15:00', 1, 410.6, GETDATE()),
	(10, 10, 'Tijuana', 'Mexicali', '2026-06-05 13:00:00', '2026-06-05 15:50:00', 1, 180.3, GETDATE()),
	(1, 4, 'Ciudad de México', 'Querétaro', '2026-06-06 10:00:00', '2026-06-06 13:30:00', 0, 215.0, GETDATE()),
	(3, 2, 'Puebla', 'Oaxaca', '2026-06-07 07:00:00', '2026-06-07 12:10:00', 1, 340.7, GETDATE());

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
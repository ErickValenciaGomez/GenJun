USE GenJunCCR
GO

-- ===============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Modificación: 20260615
-- Descripción: Create View
-- P07R02_BD_EEVG: Scripts #5
-- ==============================================

-- Vista camiones disponibles
CREATE OR ALTER VIEW dbo.VWCamiones
AS
SELECT
	IdCamion,
	Matricula,
	TipoCamion,
	Modelo,
	Marca,
	Capacidad,
	Kilometraje,
	UrlFoto
FROM dbo.Camiones
WHERE Disponibilidad = 1;
GO

-- Vista choferes disponibles
CREATE OR ALTER VIEW dbo.VWChoferes
AS
SELECT
	IdChofer,
	Nombre,
	ApPaterno,
	ApMaterno,
	Telefono,
	FechaNacimiento,
	Licencia,
	UrlFoto,
	FechaRegistro
FROM dbo.Choferes
WHERE Disponibilidad = 1;
GO

-- Vista rutas a tiempo
CREATE OR ALTER VIEW dbo.VWRutas
AS
SELECT
	IdRuta,
	IdChofer,
	IdCamion,
	Origen,
	Destino,
	FechaSalida,
	FechaLlegada,
	Distancia,
	FechaRegistro
FROM dbo.Rutas
WHERE ATiempo = 1;
GO
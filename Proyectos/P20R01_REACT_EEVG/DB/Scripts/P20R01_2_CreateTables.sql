USE test
GO

-- ===============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Creación: 20260622
-- Descripción: Create Tables
-- P20R01_BD_EEVG: Scripts #2
-- ===============================================

CREATE TABLE dbo.Gestores_BD (
	Id INT IDENTITY(1, 1) NOT NULL PRIMARY KEY,
	Nombre VARCHAR(50),
	Lanzamiento INT NOT NULL,
	Desarrollador NVARCHAR(50)
)
GO
USE master
GO

-- ===============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Creación: 20260622
-- Descripción: Create Database
-- P20R01_BD_EEVG: Scripts #1
-- ===============================================

IF NOT EXISTS (SELECT name FROM master.dbo.sysdatabases WHERE name = N'Test')
BEGIN
    CREATE DATABASE Test
    PRINT 'Base de datos Test creada correctamente.'
END
ELSE
BEGIN
    PRINT 'La base de datos Test ya existe.'
END

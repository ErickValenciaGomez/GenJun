USE master
GO

-- ===============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Modificación: 20260615
-- Descripción: Create Database
-- P07R02_BD_EEVG: Scripts #1
-- ===============================================

IF NOT EXISTS (SELECT name FROM master.dbo.sysdatabases WHERE name = N'GenJunCCR')
BEGIN
    CREATE DATABASE GenJunCCR
    PRINT 'Base de datos GenJunCCR creada correctamente.'
END
ELSE
BEGIN
    PRINT 'La base de datos GenJunCCR ya existe.'
END

USE master
GO

-- ===============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Creación: 20260616
-- Descripción: Create Database
-- P09R01_BD_EEVG: Scripts #1
-- ===============================================

IF NOT EXISTS (SELECT name FROM master.dbo.sysdatabases WHERE name = N'Papeleria')
BEGIN
    CREATE DATABASE Papeleria
    PRINT 'Base de datos Papeleria creada correctamente.'
END
ELSE
BEGIN
    PRINT 'La base de datos Papeleria ya existe.'
END

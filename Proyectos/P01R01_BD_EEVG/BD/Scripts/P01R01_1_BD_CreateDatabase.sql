-- ===============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Creación: 20260602
-- Descripción: Create Database
-- P01R01_BD_EEVG: 1 Scripts
-- ===============================================


IF NOT EXISTS (SELECT name FROM master.dbo.sysdatabases WHERE name = N'GenJun')
BEGIN
    CREATE DATABASE GenJun
    PRINT 'Base de datos GenJun creada correctamente.'
END
ELSE
BEGIN
    PRINT 'La base de datos GenJun ya existe.'
END

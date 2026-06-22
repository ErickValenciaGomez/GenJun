USE Papeleria
GO

-- ===============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Creación: 20260618
-- Descripción: Create View
-- P09R01_BD_EEVG: Scripts #5
-- ==============================================


-- Vista de productos de papelería creativa
CREATE OR ALTER VIEW dbo.vwProductoPersonalizado
AS
SELECT
	IdVenta,
	FechaCreacion,
	Total,
	FechaModificacion,
	IdVentaEstado
FROM dbo.Venta
WHERE IdVenta = 7;
GO

-- Vista ventas finalizadas
CREATE OR ALTER VIEW dbo.vwVentaCerrada
AS
SELECT
	IdVenta,
	FechaCreacion,
	Total,
	FechaModificacion,
	IdVentaEstado
FROM dbo.Venta
WHERE IdVenta = 3;
GO
USE GenJun
GO

-- ===============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Creación: 20260603
-- Descripción: Vista de pedidos por cliente
-- P01R01_BD_EEVG: 6 Scripts
-- ==============================================

CREATE OR ALTER VIEW VistaResumenVentas AS
SELECT
	c.ClienteID,
	c.Nombre AS Cliente,
	c.Email,
	COUNT(p.PedidoID) AS TotalPedidos,
	ISNULL(SUM(p.Total), 0) AS MontoTotal,
	MAX(p.Fecha) AS UltimaCompra
FROM Clientes AS c
LEFT JOIN Pedidos AS p
	ON c.ClienteID = p.ClienteID
GROUP BY c.ClienteID, c.Nombre, c.Email
GO
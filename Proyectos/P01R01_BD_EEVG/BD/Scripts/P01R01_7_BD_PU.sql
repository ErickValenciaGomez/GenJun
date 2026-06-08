USE GenJun
GO

-- ===============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Creación: 20260603
-- Descripción: Pruebas Unitarias
-- P01R01_BD_EEVG: 7 Scripts
-- ==============================================

-- Clientes que han hechos pedidos
SELECT
  c.Nombre AS Cliente,
  p.PedidoID,
  p.Fecha,
  p.Total,
  p.Estado
FROM Clientes AS c
INNER JOIN Pedidos AS p
	ON c.ClienteID = p.ClienteID
ORDER BY p.Fecha DESC;
GO

-- Incluso los que no han hecho pedidos
SELECT
  c.Nombre AS Cliente,
  COUNT(p.PedidoID) AS TotalPedidos,
  ISNULL(SUM(p.Total), 0) AS TotalGastado
FROM Clientes AS c
LEFT JOIN Pedidos AS p
	ON c.ClienteID = p.ClienteID
GROUP BY c.ClienteID, c.Nombre;
GO


SELECT 'Clientes' AS Tabla, COUNT(*) AS Cantidad FROM GenJun.dbo.Clientes
UNION 
SELECT 'Productos' AS Tabla, COUNT(*) AS Cantidad FROM GenJun.dbo.Clientes
UNION
SELECT 'Pedidos' AS Tabla, COUNT(*) AS Cantidad FROM GenJun.dbo.Clientes

GO



SELECT
	c.Nombre AS Cliente,
	p.PedidoID,
	p.Fecha,
	prod.Nombre AS Producto,
	dp.Cantidad,
	dp.PrecioUnitario,
	(dp.Cantidad * dp.PrecioUnitario) AS Subtotal
FROM Clientes As c
LEFT JOIN Pedidos AS p
	ON c.ClienteID = p.ClienteID
LEFT JOIN DetallesPedido AS dp  -- No funcionaba porque no habia nada en esta tabla DetallesPedido
	ON p.PedidoID = dp.PedidoID
LEFT JOIN Productos AS prod
	ON dp.ProductoID = prod.ProductoID
WHERE P.Fecha >= '2024-01-01'
ORDER BY p.Fecha DESC, p.PedidoID


-- VISTAS
-- Ahora puedes utilizar como una tabla:
SELECT 
	* 
FROM VistaResumenVentas
WHERE TotalPedidos > 0
ORDER BY MontoTotal DESC;


-- STORE PROCEDURE
-- Ejecutar el procedimiento:
EXEC spObtenerClientePorID @ClienteID = 1


-- Obtener datos de tabla
--sp_help 'Pedidos'


-- STORE PROCEDURE
-- Ejecutar el procedimiento
DECLARE @IDNuevo INT;
EXEC spInsertPedido
	@ClienteID = 1, 
	@Total = 150.00, 
	@NuevoPedidoID = @IDNuevo OUTPUT;

PRINT 'Pedido creado con ID: ' + CAST(@IdNuevo AS NVARCHAR);

-- Ver registros de todas las tablas
SELECT TOP 15 * FROM [dbo].[AuditoriaProductos]
SELECT TOP 15 * FROM [dbo].[Clientes]
SELECT TOP 15 * FROM [dbo].[DetallesPedido]
SELECT TOP 15 * FROM [dbo].[Pedidos]
SELECT TOP 15 * FROM [dbo].[Productos]

-- Contar registros de todas las tablas
SELECT 'AuditoriaProductos' AS Tabla, COUNT(*) AS 'Filas' FROM [dbo].[AuditoriaProductos]
UNION ALL
SELECT 'Clientes', COUNT(*) FROM [dbo].[Clientes]
UNION ALL
SELECT 'DetallesPedido', COUNT(*) FROM [dbo].[DetallesPedido]
UNION ALL
SELECT 'Pedidos', COUNT(*) FROM [dbo].[Pedidos]
UNION ALL
SELECT 'Productos', COUNT(*) FROM [dbo].[Productos]

-- Pruebas de Trigger
INSERT INTO [dbo].[Productos](Nombre, Categoria, Precio, Stock)
VALUES ('Galletas', 'Alimentos', 20, 100)


-- Verificar el registro a modificar
UPDATE 
--SELECT * FROM
Productos
	SET Precio = 25
WHERE ProductoID = 14


DELETE
	--SELECT * 
FROM Productos
WHERE ProductoID = 14


-- JOIN 

SELECT 
	c.Nombre AS Cliente,
	p.Fecha,
	prod.Nombre AS Producto
FROM Pedidos AS p
INNER JOIN Clientes AS c
	ON p.ClienteID = c.ClienteID
INNER JOIN DetallesPedido AS dp
	ON p.PedidoID = dp.PedidoID
INNER JOIN Productos AS prod
	ON dp.ProductoID = prod.ProductoID


-- GROUPY BY
SELECT 
	prod.Categoria,
	c.Nombre AS Cliente,
	p.PedidoID,
	prod.Nombre AS Producto
FROM Pedidos AS p
INNER JOIN Clientes AS c
	ON p.ClienteID = c.ClienteID
INNER JOIN DetallesPedido AS dp
	ON p.PedidoID = dp.PedidoID
INNER JOIN Productos AS prod
	ON dp.ProductoID = prod.ProductoID
GROUP BY prod.Categoria, c.Nombre, p.PedidoID, prod.Nombre

-- ORDER BY
SELECT
  c.Nombre AS Cliente,
  p.Fecha AS FechaPedido,
  prod.Nombre,
  p.Total
FROM Pedidos AS p
INNER JOIN Clientes AS c
	ON p.ClienteID = c.ClienteID
INNER JOIN  DetallesPedido AS dp
	ON p.PedidoID = dp.PedidoID
INNER JOIN Productos AS prod
	ON dp.ProductoID = prod.ProductoID
ORDER BY 3 DESC


-- ASC
SELECT
  c.Nombre AS Cliente,
  p.Fecha AS FechaPedido,
  prod.Nombre,
  p.Total
FROM Pedidos AS p
INNER JOIN Clientes AS c
	ON p.ClienteID = c.ClienteID
INNER JOIN  DetallesPedido AS dp
	ON p.PedidoID = dp.PedidoID
INNER JOIN Productos AS prod
	ON dp.ProductoID = prod.ProductoID
ORDER BY 3 ASC


-- Lista de pedidos (desglasados por productos) realizados después del 2025 
-- y ordenados por nombre del producto

SELECT
  c.Nombre AS Cliente,
  p.Fecha AS FechaPedido,
  prod.Nombre,
  p.Total
FROM Pedidos AS p
INNER JOIN Clientes AS c
	ON p.ClienteID = c.ClienteID
INNER JOIN  DetallesPedido AS dp
	ON p.PedidoID = dp.PedidoID
INNER JOIN Productos AS prod
	ON dp.ProductoID = prod.ProductoID
WHERE YEAR(P.Fecha) > 2025
ORDER BY 3 DESC
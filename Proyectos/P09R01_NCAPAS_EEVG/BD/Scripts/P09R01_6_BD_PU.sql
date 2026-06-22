USE Papeleria
GO

-- ===============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Creación: 20260618
-- Descripción: Pruebas Unitarias
-- P09R01_BD_EEVG: Scripts #6
-- ==============================================

-- Contar registros de todas las tablas
SELECT 'Categoria' AS Tabla, COUNT(*) AS 'Filas' FROM dbo.Categoria
UNION ALL
SELECT 'Producto', COUNT(*) FROM dbo.Producto
UNION ALL
SELECT 'Ventas', COUNT(*) FROM dbo.Venta
UNION ALL
SELECT 'VentaEstado', COUNT(*) FROM dbo.VentaEstado
UNION ALL
SELECT 'VentaProducto', COUNT(*) FROM dbo.VentaProducto
GO

-- Pruebas de Vistas
SELECT * FROM vwProductoPersonalizado
SELECT * FROM vwVentaCerrada
GO

-- Pruebas de Store Procedures
EXEC [dbo].[spObtenerCategoria] @IdCategoria = 1
GO
EXEC [dbo].[spInsertarCategoria] @Nombre = 'Oficina'
GO
EXEC [dbo].[spActualizarCategoria] @IdCategoria = 8,
								   @Nombre = 'Oficina y Escuela'
GO
EXEC [dbo].[spEliminarCategoria] @IdCategoria = 8
GO


EXEC [dbo].[spObtenerProducto] @IdProducto = 1
GO
EXEC [dbo].[spInsertarProducto] @Nombre = 'Lapiz Adhesivo Dixon 8g',
								@ImagenURL = 'https://lh3.googleusercontent.com/0w0T9_ZUyFSdI8_-qx-F_Z3WQ16Jj7WtyZObXa_Sc66qiIJWVol7y7N-B2wg5sng=w0',
								@Precio = 18,
								@Descripcion = 'Diseñado para escritura y dibujo con trazo preciso. Es una opción confiable para estudiantes, profesionales y uso en el hogar.',
								@IdCategoria = 6
GO
EXEC [dbo].[spActualizarProducto] @IdProducto = 1,
							      @Nombre = 'Lapiz Adhesivo Dixon 8g',
								  @ImagenURL = 'https://tonypapelerias.vtexassets.com/arquivos/ids/271982-1200-auto?v=638556504704330000&width=1200&height=auto&aspect=true',
								  @Precio = 20,
								  @Descripcion = 'Diseñado para escritura y dibujo con trazo preciso. Es una opción confiable para estudiantes, profesionales y uso en el hogar.',
								  @IdCategoria = 6
GO


EXEC [dbo].[spObtenerVentaEstado] @IdVentaEstado = 1
GO
EXEC [dbo].[spInsertarVentaEstado] @Nombre = 'Pendiente de pago'
GO
EXEC [dbo].[spActualizarVentaEstado] @IdVentaEstado = 6,
									 @Nombre = 'Pendiente de liquidacion'
GO
EXEC [dbo].[spEliminarVentaEstado] @IdVentaEstado = 6
GO

EXEC [dbo].[spInsertarVenta] @Total = 40, @IdVentaEstado = 2
GO
EXEC [dbo].[spObtenerVenta] @IdVenta = 1
GO
EXEC [dbo].[spActualizarVenta] @IdVenta = 1, @Total = 60, @IdVentaEstado = 1
GO

EXEC [dbo].[spInsertarVentaProducto] @IdVenta = 1, @IdProducto = 1, @Cantidad = 2, @PrecioUnitario = 20, @Total = 40
GO
EXEC [dbo].[spObtenerVentaProducto] @IdVentaProducto = 1
GO
EXEC [dbo].[spActualizarVentaProducto] @IdVentaProducto = 1, @IdVenta = 1, @IdProducto = 1, @Cantidad = 3, @PrecioUnitario = 20, @Total = 60
GO
EXEC [dbo].[spEliminarVentaProducto] @IdVentaProducto = 1
GO

EXEC [dbo].[spEliminarVenta] @IdVenta = 1
GO
EXEC [dbo].[spEliminarProducto] @IdProducto = 1
GO
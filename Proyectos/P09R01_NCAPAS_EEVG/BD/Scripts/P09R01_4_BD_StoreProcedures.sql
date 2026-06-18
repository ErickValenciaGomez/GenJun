USE Papeleria
GO

-- ===============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Creación: 20260616
-- Descripción: Create Store Procedures
-- P09R01_BD_EEVG: Scripts #4
-- ==============================================


CREATE OR ALTER PROCEDURE dbo.Obtener_Categoria
	@IdCategoria INT = NULL
AS
BEGIN
	SELECT
		IdCategoria, Nombre
	FROM dbo.Categoria
	WHERE (@IdCategoria IS NULL OR IdCategoria = @IdCategoria);
END
GO


CREATE OR ALTER PROCEDURE dbo.Insertar_Categoria
	@Nombre NVARCHAR(30)
AS
BEGIN
		--SET NOCOUNT ON;
	BEGIN TRY
		BEGIN TRANSACTION;

		IF EXISTS(SELECT 1 FROM dbo.Categoria WHERE Nombre = @Nombre)
			THROW 5001, 'Ya existe una categoría con ese nombre', 1;

		INSERT INTO dbo.Categoria(Nombre)
		VALUES (@Nombre);
		
		COMMIT TRANSACTION;
		SELECT 'Categoría insertada correctamente' AS Mensaje;
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW;
	END CATCH
END
GO

CREATE OR ALTER PROCEDURE dbo.Insertar_VentaEstado
	@Nombre NVARCHAR(30)
AS
BEGIN
		--SET NOCOUNT ON;
	BEGIN TRY
		BEGIN TRANSACTION;

		IF EXISTS(SELECT 1 FROM dbo.VentaEstado WHERE Nombre = @Nombre)
			THROW 5001, 'Ya existe un estado de venta con ese nombre', 1;

		INSERT INTO dbo.VentaEstado(Nombre)
		VALUES (@Nombre);
		
		COMMIT TRANSACTION;
		SELECT 'Estado de venta insertado correctamente' AS Mensaje;
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW;
	END CATCH
END
GO


CREATE OR ALTER PROCEDURE dbo.Insertar_Producto
	@Nombre NVARCHAR(50),
	@ImagenURL NVARCHAR(100),
	@Precio MONEY,
	@Descripcion NVARCHAR(100),
	@IdCategoria INT
AS
BEGIN
		--SET NOCOUNT ON;
	BEGIN TRY
		BEGIN TRANSACTION;

		IF EXISTS(SELECT 1 FROM dbo.Producto WHERE Nombre = @Nombre)
			THROW 5001, 'Ya existe un producto con ese nombre', 1;

		INSERT INTO dbo.Producto(Nombre, ImagenUrl, Precio, Descripcion, IdCategoria)
		VALUES (@Nombre, @ImagenUrl, @Precio, @Descripcion, @IdCategoria);
		
		COMMIT TRANSACTION;
		SELECT 'Producto insertado correctamente' AS Mensaje;
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW;
	END CATCH
END
GO

CREATE OR ALTER PROCEDURE dbo.Insertar_Venta
	@Total MONEY,
	@FechaModificacion DATETIME,
	@IdVentaEstado INT
AS
BEGIN
		--SET NOCOUNT ON;
	BEGIN TRY
		BEGIN TRANSACTION;

		--IF EXISTS(SELECT 1 FROM dbo.Venta WHERE IdCliente = @IdCliente)
		--	THROW 5001, 'Ya existe una venta asignada a este cliente', 1;

		INSERT INTO dbo.Venta(Total, FechaModificacion, IdVentaEstado)
		VALUES (@Total, @FechaModificacion, @IdVentaEstado);
		
		COMMIT TRANSACTION;
		SELECT 'Venta insertada correctamente' AS Mensaje;
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW;
	END CATCH
END


CREATE OR ALTER PROCEDURE dbo.Insertar_VentaProducto
	@IdVenta INT,
	@IdProducto INT,
	@Cantidad DECIMAL(3,3),
	@PrecioUnitario MONEY,
	@Total MONEY
AS
BEGIN
		--SET NOCOUNT ON;
	BEGIN TRY
		BEGIN TRANSACTION;

		--IF EXISTS(SELECT 1 FROM dbo.VentaProdcuto WHERE IdVenta = @IdVenta AND IdProducto = @IdProducto)
		--	THROW 5001, 'Ya existe una venta de producto con esta información', 1;

		INSERT INTO dbo.VentaProducto(IdVenta, IdProducto, Cantidad, PrecioUnitario, Total)
		VALUES (@IdVenta, @IdProducto, @Cantidad, @PrecioUnitario, @Total);
		
		COMMIT TRANSACTION;
		SELECT 'Venta de producto insertada correctamente' AS Mensaje;
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW;
	END CATCH
END



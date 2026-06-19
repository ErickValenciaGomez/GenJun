USE Papeleria
GO

-- ==============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Creación: 20260616
-- Descripción: Create Store Procedures
-- P09R01_BD_EEVG: Scripts #4
-- ==============================================

CREATE OR ALTER PROCEDURE dbo.spObtenerCategoria
	@IdCategoria INT = NULL
AS
BEGIN
	SELECT
		IdCategoria, Nombre
	FROM dbo.Categoria
	WHERE (@IdCategoria IS NULL OR IdCategoria = @IdCategoria);
END
GO

CREATE OR ALTER PROCEDURE dbo.spInsertarCategoria
	@Nombre NVARCHAR(30)
AS
BEGIN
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

CREATE OR ALTER PROCEDURE dbo.spActualizarCategoria
	@IdCategoria INT,
	@Nombre varchar(30)
AS
BEGIN
	BEGIN TRY
		BEGIN TRANSACTION;
		
		UPDATE dbo.Categoria
			SET
				Nombre = @Nombre
			WHERE IdCategoria = @IdCategoria;
		
		IF @@ROWCOUNT = 0
		BEGIN
			THROW 5002, 'No se encontró ninguna categoría con ese ID', 1;
		END

		COMMIT TRANSACTION;

		-- Opcional: mensaje controlado (NO afecta ExecuteNonQuery)
		SELECT 1 AS Ok;
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW;
	END CATCH
END
GO

CREATE OR ALTER PROCEDURE dbo.spEliminarCategoria
	@IdCategoria INT
AS
BEGIN
	SET NOCOUNT ON;
	BEGIN TRY
		BEGIN TRANSACTION;
		
		DELETE
		FROM dbo.Categoria
		WHERE IdCategoria = @IdCategoria;

		IF @@ROWCOUNT = 0
		BEGIN
			THROW 5001, 'No se encontró ningún camión con ese ID.', 1;
		END

		COMMIT TRANSACTION;
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW;
	END CATCH
END
GO


CREATE OR ALTER PROCEDURE dbo.spObtenerVentaEstado
	@IdVentaEstado INT = NULL
AS
BEGIN
	SELECT
		IdVentaEstado, 
		Nombre
	FROM dbo.VentaEstado
	WHERE (@IdVentaEstado IS NULL OR IdVentaEstado = @IdVentaEstado);
END
GO

CREATE OR ALTER PROCEDURE dbo.spInsertarVentaEstado
	@Nombre NVARCHAR(30)
AS
BEGIN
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

CREATE OR ALTER PROCEDURE dbo.spActualizarVentaEstado
	@IdVentaEstado INT,
	@Nombre varchar(30)
AS
BEGIN
	BEGIN TRY
		BEGIN TRANSACTION;
		
		UPDATE dbo.VentaEstado
			SET
				Nombre = @Nombre
			WHERE IdVentaEstado = @IdVentaEstado;
		
		IF @@ROWCOUNT = 0
		BEGIN
			THROW 5002, 'No se encontró ningun estado de venta con ese ID', 1;
		END

		COMMIT TRANSACTION;

		-- Opcional: mensaje controlado (NO afecta ExecuteNonQuery)
		SELECT 1 AS Ok;
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW;
	END CATCH
END
GO

CREATE OR ALTER PROCEDURE dbo.spEliminarVentaEstado
	@IdVentaEstado INT
AS
BEGIN
	SET NOCOUNT ON;
	BEGIN TRY
		BEGIN TRANSACTION;
		
		DELETE
		FROM dbo.VentaEstado
		WHERE IdVentaEstado = @IdVentaEstado;

		IF @@ROWCOUNT = 0
		BEGIN
			THROW 5001, 'No se encontró ningún estado de venta con ese ID.', 1;
		END

		COMMIT TRANSACTION;
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW;
	END CATCH
END
GO


CREATE OR ALTER PROCEDURE dbo.spObtenerProducto
	@IdProducto INT = NULL
AS
BEGIN
	SELECT
		IdProducto, 
		Nombre,
		ImagenURL,
		Precio,
		Descripcion,
		IdCategoria
	FROM dbo.Producto
	WHERE (@IdProducto IS NULL OR IdProducto = @IdProducto);
END
GO

CREATE OR ALTER PROCEDURE dbo.spInsertarProducto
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

CREATE OR ALTER PROCEDURE dbo.spActualizarProducto
	@IdProducto INT,
	@Nombre NVARCHAR(50),
	@ImagenURL NVARCHAR(100),
	@Precio MONEY,
	@Descripcion NVARCHAR(100),
	@IdCategoria INT
AS
BEGIN
	BEGIN TRY
		BEGIN TRANSACTION;
		
		UPDATE dbo.Producto
			SET
				Nombre = @Nombre,
				ImagenURL = @ImagenURL,
				Precio = @Precio,
				Descripcion = @Descripcion,
				IdCategoria = @IdCategoria
			WHERE IdProducto = @IdProducto;
		
		IF @@ROWCOUNT = 0
		BEGIN
			THROW 5002, 'No se encontró ningun producto con ese ID', 1;
		END

		COMMIT TRANSACTION;

		-- Opcional: mensaje controlado (NO afecta ExecuteNonQuery)
		SELECT 1 AS Ok;
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW;
	END CATCH
END
GO

CREATE OR ALTER PROCEDURE dbo.spEliminarProducto
	@IdProducto INT
AS
BEGIN
	SET NOCOUNT ON;
	BEGIN TRY
		BEGIN TRANSACTION;
		
		DELETE
		FROM dbo.Producto
		WHERE IdProducto = @IdProducto;

		IF @@ROWCOUNT = 0
		BEGIN
			THROW 5001, 'No se encontró ningún producto con ese ID.', 1;
		END

		COMMIT TRANSACTION;
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW;
	END CATCH
END
GO


CREATE OR ALTER PROCEDURE dbo.spObtenerVenta
	@IdVenta INT = NULL
AS
BEGIN
	SELECT
		IdVenta, 
		FechaCreacion,
		Total,
		FechaModificacion,
		IdVentaEstado
	FROM dbo.Venta
	WHERE (@IdVenta IS NULL OR IdVenta = @IdVenta);
END
GO

CREATE OR ALTER PROCEDURE dbo.spInsertarVenta
	@Total MONEY,
	@FechaModificacion DATETIME,
	@IdVentaEstado INT
AS
BEGIN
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
GO

CREATE OR ALTER PROCEDURE dbo.spActualizarVenta
	@IdVenta INT,
	@Total MONEY,
	@FechaModificacion DATETIME,
	@IdVentaEstado INT
AS
BEGIN
	BEGIN TRY
		BEGIN TRANSACTION;
		
		UPDATE dbo.Venta
			SET
				Total = @Total,
				FechaModificacion = @FechaModificacion,
				IdVentaEstado = @IdVentaEstado
			WHERE IdVenta = @IdVenta;
		
		IF @@ROWCOUNT = 0
		BEGIN
			THROW 5002, 'No se encontró ninguna venta con ese ID', 1;
		END

		COMMIT TRANSACTION;

		-- Opcional: mensaje controlado (NO afecta ExecuteNonQuery)
		SELECT 1 AS Ok;
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW;
	END CATCH
END
GO

CREATE OR ALTER PROCEDURE dbo.spEliminarVenta
	@IdVenta INT
AS
BEGIN
	SET NOCOUNT ON;
	BEGIN TRY
		BEGIN TRANSACTION;
		
		DELETE
		FROM dbo.Venta
		WHERE IdVenta = @IdVenta;

		IF @@ROWCOUNT = 0
		BEGIN
			THROW 5001, 'No se encontró ninguna venta con ese ID.', 1;
		END

		COMMIT TRANSACTION;
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW;
	END CATCH
END
GO


CREATE OR ALTER PROCEDURE dbo.spObtenerVentaProducto
	@IdVentaProducto INT = NULL
AS
BEGIN
	SELECT
		IdVentaProducto
		IdVenta,
		IdProducto,
		Cantidad,
		PrecioUnitario,
		Total
	FROM dbo.VentaProducto
	WHERE (@IdVentaProducto IS NULL OR IdVentaProducto = @IdVentaProducto);
END
GO

CREATE OR ALTER PROCEDURE dbo.spInsertarVentaProducto
	@IdVenta INT,
	@IdProducto INT,
	@Cantidad DECIMAL(3,3),
	@PrecioUnitario MONEY,
	@Total MONEY
AS
BEGIN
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
GO

CREATE OR ALTER PROCEDURE dbo.spActualizarVentaProducto
	@IdVentaProducto INT,
	@IdVenta INT,
	@IdProducto INT,
	@Cantidad DECIMAL(3,3),
	@PrecioUnitario MONEY,
	@Total MONEY
AS
BEGIN
	BEGIN TRY
		BEGIN TRANSACTION;
		
		UPDATE dbo.VentaProducto
			SET
				IdVenta = @IdVenta,
				IdProducto = @IdProducto,
				Cantidad = @Cantidad,
				PrecioUnitario = @PrecioUnitario,
				Total = @Total
			WHERE IdVentaProducto = @IdVentaProducto;
		
		IF @@ROWCOUNT = 0
		BEGIN
			THROW 5002, 'No se encontró ninguna venta de producto con ese ID', 1;
		END

		COMMIT TRANSACTION;

		-- Opcional: mensaje controlado (NO afecta ExecuteNonQuery)
		SELECT 1 AS Ok;
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW;
	END CATCH
END
GO

CREATE OR ALTER PROCEDURE dbo.spEliminarVentaProducto
	@IdVentaProducto INT
AS
BEGIN
	SET NOCOUNT ON;
	BEGIN TRY
		BEGIN TRANSACTION;
		
		DELETE
		FROM dbo.VentaProducto
		WHERE IdVentaProducto = @IdVentaProducto;

		IF @@ROWCOUNT = 0
		BEGIN
			THROW 5001, 'No se encontró ninguna venta con ese ID.', 1;
		END

		COMMIT TRANSACTION;
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW;
	END CATCH
END
GO
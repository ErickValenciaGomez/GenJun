USE Papeleria
GO

-- ===============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Creación: 20260618
-- Descripción: Create Table
-- P09R01_BD_EEVG: Scripts #2
-- ===============================================

-- COMMIT Y ROLLBACK
BEGIN TRANSACTION
	BEGIN TRY
		--VALIDACIONES
		IF OBJECT_ID('dbo.Categoria', 'U') IS NULL
			BEGIN
				CREATE TABLE dbo.Categoria(
					IdCategoria INT IDENTITY(1,1) CONSTRAINT PK_Categoria PRIMARY KEY,
					Nombre NVARCHAR(30) NOT NULL
				);
				PRINT 'Tabla dbo.Categoria creada correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'La tabla dbo.Categoria ya existe.'
			END
		COMMIT TRANSACTION -- CONFIRMAR CAMBIOS
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION
		THROW
	END CATCH
GO

-- COMMIT Y ROLLBACK
BEGIN TRANSACTION
	BEGIN TRY
		--VALIDACIONES
		IF OBJECT_ID('dbo.Producto', 'U') IS NULL
			BEGIN
				CREATE TABLE dbo.Producto(
					IdProducto INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Producto PRIMARY KEY,
					Nombre NVARCHAR(100) NOT NULL,
					ImagenURL NVARCHAR(200) NULL,
					Precio MONEY NOT NULL,
					Descripcion NVARCHAR(200) NULL,
					IdCategoria INT NOT NULL CONSTRAINT FK_Producto_Categoria FOREIGN KEY(IdCategoria) REFERENCES Categoria(IdCategoria)
				);
				PRINT 'Tabla dbo.Producto creada correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'La tabla dbo.Producto ya existe.'
			END
		COMMIT TRANSACTION -- CONFIRMAR CAMBIOS
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION
		THROW
	END CATCH
GO

-- COMMIT Y ROLLBACK
BEGIN TRANSACTION
	BEGIN TRY
		--VALIDACIONES
		IF OBJECT_ID('dbo.Cliente', 'U') IS NULL
			BEGIN
				CREATE TABLE dbo.Cliente(
					IdCliente INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Cliente PRIMARY KEY,
					Nombre NVARCHAR(100) NOT NULL,
					Telefono NVARCHAR(15) NULL,
					Correo NVARCHAR(100) NULL
				);
				PRINT 'Tabla dbo.Cliente creada correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'La tabla dbo.Cliente ya existe.'
			END
		COMMIT TRANSACTION -- CONFIRMAR CAMBIOS
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION
		THROW
	END CATCH
GO

-- COMMIT Y ROLLBACK
BEGIN TRANSACTION
	BEGIN TRY
		--VALIDACIONES
		IF OBJECT_ID('dbo.VentaEstado', 'U') IS NULL
			BEGIN
				CREATE TABLE dbo.VentaEstado(
					IdVentaEstado INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_VentaEstado PRIMARY KEY,
					Nombre NVARCHAR(30) NOT NULL
				);
				PRINT 'Tabla dbo.VentaEstado creada correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'La tabla dbo.VentaEstado ya existe.'
			END
		COMMIT TRANSACTION -- CONFIRMAR CAMBIOS
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION
		THROW
	END CATCH
GO


-- COMMIT Y ROLLBACK
BEGIN TRANSACTION
	BEGIN TRY
		--VALIDACIONES
		IF OBJECT_ID('dbo.Venta', 'U') IS NULL
			BEGIN
				CREATE TABLE dbo.Venta(
					IdVenta INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Venta PRIMARY KEY,
					FechaCreacion DATETIME NOT NULL CONSTRAINT DF_Venta_FechaCreacion DEFAULT GETDATE(),
					Total MONEY NOT NULL,
					FechaModificacion DATETIME NULL,
					IdVentaEstado INT NOT NULL CONSTRAINT FK_Venta_VentaEstado FOREIGN KEY REFERENCES VentaEstado(IdVentaEstado),
					IdCliente INT NOT NULL CONSTRAINT FK_Venta_Cliente FOREIGN KEY REFERENCES Cliente(IdCliente)
				);
				PRINT 'Tabla dbo.Venta creada correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'La tabla dbo.Venta ya existe.'
			END
		COMMIT TRANSACTION -- CONFIRMAR CAMBIOS
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION
		THROW
	END CATCH
GO


-- COMMIT Y ROLLBACK
BEGIN TRANSACTION
	BEGIN TRY
		--VALIDACIONES
		IF OBJECT_ID('dbo.VentaProducto', 'U') IS NULL
			BEGIN
				CREATE TABLE dbo.VentaProducto(
					IdVentaProducto INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_VentaProducto PRIMARY KEY,
					IdVenta INT NOT NULL CONSTRAINT FK_VentaProducto_Venta FOREIGN KEY REFERENCES Venta(IdVenta),
					IdProducto INT NOT NULL CONSTRAINT FK_VentaProducto_Producto FOREIGN KEY REFERENCES Producto(IdProducto),
					Cantidad DECIMAL(6,3) NOT NULL,
					PrecioUnitario MONEY NOT NULL,
					Total MONEY NOT NULL
				);
				PRINT 'Tabla dbo.VentaProducto creada correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'La tabla dbo.VentaProducto ya existe.'
			END
		COMMIT TRANSACTION -- CONFIRMAR CAMBIOS
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION
		THROW
	END CATCH
GO
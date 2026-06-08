USE GenJun
GO

-- ===============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Creación: 20260602
-- Descripción: Create Table
-- P01R01_BD_EEVG: 2 Scripts
-- ===============================================

-- COMMIT Y ROLLBACK
BEGIN TRANSACTION
	BEGIN TRY
		--VALIDACIONES
		IF NOT EXISTS (
		  SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'Productos'
		  AND TABLE_SCHEMA = 'dbo'
		)
			BEGIN
				CREATE TABLE Productos(
					ProductoID INT NOT NULL IDENTITY (1, 1),
					Nombre NVARCHAR(100) NOT NULL,
					Categoria NVARCHAR(50) NULL,
					Precio DECIMAL(10, 2) NOT NULL,
					Stock INT DEFAULT 0,
					FechaCreacion DATETIME DEFAULT GETDATE()
				)
				
				ALTER TABLE Productos
				ADD CONSTRAINT PK_Productos
				PRIMARY KEY (ProductoID)
		
				PRINT 'Tabla Productos creada correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'La tabla [dbo].[Productos] ya existe.'
			END
		COMMIT TRANSACTION -- Confirmar cambios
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
		IF NOT EXISTS (
		  SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'Clientes'
		  AND TABLE_SCHEMA = 'dbo'
		)
			BEGIN
				CREATE TABLE Clientes(
					ClienteID INT NOT NULL IDENTITY (1, 1),
					Nombre NVARCHAR(100) NOT NULL,
					Email NVARCHAR(100),
					Telefono NVARCHAR(15)
				)

				ALTER TABLE Clientes
				ADD CONSTRAINT PK_Clientes
				PRIMARY KEY (ClienteID)
		
				PRINT 'Tabla Clientes creada correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'La tabla [dbo].[Clientes] ya existe.'
			END
		COMMIT TRANSACTION -- Confirmar cambios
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
		IF NOT EXISTS (
		  SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'Pedidos'
		  AND TABLE_SCHEMA = 'dbo'
		)
			BEGIN
				CREATE TABLE Pedidos(
					PedidoID INT NOT NULL IDENTITY (1, 1),
					ClienteID INT,
					Fecha DATETIME DEFAULT GETDATE(),
					Total DECIMAL (10,2) NOT NULL,
					Estado NVARCHAR(20) DEFAULT 'Pendiente'
				)
				
				ALTER TABLE Pedidos
				ADD CONSTRAINT PK_Pedidos
				PRIMARY KEY (PedidoID)
		
				PRINT 'Tabla Pedidos creada correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'La tabla [dbo].[Pedidos] ya existe.'
			END
		COMMIT TRANSACTION -- Confirmar cambios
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
		IF NOT EXISTS (
		  SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'DetallesPedido'
		  AND TABLE_SCHEMA = 'dbo'
		)
			BEGIN
				CREATE TABLE DetallesPedido(
					DetallePedidoID INT NOT NULL IDENTITY (1, 1),
					PedidoID INT,
					ProductoID INT,
					Cantidad INT NOT NULL,
					PrecioUnitario DECIMAL (10,2) NOT NULL
				)
				
				ALTER TABLE DetallesPedido
				ADD CONSTRAINT PK_DetallesPedido
				PRIMARY KEY (DetallePedidoID)

				-- Agregar Foreign Key a tabla existente
				ALTER TABLE Pedidos
				ADD CONSTRAINT FK_Pedidos_Clientes
				FOREIGN KEY (ClienteID) REFERENCES Clientes(ClienteID)

				ALTER TABLE DetallesPedido
				ADD CONSTRAINT FK_DetallesPedido_Pedidos
				FOREIGN KEY (PedidoID) REFERENCES Pedidos(PedidoID)
				
				ALTER TABLE DetallesPedido
				ADD CONSTRAINT FK_DetallesPedido_Productos
				FOREIGN KEY (ProductoID) REFERENCES Productos(ProductoId)
				
				PRINT 'Tabla DetallesPedido creada correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'La tabla [dbo].[DetallesPedido] ya existe.'
			END
		COMMIT TRANSACTION -- Confirmar cambios
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION
		THROW
	END CATCH
GO


-- Auditoría
-- COMMIT Y ROLLBACK
BEGIN TRANSACTION
	BEGIN TRY
		--VALIDACIONES
		IF NOT EXISTS (
		  SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'AuditoriaProductos'
		  AND TABLE_SCHEMA = 'dbo'
		)
			BEGIN
				CREATE TABLE AuditoriaProductos(
				  AuditoriaID INT NOT NULL IDENTITY (1, 1),
				  ProductoID INT,
				  Accion NVARCHAR(20),
				  PrecioAnterior DECIMAL(10,2),
				  PrecioNuevo DECIMAL(10,2),
				  Usuario NVARCHAR (100),
				  Fecha DATETIME DEFAULT GETDATE()
				)
				
				ALTER TABLE AuditoriaProductos
				ADD CONSTRAINT PK_AuditoriaProductos
				PRIMARY KEY (AuditoriaID)

				PRINT 'Tabla AuditoriaProductos creada correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'La tabla [dbo].[AuditoriaProductos] ya existe.'
			END
		COMMIT TRANSACTION -- Confirmar cambios
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION
		THROW
	END CATCH
GO
USE GenJunCCR
GO

-- ===============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Modificación: 20260615
-- Descripción: Create Table
-- P07R02_BD_EEVG: Scripts #2
-- ===============================================

-- COMMIT Y ROLLBACK
BEGIN TRANSACTION
	BEGIN TRY
		--VALIDACIONES
		IF NOT EXISTS (
		  SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'Camiones' AND TABLE_SCHEMA = 'dbo'
		)
			BEGIN
				CREATE TABLE dbo.Camiones(
					IdCamion INT IDENTITY (1, 1) NOT NULL PRIMARY KEY,
					Matricula VARCHAR(50) NOT NULL,
					TipoCamion VARCHAR(50) NOT NULL,
					Modelo INT NOT NULL,
					Marca VARCHAR(50) NOT NULL,
					Capacidad INT NOT NULL,
					Kilometraje FLOAT NOT NULL,
					Disponibilidad BIT NOT NULL,
					UrlFoto VARCHAR(255) NULL
				)
		
				PRINT 'Tabla Camiones creada correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'La tabla [dbo].[Camiones] ya existe.'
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
		  SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'Choferes' AND TABLE_SCHEMA = 'dbo'
		)
			BEGIN
				CREATE TABLE dbo.Choferes(
					IdChofer INT IDENTITY(1, 1) NOT NULL PRIMARY KEY,
					Nombre VARCHAR(100) NOT NULL,
					ApPaterno VARCHAR(100) NOT NULL,
					ApMaterno VARCHAR(100) NOT NULL,
					Telefono VARCHAR(15) NOT NULL,
					FechaNacimiento DATE NOT NULL,
					Licencia VARCHAR(50) NOT NULL,
					UrlFoto VARCHAR(255) NULL,
					Disponibilidad BIT NOT NULL,
					FechaRegistro DATETIME NOT NULL CONSTRAINT DF_Choferes_FechaRegistro DEFAULT GETDATE()
				);
		
				PRINT 'Tabla Choferes creada correctamente.';
			END
		ELSE
			BEGIN
				PRINT 'La tabla [dbo].[Choferes] ya existe.';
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
		  SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'Rutas' AND TABLE_SCHEMA = 'dbo'
		)
			BEGIN
				CREATE TABLE dbo.Rutas(
					IdRuta INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
					IdChofer INT NOT NULL,
					IdCamion INT NOT NULL,
					Origen VARCHAR(200) NOT NULL,
					Destino VARCHAR(200) NOT NULL,
					FechaSalida DATETIME NOT NULL,
					FechaLlegada DATETIME NOT NULL,
					ATiempo BIT NOT NULL,
					Distancia FLOAT NOT NULL,
					FechaRegistro DATETIME NOT NULL CONSTRAINT DF_Rutas_FechaRegistro DEFAULT GETDATE(),
					CONSTRAINT FK_Rutas_Choferes FOREIGN KEY (IdChofer) REFERENCES Choferes(IdChofer),
					CONSTRAINT Fk_Rutas_Camiones FOREIGN KEY (IdCamion) REFERENCES Camiones(IdCamion)
				);
		
				PRINT 'Tabla Rutas creada correctamente.'
			END
		ELSE
			BEGIN
				PRINT 'La tabla [dbo].[Rutas] ya existe.'
			END
		COMMIT TRANSACTION -- Confirmar cambios
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION
		THROW
	END CATCH
GO
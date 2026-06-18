USE GenJunCCR
GO

-- ===============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Modificación: 20260615
-- Descripción: Pruebas Unitarias
-- P07R02_BD_EEVG: Scripts #6
-- ==============================================

-- Contar registros de todas las tablas
SELECT 'Camiones' AS Tabla, COUNT(*) AS 'Filas' FROM [dbo].[Camiones]
UNION ALL
SELECT 'Choferes', COUNT(*) FROM [dbo].[Choferes]
UNION ALL
SELECT 'Rutas', COUNT(*) FROM [dbo].[Rutas]
GO

-- Pruebas de Vistas
SELECT * FROM VWCamiones
SELECT * FROM VWChoferes
SELECT * FROM VWRutas
GO

-- Ejecutar Store Procedures
EXEC [dbo].[Select_Camion] @Matricula = 'ABC-1234' 
GO

EXEC [dbo].[Insert_Camion] @Matricula = 'Matricula11',
                           @TipoCamion = 'TipoCamion11',
                           @Modelo = 2025,
                           @Marca = 'Marca 11',
                           @Capacidad = 11,
                           @Kilometraje = 11000,
                           @Disponibilidad = 1,
                           @UrlFoto = 'http://example.com/fotos/camion11.jpg'
GO


EXEC [dbo].[Update_Camion] @IdCamion = 11,
                           @Matricula = 'Matricula11',
                           @TipoCamion = 'TipoCamion11',
                           @Modelo = 2025,
                           @Marca = 'Marca 11',
                           @Capacidad = 11,
                           @Kilometraje = 11000,
                           @Disponibilidad = 0,
                           @UrlFoto = 'http://example.com/fotos/camion11.jpg'
GO

EXEC [dbo].[Delete_Camion] @IdCamion = 11
GO

EXEC [dbo].[Select_Chofer] @Disponibilidad = 0
GO

EXEC [dbo].[Insert_Chofer] @Nombre = 'Nombre11',
                           @ApPaterno = 'ApPaterno11',
                           @ApMaterno = '@ApMaterno11',
                           @Telefono = '0000000011',
                           @FechaNacimiento = '2011-11-11',
                           @Licencia = 'Licencia11',
                           @Disponibilidad = 1,
                           @UrlFoto = 'http://example.com/fotos/chofer11.jpg'
GO

EXEC [dbo].[Update_Chofer] @IdChofer = 11,
                           @Nombre = 'Nombre11',
                           @ApPaterno = 'ApPaterno11',
                           @ApMaterno = '@ApMaterno11',
                           @Telefono = '0000000011',
                           @FechaNacimiento = '2011-11-11',
                           @Licencia = 'Licencia11',
                           @Disponibilidad = 0,
                           @UrlFoto = 'http://example.com/fotos/chofer11.jpg'
GO

EXEC [dbo].[Delete_Chofer] @IdChofer = 11
GO


EXEC [dbo].[Select_Ruta] @IdRuta = 10 
GO

EXEC [dbo].[Select_Rutas_Detalle]
GO

EXEC [dbo].[Insert_Ruta] @IdChofer = 5,
                         @IdCamion = 9,
                         @Origen = 'Origen11',
                         @Destino = 'Destino11',
                         @FechaSalida = '2011-11-11 11:11:11',
                         @FechaLlegada = '2011-11-11 23:11:11',
                         @ATiempo = 1,
                         @Distancia =  111
GO

EXEC [dbo].[Update_Ruta] @IdRuta = 11,
                         @IdChofer = 5,
                         @IdCamion = 9,
                         @Origen = 'Origen11',
                         @Destino = 'Destino11',
                         @FechaSalida = '2011-11-11 11:11:11',
                         @FechaLlegada = '2011-11-11 23:11:11',
                         @ATiempo = 0,
                         @Distancia =  111
GO

EXEC [dbo].[Delete_Ruta] @IdRuta = 11
GO


EXEC [dbo].[Existe_Licencia] @Licencia = 'LIC-A-54321'
GO

EXEC [dbo].[Existe_Matricula] @Matricula = 'PQR-1122'
GO

EXEC [dbo].[Listar_Camiones] @Disponibilidad = 1
GO

EXEC [dbo].[Obtener_Camion_ID] @IdCamion = 3
GO


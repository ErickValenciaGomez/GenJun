USE GenJunCCR
GO

-- ===============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Creación: 20260610
-- Descripción: Pruebas Unitarias
-- P07R01_BD_EEVG: Scripts #6
-- ==============================================

-- Contar registros de todas las tablas
SELECT 'Camiones' AS Tabla, COUNT(*) AS 'Filas' FROM [dbo].[Camiones]
UNION ALL
SELECT 'Choferes', COUNT(*) FROM [dbo].[Choferes]
UNION ALL
SELECT 'Rutas', COUNT(*) FROM [dbo].[Rutas]


-- Pruebas de Vistas
SELECT * FROM VWCamiones
SELECT * FROM VWChoferes
SELECT * FROM VWRutas


-- Prueba de Store Procedures

EXEC [dbo].[Delete_Camion] @IdCamion = NULL GO
EXEC [dbo].[Delete_Chofer] @IdChofer = NULL GO
EXEC [dbo].[Delete_Ruta] @IdRuta = NULL GO
EXEC [dbo].[Existe_Licencia] @Licencia = NULL GO
EXEC [dbo].[Existe_Matricula] @Matricula = NULL GO
EXEC [dbo].[Insert_Camion] @Matricula = NULL, @TipoCamion = NULL, @Modelo = NULL, @Marca = NULL, @Capacidad = NULL, @Kilometraje = NULL, @Disponibilidad = NULL, @UrlFoto = NULL GO
EXEC [dbo].[Insert_Chofer] @Nombre = NULL, @ApPaterno = NULL, @ApMaterno = NULL, @Telefono = NULL, @FechaNacimiento = NULL, @Licencia = NULL, @Disponibilidad = NULL, @FechaRegistro = NULL GO
EXEC [dbo].[Insert_Ruta] @IdChofer = NULL, @IdCamion = NULL, @Origen = NULL, @Destino = NULL, @FechaSalida = NULL, @FechaLlegada = NULL, @ATiempo = NULL, @Distancia = NULL, @FechaRegistro = NULL GO
EXEC [dbo].[Listar_Camiones] @Disponibilidad = NULL GO
EXEC [dbo].[Obtener_Camion_ID] @IdCamion = NULL GO
EXEC [dbo].[Select_Camion] @Matricula = NULL GO
EXEC [dbo].[Select_Chofer] @Disponibilidad = NULL GO
EXEC [dbo].[Select_Ruta] @IdRuta = NULL GO
EXEC [dbo].[Select_Rutas_Detalle]  GO


SELECT 
    SCHEMA_NAME(p.schema_id) as SchemaNombre,
    p.name AS NombreProcedimiento,
    -- Concatenamos el comando EXEC con el nombre y sus parámetros
    'EXEC ' + QUOTENAME(SCHEMA_NAME(p.schema_id)) + '.' + QUOTENAME(p.name) + ' ' +
    ISNULL(STUFF((
        SELECT ', ' + param.name + ' = ' + 
            CASE 
                -- Si el parámetro es de salida (OUTPUT), lo especificamos
                WHEN param.is_output = 1 THEN param.name + ' OUTPUT'
                -- De lo contrario, dejamos un marcador de posición para el valor
                ELSE 'NULL' 
            END
        FROM sys.parameters AS param
        WHERE param.object_id = p.object_id
        FOR XML PATH(''), TYPE).value('.', 'NVARCHAR(MAX)'), 1, 2, ''), '') + ' GO' AS QueryEjecucion
FROM 
    sys.procedures AS p
ORDER BY 
    p.name;


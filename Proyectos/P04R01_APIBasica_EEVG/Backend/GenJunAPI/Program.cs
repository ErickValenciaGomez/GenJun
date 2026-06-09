using Microsoft.AspNetCore.Builder; // Importa el espacio de nombres principal para construir aplicaciones web en ASP.NET Core.

// Inicializa un constructor de la aplicación web (WebApplicationBuilder).
// Este objeto se encarga de configurar los servicios, la configuración del proyecto (appsettings.json) y el entorno.
var builder = WebApplication.CreateBuilder(args);

// Agrega los servicios necesarios para explorar y documentar las APIs de la aplicación.
// Es fundamental si planeas usar herramientas como Swagger/OpenAPI para generar documentación automática.
builder.Services.AddEndpointsApiExplorer();

// Agrega los servicios del sistema de Controladores al contenedor de dependencias (IoC).
// Esto le permite a la aplicación reconocer, instanciar y manejar las clases que heredan de 'ControllerBase'.
builder.Services.AddControllers();

// Construye la aplicación web (WebApplication) utilizando la configuración definida en el 'builder'.
// A partir de este punto, se pasa de configurar servicios a configurar el "Middleware" (el ciclo de vida de las peticiones).
var app = builder.Build();

// Agrega el middleware de autorización a la tubería (pipeline) de HTTP.
// Permite proteger tus endpoints y controladores asegurando que solo usuarios con permisos puedan acceder a ellos.
app.UseAuthorization();

// Escanea la aplicación en busca de controladores y mapea sus rutas (mapeo de atributos como [Route("api/[controller]")]).
// Esto conecta las URLs entrantes con las acciones (métodos) correctas dentro de tus controladores.
app.MapControllers();

// Pone en marcha la aplicación web. 
// Bloquea el hilo actual y se queda escuchando de forma activa las peticiones HTTP entrantes (por defecto en los puertos 5000/5001 o 7000+).
app.Run();
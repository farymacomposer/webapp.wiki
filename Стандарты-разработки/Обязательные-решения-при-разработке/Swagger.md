# Библиотеки
- [Swashbuckle.AspNetCore](https://www.nuget.org/packages/Swashbuckle.AspNetCore) - основной пакет
- [DateOnlyTimeOnly.AspNet.Swashbuckle](https://www.nuget.org/packages/DateOnlyTimeOnly.AspNet.Swashbuckle) - пакет для корректной работы с `DateOnly` и `TimeOnly`  
конфигурация: `options.UseDateOnlyTimeOnlyStringConverters();`


# Конфигурация и маршрутизация

```csharp
public static class SwaggerExtensions
{
    public static IServiceCollection ConfigureSwagger(this IServiceCollection services, IWebHostEnvironment environment) => services.AddSwaggerGen(options =>
    {
        options.SwaggerDoc("v1", new OpenApiInfo
        {
            Title = environment.ApplicationName,
            Version = "v1",
            Description = "API <Название системы>",   // TODO: Указать название системы
            Contact = new OpenApiContact              // TODO: Если необходимо, указать контактные данные
            {
                Name = "Name",
                Url = new Uri("https://example.com"),
                Email = "email@example.com"
            }
        });

        // Добавление XML-документации
        foreach (Assembly assembly in AppDomain.CurrentDomain.GetAssemblies()
            .Where(x => x.GetName().Name?.StartsWith("Evraz") ?? false))    // Проекты должны соответствовать правилу именования
        {
            string xmlPath = Path.Combine(AppContext.BaseDirectory, $"{assembly.GetName().Name}.xml");
            if (File.Exists(xmlPath))
            {
                options.IncludeXmlComments(xmlPath, includeControllerXmlComments: true);
            }
        }

        // Решает конфликты схем
        options.CustomSchemaIds(x => x.FullName);
    });

    public static void UseSwagger(this WebApplication app)
    {
        if (app.Environment.IsDevelopment())    // TODO: В dev среде необходимо задать переменную окружения: "ASPNETCORE_ENVIRONMENT": "Development"
        {
            app.UseSwagger(x => x.RouteTemplate = "api/swagger/{documentname}/swagger.json");
            app.UseSwaggerUI(options =>
            {
                options.SwaggerEndpoint("/api/swagger/v1/swagger.json", $"{app.Environment.ApplicationName} API v1");
                options.RoutePrefix = "api/swagger";
            });
        }
    }
}
```

```csharp
// Пример использования
static async Task Main(string[] args)
{
    WebApplicationBuilder builder = WebApplication.CreateBuilder(args);
    builder.Services.ConfigureSwagger(builder.Environment);    // Конфигурация

    WebApplication app = builder.Build();
    app.UseSwagger();    // Маршрутизация
}
```

- Для генерации XML-документации, в проектах должен быть добавлен параметр
```xml
<PropertyGroup>
    <GenerateDocumentationFile>true</GenerateDocumentationFile>
</PropertyGroup>
```


# Конечные точки

- Обязательно наличие тега `summary`
- Обязательно наличие тега `param`, если параметр является скалярным типом
- Обязательно наличие возможных кодов ответа, заданных с помощью атрибута `ProducesResponseType`
- Для возвращаемых значений
  - Обязательно использовать DTO
  - Обязательно использовать типизированный `ActionResult<TValue>`
- Тег `remarks` использовать для описания неочевидных случаев
```csharp
/// <summary>
/// Получить пользователя по Email
/// </summary>
/// <param name="email">Email пользователя</param>
[HttpGet]
[Route(nameof(GetUserByEmail))]
[ProducesResponseType(StatusCodes.Status200OK)]
[ProducesResponseType(StatusCodes.Status404NotFound)]
[ProducesResponseType(StatusCodes.Status400BadRequest)]
public async Task<ActionResult<GetUserByEmailResponse>> GetUserByEmail(string email)
{
    // ...
}
```


# Настройки запуска launchSettings

- В `launchSettings.json` нужно указать `"launchUrl": "api/swagger"`

```json
{
  "profiles": {
    "profile": {
      "launchUrl": "api/swagger"
    }
  }
}
```
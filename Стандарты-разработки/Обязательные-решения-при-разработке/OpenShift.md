```csharp
static class Program
{
    static async Task Main(string[] args)
    {
        // Для отслеживания аварийного завершения процесса
        AppDomain.CurrentDomain.UnhandledException += (_, e) =>
        {
            Console.WriteLine("Критическая ошибка" + (e.ExceptionObject as Exception)?.ToString());
            Environment.Exit(1);
        };

        WebApplicationBuilder builder = WebApplication.CreateBuilder(new WebApplicationOptions
        {
            Args = args,
            // Для корректного поиска локальных файлов проекта
            ContentRootPath = Path.GetDirectoryName(Assembly.GetEntryAssembly()!.Location),
        });

        // ...
    }
}
```
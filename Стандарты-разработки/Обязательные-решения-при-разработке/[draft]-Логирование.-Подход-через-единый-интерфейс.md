> Краткая ремарка.
>
> В данной статье описаны базовые принципы для объединения практик логирования событий к единому стилю.
>
> Данный паттерн логирования позволяет ускорить процесс ревью кода, отделяет приложение от систем логирования и настроек этих систем, позволяет не акцентировать внимание на знании конкретного пакета логирования
>
> Боле подробные и конкретные практики описываются в других статьях

[[_TOC_]]

# Принцип единообразия

Данный принцип позволяет не зависеть приложениям и программам от конкретной библиотеки или пакета реализующий ведение журналов (логирование)
Вместо широкого многообразия пакетов сообщество dotnet пришло к соглашению что нужно использовать один единый для всех абстрактный интерфейс и абстрактный механизм логирования. Корпорация Microsoft предложило сообществу наилучшее решение на данный момент - пакет `Microsoft.Extensions.Logging` и подчиненный пакет `Microsoft.Extensions.Logging.Abstractions`.

Единым интерфейсом для логирования в новых проектах является интерфейс `ILogger` поставляемый вместе с пакетом `Microsoft.Extensions.Logging.Abstractions`. Для создания логгеров с интерфейсом `ILogger` необходимо использовать интерфейс `ILoggerFactory` из того же пакета абстракций.

# Использование универсального логгера
В большинстве мест ваших классов Вам достаточно использовать интерфейс `ILogger` и метод `ILogger.Log`.  
Для вашего удобства пакет включает соответствующие для каждого уровня логирования методы расширяющие над `ILogger.Log`, например, `ILogger.LogInformation(string message, params object[] args)`. Методы расширения более читаемые и требуют меньше аргументов, так как большую часть аргументов для ILogger.Log уже определяют сами.

Вы можете объявлять ваши поля классов как через тип `ILogger`, так и через тип `ILogger<T>`
```cs
private readonly ILogger _logger;
/*or*/
private readonly ILogger<MinimalClimateController> _logger;
```

Для регистрации событий используйте метод `Log` или один из соответствующих методов расширения
```cs
_logger.LogInformation("Temperature is decreased by {Delta}. Current Temperature is {Temp} now", temperatureDelta, Temperature);
/*...*/
_logger.LogError("Temperature is not decreased by {Delta}, Temperature is not low {Minimal} yet", temperatureDelta, MinimalTemperature);
```
НАСТОЯТЕЛЬНО рекомендую использовать запись сообщение через форматирование `"{ArgName}"` а не интерполяцию строк `$"{arg1}"`.
Проблема интерполяции в том что метод логирования получает уже готовую собранную строку и не позволяет реализовать все возможности реализующих интерфейс классов обработать шаблон сообщений.

```cs
// Good
_logger.LogInformation("Temperature is decreased by {Delta}. Current Temperature is {Temp} now", temperatureDelta, Temperature);

// Very bad
_logger.LogInformation($"Temperature is decreased by {temperatureDelta}. Current Temperature is {Temperature} now");

// No good
_logger.LogInformation("Temperature is decreased by {0}. Current Temperature is {1} now", temperatureDelta, Temperature);
```

>Поскольку Вы используете абстрактный механизм, никогда не будет уверенности в том, что подключенный к нему ранее пакет не будет заменен на другой, или заменены настройки подключенного пакета.
Например _Serilog_ передает сообщение о событии в двух форматах: шаблон и аргументы, или уже готовое сообщение, в зависимости от того использовался шаблон сообщения или была получена готовая строка.
В продолжении, шаблонны сообщений улучшают статистику, собранную по журналам и способствуют вычленению характеристик, без необходимости аналитикам вновь выдумывать шаблоны или регулярные выражения.

# ILogger<T> и ILogger. Категоризация журналов

ILogger является базовым интерфейсом для `ILogger<T>` и в большинстве случаем его реализующие классы не ответственные за выделения категории журнала событий.
Напротив `ILogger<T>` ясно указывает что реализующие классы должны установить категорию журнала согласно типу `T`

Журналы разделенные на категории более понятны и читаемы за счет четкой структуры, а совпадение имени категории с полным именем типа позволяют ясно осознавать источник событий. Каждый пакет логирования по-своему обрабатывает данную особенность, но в целом результат почти одинаков.

# Создание объектов логирования

## Абстрактная фабрика ILoggerFactory

Настоятельно не рекомендуется создавать логгеры без фабрики.  
Фабрики реализующие интерфейс `ILoggerFactory` подготавливают множество характеристик в зависимости от контекста прежде чем передать их в свой логгер. Лучше ответственность по созданию объектов `ILogger` оставить на фабрики.

## Универсальная фабрика LoggerFactory

пакет `Microsoft.Extensions.Logging` предоставляет нам универсальную фабрику `LoggerFactory` поддерживающий множество универсальных провайдеров `ILoggerProvider`. Подавляюще большинство пакетов логирования, такие как _Serilog_, _Log4Net_ или _NLog_ уже реализовали мосты между собственными логгерами и универсальным `ILogger` через пакеты расширения предпосылают выраженные в классах-провайдерах.
Вам достаточно использовать пакет логирования и пакет расширение, а также по необходимости пакеты модулей для логирования.
```xml
<ItemGroup>
    <PackageReference Include="Microsoft.Extensions.Logging" Version="7.0.0" />
    <PackageReference Include="Microsoft.Extensions.Logging.Abstractions" Version="7.0.0" />
    <PackageReference Include="Serilog.Extensions.Logging" Version="3.1.0" />
    <PackageReference Include="Serilog.Sinks.Console" Version="4.1.0" />
</ItemGroup>
```
Для того чтобы создать фабрику вам достаточно вызвать фабричный метод LoggerFactory.Create
```cs
ILoggerFactory loggerFactory = LoggerFactory.Create(builder => builder
    .AddSerilog( // from Serilog.Extensions.Logging pack
        new Serilog.LoggerConfiguration()
        .WriteTo.Console() //from Serilog.Sinks.Console pack
        .CreateLogger()) /* auto using Serilog loggers */);
```
И создать логгер по требованию
```cs
ClimateController controller = new MinimalClimateController(
	MINIMAL,
	loggerFactory.CreateLogger<MinimalClimateController>()/* auto Adding Serilog Provider to logger */);
```

# DI, Инверсия зависимостей

Для регистрации служб конкретного пакета логирования в `IHost` и автоматического включения в провайдеры необходимо сконфигурировать универсальный логгер
```cs
Host.CreateDefaultBuilder()
	.ConfigureLogging((ctx, builder) => builder
		.AddSerilog(new Serilog.LoggerConfiguration()
		.WriteTo.Console() //from Serilog.Sinks.Console pack
		.CreateLogger())
);
```

И использовать его в публичных конструкторах классов-сервисов через интерфейс `ILogger<T>`.  
**Будьте внимательны!** DI не поддерживает конструкторы с аргументами типа `ILogger`, **только** `ILogger<T>`
```cs
internal class MinimalClimateController : ClimateController
{
    public int MinimalTemperature { get; set; }
    readonly ILogger _logger;
    public MinimalClimateController(int minimalTemperature, ILogger<MinimalClimateController> logger) : base((ILogger)logger)
    {
        MinimalTemperature = minimalTemperature;
        _logger = logger;
    }
}
```

Если Вам необходимо создать класс внутри сервиса и передать ему логгер, то вы можете:
- У вызываемого класса реализовать защищенный конструктор принимающий `ILogger` и передать ему логгер как `ILogger`
  ```cs
  public MinimalClimateController(int minimalTemperature, ILogger<MinimalClimateController> logger) : base((ILogger)logger) {}
  ```
- Или получить фабрику `ILoggerFactory` и создать с ее помощью необходимый логгер
  ```cs
  public MinimalClimateController(int minimalTemperature, ILoggerFactory loggerFactory) : base(loggerFactory.CreateLogger<ClimateController>()) {}
  ```

# Пример

В этом разделе представлен полный код и пример работы приложения.  
Код помещен в один файл Program.cs

Program.cs
```cs
namespace LoggingExampleConsoleApp
{
	using LoggingExampleConsoleApp.Controls;

	using Microsoft.Extensions.Hosting;
	using Microsoft.Extensions.Logging; // from Microsoft.Extensions.Logging pack

	using Serilog; // with Serilog.Extensions.Logging pack

	internal class Program
	{ 

		const string OK = "ok";
		const int MINIMAL = -5;
		static void Main()
		{
			ILoggerFactory loggerFactory = LoggerFactory.Create(builder => builder
				.AddSerilog(new Serilog.LoggerConfiguration()
					.WriteTo.Console() //from Serilog.Sinks.Console pack
					.CreateLogger()) /* auto using Serilog loggers */);

			/// Simple code for example
			ClimateController controller = new MinimalClimateController(
				 MINIMAL,
				 loggerFactory.CreateLogger<MinimalClimateController>()/* auto Adding Serilog Provider to logger */);
			string? command;
			do
			{
				Console.Write("DELTA: ");
				command = Console.ReadLine();
				if (command is not null)
				{
					var args = command.Split(' ');
					var mode = args[0].ToLower();
					var delta = int.Parse(args[1]);
					switch (mode)
					{
						case "high":
							controller.IncreaseTemperature(delta);
							break;
						case "low":
							controller.DecreaseTemperature(delta);
							break;
					}
				}
				Console.WriteLine($"Current temperature is {controller.Temperature}");
			} while (command is not (OK or null));
		}
	}
}

//Пример который может быть в другом файле или сборке, все что нужно данному классу это пакет абстракций
namespace LoggingExampleConsoleApp.Controls
{
	using Microsoft.Extensions.Logging; // from Microsoft.Extensions.Logging.Abstractions pack
	internal class ClimateController
	{
		private readonly ILogger _logger;

		public ClimateController(ILogger<ClimateController> logger)
			// NOT USE ILogger logger - DI not supported ILogger for .ctor, USE ONLY ILogger<T>
			// DI поддерживает только ILogger<T>
		{
			_logger = logger; // ILogger<T> наследует ILogger
		}

		protected ClimateController(ILogger logger)
			// DI не может получить доступ к этому конструктору, но побочные классы могут передать свой логгер
		{
			_logger = logger; // ILogger<T> наследует ILogger
		}

		public int Temperature { get; private set; }
		public virtual void IncreaseTemperature(int temperatureDelta)
		{
			Temperature += temperatureDelta;
			_logger.LogInformation("Temperature is increased by {Delta}. Current Temperature is {Temp} now", temperatureDelta, Temperature);
		}

		public virtual void DecreaseTemperature(int temperatureDelta)
		{
			Temperature -= temperatureDelta;
			_logger.LogInformation("Temperature is decreased by {Delta}. Current Temperature is {Temp} now", temperatureDelta, Temperature);
		}
	}

	internal class MinimalClimateController : ClimateController
	{
		public int MinimalTemperature { get; set; }
		readonly ILogger _logger;
		public MinimalClimateController(int minimalTemperature, ILogger<MinimalClimateController> logger) : base((ILogger)logger)
		{
			MinimalTemperature = minimalTemperature;
			_logger = logger;
		}

		public override void DecreaseTemperature(int temperatureDelta)
		{
			if (Temperature - temperatureDelta >= MinimalTemperature)
				base.DecreaseTemperature(temperatureDelta);
			else
				_logger.LogError("Temperature is not decreased by {Delta}, Temperature is not low {Minimal} yet", temperatureDelta, MinimalTemperature);
		}
	}
}
```

![image.png](/.attachments/csharp/image-f1b92f85-36c6-4c02-8ff1-f5d973fa2d28.png)
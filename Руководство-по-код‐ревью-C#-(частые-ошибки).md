# Архитектура и дизайн методов

### Неправильная регистрация сервисов в IoC контейнере, когда HostedService должен быть доступен как Singleton, через внедрение зависимостей
```csharp
// Неправильно
services.AddScoped<IStationService, StationService>();
services.AddSingleton<IHostedService, StationService>();

// Правильно
services.AddSingleton<IStationService, StationService>();
services.AddHostedService(provider => provider.GetRequiredService<IStationService>());
```

### Возврат `null`, вместо пустой коллекции
```csharp
// Неправильно
public IEnumerable<string>? GetHeaders()
{
    return null;
}

// Правильно
public IEnumerable<string> GetHeaders()
{
    // Любой вариант, в зависимости от ситуации
    return new List<string>();
    return Array.Empty<string>();
    return Enumerable.Empty<string>();
}
```

### Возврат коллекции, c `null` элементами
```csharp
// Неправильно
public IList<string?> GetHeaders();

// Правильно
public IList<string> GetHeaders();    // В коллекцию не должны попадать `null` элементы, что бы потом их не пришлось фильтровать
```

### Проверка передаваемых аргументов в вызове метода, а не в методе
```csharp
// Неправильно
Entity entity = await repository.GetEntityById(id ?? throw new InvalidOperationException("Сообщение"));

// Правильно
Entity entity = await repository.GetEntityById(id);

public Entity GetEntityById(int? id)
{
    ArgumentNullException.ThrowIfNull(id);
}
```

### Если возврат `null` из метода, является исключением, то исключение нужно кидать в методе, а не в клиентском коде
```csharp
// Неправильно
Entity entity = await repository.GetEntityById(id) ?? throw new InvalidOperationException("Сообщение");

public Entity? GetEntityById(int id)
{
}

// Правильно
Entity entity = await repository.GetEntityById(id);

public Entity GetEntityById(int id)
{
    throw new NotFoundException("Сообщение");
}
```

### Использование интерфейса коллекции внутри метода, вместо реализации
```csharp
// Неправильно
IList<int> items = new List<int>();

// Правильно
List<int> items = new List<int>();
```


# LINQ

### Использование `Skip().Take()`, вместо `Chunk()`
```csharp
// Неправильно
int i = 0;
while (i < items.Count)
{
    Item[] batch = items
        .Skip(i)
        .Take(batchSize)
        .ToArray();
    // ...
    i += batchSize;
}

// Правильно
foreach (Item[] batch in items.Chunk(batchSize))
{
    // ...
}
```

### Использование `Where().Count() == Count`, вместо `All()`
```csharp
// Неправильно
if (items.Where(x => x.IsSelected).Count() == items.Count)

// Правильно
if (items.All(x => x.IsSelected))
```

### Использование методов `Union()`, `Except()`, `Intersect()`, `Distinct()`, `SequenceEqual()`,  
при работе с пользовательским типом данных,  
для которого не переопределены методы `Equals()` и `GetHashCode()` или не реализован интерфейс `IEquatable<T>`
```csharp
return items1
    .Union(items2)    // Необходимо проверить тип, с которым работает Union()
    .ToArray();
```

### Использование `Distinct()`, после `Union()`
```csharp
long[] total = items1
    .Select(x => x.Id)
    .Union(items2.Select(x => x.Id))
    .Distinct()    // Лишний Distinct()
    .ToArray();
```

### Лишний `ToArray()` или `ToList()`
```csharp
Item[] items = await GetItems(id);

return new Message { Items = items.ToArray() };    // Лишний ToArray() - повторное создание массива из уже существующего


foreach(Item item in items.Where(x => numbers.Contains(x.Number)).ToList())    // Лишний ToList()
{
}
```

# Entity Framework

### Использование синхронных методов материализации, вместо асинхронных
```csharp
// Неправильно
List<Entity> items = context.Table.ToList();

// Правильно
List<Entity> items = await context.Table.ToListAsync();
```

### Удаление сущностей в цикле
```csharp
// Неправильно
foreach (Entity item in items)
{
    context.Remove(item);
}

// Правильно
context.RemoveRange(items);
```

### Удаление сущностей с загрузкой в контекст, когда в этом нет необходимости
```csharp
// Неправильно
IQueryable<Entity> items = context.Table.Where(x => x.State == state);
context.RemoveRange(items);

// Правильно
await context.Table
    .Where(x => x.State == state)
    .ExecuteDeleteAsync();
```

### Лишняя материализация при удалении элементов
```csharp
List<Entity> items = await context.Table
    .Where(x => x.State == state)
    .ToListAsync();    // Лишний ToListAsync()

context.RemoveRange(items);
```

### Лишний вызов `Attach` или установка `State = EntityState.Modified`, у сущности, которая была загружена в контекст
```csharp
Entity? entity = await context.Table.FirstOrDefaultAsync(x => x.Id == id);
if (entity is not null)
{
    // ... изменение сущности
    context.Table.Attach(entity);                          // Лишний вызов Attach
    context.Entry(entity).State = EntityState.Modified;    // Лишняя установка State
}
```

### Вызов `SaveChangesAsync()` после каждого действия
```csharp
IQueryable<Entity> items = context.Table.Where(x => x.State == state); 
context.RemoveRange(items);
await context.SaveChangesAsync();    // Лишний SaveChangesAsync()

Entity? entity = await context.Table.FirstOrDefaultAsync(x => x.Id == id);
context.Remove(entity);
await context.SaveChangesAsync();    // Если операции могут быть выполнены в любом порядке, то достаточного одного вызова
```

### Выполнение фильтрации на стороне приложения, а не БД
```csharp
// Неправильно
Entity[] result = await context.Table.ToArrayAsync();

return result
    .Where(x => numbers.Any(y => y == x.Number))
    .ToArray();

// Правильно
Entity[] result = await context.Table
    .Where(x => numbers.Any(y => y == x.Number))
    .ToArrayAsync();

return result;
```

### Использование `AddAsync()` и `AddRangeAsync()`, вместо `Add` и `AddRange()`, если не используется `SqlServerValueGenerationStrategy.SequenceHiLo`
```csharp
// Неправильно
await context.AddAsync(entity);

// Правильно
context.Add(entity);
```

### Лишний `try catch` и вызов `RollbackAsync()`
```csharp
await using IDbContextTransaction transaction = await context.Database.BeginTransactionAsync();
// Все что ниже - лишнее, если возникнет исключение, транзакция откатится автоматически
try
{
}
catch (Exception)
{
    await transaction.RollbackAsync();
}
```


# Общие

### Объединение строк с помощью оператора `+`, вместо [литералов необработанных строк](https://learn.microsoft.com/ru-ru/dotnet/csharp/language-reference/tokens/raw-string)
```csharp
// Неправильно
context.Database.ExecuteSqlRawAsync("select * from uzdt.addfactorywagon("
    + "@p_wagonid, "
    + "@p_tracksectionid, "
    + "@p_netweight, "
    + "@p_grossweight); ");

// Правильно
context.Database.ExecuteSqlRawAsync("""
    select *
    from uzdt.addfactorywagon(
          @p_wagonid
        , @p_tracksectionid
        , @p_netweight
        , @p_grossweight);
    """);
```

### Использование `Replace()`, вместо `CultureInfo.InvariantCulture`
- приведение к строке
```csharp
// Неправильно
return value.ToString().Replace(',', '.');

// Правильно
return value.ToString(CultureInfo.InvariantCulture);
```
- парсинг строки
```csharp
// Неправильно
if (CultureInfo.CurrentCulture.NumberFormat.CurrencyDecimalSeparator == ",")
{
    return Convert.ToDouble(value.Replace('.', ','));
}

// Правильно
return Convert.ToDouble(value, CultureInfo.InvariantCulture);
```

### Использование `IndexOf()`, вместо `StartsWith()`
```csharp
// Неправильно
if (name.IndexOf("CON") == 0)

// Правильно
if (name.StartsWith("CON"))
```

### Использование прямых вычислений, вместо методов конвертации
```csharp
// Неправильно
int weight = wagon.weight / 1000;

// Правильно
int weight = ConvertHelper.KilogramsToTons(wagon.weight);
```

### Лишняя проверка на `null`, для арифметических операций
```csharp
// Неправильно
return (tons.HasValue) ? tons.Value * 1000 : null;

// Правильно
return tons * 1000;
```

### Отсутствие скобок, явно обозначающих приоритет оператора `??`
```csharp
// Неправильно
 value = total - current ?? 0;

// Правильно
 value = (total - current) ?? 0;
// Или
 value = total - (current ?? 0);
```

### Использование `DateTime.UtcNow`, `DateTime.Now` или `DateTime.Today` в местах, где это может привести к несогласованности данных
```csharp
// Неправильно
private async Task CreatePlans()
{
    int daysInMonth = DateTime.DaysInMonth(DateTime.UtcNow.Year, DateTime.UtcNow.Month);
    for (int day = 1; day <= daysInMonth; day++)
    {
        context.Plan.Add(new Plan
        {
            // В момент работы цикла может поменяться месяц и год
            Day = new DateTime(DateTime.UtcNow.Year, DateTime.UtcNow.Month, day),
        });
    }
}

// Правильно
private async Task CreatePlans()
{
    DateTime now = DateTime.UtcNow;    // Перед обработкой кэшируются текущие дата и время
    int daysInMonth = DateTime.DaysInMonth(now.Year, now.Month);
    for (int day = 1; day <= daysInMonth; day++)
    {
        context.Plan.Add(new Plan
        {
            Day = new DateTime(now.Year, now.Month, day),
        });
    }
}
```

# Обработка исключений

### Перевыброс исключения с потерей стек-трейса
```csharp
// Неправильно
catch (Exception ex)
{
    throw new EvrazBadRequestException(ex.Message);
}

// Правильно
catch (Exception ex)
{
    throw new EvrazBadRequestException("Дополнительное сообщение", ex);
}
```

### Использование COM кодов или текста сообщения для фильтрации исключений, вместо определенных перечислений или статичных свойств
```csharp
// Неправильно
catch (ServiceResultException ex) when (ex.HResult == -2146233088)
{
}

// Правильно
catch (ServiceResultException ex) when (ex.StatusCode == StatusCodes.BadConnectionClosed)
{
}
```

### Отсутствие фильтрации `OperationCanceledException` (будет залогировано с уровнем `Error`)
```csharp
// Неправильно
catch (Exception ex)
{
    logger.Error(ex, "");
}

// Правильно
catch (OperationCanceledException)
{
    // Если логировать отмену не нужно, catch можно оставить пустым
}
catch (Exception ex)
{
    logger.Error(ex, "");
}
```

### Неправильная обработка исключений `Task.WhenAll()`
```csharp
// Неправильно
try
{
    await Task.WhenAll(tasks);
}
catch (Exception ex)
{
    exceptions.AddRange(groupedTasks.Exception?.InnerExceptions ?? new[] { ex }.AsEnumerable());
}

// Правильно
Task groupedTasks = Task.WhenAll(tasks);
try
{
    await groupedTasks;
}
catch (Exception ex)
{
    exceptions.AddRange(groupedTasks.Exception?.InnerExceptions ?? new[] { ex }.AsEnumerable());
}
```

# Логирование

### Дублирование сообщения, при логировании исключения
```csharp
// Неправильно
logger.Error(ex, ex.Message);    // Сообщение будет задублировано

// Правильно
logger.Error(ex, "");            // Без дублирования. Шаблон можно оставить пустым, если дополнительное сообщение не нужно
```

### Логирование исключения, без стек-трейса
```csharp
// Неправильно
logger.Error(ex.Message);

// Правильно
logger.Error(ex, "Шаблон сообщения");
```

### Конкатенация строк, вместо структурного логирования
```csharp
// Неправильно
logger.LogInformation(elementInfo.Id + " " + elementName + " " + value.Value + " " + value.ValueText);

// Правильно
logger.LogInformation("{@Value}", new { elementInfo.Id, elementName, value.Value, value.ValueText });
```

### Сериализация объекта, вместо структурного логирования
```csharp
// Неправильно
logger.LogInformation("Шаблон сообщения Items:" + JsonSerializer.Serialize(items));

// Правильно
logger.LogInformation("Шаблон сообщения Items: {@items}", items);
```

### Добавление временной метки
```csharp
// Неправильно
logger.LogInformation("{DateTime.Now} Шаблон сообщения", DateTime.Now);

// Правильно
logger.LogInformation("Шаблон сообщения");
```
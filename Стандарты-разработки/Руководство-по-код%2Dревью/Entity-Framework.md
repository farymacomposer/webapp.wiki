- Использование синхронных методов материализации, вместо асинхронных
```csharp
// Неправильно
List<Entity> items = context.Table.ToList();

// Правильно
List<Entity> items = await context.Table.ToListAsync();
```

- Удаление сущностей в цикле
```csharp
// Неправильно
foreach (Entity item in items)
{
    context.Remove(item);
}

// Правильно
context.RemoveRange(items);
```

- Удаление сущностей с загрузкой в контекст, когда в этом нет необходимости
```csharp
// Неправильно
IQueryable<Entity> items = context.Table.Where(x => x.State == state);
context.RemoveRange(items);

// Правильно
await context.Table
    .Where(x => x.State == state)
    .ExecuteDeleteAsync();
```

- Лишняя материализация при удалении элементов
```csharp
List<Entity> items = await context.Table
    .Where(x => x.State == state)
    .ToListAsync();    // Лишний ToListAsync()

context.RemoveRange(items);
```

- Лишний вызов `Attach` или установка `State = EntityState.Modified`, у сущности, которая была загружена в контекст
```csharp
Entity? entity = await context.Table.FirstOrDefaultAsync(x => x.Id == id);
if (entity is not null)
{
    // ... изменение сущности
    context.Table.Attach(entity);                          // Лишний вызов Attach
    context.Entry(entity).State = EntityState.Modified;    // Лишняя установка State
}
```

- Вызов `SaveChangesAsync()` после каждого действия
```csharp
IQueryable<Entity> items = context.Table.Where(x => x.State == state); 
context.RemoveRange(items);
await context.SaveChangesAsync();    // Лишний SaveChangesAsync()

Entity? entity = await context.Table.FirstOrDefaultAsync(x => x.Id == id);
context.Remove(entity);
await context.SaveChangesAsync();    // Если операции могут быть выполнены в любом порядке, то достаточного одного вызова
```

- Выполнение фильтрации на стороне приложения, а не БД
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

- Использование `AddAsync()` и `AddRangeAsync()`, вместо `Add` и `AddRange()`, если не используется `SqlServerValueGenerationStrategy.SequenceHiLo`
```csharp
// Неправильно
await context.AddAsync(entity);

// Правильно
context.Add(entity);
```

- Лишний `try catch` и вызов `RollbackAsync()`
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
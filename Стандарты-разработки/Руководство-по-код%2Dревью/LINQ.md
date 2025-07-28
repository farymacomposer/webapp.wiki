- Использование `Skip().Take()`, вместо `Chunk()`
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

- Использование `Where().Count() == Count`, вместо `All()`
```csharp
// Неправильно
if (items.Where(x => x.IsSelected).Count() == items.Count)

// Правильно
if (items.All(x => x.IsSelected))
```

- Использование методов `Union()`, `Except()`, `Intersect()`, `Distinct()`, `SequenceEqual()`,  
при работе с пользовательским типом данных,  
для которого не переопределены методы `Equals()` и `GetHashCode()` или не реализован интерфейс `IEquatable<T>`
```csharp
return items1
    .Union(items2)    // Необходимо проверить тип, с которым работает Union()
    .ToArray();
```

- Использование `Distinct()`, после `Union()`
```csharp
long[] total = items1
    .Select(x => x.Id)
    .Union(items2.Select(x => x.Id))
    .Distinct()    // Лишний Distinct()
    .ToArray();
```

- Лишний `ToArray()` или `ToList()`
```csharp
Item[] items = await GetItems(id);

return new Message { Items = items.ToArray() };    // Лишний ToArray() - повторное создание массива из уже существующего


foreach(Item item in items.Where(x => numbers.Contains(x.Number)).ToList())    // Лишний ToList()
{
}
```
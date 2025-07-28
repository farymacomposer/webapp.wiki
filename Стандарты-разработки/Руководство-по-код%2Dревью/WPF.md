- Использование `ObservableProperty` для статичных переменных или для переменных, которые не обновляются программно
```csharp
// Неправильно
[ObservableProperty]
private string _title = "Отправка данных";

// Правильно
public string Title { get; } = "Отправка данных";
```

- Обновление ссылки на `ObservableCollection`, вместо обновления коллекции через очистку и добавление элементов
```csharp
// Неправильно
[ObservableProperty]
private ObservableCollection<ItemVM> _items = [];

Items = new ObservableCollection<ItemVM>(items);


// Правильно
public ObservableCollection<ItemVM> Items { get; } = [];    // ObservableCollection должны быть всегда объявлены только для чтения

Items.Clear();
foreach (ItemVM item in items)
{
    Items.Add(item);
}
```

- `IValueConverter` возвращает `null`, вместо `DependencyProperty.UnsetValue`
```csharp
// Неправильно
public object? ConvertBack(object value, Type targetType, object parameter, System.Globalization.CultureInfo culture) => null;

// Правильно
public object? ConvertBack(object value, Type targetType, object parameter, System.Globalization.CultureInfo culture) => DependencyProperty.UnsetValue;
```

# XAML

- Использование `Mode=TwoWay`, для элементов, в которых `Mode=TwoWay` задан по умолчанию
```xml
<!-- Неправильно -->
<CheckBox Content="{Binding Name}" IsChecked="{Binding IsSelected, Mode=TwoWay}" />

<!-- Правильно -->
<CheckBox Content="{Binding Name}" IsChecked="{Binding IsSelected}" />
```

- Использование элементов компоновки без необходимости
```xml
<!-- Неправильно -->
<DataTemplate>
    <StackPanel>
        <CheckBox Content="{Binding Name}" IsChecked="{Binding IsSelected, Mode=TwoWay}" />
    </StackPanel>
</DataTemplate>

<!-- Правильно -->
<DataTemplate>
    <CheckBox Content="{Binding Name}" IsChecked="{Binding IsSelected, Mode=TwoWay}" />
</DataTemplate>
```

- Свойства, заданные значениями по умолчанию
```xml
<!-- Неправильно -->
<StackPanel Grid.Column="0" Grid.Row="0">

<!-- Правильно -->
<StackPanel>
```
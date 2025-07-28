### XAML

- [XAML Styler](/CSharp_DotNet/Стандарты-разработки/Обязательные-настройки-Visual-Studio) - обязательное расширение для форматирования xaml разметки


### Архитектура

- **MVVM** (Model-View-ViewModel) - основной паттерн для WPF-приложений
- Для реализации паттерна **MVVM** используйте [CommunityToolkit.Mvvm](https://learn.microsoft.com/ru-ru/dotnet/communitytoolkit/mvvm/)
  - Все без исключения **ViewModel** должны быть наследованы от [ObservableObject](https://learn.microsoft.com/ru-ru/dotnet/communitytoolkit/mvvm/observableobject)
  - Для проектов, начиная с **.NET 6**, обязательно использование атрибутов кодогенерации [ObservableProperty](https://learn.microsoft.com/ru-ru/dotnet/communitytoolkit/mvvm/generators/observableproperty) и [RelayCommand](https://learn.microsoft.com/ru-ru/dotnet/communitytoolkit/mvvm/generators/relaycommand)
  - Для обмена сообщениями между **ViewModel** используйте [Messenger](https://learn.microsoft.com/ru-ru/dotnet/communitytoolkit/mvvm/messenger)
- Для увеличения модульности используйте [IoC-контейнер](https://learn.microsoft.com/ru-ru/dotnet/communitytoolkit/mvvm/ioc)


### Структура репозитория

- 📁 Repos
  - 📁 components
    - 📁 <ComponentName>
      - 📁 src
        - 📁 Evraz.WPF.Infrastructure
<span style="color: #4CAF50;">// Общая инфраструктура WPF-приложений</span>
        - 📁 <Company>.<Product>.UIClient
          - 📁 Assets
<span style="color: #4CAF50;">// Папка для изображений, шрифтов и т.д.</span>
          - 📁 Enums
<span style="color: #4CAF50;">// Перечисления, используемые в приложении</span>
          - 📁 Exceptions
<span style="color: #4CAF50;">// Пользовательские исключения приложения</span>
          - 📁 Messages
<span style="color: #4CAF50;">// Папка для сообщений CommunityToolkit.Mvvm.Messenger</span>
            - 📁 Commands
<span style="color: #4CAF50;">// Команды для выполнения действий в приложении</span>
            - 📁 Events
<span style="color: #4CAF50;">// Сообщения о событиях в различных частях приложения</span>
            - 📁 Requests
<span style="color: #4CAF50;">// Запросы, требующие ответа от других компонентов</span>
          - 📁 Models
<span style="color: #4CAF50;">// Модели данных приложения</span>
          - 📁 Services
<span style="color: #4CAF50;">// Сервисы для бизнес-логики и взаимодействия с данными, если нет отдельных проектов BL и DAL</span>
          - 📁 Themes
            - 🔷 Generic.xaml
<span style="color: #4CAF50;">// Общие стили и ресурсы приложения (цвета, иконки, определения шрифтов, конвертеры и т.д.)</span>
          - 📁 UI
            - 📁 Behaviours
<span style="color: #4CAF50;">// Пользовательские поведения для элементов управления</span>
            - 📁 Controls
<span style="color: #4CAF50;">// Пользовательские элементы управления</span>
            - 📁 Converters
<span style="color: #4CAF50;">// Конвертеры, преобразующие данные для отображения в UI</span>
            - 📁 Dialogs
<span style="color: #4CAF50;">// Диалоговые окна приложения</span>
              - 📁 Dialog1
                - 🔷 Dialog1.xaml
                - 📄 Dialog1VM.cs
            - 📁 Helpers
<span style="color: #4CAF50;">// Вспомогательные классы для UI</span>
            - 📁 Pages
<span style="color: #4CAF50;">// Страницы приложения</span>
              - 📁 Page1
                - 🔷 Page1.xaml
                - 📄 Page1VM.cs
            - 📁 Windows
<span style="color: #4CAF50;">// Дополнительные окна приложения</span>
              - 📁 Window1
                - 🔷 Window1.xaml
                - 📄 Window1VM.cs
            - 📄 ViewModelLocator.cs
<span style="color: #4CAF50;">// Локатор для связывания View с соответствующими ViewModel</span>
          - 📁 Utils
<span style="color: #4CAF50;">// Вспомогательные утилиты и инструменты</span>
          - 📁 Validation
<span style="color: #4CAF50;">// Классы и логика для валидации данных</span>
          - 📁 ViewModels
<span style="color: #4CAF50;">// Дополнительные ViewModel</span>
          - 🔷 App.xaml
          - 📜 appsettings.json
          - 📜 appsettings.Development.json
          - 🟩 <Company>.<Product>.UIClient.csproj
          - 🔷 MainWindow.xaml
<span style="color: #4CAF50;">// Главное окно приложения</span>
      - ⚙️ .editorconfig
      - 🔶 .gitignore
      - 🔧 Directory.Packages.props
      - 🟪 <Company>.<Product>.sln
  - 📄 README.md


### Используйте атрибуты дизайна

- Атрибут `d:DataContext`
  - Пример: `<Window ... d:DataContext="{d:DesignInstance Type=local:MaterialTableVM}">`
  - Синтаксис: `d:DataContext="{d:DesignInstance Type=namespace:ClassName}"`
  - Это позволяет видеть привязки данных в дизайнере

- Атрибуты `d:Text`, `d:Content`
  - Пример: `<TextBlock Text="{Binding SomeProperty}" d:Text="Sample Title" />`
  - Показывает, как будет выглядеть текст

- Атрибут `d:ItemsSource` с `d:SampleData`
  - Пример: `<ListBox ItemsSource="{Binding Items}" d:ItemsSource="{d:SampleData ItemCount=3}" />`
  - Показывает, как будет выглядеть список
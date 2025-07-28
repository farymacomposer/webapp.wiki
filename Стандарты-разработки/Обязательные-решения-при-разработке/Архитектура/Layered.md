# Слои

- DAL (Data Access Layer)
  - Отвечает за взаимодействие с базой данных
  - Не имеет зависимостей от других слоев
- BL (Business Logic)
  - Содержит логику приложения
  - Работает со слоем DAL
- WebApi
  - Отвечает за взаимодействие с клиентами через внешний API
  - Работает со слоем BL


# Структура репозитория

- 📁 Repos
  - 📁 components
    - 📁 <ComponentName>
      - 📁 src
        - 📁 <Company>.<Product>.DAL
          - 📁 Configurations
<span style="color: #4CAF50;">// Настройки сущностей</span>
          - 📁 Contexts
<span style="color: #4CAF50;">// Контексты базы данных</span>
          - 📁 Entities
<span style="color: #4CAF50;">// Сущности</span>
          - 📁 Enums
<span style="color: #4CAF50;">// Перечисления</span>
          - 📁 Migrations
<span style="color: #4CAF50;">// Миграции</span>
          - 📁 Repositories
<span style="color: #4CAF50;">// Репозитории</span>
        - 📁 <Company>.<Product>.BL
          - 📁 Dtos
<span style="color: #4CAF50;">// Объекты передачи данных</span>
          - 📁 Interfaces
<span style="color: #4CAF50;">// Интерфейсы сервисов (контракты)</span>
          - 📁 Services
<span style="color: #4CAF50;">// Реализация бизнес-логики</span>
        - 📁 <Company>.<Product>.WebApi
          - 📁 Controllers
<span style="color: #4CAF50;">// Контроллеры API для обработки запросов</span>
          - 📁 Options
<span style="color: #4CAF50;">// Опции или настройки для приложения</span>
          - 📜 appsettings.json
          - 🟩 <Company>.<Product>.WebApi.csproj
      - ⚙️ .editorconfig
      - 🔶 .gitignore
      - 🔧 Directory.Packages.props
      - 🟪 <Company>.<Product>.sln
  - 📄 README.md
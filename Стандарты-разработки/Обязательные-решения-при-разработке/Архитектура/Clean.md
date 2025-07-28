# Слои

- Domain
  - "Сердце" приложения, где сосредоточена бизнес-логика и основные правила работы системы
  - Не имеет зависимостей от других слоев
- Infrastructure
  - Отвечает за взаимодействие с внешними системами, такими как базы данных, файловые хранилища, внешние API и т.д.
  - Работает со слоем Domain
- Presentation
  - Отвечает за взаимодействие с клиентами через внешний API
  - Работает со слоем Domain


# Структура репозитория

- 📁 Repos
  - 📁 components
    - 📁 <ComponentName>
      - 📁 src
        - 📁 <Company>.<Product>.BL
<span style="color: #4CAF50;">// Проект содержащий бизнес логику</span>
          - 📁 Dtos
<span style="color: #4CAF50;">// Объекты передачи данных</span>
          - 📁 Interfaces
<span style="color: #4CAF50;">// Интерфейсы сервисов (контракты)</span>
          - 📁 Services
<span style="color: #4CAF50;">// Реализация бизнес-логики</span>
        - 📁 <Company>.<Product>.DAL
<span style="color: #4CAF50;">// Проект содержащий логику работы с внешним источником данных</span>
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
        - 📁 <Company>.<Product>.WebApi
<span style="color: #4CAF50;">// Проект содержащий Api</span>
          - 📁 Controllers
<span style="color: #4CAF50;">// Контроллеры API для обработки запросов</span>
          - 📁 Options
<span style="color: #4CAF50;">// Опции или настройки для приложения</span>
      - ⚙️ .editorconfig
      - 🔶 .gitignore
      - 🔧 Directory.Packages.props
      - 🟪 <Company>.<Product>.sln
  - 📄 README.md


# Структура решения

- 🟪 <Company>.<Product>.sln
  - 📁 Domain
<span style="color: #4CAF50;">// Папка решения</span>
    - 🟩 <Company>.<Product>.BL.csproj
  - 📁 Infrastructure
<span style="color: #4CAF50;">// Папка решения</span>
    - 🟩 <Company>.<Product>.DAL.csproj
  - 📁 Presentation
<span style="color: #4CAF50;">// Папка решения</span>
    - 🟩 <Company>.<Product>.WebApi.csproj

<span style="color: #FFA500;">Примечание:</span> BL, DAL, WebApi приведены в качестве примера и не являются обязательными именами.  
Бизнес логика не должна иметь зависимостей от библиотек включенных Microsoft.Extensions.Hosting, библиотек для работы с источниками данных
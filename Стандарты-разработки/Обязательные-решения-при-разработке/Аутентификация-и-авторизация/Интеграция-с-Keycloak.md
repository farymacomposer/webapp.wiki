# Реалмы Keycloak в ЕВРАЗ
- Реалм master
  - Возвращает права пользователей, но не возвращает домен пользователя
  - Группы создаются в ADFS и синхронизируются в Keycloak
  - Для синхронизации с Keycloak, роль в ADFS должна быть в формате `[номер проекта].Keycloak.[полезная нагрузка]`
- Реалм saml
  - Возвращает домен, но не возвращает группу
  - Группу можно получить из ADFS

Подробнее о реалмах и особенностях Keycloak в ЕВРАЗ можно узнать в [презентации](https://portal.evraz.com/kb/it/WikiDocuments/DevOps/%D0%9E%D0%B1%D1%83%D1%87%D0%B5%D0%BD%D0%B8%D0%B5/%D0%9A%D0%B5%D0%B9%D0%BA%D0%BB%D0%BE%D0%B0%D0%BA%20-%20%D0%BE%D0%BF%D0%B8%D1%81%D0%B0%D0%BD%D0%B8%D0%B5,%20%D0%B2%D0%BE%D0%B7%D0%BC%D0%BE%D0%B6%D0%BD%D0%BE%D1%81%D1%82%D0%B8,%20%D0%BE%D0%B3%D1%80%D0%B0%D0%BD%D0%B8%D1%87%D0%B5%D0%BD%D0%B8%D1%8F.mp4) начиная с 03:20


# Интеграция в приложение
Со стороны разработчика для интеграции с Keycloak достаточно задать два параметра
```bash
# Переменные окружения (пример)
KEYCLOAK_AUTHORITY="адрес сервера keycloak"
KEYCLOAK_AUDIENCE="client audience"
```


Со стороны Keycloak проект настраивается сотрудниками DevOps направления. Ниже представлен полный код интеграции Keycloak через [JWT-токен](https://learn.microsoft.com/en-us/dotnet/architecture/microservices/secure-net-microservices-web-applications/#consume-security-tokens):
``` csharp
builder.Services
    .AddAuthentication(JwtBearerDefaults.AuthenticationScheme)
    .AddJwtBearer(options =>
    {
        // Ссылка на сервер Keycloak с нужным Реалм
        options.Authority = authOptions.Authority;

        // Название проекта для которого предназначены ответы Keycloak
        // Настраивается для каждого проекта, обычно название проекта и указание ландшафта (например zsmk-9660-dev)
        options.Audience = authOptions.Audience;

        // Проверку метаданных и валидацию токена оставляем с настройками по умолчанию
    });
```

# Дополнительная документация  
[Статья DevOps с описанием технологии Keycloak](/DevOps/Технологии/Keycloak)
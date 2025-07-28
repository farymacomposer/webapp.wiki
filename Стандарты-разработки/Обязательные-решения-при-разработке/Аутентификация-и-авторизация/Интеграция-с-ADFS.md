# Настройка интеграции с ADFS

Обязательные переменные окружения
```bash
ADFS_AUTHORITY="Server address"    # Адрес сервера ADFS Пример: https://adfs.sib.evraz.com/adfs
ADFS_AUDIENCE="auth_api"           # Идентификатор ресурса API - сгенерированный на стороне ADFS-сервера GUID для приложения
ADFS_ISSUER="issuer1"              # Издатель Пример: https://adfs.sib.evraz.com/adfs/services/trust
```

Код интеграции с ADFS
```csharp
services
    .AddAuthentication(JwtBearerDefaults.AuthenticationScheme)
    .AddJwtBearer(options =>
    {
        string adfsIssuer = configuration["ADFS_ISSUER"];
        options.Authority = configuration["ADFS_AUTHORITY"];
        options.TokenValidationParameters = new TokenValidationParameters
        {
            ValidIssuer = adfsIssuer,
            ValidAudience = $"microsoft:identityserver:{configuration["ADFS_AUDIENCE"]}",
            ValidateIssuer = true,
            ValidateAudience = true,
            ValidateLifetime = true,
            ValidateIssuerSigningKey = true,

            // Для работы с ADFS, в JWT-токен добавлено поле `issuer`, которое отсутствует в стандартной схеме, поэтому требуется переопределенный валидатор этого поля
            IssuerValidator = (issuer, securityToken, _) =>
            {
                if (securityToken is JsonWebToken jsonWebToken && jsonWebToken.TryGetPayloadValue("issuer", out string? value) && value == adfsIssuer)
                {
                    return value;
                }

                throw new SecurityTokenInvalidIssuerException("Invalid issuer") { InvalidIssuer = issuer };
            }
        };
    });
```
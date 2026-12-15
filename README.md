# Calc369

Современный калькулятор числового кода (веб + Android WebView).

## Что делает
- Переводит буквы (русский/английский алфавит) и цифры в числовые значения.
- Считает общую сумму и сокращает её до одной цифры.
- Показывает оцифровку, разбивку по словам/группам, гласные/согласные.
- Для числового ввода показывает звуковой ряд и его сумму.

## Структура
- `calc369/` — веб-версия (один `index.html`, локальная работа без сервера).
- `android-app/` — Android-проект (WebView), собирается в APK.
- `.github/workflows/build-apk.yml` — сборка debug APK (push в `calc369-app` / `workflow_dispatch`).
- `.github/workflows/build-release-apk.yml` — сборка подписанного release APK (тег `v*` / `workflow_dispatch`).
- `publish.sh` — публикация репозитория и ветки на GitHub.

## Сборка APK

### Debug (без подписи)
Автоматически в GitHub Actions при push в `calc369-app`. Артефакт: `Calc369-debug-apk`.

Локально (нужны JDK 17 + Android SDK; Gradle Wrapper уже включён):
```bash
cd android-app
./gradlew assembleDebug
```

### Release (подписанный)
Нужны 4 GitHub Secrets в настройках репозитория:

| Secret | Что это |
|---|---|
| `KEYSTORE_BASE64` | `base64 -w0 calc369-release.jks` |
| `KEYSTORE_PASSWORD` | пароль keystore |
| `KEY_ALIAS` | alias ключа |
| `KEY_PASSWORD` | пароль ключа |

Создать keystore локально (нужен JDK с `keytool`):
```bash
keytool -genkeypair -v -keystore calc369-release.jks -alias calc369 \
  -keyalg RSA -keysize 2048 -validity 10000
base64 -w0 calc369-release.jks   # результат → KEYSTORE_BASE64
```

Затем:
- запустите workflow `Build Signed Release APK` вручную (`workflow_dispatch`), или
- создайте тег `v1.0.0` и запушьте его — workflow соберёт APK и создаст GitHub Release с вложением.

Артефакт: `Calc369-release-signed-apk`.

## Публикация на GitHub
```bash
# Вариант 1: репозиторий уже создан
./publish.sh https://github.com/<USER>/calc369.git

# Вариант 2: создать через gh CLI (нужен gh auth login)
./publish.sh
```
 Push запустит workflow debug-сборки.

## Примечание
Приложение работает полностью офлайн, все вычисления выполняются на устройстве. В проекте нет упоминаний сторонних персон/систем — только нейтральный бренд Calc369.

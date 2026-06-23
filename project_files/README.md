# Firebase Auth App

Простое Flutter-приложение с авторизацией Firebase по email и паролю.

## Реализовано

- гостевой режим без авторизации;
- публичный раздел доступен всем;
- добавление заметок заблокировано для гостя;
- регистрация по email и паролю;
- вход по email и паролю;
- выход из аккаунта;
- после входа доступно добавление и удаление заметок.

## Настройка Firebase

1. Создайте проект в Firebase Console.
2. Добавьте Android-приложение с package name:

```text
com.example.firebase_auth_app
```

3. Скачайте `google-services.json`.
4. Поместите файл сюда:

```text
android/app/google-services.json
```

5. В Firebase Console откройте:

```text
Authentication → Sign-in method → Email/Password
```

6. Включите Email/Password и сохраните.

## Запуск

Проект должен лежать в пути без русских букв:

```text
C:\FlutterProjects\firebase_auth_app
```

Команды:

```powershell
& "C:\develop\flutter\bin\flutter.bat" clean
& "C:\develop\flutter\bin\flutter.bat" pub get
& "C:\develop\flutter\bin\flutter.bat" run
```

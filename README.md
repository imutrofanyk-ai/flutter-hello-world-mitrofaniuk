# Практична робота 3: Hello World в Flutter

- **Дисципліна:** Програмування для мобільних платформ
- **Варіант 1:** Візитівка розробника
- **Виконав:** Митрофанюк Іван, АЛК-44

## Що зроблено

Застосунок-візитівка з одного екрана:

- аватар (`CircleAvatar`), ім'я, спеціальність;
- список із 3 контактів, кожен окремим рядком з іконкою та підписом;
- кнопка «Змінити тему», що перемикає світлу й темну тему;
- стан теми зберігається у `StatefulWidget` (`DeveloperCardApp`);
- кольори беруться з `Theme.of(context)`, у віджетах немає жорстко заданих.

## Структура

```text
lib/
  main.dart                  точка входу
  app.dart                   StatefulWidget зі станом теми, MaterialApp
  data/profile.dart          дані візитівки
  models/contact.dart        модель контакту
  screens/card_screen.dart   екран візитівки
  widgets/contact_card.dart  картка контакту (перевикористовується)
test/
  widget_test.dart           тести екрана та перемикання теми
docs/                        скриншоти
```

## Як запустити

Потрібні Flutter SDK та запущений емулятор або підключений пристрій.

```bash
flutter pub get
flutter run
```

Під час роботи `flutter run`: `r` — Hot Reload, `R` — Hot Restart, `q` — вихід.

Перевірка:

```bash
flutter analyze
flutter test
```

## Скриншоти

| flutter doctor | Світла тема | Темна тема |
| --- | --- | --- |
| ![flutter doctor](docs/flutter_doctor.png) | ![Світла тема](docs/emulator_light.png) | ![Темна тема](docs/emulator_dark.png) |

## Труднощі та їх розв'язання

- **Де зберігати стан теми.** `themeMode` задається в `MaterialApp`, тому стан має бути вище за нього. Він винесений у `DeveloperCardApp`, а екран отримує лише функцію `onToggleTheme`.
- **Стандартний тест.** `flutter create` генерує тест для лічильника з класом `MyApp`, якого в проєкті вже немає, тому `flutter analyze` показує помилку. Тест замінено на власний.
- - **Застарілий імпорт.** `flutter analyze` показав 6 попереджень про `package:flutter/material.dart`. Проєкт переведено на пакет `material_ui` командою `dart fix`.

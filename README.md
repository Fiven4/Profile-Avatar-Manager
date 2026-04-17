# 👤 Profile Avatar Manager (Flutter + BLoC)

![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)
![BLoC](https://img.shields.io/badge/State--Management-BLoC-blue?style=for-the-badge)
![Persistence](https://img.shields.io/badge/Persistence-Shared__Prefs-green?style=for-the-badge)

Профессиональное решение для управления профильным аватаром в Flutter-приложении. Проект демонстрирует внедрение паттерна **BLoC** для управления состоянием, работу с нативным оборудованием (галерея) и сохранение данных между сессиями.

---

## ✨ Ключевые возможности

* **Persistent Storage**: Путь к выбранному изображению кэшируется локально через `shared_preferences`, что позволяет сохранять аватар после перезапуска приложения.
* **Reactive State Management**: Полное разделение UI и логики с использованием `flutter_bloc`. Экран профиля автоматически реагирует на изменения состояния.
* **Image Integration**: Бесшовная работа с галереей устройства через `image_picker`.
* **Clean Events**: Использование `equatable` для эффективного сравнения событий и состояний, исключая лишние перерисовки.
* **Graceful Fallback**: Автоматическое отображение плейсхолдера при отсутствии выбранного фото.

---

## 🏗 Архитектура управления состоянием

Проект следует строгому паттерну **BLoC (Business Logic Component)**:

1.  **Events (`AvatarEvent`)**: Инкапсулируют намерения пользователя — загрузка, выбор или удаление изображения.
2.  **States (`AvatarState`)**: Отражают текущий статус данных. Состояние `AvatarLoaded` содержит опциональный путь к файлу.
3.  **Bloc (`AvatarBloc`)**: Центральный узел обработки. Содержит логику взаимодействия с асинхронными зависимостями (`SharedPreferences`, `ImagePicker`) и преобразует входящие события в потоки состояний.

---

## 🛠 Технологический стек

* **Core**: Flutter SDK
* **State Management**: `flutter_bloc`, `equatable`
* **Hardware Access**: `image_picker`
* **Data Persistence**: `shared_preferences`
* **UI Components**: Material Design 3

---

## 📂 Структура проекта

```text
lib/
├── blocs/
│   ├── avatar_bloc.dart    # Бизнес-логика и обработка I/O
│   ├── avatar_event.dart   # Определение событий пользователя
│   └── avatar_state.dart   # Состояния загрузки и хранения данных
├── screens/
│   └── profile_screen.dart # Реактивный UI слой
└── main.dart               # Точка входа и инициализация BlocProvider
# Flutter Stream Lesson 4

Учебное приложение с тремя экранами знакомства с планировщиком задач.

## Запуск

```bash
flutter pub get
flutter run
```

## Проверка

```bash
flutter analyze
flutter test
```

## Структура

- `lib/models/on_board_model.dart` — данные экранов.
- `lib/pages/on_board_page.dart` — перелистывание и переходы.
- `lib/widgets/on_board_widget.dart` — оформление экрана.
- `lib/router/app_router.dart` — маршруты auto_route.
- `lib/router/app_router.gr.dart` — сгенерированные маршруты.
- `assets/icons/` — SVG-иконки.

После изменения маршрутов можно обновить сгенерированный файл командой

```bash
dart run build_runner build --delete-conflicting-outputs
```

Иконки созданы по мотивам видимого оформления урока. Для полного совпадения нужны исходные SVG из макета.

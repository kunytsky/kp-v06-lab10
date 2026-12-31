# Лабораторна робота № 10. Передавання даних між екранами. Попередній перегляд тексту

Варіант 6. [Завдання в Notion](https://cooked-border-6bb.notion.site/p/10-f41bbf86288f4963990581947dd3ec47?pvs=24).

У терміналі з каталогу проєкту виконайте
```
flutter pub get
dart analyze lib test
flutter test
flutter run -d chrome
```
Проєкт підготовлено на Flutter 3.50.4 з Dart 3.14.4. Залежності зафіксовано у pubspec.lock. Для первинного отримання пакетів потрібен інтернет або заповнений кеш Flutter.

Для збереження знімків у Windows PowerShell виконайте
```
New-Item -ItemType Directory -Force shots
flutter test --dart-define="KP_CAPTURE=$PWD\shots"
```
Допоміжний файл test/capture.dart використовує шрифти Flutter SDK під час знімання екранів у тестовому середовищі.

Після налаштування Android SDK для локальної демонстрації доступна команда `flutter build apk --release`. Підпис у навчальному шаблоні Flutter призначено для тестування.

[Зображення робота з умови роботи](https://emojiisland.com/cdn/shop/products/Robot_Emoji_Icon_abe1111a-1293-4668-bdf9-9ceb05cff58e_large.png?v=1571606090) збережено в assets/robot.png.

## Збірка у GitHub Actions

Для окремого репозиторію з цим проєктом підготовлено ручний запуск через Actions → Flutter Android → Run workflow. Сценарій перевіряє код і тести, збирає Android-пакет, перевіряє його підпис і наявність модулів ARM64 та x86_64. У разі успіху готовий APK доступний у розділі Artifacts відповідного запуску. Сценарій не створює публічних релізів і не надсилає APK в Appetize.

# Practice 9 - Book Shop

Flutter app for Practice 9. It has a list of books and a cart.

I used `provider` to store the cart so both screens can use it. The cart can add and remove books, increase quantities, and calculate the total. There is also a search box and a clear cart button.

## Run

```bash
flutter create --project-name shop --platforms=linux,android,web .
flutter pub get
flutter run -d linux
```

To check the project:

```bash
dart format .
flutter analyze
flutter test
```

The `lifted` commit contains the first version without provider. The final version uses provider.

The screenshots still need to be generated and checked on a machine with Flutter installed. You can use `flutter test test/screenshot_test.dart` to generate them.

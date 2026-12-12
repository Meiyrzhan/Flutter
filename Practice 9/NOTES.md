# Practice 9 notes

## Level 1 - Lift state up

At first I kept the cart in `Shell` and passed it to the screens using constructors. To show the total in the badge, I had to change the `BooksScreen` and `CartBadge` constructors (2 constructors), plus the code that creates those widgets. The main files involved were `main.dart`, `books_screen.dart`, and `cart_badge.dart`.

Adding a book caused the Books screen and its rows to build again. With all six books visible, I would expect 1 screen build and 6 row logs. I have not measured this in Flutter yet.

## Level 2 - Cart model

I moved the cart into `models/cart.dart`. It uses `ChangeNotifier`. I used a private collection so other files cannot change the cart directly. `add()` returns false when the book is already there.

## Level 3 - Provider

I used `ChangeNotifierProvider` above `MaterialApp`. `watch` listens for changes and `read` is used for button actions. `Consumer` is used for the cart list.

The two mistakes from the exercise:

- Using `watch` inside a button callback tries to listen outside a build and causes a provider error.
- Using `read` for the badge count inside build does not subscribe, so the number can stay outdated.

I have not reproduced and copied the exact error text yet.

## Level 4 - Rebuilds

The cart now stores quantities in a `Map<Book, int>`. `count` means different books, not the sum of quantities. The badge uses `select` so increasing a quantity should not rebuild the badge.

Expected badge logs after pressing + three times:

- `watch`: 3
- `select`: 0

These are expected results from the exercise, not measured results. I still need to check them in DevTools.

## Level 5 - Where does it live?

- Cart: provided, because both screens use it.
- Search text: ephemeral, because only the Books screen needs it.
- Total expanded/collapsed: ephemeral, because it only affects the Cart screen.
- Theme mode (if added): lifted or provided, because the whole app would use it.

The SnackBar and confirmation dialog are in the screen widgets, not the cart model.

## Still to do

Run `flutter analyze`, check rebuild numbers, and generate and commit the two screenshots on my computer.

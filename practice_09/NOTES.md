# Practice 9 Notes

## Level 1: Lift it up

The cart originally lived in the `Shell` StatefulWidget, above MaterialApp.
The `BooksScreen` and `CartScreen` received the list and callbacks in constructors.

When I added the total to the cart badge, I updated **2 constructors**
(`BooksScreen` and `CartBadge`) in **2 widget files**
(`lib/books_screen.dart`, `lib/cart_badge.dart`), plus the route call in
`lib/main.dart`: **3 files affected** in total.

The original build logged one `BooksScreen build` line and six `row ...` lines
per full BooksScreen rebuild. The exact counts from a tap should be measured
in Flutter's debug console when checking out the `lifted` commit.

## Level 3: Provider experiment

Fill in the exact console message after briefly changing `read` to `watch`
inside the Add callback. The assignment describes this expected error:

> Tried to listen to a value exposed with provider, from outside of the widget tree.

When I use `read` instead of `watch` for the badge count inside `build`, there
is no exception, but the badge stops updating. This is the silent error.

## Level 4: Rebuild counts

The code prints `badge build` each time the badge builds. Run with
`--dart-define=BADGE_USE_WATCH=true` for the `watch` experiment and run normally
for `select`. Open the cart and press `+` three times without changing the
number of distinct books.

| Subscription | Expected builds after three + presses | Actual on my machine |
| --- | --- | --- |
| `context.watch<Cart>().count` | 3 | TODO: measure |
| `context.select<Cart, int>((c) => c.count)` | 0 | TODO: measure |

Removing a book should make the `select` version rebuild once.

## Where does it live?

- Cart: **provided**, because Books and Cart routes both use the same data.
- Search field text: **ephemeral**, because only the Books screen needs it.
- Whether the total is expanded: **ephemeral**, because only the Cart screen needs it.
- Theme mode (if a dark-mode switch is added): **provided**, because both routes must agree on the theme.

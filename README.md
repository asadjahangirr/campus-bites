# Campus Bites

A Flutter prototype for a university café pickup app, based on the course project sketches.

## Run the prototype

```sh
flutter --no-version-check pub get
flutter --no-version-check run
```

Select **Explore demo** on the login screen to open the app with sample data. For a browser preview on Windows, run `flutter --no-version-check run -d edge`.

To try the ordering flow, open **Majeed Huts**, choose an item, add it to the cart, and place a demo order. Open the three-dot menu on a café's menu screen to preview its normal, loading, empty, and error states.

## Screens

- Login and sign-up
- Home, café menu, and item details
- Cart, checkout, and order confirmation
- Order status, My Orders, and Profile

The cafés, menus, prices, and sample orders are in [lib/demo.dart](lib/demo.dart). Brand colors and shared widgets are in [lib/design.dart](lib/design.dart). The palette takes inspiration from [Colorfinch's earth-tone palettes](https://colorfinch.com/palettes/earth-tone).

Orders, profile details, and cart changes live in memory. Firebase authentication, live menu data, admin controls, payments, notifications, and QR scanning are future integrations.

## Verify

```sh
flutter --no-version-check analyze
flutter --no-version-check test
```

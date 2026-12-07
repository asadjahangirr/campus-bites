# Campus Bites Project Guide

Campus Bites is a Flutter prototype for ordering food from university cafés and collecting it on campus. It is a CS 442 Mobile Application Development capstone project.

## What we built

- **Screens and navigation.** We converted the original sketches into connected screens for sign-in, café discovery, menu browsing, item details, cart, checkout, order tracking, and profile. The main README includes the original screen and sketch comparisons.
- **Café catalog.** Home and Search read the same in-memory Riverpod list. We can add and edit cafés, open the correct café by its ID, mark favorites, filter the list, and delete a café with confirmation. The delete message has an Undo button. Home cards also support swiping to delete.
- **Ordering demo.** Existing cafés have sample menus. We can customize an item, change cart quantities, choose a pickup time and a demo payment option, place a sample order, and view it in My Orders. A new café starts closed with an empty menu. Deleting a café makes checkout unavailable for its cart until the café is restored, and previous orders stay visible.
- **Layout and feedback.** The app uses shared Material widgets, 8/16/24 spacing tokens, scrollable forms, a responsive Home grid, and light and dark palettes. Validation, empty states, loading feedback, and confirmation messages explain what happened.

## Requirements to run

- Flutter with Dart 3.14 or compatible. The project was verified with Flutter 3.50.1 and Dart 3.14.0.
- Microsoft Edge for a browser preview, or a configured Android SDK and a connected phone or emulator for an Android run.
- Internet access on the first setup to download Flutter packages.

Run these commands in the `campus-bites` folder.

```powershell
flutter --no-version-check pub get
flutter --no-version-check run -d edge
```

On Android, start an emulator or connect a phone and enable USB debugging. Then check the device list and run on that device.

```powershell
flutter --no-version-check devices
flutter --no-version-check run -d <device-id>
```

Select **Get started → Explore demo** to enter the app. On Home, select **Add café** to try the catalog workflow, or open **Majeed Huts** to try ordering.

## Lab requirements covered

| Requirement | Where to check |
| --- | --- |
| One shared list using Riverpod `Notifier` and `ref.watch` | [Catalog notifier](lib/data/cafe_catalog.dart), [Home](lib/presentation/screens/home_screen.dart), and [Search](lib/presentation/screens/search_screen.dart) |
| Add with field validation, a Saved message, and an immediate list update | **Home → Add café** |
| Open the correct record by ID and handle a missing record | **Home → café card** and [GoRouter configuration](lib/app/router.dart) |
| Delete with confirmation, undo, and swipe-to-delete | **Café menu → Café actions → Delete café**, or swipe a Home card |
| Favorite, search, filter, empty state, and edit | Favorite icon, **Search & filter**, and **Café actions → Edit café** |
| Responsive layout, system dark theme, and a settings switch | Home grid, shared screen body, device theme, and profile notification setting |
| Event Map, layout checklist, and before/after evidence | [Events](README.md#events) and [Layout](README.md#layout) |
| Regression checks | `flutter --no-version-check analyze` and `flutter --no-version-check test` |

## What remains for later labs

The catalog, favorites, cart, profile, and demo orders reset on a full restart. Firebase authentication, persistent storage, live menu and order data, real payments, push notifications, and QR scanning are future integrations. The current demo launches without service credentials.

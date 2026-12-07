# Campus Bites

A Flutter prototype for ordering ahead from university cafés. The lab version uses sample data, icon placeholders, a shared theme, and GoRouter. Cart and profile edits live in memory for the demo.

## Run

```sh
flutter --no-version-check pub get
flutter --no-version-check run
```

On Windows, add `-d edge` to preview the app in a browser. Select **Get started**, then **Explore demo** on the login screen. Try Majeed Huts to place a sample order. On a café menu, use the three-dot button to preview all four menu states.

## Project structure

```text
lib/
  main.dart
  app/
    router.dart
    theme.dart
  data/
    sample_data.dart
    demo_session.dart
  presentation/
    screens/
    widgets/
```

Each screen has its own file. The shared widgets include `AppCard`, `PrimaryButton`, and `FoodPlaceholder`.

## Screens

The hand-drawn reference and the running screen appear together below.

### Welcome

| Hand-drawn reference | Flutter screen |
| --- | --- |
| <img src="docs/sketches/login.jpg" alt="Hand-drawn reference for Welcome" width="220"> | <img src="docs/screenshots/welcome.png" alt="Welcome screen" width="220"> |

Uses the logo and entry point from the Login sketch.

### Login

| Hand-drawn reference | Flutter screen |
| --- | --- |
| <img src="docs/sketches/login.jpg" alt="Hand-drawn reference for Login" width="220"> | <img src="docs/screenshots/login.png" alt="Login screen" width="220"> |

### Sign-up

| Hand-drawn reference | Flutter screen |
| --- | --- |
| <img src="docs/sketches/sign-up.jpg" alt="Hand-drawn reference for Sign-up" width="220"> | <img src="docs/screenshots/sign-up.png" alt="Sign-up screen" width="220"> |

### Home

| Hand-drawn reference | Flutter screen |
| --- | --- |
| <img src="docs/sketches/home.jpg" alt="Hand-drawn reference for Home" width="220"> | <img src="docs/screenshots/home.png" alt="Home screen" width="220"> |

### Search and filter

| Hand-drawn reference | Flutter screen |
| --- | --- |
| <img src="docs/sketches/home.jpg" alt="Hand-drawn reference for Search and filter" width="220"> | <img src="docs/screenshots/search.png" alt="Search and filter screen" width="220"> |

Expands the search control from the Home sketch.

### Café menu

| Hand-drawn reference | Flutter screen |
| --- | --- |
| <img src="docs/sketches/menu.jpg" alt="Hand-drawn reference for Café menu" width="220"> | <img src="docs/screenshots/menu.png" alt="Café menu screen" width="220"> |

### Item detail

| Hand-drawn reference | Flutter screen |
| --- | --- |
| <img src="docs/sketches/item.jpg" alt="Hand-drawn reference for Item detail" width="220"> | <img src="docs/screenshots/item.png" alt="Item detail screen" width="220"> |

### Cart

| Hand-drawn reference | Flutter screen |
| --- | --- |
| <img src="docs/sketches/cart.jpg" alt="Hand-drawn reference for Cart" width="220"> | <img src="docs/screenshots/cart.png" alt="Cart screen" width="220"> |

### Checkout

| Hand-drawn reference | Flutter screen |
| --- | --- |
| <img src="docs/sketches/checkout.jpg" alt="Hand-drawn reference for Checkout" width="220"> | <img src="docs/screenshots/checkout.png" alt="Checkout screen" width="220"> |

### Order confirmation

| Hand-drawn reference | Flutter screen |
| --- | --- |
| <img src="docs/sketches/confirmation.jpg" alt="Hand-drawn reference for Order confirmation" width="220"> | <img src="docs/screenshots/confirmation.png" alt="Order confirmation screen" width="220"> |

### Order status

| Hand-drawn reference | Flutter screen |
| --- | --- |
| <img src="docs/sketches/status.jpg" alt="Hand-drawn reference for Order status" width="220"> | <img src="docs/screenshots/status.png" alt="Order status screen" width="220"> |

### My Orders

| Hand-drawn reference | Flutter screen |
| --- | --- |
| <img src="docs/sketches/orders.jpg" alt="Hand-drawn reference for My Orders" width="220"> | <img src="docs/screenshots/orders.png" alt="My Orders screen" width="220"> |

### Profile

| Hand-drawn reference | Flutter screen |
| --- | --- |
| <img src="docs/sketches/profile.jpg" alt="Hand-drawn reference for Profile" width="220"> | <img src="docs/screenshots/profile.png" alt="Profile screen" width="220"> |

### Edit profile

| Hand-drawn reference | Flutter screen |
| --- | --- |
| <img src="docs/sketches/profile.jpg" alt="Hand-drawn reference for Edit profile" width="220"> | <img src="docs/screenshots/edit-profile.png" alt="Edit profile screen" width="220"> |

Uses the Edit Profile entry shown on the Profile sketch.

### Unavailable link

| Hand-drawn reference | Flutter screen |
| --- | --- |
| <img src="docs/sketches/menu-states.jpg" alt="Hand-drawn reference for Unavailable link" width="220"> | <img src="docs/screenshots/unavailable.png" alt="Unavailable link screen" width="220"> |

Uses the error treatment from the menu states sketch.

### Menu loading

| Hand-drawn reference | Flutter screen |
| --- | --- |
| <img src="docs/sketches/menu-states.jpg" alt="Hand-drawn reference for Menu loading" width="220"> | <img src="docs/screenshots/menu-loading.png" alt="Menu loading screen" width="220"> |

### Menu empty

| Hand-drawn reference | Flutter screen |
| --- | --- |
| <img src="docs/sketches/menu-states.jpg" alt="Hand-drawn reference for Menu empty" width="220"> | <img src="docs/screenshots/menu-empty.png" alt="Menu empty screen" width="220"> |

### Menu error

| Hand-drawn reference | Flutter screen |
| --- | --- |
| <img src="docs/sketches/menu-states.jpg" alt="Hand-drawn reference for Menu error" width="220"> | <img src="docs/screenshots/menu-error.png" alt="Menu error screen" width="220"> |

## Feature map

| Screen | Feature to connect | When |
| --- | --- | --- |
| Welcome | Remember the signed-in session | Firebase lab |
| Login and sign-up | Firebase Authentication and university email verification | Firebase lab |
| Home, Search, and Café Menu | REST café and menu data, including availability and filters | REST lab |
| Item Detail and Cart | Live item options and local cart persistence | REST and database labs |
| Checkout and Order Confirmation | Save an order and retrieve its confirmation number | Database lab |
| Order Status | Live order updates and QR pickup scanning | Firebase and hardware labs |
| My Orders | Fetch active and past orders from the database | Database lab |
| Profile and Edit Profile | Persist the student's profile and notification preference | Firebase lab |

## Verify

```sh
flutter --no-version-check analyze
flutter --no-version-check test
```

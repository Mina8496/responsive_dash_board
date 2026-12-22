# Responsive Dashboard

A Flutter finance dashboard UI that adapts to mobile, tablet, and desktop screen sizes. It brings expense summaries, income insights, cards, invoices, and transaction history together in one responsive layout.

## Screenshots

| Desktop | Windows | Tablet |
| --- | --- | --- |
| <img src="screenShots/mac.png" alt="Dashboard on desktop" width="320"> | <img src="screenShots/windos.png" alt="Dashboard on Windows" width="320"> | <img src="screenShots/tablet.png" alt="Dashboard on tablet" width="320"> |

| iPad | iPhone | Android phone |
| --- | --- | --- |
| <img src="screenShots/ipad.png" alt="Dashboard on iPad" width="320"> | <img src="screenShots/iphone.png" alt="Dashboard on iPhone" width="320"> | <img src="screenShots/phone_android.png" alt="Dashboard on Android phone" width="320"> |

<details>
  <summary>More phone screenshots</summary>

  <img src="screenShots/phone_13.png" alt="Dashboard on another phone size" width="320">
</details>

## Features

- Adaptive mobile, tablet, and desktop dashboard layouts
- Expense summary cards with selectable items
- Quick invoice form and latest transactions
- Payment card carousel and transaction history
- Income overview chart
- Responsive typography and a mobile navigation drawer
- Device previews powered by Flutter's `device_preview` package

## Built With

- Flutter and Dart
- [`fl_chart`](https://pub.dev/packages/fl_chart) for the income chart
- [`expandable_page_view`](https://pub.dev/packages/expandable_page_view) for the card carousel
- [`flutter_svg`](https://pub.dev/packages/flutter_svg) for SVG assets
- [`device_preview`](https://pub.dev/packages/device_preview) for device previews
- Montserrat font

## Getting Started

Make sure Flutter is installed, then run the following commands from the project directory:

```bash
flutter pub get
flutter run
```

## Project Structure

```text
lib/
  model/    Dashboard data models
  utils/    Shared styles, sizing helpers, and image references
  views/    Main dashboard screen
  widgets/  Reusable dashboard components and layouts
assets/
  fonts/    Montserrat font
  images/   SVG icons and illustrations
screenShots/  App screenshots and course certificate
```

## Course and Certificate

This project was built as hands-on practice while completing the Udemy course **Mastering Flutter: Responsive & Adaptive UI Design [ARABIC]** by Tharwat Samy (14.5 hours).

- [View certificate](screenShots/cr.jpg)
- [Verify certificate on Udemy](https://ude.my/UC-1c826d49-7e3a-4075-929b-4460029de549)

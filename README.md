# My App: file by file

## How to run
1. `flutter create my_app`, then copy `lib/` and `assets/` from this folder into it (replace the old `lib/main.dart`).
2. Open `pubspec_additions.yaml` and add the same dependencies and `assets:` lines to your `pubspec.yaml`.
3. `flutter pub get`, then `flutter run`.

## Flow
Splash -> Onboarding -> Login <-> Sign up -> Home -> Settings, and Home -> Product details (bonus).

## Files

**pubspec_additions.yaml**: the 3 packages (`easy_localization`, `introduction_screen`, `flutter_animate`) and the line that registers the translations folder as assets. Without the assets line, translations will not load.

**assets/translations/en.json, ar.json**: every text in the app, as key -> text. The code writes `'login'.tr()` and easy_localization looks the key up in the current language file. To add a text: add the key to BOTH files.

**lib/main.dart**: starts the app. It wraps the app in `EasyLocalization` (languages EN/AR). `MyApp` is a StatefulWidget that keeps `_themeMode`. `setDark()` calls `setState`, so the whole app rebuilds in light or dark. `MyApp.of(context)` lets any page reach this state, so we do not pass the theme through every constructor. It also defines both themes from one seed color so the colors are consistent. The first page is `SplashPage`.

**lib/models/product.dart**: the `Product` class (name, price, description, icon, color) and a fixed list `products` used by Home. It is plain data, no UI.

**lib/widgets/custom_text_field.dart**: our own text field (label, icon, optional hidden text). Used 5 times in Login and Sign up.

**lib/widgets/custom_button.dart**: our own full-width button (text + onPressed). Used in Login and Sign up.

**lib/widgets/product_card.dart**: one product tile for the grid (colored area with icon, name, price). It receives the `Product` and an `onTap` through the constructor.

**lib/pages/splash_page.dart**: gradient screen with logo and name, animated with `flutter_animate` (`.animate().fadeIn().scale()`). In `initState` a `Future.delayed` of 3 seconds opens Onboarding with `pushReplacement`, so Back does not return to the splash. `mounted` checks the page still exists.

**lib/pages/onboarding_page.dart**: `IntroductionScreen` with 3 `PageViewModel`s (image, title, body). `showSkipButton` plus `skip`, `next` and `done` give the three buttons. `onSkip` and `onDone` both go to Login with `pushReplacement`.

**lib/pages/login_page.dart**: title, 2 custom text fields, a custom button and a text button. Log in -> `pushReplacement` to Home (no real check). "Sign up" -> `push` to SignUpPage, so Back returns here.

**lib/pages/signup_page.dart**: name, email, password and a button. The button uses `pushAndRemoveUntil(... (route) => false)`, which opens Home and clears every older page, so Back from Home does not return to the forms. "Already have an account" uses `pop`, because Login is right under it.

**lib/pages/home_page.dart**: AppBar with a settings icon (`push` to Settings) and a `GridView.builder` that builds one `ProductCard` per product. Tapping a card does `push` to the details page and passes the product.

**lib/pages/product_details_page.dart** (bonus): receives a `Product` through its constructor and shows the picture, name, price and description. Back is automatic because we used `push`.

**lib/pages/settings_page.dart**: the dark mode `SwitchListTile` calls `MyApp.of(context).setDark(value)`. The language button calls `context.setLocale(...)` to switch between English and Arabic. Arabic automatically flips the layout to right-to-left.

## Navigation cheat sheet
- `push`: open a page on top, Back returns.
- `pop`: close the current page.
- `pushReplacement`: open a page and remove the current one.
- `pushAndRemoveUntil(..., (r) => false)`: open a page and remove everything before it.

## Likely questions in the talk
- Why `StatefulWidget` for MyApp? It holds the theme mode, which changes.
- Why `pushReplacement` after splash? So Back does not go to the splash.
- How does Arabic work? Keys in `ar.json`, `.tr()`, and `setLocale`.
- Where would a real image go? Put it in `assets/images/`, register it in pubspec, and use `Image.asset` instead of the icon.

## Before you hand in
Run in English and Arabic, light and dark. Keep pages in `lib/pages/` and widgets in `lib/widgets/`. Push to GitHub and invite the instructor.

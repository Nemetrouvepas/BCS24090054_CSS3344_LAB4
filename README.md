# StyleTS (Lab 04)

Source files from the lab, ready to use. Flutter was not installed on this machine, so the `android/` folder still has to be generated.

## Setup

From the folder `MAD TUTORIAL`:

```bash
flutter create --platforms=android --project-name style_ts style_ts_tmp
cp -R style_ts_tmp/android style_ts/android
rm -rf style_ts_tmp
cd style_ts
flutter pub get
```

Then set `minSdk = 24` in `android/app/build.gradle.kts` (Exercise 4.9, Step 2).

If the Android build fails with `desugar_jdk_libs` or a minSdk error from `flutter_secure_storage`, check that `minSdk` is 24 or higher.

## Run and test

```bash
flutter emulators --launch Pixel_7
flutter run -d emulator-5554
flutter test -j 1 -r expanded     # expects 11 passing tests
```

## What is here

- `lib/`: models, theme, database (SQLite), camera_screen (real camera), 5 screens and main.
- `test/`: `db_test.dart` (3 tests) and `ui_test.dart` (8 tests).
- Part 4 final task: `lib/theme_prefs.dart` stores the Light/Dark choice in `flutter_secure_storage` (Android Keystore).
  `main.dart` loads it at startup and saves it on every toggle. The toggle icon is in the wardrobe header.

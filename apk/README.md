# Release APK

This folder is reserved for the compiled release APK for **CALIVA (`caliva_app`)**.

To generate the release APK (once an `android/` platform directory is present in `Source-Code/`):

```bash
cd Source-Code
flutter build apk --release
```

Then copy `Source-Code/build/app/outputs/flutter-apk/app-release.apk` into this folder.

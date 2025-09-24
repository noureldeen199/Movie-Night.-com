Movie Night - Flutter scaffold
------------------------------
This is a scaffold for the Movie Night Android app (APK). It includes:
- Dark neon theme
- Placeholder Home, Details, and Player screens
- better_player integration to play HLS/MP4 links inside the app

Important:
- This environment CANNOT build APKs. You must build the APK on your machine or CI.
- Replace placeholders (API endpoints, Firebase config) before releasing.

How to build (locally):
1. Install Flutter SDK: https://flutter.dev/docs/get-started/install
2. Navigate to the project directory:
   cd movie_night_flutter
3. Get packages:
   flutter pub get
4. Connect an Android device or start an emulator.
5. For debug run:
   flutter run
6. To build release APK:
   flutter build apk --release
7. Sign the APK using your keystore (see Flutter docs).

CI/CD (recommended):
- Use GitHub Actions to run `flutter build apk` on push to main and upload artifact.
- Provide keystore via GitHub Secrets and sign in workflow.

Notes on streaming servers:
- The app plays the `playUrl` directly via ExoPlayer (better_player).
- If servers block CORS or require headers, configure a proxy endpoint on your server (Node/Express) and let the app call that proxy.

Replace:
- lib/services/api.dart -> point to your admin panel API
- Add real UI, models, caching, favorites, auth as needed.


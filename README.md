Match

Match helps friends and couples find movies they both want to watch. Swipe through films together, and when your preferences align, you've got a match. No more arguing about what to watch.

Features

Swipe through a curated selection of movies with someone else in real time. See what they're swiping on the same screen. Get instant notifications when you both like the same movie. Create watch lists together with your matches. Filter by genre, rating, and release date to narrow down options.

Requirements

Flutter 3.0 or higher. Dart 3.0 or higher. Android 6.0 and above or iOS 12.0 and above.

Installation

Clone the repository. Run flutter pub get to install dependencies. Run flutter run to launch the app on your device or emulator.

Setup

Create a new Firebase project and add your configuration files. For Android, place google-services.json in android/app/. For iOS, place GoogleService-Info.plist in ios/Runner/. Update lib/config/firebase_config.dart with your project credentials.

Project Structure

lib/main.dart: Entry point of the application. lib/screens/: All UI screens including home, match, and profile. lib/models/: Data models for users, movies, and matches. lib/services/: API calls, authentication, and database operations. lib/widgets/: Reusable UI components. lib/utils/: Constants, helpers, and utilities.

Running Tests

Run flutter test to execute unit and widget tests.

Building for Release

Android: Run flutter build apk or flutter build appbundle for Google Play. iOS: Run flutter build ios and open the generated Xcode project.

Troubleshooting

If dependencies fail to resolve, run flutter clean followed by flutter pub get. On iOS, run cd ios && pod install && cd ... if you encounter build issues. Make sure your emulator or device has at least 2GB of free storage.

Contributing

Fork the repository, create a feature branch, and submit a pull request with a clear description of your changes.

License

This project is licensed under the MIT License. See LICENSE file for details.

Contact

For issues or questions, open an issue on the repository or reach out to the team.
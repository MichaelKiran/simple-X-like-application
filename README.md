# X-Like Application (Twitter Clone)

A simple Twitter/X-like social media application built with Flutter and Firebase. This app allows users to create accounts, post tweets (up to 280 characters), and view a real-time feed of all tweets.

## Features

- **User Authentication**: Sign up and sign in using email and password via Firebase Authentication
- **Tweet Creation**: Post tweets with a maximum length of 280 characters
- **Real-time Feed**: View all tweets in chronological order (newest first) with real-time updates
- **User Profiles**: Customize your profile with a name and profile picture
- **Profile Picture Upload**: Upload and update profile pictures stored in Firebase Storage
- **Settings Management**: Update user name and profile picture through a settings page
- **Responsive UI**: Clean, Twitter-inspired user interface

## Screenshots

The app features a familiar Twitter-like interface with:
- Home feed displaying tweets from all users
- Tweet creation dialog
- User authentication screens
- Settings page for profile customization

## Tech Stack

- **Framework**: Flutter (SDK ^3.9.0)
- **State Management**: Flutter Riverpod (^3.1.0)
- **Backend**: Firebase
  - Firebase Authentication (^6.1.3)
  - Cloud Firestore (^6.1.1)
  - Firebase Storage (^13.0.5)
- **UI Libraries**:
  - Font Awesome Flutter (^10.12.0)
  - Flutter Awesome Icon (^0.0.1)
- **Image Handling**: Image Picker (^1.2.1)

## Project Structure

```
lib/
├── main.dart                 # App entry point with Firebase initialization
├── firebase_options.dart     # Firebase configuration
├── models/
│   ├── tweet.dart           # Tweet data model
│   └── users.dart           # User data model (FirebaseUser)
├── pages/
│   ├── home.dart            # Main feed page
│   ├── create.dart          # Tweet creation page
│   ├── signin.dart          # Sign-in page
│   ├── signup.dart          # Sign-up page
│   └── settings.dart        # User settings page
└── providers/
    ├── user_provider.dart   # User state management
    └── tweet_provider.dart  # Tweet feed and posting logic
```

## Getting Started

### Prerequisites

- Flutter SDK (version ^3.9.0)
- Dart SDK
- Firebase project with the following services enabled:
  - Firebase Authentication (Email/Password)
  - Cloud Firestore
  - Firebase Storage
- IDE (VS Code, Android Studio, or IntelliJ IDEA)

### Installation

1. Clone the repository:
```bash
git clone https://github.com/MichaelKiran/x-like-application-simple-.git
cd flutter_app
```

2. Install dependencies:
```bash
flutter pub get
```

3. Configure Firebase:
   - Create a Firebase project at [Firebase Console](https://console.firebase.google.com/)
   - Enable Email/Password authentication
   - Create a Cloud Firestore database
   - Enable Firebase Storage
   - Download and add your configuration files:
     - For Android: `google-services.json` to `android/app/`
     - For iOS: `GoogleService-Info.plist` to `ios/Runner/`
   - Update `lib/firebase_options.dart` with your Firebase configuration

4. Run the app:
```bash
flutter run
```

## Firebase Setup

### Firestore Collections

The app uses two main Firestore collections:

1. **users** collection:
```json
{
  "email": "user@example.com",
  "name": "User Name",
  "profilePic": "https://example.com/profile.jpg"
}
```

2. **tweets** collection:
```json
{
  "uid": "user_document_id",
  "profilePic": "https://example.com/profile.jpg",
  "name": "User Name",
  "tweet": "Tweet content here",
  "postTime": "Timestamp"
}
```

### Storage Structure

Profile pictures are stored in Firebase Storage under:
```
users/{userId}/profile_image
```

## Usage

1. **Sign Up**: Create a new account with email and password
2. **Sign In**: Log in with existing credentials
3. **Post Tweet**: Click the floating action button (+) on the home page
4. **View Feed**: Scroll through tweets from all users on the home page
5. **Update Profile**:
   - Open the drawer menu (top-left profile icon)
   - Navigate to Settings
   - Update your name or profile picture
6. **Sign Out**: Access the drawer menu and select "Sign Out"

## Key Features Explained

### State Management
The app uses Riverpod for state management with two main providers:
- `userProvider`: Manages current user state and authentication
- `feedProvider`: Streams tweets from Firestore in real-time
- `tweetProvider`: Handles tweet posting functionality

### Authentication Flow
- The app uses `StreamBuilder` to listen to Firebase Authentication state changes
- Users are automatically redirected to the home page when authenticated
- User data is stored in Firestore and synchronized with the local state

### Real-time Updates
- Tweet feed updates automatically when new tweets are posted
- Uses Firestore's `snapshots()` stream for real-time data synchronization

## Building for Production

### Android
```bash
flutter build apk --release
# or for app bundle
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

### Web
```bash
flutter build web --release
```

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is open source and available under the MIT License.

## Author

Michael Kiran

## Acknowledgments

- Flutter team for the amazing framework
- Firebase for backend services
- Font Awesome for icons
- Twitter/X for design inspiration

## Future Enhancements

Potential features to add:
- Like/favorite tweets
- Comment on tweets
- Follow/unfollow users
- User-specific feeds
- Tweet deletion
- Image attachments in tweets
- Hashtag support
- Search functionality
- Notification system
- Direct messaging

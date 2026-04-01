# Firebase Authentication Setup Guide

## What's Been Implemented

This document outlines all the changes made to implement Firebase authentication with Login and Signup screens.

### 1. **Dependencies Added** (`pubspec.yaml`)
```yaml
firebase_core: ^3.1.0
firebase_auth: ^5.1.0
```

### 2. **Files Created**

#### a. **`lib/services/auth_service.dart`** - Authentication Service
- `signUp()`: Register new users with email and password
- `login()`: Sign in existing users
- `signOut()`: Log out users
- `resetPassword()`: Password reset functionality
- `authStateChanges`: Stream to listen to authentication state changes
- `currentUser`: Get the currently logged-in user

#### b. **`lib/firebase_options.dart`** - Firebase Configuration
- Contains Firebase project configuration for all platforms (Android, iOS, Web, Windows, macOS, Linux)
- **IMPORTANT**: Update with your actual Firebase credentials

#### c. **Enhanced `lib/screens/login_screen.dart`**
- Professional login UI with email and password fields
- Password visibility toggle
- Error message display
- Loading state during authentication
- Link to signup screen
- Integration with Firebase authentication

#### d. **Enhanced `lib/screens/signup_screen.dart`**
- Professional signup UI with name, email, password fields
- Password confirmation field
- Terms and conditions checkbox
- Error message display
- Loading state during registration
- Integration with Firebase authentication
- Link back to login

### 3. **Files Modified**

#### a. **`lib/main.dart`**
- Firebase initialization on app startup
- Authentication state stream listening
- Automatic routing based on user authentication status
- Route definitions for `/login`, `/signup`, and `/home`

#### b. **`lib/views/widget_tree.dart`**
- Added logout functionality
- Added logout button in AppBar
- Integrated AuthService for sign-out

## Setup Instructions

### Step 1: Update Firebase Configuration
1. Run Firebase CLI in your project:
   ```bash
   flutterfire configure
   ```

2. This will auto-generate the correct `firebase_options.dart` file with your Firebase credentials.

3. If you need to do it manually:
   - Go to [Firebase Console](https://console.firebase.google.com)
   - Select your project "flutter-tailor-app"
   - Go to Project Settings
   - Copy authentication credentials for each platform
   - Update `lib/firebase_options.dart` with your actual API keys and IDs

### Step 2: Install Dependencies
```bash
flutter pub get
```

### Step 3: Firebase Setup
1. Enable Email/Password authentication:
   - Go to Firebase Console → Authentication → Sign-in method
   - Enable "Email/Password" provider

2. Configure Android (if needed):
   - Update Android package name in Firebase Console
   - Download and use the google-services.json file

3. Configure iOS (if needed):
   - Update iOS bundle ID in Firebase Console
   - Download and use GoogleService-Info.plist

### Step 4: Run the App
```bash
flutter run
```

## Authentication Flow

```
App Start
    ↓
Firebase Initialization
    ↓
Check Authentication State (Stream)
    ↓
    ├─→ User Authenticated → Show WidgetTree (Main App)
    │
    └─→ No User → Show LoginScreen
         ↓
         ├─→ New User? → SignupScreen → Create Account → WidgetTree
         │
         └─→ Existing User? → LoginScreen → Login → WidgetTree
                          ↓
                    Logout Button in AppBar → Back to LoginScreen
```

## Screen Features

### Login Screen
- Email input with validation
- Password input with visibility toggle
- Error message display
- Loading indicator during authentication
- "Sign Up" link for new users
- "Forgot Password" link (placeholder)

### Signup Screen
- Full name input
- Email input with validation
- Password input with visibility toggle
- Confirm password field
- Terms & conditions checkbox
- Error message display
- Loading indicator during registration
- "Login" link for existing users

### Home Screen (WidgetTree)
- Logout button in AppBar
- Dark mode toggle
- Bottom navigation
- Settings access

## Error Handling

The authentication service catches and displays:
- Email already in use
- Invalid email format
- Weak password
- Wrong password
- User not found
- Network errors
- Password mismatch (signup)
- Custom error messages

## Security Best Practices

1. **Passwords are never stored locally** - Firebase handles all authentication
2. **Secure token management** - Firebase Auth manages tokens automatically
3. **Error messages don't reveal sensitive information**
4. **Password fields are obscured** - with toggle visibility option
5. **Validation on signup** - Confirmation password matching

## Testing

### Test Signup:
1. Launch app → Tap "Sign Up"
2. Enter: Name, Email, Password, Confirm Password
3. Check "I agree to Terms & Conditions"
4. Tap "SIGN UP"
5. Should navigate to home screen

### Test Login:
1. Go back to login or logout
2. Enter the email and password from signup
3. Tap "LOGIN"
4. Should navigate to home screen

### Test Logout:
1. In home screen, tap logout icon in AppBar
2. Should return to login screen

## Troubleshooting

**App shows blank screen:**
- Ensure Firebase is properly initialized
- Check that firebase_options.dart has valid credentials

**Cannot create account:**
- Verify Email/Password is enabled in Firebase Console
- Check internet connection

**Login fails:**
- Ensure account was created first
- Check email and password are correct
- Verify Firebase project is active

**Logout not working:**
- Ensure signOut() completes before navigation
- Check context.mounted before navigating

## Next Steps

1. Add Google Sign-In authentication
2. Add phone OTP verification
3. Add forgot password email reset
4. Add user profile data to Firestore
5. Add social media authentication (Facebook, Apple, etc.)
6. Implement remember me functionality
7. Add 2FA support

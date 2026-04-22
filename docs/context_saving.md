# Context Saving Feature

## Overview
The app now remembers user sessions and restores the last viewed screen when reopened within 30 days.

## Features

### 1. Session Persistence (30 Days)
- User stays logged in for 30 days after successful authentication
- Session automatically expires after 30 days
- Session extends on each app use

### 2. Last Route Restoration
- App remembers the last screen you were viewing
- On app restart, navigates back to that screen automatically
- Works across app restarts and device reboots

### 3. Automatic Redirect
- If session expired → redirects to login
- If session valid → restores last route
- Auth screens bypass session checks

## Implementation

### SessionManager
Location: `lib/core/storage/session_manager.dart`

```dart
// Save session after login
await sessionManager.saveSession(
  userId: user.id,
  token: authToken,
);

// Check if session is valid
final isValid = await sessionManager.isSessionValid();

// Get last route
final lastRoute = sessionManager.getLastRoute();

// Clear session on logout
await sessionManager.clearSession();

// Extend session (auto-called on app use)
await sessionManager.extendSession();
```

### Router Integration
The router automatically:
1. Checks session validity on navigation
2. Redirects to login if session expired
3. Restores last route if session valid
4. Saves current route on every navigation

### Usage in Features

#### Login Flow
```dart
// After successful login
final user = await authRepo.loginWithPhone(phone);
// Session is automatically saved in MockAuthRepository
```

#### Logout
```dart
// In any screen
final sessionManager = ref.read(sessionManagerProvider);
await sessionManager.clearSession();
context.go('/login');
```

#### Check Auth Status
```dart
final sessionManager = ref.read(sessionManagerProvider);
final isLoggedIn = await sessionManager.isSessionValid();
```

## Storage

### Secure Storage (Encrypted)
- Auth token

### SharedPreferences (Plain)
- User ID
- Session expiry timestamp
- Last route path

## Configuration

### Session Duration
Default: 30 days
To change, edit `_sessionDurationDays` in `SessionManager`:

```dart
static const _sessionDurationDays = 30; // Change this value
```

### Excluded Routes
Auth routes automatically bypass session checks:
- `/login`
- `/otp-verification`
- `/mpin-setup`
- `/biometric-setup`
- `/splash`

## Testing

### Test Session Expiry
```dart
// Manually set expiry in the past
final prefs = await SharedPreferences.getInstance();
await prefs.setInt('session_expiry', 0);
```

### Test Route Restoration
1. Navigate to any screen (e.g., `/accounts/cards`)
2. Close the app completely
3. Reopen the app
4. Should restore to `/accounts/cards`

### Test Logout
1. Tap logout button
2. Should clear session and redirect to login
3. Reopen app → should show login screen

## Security Notes

- Auth tokens stored in encrypted secure storage
- Session expiry enforced on every navigation
- No sensitive data in SharedPreferences
- Session cleared on explicit logout
- Auto-logout after 30 days of inactivity

## Future Enhancements

- [ ] Biometric quick login after session expiry
- [ ] Remember multiple sessions (multi-account)
- [ ] Session activity tracking
- [ ] Remote session invalidation
- [ ] Configurable session duration per user

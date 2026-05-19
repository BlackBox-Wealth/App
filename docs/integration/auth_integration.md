# Auth Module — API Integration Documentation

**Last Updated:** July 2026  
**Base URL:** `https://api.WealthVaultbank.com/v1`  
**Auth Prefix:** `/auth`  
**Status:** ✅ All 22 endpoints fully integrated

---

## Table of Contents

1. [Architecture Overview](#1-architecture-overview)
2. [Domain Models](#2-domain-models)
3. [Endpoint Reference](#3-endpoint-reference)
   - [Registration Flow](#31-registration-flow)
   - [Login Flow](#32-login-flow)
   - [Session Management](#33-session-management)
   - [OTP (Authenticated User)](#34-otp-authenticated-user)
   - [Password Reset Flow](#35-password-reset-flow)
   - [Recovery Info Management](#36-recovery-info-management)
   - [Profile Update](#37-profile-update)
   - [Security](#38-security)
4. [UI Flows](#4-ui-flows)
5. [State Management](#5-state-management)
6. [Error Handling](#6-error-handling)
7. [File Map](#7-file-map)

---

## 1. Architecture Overview

The auth module follows Clean Architecture with four layers:

```
Presentation (Screens + AuthNotifier)
        │  ref.read(authProvider.notifier).method()
        ▼
Domain (AuthRepository interface + entities)
        │  Either<Failure, T>
        ▼
Data (AuthRepositoryImpl + AuthRemoteDataSourceImpl)
        │  HttpClient (Dio)
        ▼
Backend API  POST/GET/PUT  /api/v1/auth/*
```

**Key patterns used:**
- `Either<Failure, T>` — every repository method returns Left (failure) or Right (success), never throws
- `AsyncNotifier<User?>` — `authProvider` holds the current user state; `null` = unauthenticated
- `ProfileUpdateRequest.toJson()` — shared serialiser for all profile/recovery body payloads
- All DioExceptions are mapped to typed `Failure` subclasses in `_mapDioExceptionToFailure`

---

## 2. Domain Models

### `User` — `lib/features/auth/domain/entities/user.dart`

The full user entity returned by `GET /auth/me` and embedded in auth responses.

| Dart field | JSON key | Type | Required |
|---|---|---|---|
| `id` | `id` | `String` | ✅ |
| `email` | `email` | `String` | ✅ |
| `fullName` | `full_name` | `String` | ✅ |
| `phone` | `phone` | `String` | ✅ |
| `role` | `role` | `String` | ✅ |
| `kycStatus` | `kyc_status` | `String` | ✅ |
| `isActive` | `is_active` | `bool` | ✅ |
| `createdAt` | `created_at` | `DateTime` | ✅ |
| `avatarUrl` | `avatar_url` | `String?` | — |
| `recoveryEmail` | `recovery_email` | `String?` | — |
| `recoveryPhone` | `recovery_phone` | `String?` | — |
| `isFirstTimeInvestor` | `is_first_time_investor` | `bool?` | — |
| `isNewUser` | `is_new_user` | `bool?` | — |
| `language` | `language` | `String?` | — |
| `themeMode` | `theme_mode` | `String?` | — |
| `accessibility` | `accessibility` | `Map<String,dynamic>?` | — |

### `AuthResponse` — same file

Wraps a `User` with optional tokens returned on login / register / refresh.

| Dart field | JSON key | Type |
|---|---|---|
| `user` | `user` | `User` |
| `accessToken` | `access_token` | `String?` |
| `refreshToken` | `refresh_token` | `String?` |
| `message` | `message` | `String` |

### `OtpResponse` — same file

Returned by all OTP send/verify endpoints.

| Dart field | JSON key | Type |
|---|---|---|
| `message` | `message` | `String` |
| `otpDebug` | `otp_debug` | `String?` |
| `phone` | `phone` | `String?` |
| `email` | `email` | `String?` |
| `verified` | `verified` | `bool?` |

### `ProfileUpdateRequest` — same file

Shared request body used by `PUT /auth/recovery-info`, `POST /auth/recovery-info/send-otp`, and `PUT /auth/profile`. All fields are optional — only non-null fields are serialised.

```dart
ProfileUpdateRequest(
  fullName: 'Jane Doe',
  recoveryEmail: 'jane@backup.com',
  language: 'en',
).toJson()
// → { "full_name": "Jane Doe", "recovery_email": "jane@backup.com", "language": "en" }
```

---

## 3. Endpoint Reference

### 3.1 Registration Flow

Registration is a **3-step flow** handled entirely within `RegisterScreen` using an in-place `_RegStep` enum (`details → emailOtp → phoneOtp`).

---

#### `POST /auth/register`

Initiates registration. Validates details and sends an email OTP.

**Datasource method:** `register()`  
**Repository method:** `register()`  
**Notifier method:** `register()`  
**Called from:** `RegisterScreen` — Step 1 (`_RegStep.details`)

**Request body (JSON):**
```json
{
  "email": "user@example.com",
  "password": "stringst",
  "full_name": "string",
  "phone": "stringstri",
  "role": "customer",
  "captcha_token": "string"
}
```

> `role` is always hardcoded to `"customer"` in the datasource.  
> `captcha_token` is currently sent as `"captcha_verified"` (checkbox-based mock; replace with real reCAPTCHA token when available).

**Success:** `201` → `AuthResponse` (user + message). `authProvider` state is set to the returned user.  
**On success in UI:** advances to `_RegStep.emailOtp`.

---

#### `POST /auth/register/send-email-otp`

Resends the email OTP during registration.

**Datasource method:** `sendEmailOtp()`  
**Query param:** `email`  
**Called from:** `RegisterScreen` — `OtpTimerWidget.onResend` in Step 2

---

#### `POST /auth/register/verify-email-otp`

Verifies the email OTP. On success, immediately calls `send-phone-otp` and advances to Step 3.

**Datasource method:** `verifyEmailOtp()`  
**Query params:** `email`, `otp`  
**Called from:** `RegisterScreen` — Step 2 (`_RegStep.emailOtp`)

**On success in UI:** calls `sendPhoneOtpForRegistration()` then advances to `_RegStep.phoneOtp`.

---

#### `POST /auth/register/send-phone-otp`

Sends OTP to the phone number during registration.

**Datasource method:** `sendPhoneOtpForRegistration()`  
**Query param:** `phone`  
**Called from:** `RegisterScreen` — automatically after email OTP verified; also `OtpTimerWidget.onResend` in Step 3

---

#### `POST /auth/register/complete`

Completes registration after both OTPs are verified. Creates the account.

**Datasource method:** `completeRegistration()`  
**Repository method:** `completeRegistration()`  
**Notifier method:** `completeRegistration()`  
**Called from:** `RegisterScreen` — Step 3 (`_RegStep.phoneOtp`)

**Request body (JSON):**
```json
{
  "email": "string",
  "password": "string",
  "full_name": "string",
  "phone": "stringstri",
  "email_otp": "string",
  "phone_otp": "string",
  "captcha_token": "string"
}
```

**Success:** `201` → `AuthResponse`. `authProvider` state is set to the returned user.  
**On success in UI:** navigates to `/mpin-setup`.

---

#### `POST /auth/send-phone-otp`

Sends OTP to phone for SIM binding verification (used post-registration and during login SIM checks).

**Datasource method:** `sendPhoneOtp()`  
**Request body:** `{ "phone": "stringstri" }`

---

#### `POST /auth/verify-phone`

Verifies phone OTP for SIM binding.

**Datasource method:** `verifyPhone()`  
**Request body:** `{ "phone": "stringstri", "otp": "string" }`

---

### 3.2 Login Flow

#### `POST /auth/login`

Authenticates user with email, password, and captcha.

**Datasource method:** `login()`  
**Repository method:** `login()`  
**Notifier method:** `login()`  
**Called from:** `LoginScreen._handleLogin()`

**Request body (JSON):**
```json
{
  "email": "user@example.com",
  "password": "string",
  "captcha_token": "string"
}
```

> `captcha_token` is sent as `"captcha_verified"` from the checkbox. Replace with real token when integrating reCAPTCHA.

**Success:** `200` → `AuthResponse`. `authProvider` state is set to the returned user.  
**On success in UI:** navigates to `/mpin-setup`.  
**On failure:** error snackbar shown; `authProvider` state set to error.

---

### 3.3 Session Management

#### `GET /auth/me`

Fetches the currently authenticated user. Called automatically on app start inside `AuthNotifier.build()`.

**Datasource method:** `getCurrentUser()`  
**Returns:** Full `User` entity including all optional fields (`recoveryEmail`, `language`, `themeMode`, etc.)  
**Called from:** `AuthNotifier.build()` (app start) and `AuthNotifier.updateProfile()` (after profile update to refresh state)

---

#### `POST /auth/refresh`

Refreshes the access token using a cookie-based session or optional refresh token body.

**Datasource method:** `refresh()`  
**Notifier method:** `refresh()`  
**Request body:** `{ "refresh_token": "..." }` (optional — omit to use cookie)  
**Success:** `200` → `AuthResponse`. `authProvider` state updated with refreshed user.

---

#### `POST /auth/logout`

Clears the server-side session/cookie.

**Datasource method:** `logout()`  
**Notifier method:** `logout()`  
**Called from:** any logout button in the app  
**On success:** `authProvider` state set to `null` (unauthenticated).

---

### 3.4 OTP (Authenticated User)

These endpoints are for OTP challenges on an already-authenticated session (e.g. step-up verification for high-risk transactions).

#### `POST /auth/send-otp`

Generates and stores an OTP in Redis for the authenticated user.

**Datasource method:** `sendOtp()`  
**No request body required.**

---

#### `POST /auth/verify-otp`

Verifies the OTP for the authenticated user.

**Datasource method:** `verifyOtp()`  
**Query param:** `otp`

---

### 3.5 Password Reset Flow

Handled by `ForgotPasswordScreen` as a 3-step in-place flow (`_ResetStep.email → otp → newPassword`).

---

#### `POST /auth/request-password-reset`

Sends an OTP to the user's recovery email/phone.

**Datasource method:** `requestPasswordReset()`  
**Notifier method:** `requestPasswordReset()`  
**Called from:** `ForgotPasswordScreen` — Step 1 (`_ResetStep.email`)  
**Also called from:** `OtpTimerWidget.onResend` in Step 2

**Request body (JSON):**
```json
{ "email": "user@example.com" }
```

**On success in UI:** advances to `_ResetStep.otp`.

---

#### `POST /auth/reset-password`

Resets the password after OTP verification.

**Datasource method:** `resetPassword()`  
**Notifier method:** `resetPassword()`  
**Called from:** `ForgotPasswordScreen` — Step 3 (`_ResetStep.newPassword`)

**Request body (JSON):**
```json
{
  "email": "user@example.com",
  "otp": "string",
  "new_password": "stringst"
}
```

**On success in UI:** shows success snackbar and navigates to `/login`.

---

### 3.6 Recovery Info Management

Three endpoints manage the user's recovery email and phone. They share the `ProfileUpdateRequest` body shape.

---

#### `PUT /auth/recovery-info`

Updates recovery email and phone (no OTP verification — use `verify-and-update` for verified update).

**Datasource method:** `updateRecoveryInfo()`  
**Notifier method:** `updateRecoveryInfo(ProfileUpdateRequest)`

**Request body (JSON):**
```json
{
  "full_name": "string",
  "phone": "string",
  "avatar_url": "string",
  "recovery_email": "user@example.com",
  "recovery_phone": "stringstri",
  "language": "string",
  "theme_mode": "string",
  "accessibility": {},
  "is_new_user": true
}
```

> Only include fields you want to update — `ProfileUpdateRequest.toJson()` omits null fields automatically.

---

#### `POST /auth/recovery-info/send-otp`

Sends OTP to the new recovery email and phone for verification before updating.

**Datasource method:** `sendRecoveryOtp()`  
**Notifier method:** `sendRecoveryOtp(ProfileUpdateRequest)`  
**Request body:** same shape as `PUT /auth/recovery-info`

---

#### `POST /auth/recovery-info/verify-and-update`

Verifies OTPs and commits the recovery info update.

**Datasource method:** `verifyAndUpdateRecoveryInfo()`  
**Notifier method:** `verifyAndUpdateRecoveryInfo()`

**Query params (all optional):**

| Param | Type | Description |
|---|---|---|
| `recovery_email` | `String?` | New recovery email |
| `recovery_phone` | `String?` | New recovery phone |
| `email_otp` | `String?` | OTP sent to recovery email |
| `phone_otp` | `String?` | OTP sent to recovery phone |

---

### 3.7 Profile Update

#### `PUT /auth/profile`

Updates non-sensitive profile fields (name, avatar, language, theme, accessibility).

**Datasource method:** `updateProfile()`  
**Notifier method:** `updateProfile(ProfileUpdateRequest)`  
**Request body:** same shape as `PUT /auth/recovery-info`

**Side effect:** on success, `AuthNotifier.updateProfile()` automatically calls `GET /auth/me` and refreshes `authProvider` state with the updated user.

---

### 3.8 Security

#### `POST /auth/security/report`

Called when the user taps "This wasn't me" on a suspicious login notification. Flags the session for security review.

**Datasource method:** `reportUnauthorizedLogin()`  
**Notifier method:** `reportUnauthorizedLogin()`  
**No request body required.**

**Side effect:** on success, `authProvider` state is set to `null` (user is logged out locally).

---

## 4. UI Flows

### Registration (`RegisterScreen`)

```
/register
    │
    ├─ Step 1: Details form (name, email, phone, password, captcha)
    │       └─ POST /auth/register
    │               ↓ success
    ├─ Step 2: Email OTP (6-digit, 60s timer)
    │       ├─ POST /auth/register/verify-email-otp
    │       │       ↓ success → auto-calls POST /auth/register/send-phone-otp
    │       └─ Resend: POST /auth/register/send-email-otp
    │               ↓
    ├─ Step 3: Phone OTP (6-digit, 60s timer)
    │       ├─ POST /auth/register/complete
    │       └─ Resend: POST /auth/register/send-phone-otp
    │               ↓ success
    └─ /mpin-setup
```

### Login (`LoginScreen`)

```
/login
    │
    ├─ Email + Password + Captcha checkbox
    │       └─ POST /auth/login
    │               ↓ success
    └─ /mpin-setup
```

### Password Reset (`ForgotPasswordScreen`)

```
/forgot-password
    │
    ├─ Step 1: Email input
    │       └─ POST /auth/request-password-reset
    │               ↓ success
    ├─ Step 2: OTP input (60s timer)
    │       ├─ Advance to Step 3 (OTP verified at reset call)
    │       └─ Resend: POST /auth/request-password-reset
    │               ↓
    ├─ Step 3: New password input
    │       └─ POST /auth/reset-password (email + otp + new_password)
    │               ↓ success
    └─ /login
```

---

## 5. State Management

All auth state lives in a single `AsyncNotifier`:

```dart
// Read current user anywhere
final user = ref.watch(currentUserProvider); // User?

// Check auth status
final isLoggedIn = ref.watch(isAuthenticatedProvider); // bool

// Call auth operations
final notifier = ref.read(authProvider.notifier);
await notifier.login(email: ..., password: ..., captchaToken: ...);
await notifier.logout();
await notifier.updateProfile(ProfileUpdateRequest(language: 'hi'));
await notifier.reportUnauthorizedLogin();
```

### Provider dependency chain

```
httpClientProvider
    └─ authRemoteDataSourceProvider (AuthRemoteDataSourceImpl)
            └─ authRepositoryProvider (AuthRepositoryImpl)
                    └─ authProvider (AuthNotifier)
                            ├─ isAuthenticatedProvider
                            └─ currentUserProvider
```

### State transitions

| Action | `authProvider` state after |
|---|---|
| App start — session valid | `AsyncData(User)` |
| App start — no session | `AsyncData(null)` |
| `login()` success | `AsyncData(User)` |
| `register()` / `completeRegistration()` success | `AsyncData(User)` |
| `logout()` success | `AsyncData(null)` |
| `reportUnauthorizedLogin()` success | `AsyncData(null)` |
| `updateProfile()` success | `AsyncData(User)` (refreshed via `GET /auth/me`) |
| Any method failure | `AsyncError(Failure)` |

---

## 6. Error Handling

All `DioException`s are mapped in `AuthRepositoryImpl._mapDioExceptionToFailure()`:

| HTTP status / condition | `Failure` type | Code |
|---|---|---|
| Connection / receive / send timeout | `NetworkFailure` | `TIMEOUT` |
| `401 Unauthorized` | `AuthenticationFailure` | `AUTH_FAILED` |
| `403 Forbidden` | `AuthorizationFailure` | `AUTHZ_DENIED` |
| Any other HTTP error | `ServerFailure` | HTTP status code |
| No response (network down) | `NetworkFailure` | — |

**Usage pattern in screens:**

```dart
final result = await ref.read(authProvider.notifier).login(
  email: _emailController.text.trim(),
  password: _passwordController.text,
  captchaToken: 'captcha_verified',
);

result.fold(
  (failure) => ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(failure.message), backgroundColor: Colors.red),
  ),
  (_) => context.go('/mpin-setup'),
);
```

---

## 7. File Map

```
lib/features/auth/
├── domain/
│   ├── entities/
│   │   └── user.dart                  User, AuthResponse, OtpResponse, ProfileUpdateRequest
│   └── repositories/
│       └── auth_repository.dart       AuthRepository (22 method contracts)
│
├── data/
│   ├── models/
│   │   ├── user_model.dart            UserModel, AuthResponseModel, OtpResponseModel (Freezed)
│   │   ├── user_model.freezed.dart    Generated
│   │   └── user_model.g.dart          Generated (JSON serialisation)
│   ├── datasources/
│   │   └── auth_remote_datasource.dart  AuthRemoteDataSource + AuthRemoteDataSourceImpl
│   └── repositories/
│       └── auth_repository_impl.dart  AuthRepositoryImpl (DioException → Failure mapping)
│
└── presentation/
    ├── providers/
    │   └── auth_provider.dart         AuthNotifier, authProvider, isAuthenticatedProvider,
    │                                  currentUserProvider, httpClientProvider,
    │                                  authRemoteDataSourceProvider, authRepositoryProvider
    └── screens/
        └── auth_screens.dart          RegisterScreen, LoginScreen, ForgotPasswordScreen,
                                       OtpVerificationScreen, MpinSetupScreen,
                                       MpinLoginScreen, BiometricSetupScreen,
                                       BiometricLoginScreen, DeviceVerificationScreen,
                                       CaptchaVerificationScreen, ForgotUsernameScreen
```

---

## Endpoint Summary Table

| # | Method | Endpoint | Datasource method | Notifier method | UI entry point |
|---|---|---|---|---|---|
| 1 | POST | `/auth/register` | `register()` | `register()` | `RegisterScreen` Step 1 |
| 2 | POST | `/auth/send-phone-otp` | `sendPhoneOtp()` | `sendPhoneOtp()` | Post-register SIM binding |
| 3 | POST | `/auth/verify-phone` | `verifyPhone()` | `verifyPhone()` | SIM binding verification |
| 4 | POST | `/auth/register/send-email-otp` | `sendEmailOtp()` | `sendEmailOtp()` | `RegisterScreen` Step 2 resend |
| 5 | POST | `/auth/register/verify-email-otp` | `verifyEmailOtp()` | `verifyEmailOtp()` | `RegisterScreen` Step 2 |
| 6 | POST | `/auth/register/send-phone-otp` | `sendPhoneOtpForRegistration()` | `sendPhoneOtpForRegistration()` | `RegisterScreen` Step 2→3 |
| 7 | POST | `/auth/register/complete` | `completeRegistration()` | `completeRegistration()` | `RegisterScreen` Step 3 |
| 8 | POST | `/auth/login` | `login()` | `login()` | `LoginScreen` |
| 9 | POST | `/auth/refresh` | `refresh()` | `refresh()` | Token refresh |
| 10 | POST | `/auth/logout` | `logout()` | `logout()` | Logout button |
| 11 | GET | `/auth/me` | `getCurrentUser()` | — (via `build()`) | App start + post-profile-update |
| 12 | POST | `/auth/send-otp` | `sendOtp()` | `sendOtp()` | Step-up verification |
| 13 | POST | `/auth/verify-otp` | `verifyOtp()` | `verifyOtp()` | Step-up verification |
| 14 | POST | `/auth/security/report` | `reportUnauthorizedLogin()` | `reportUnauthorizedLogin()` | "This wasn't me" action |
| 15 | PUT | `/auth/recovery-info` | `updateRecoveryInfo()` | `updateRecoveryInfo()` | Recovery info settings |
| 16 | POST | `/auth/recovery-info/send-otp` | `sendRecoveryOtp()` | `sendRecoveryOtp()` | Recovery info OTP send |
| 17 | POST | `/auth/recovery-info/verify-and-update` | `verifyAndUpdateRecoveryInfo()` | `verifyAndUpdateRecoveryInfo()` | Recovery info OTP verify |
| 18 | POST | `/auth/request-password-reset` | `requestPasswordReset()` | `requestPasswordReset()` | `ForgotPasswordScreen` Step 1 |
| 19 | POST | `/auth/reset-password` | `resetPassword()` | `resetPassword()` | `ForgotPasswordScreen` Step 3 |
| 20 | PUT | `/auth/profile` | `updateProfile()` | `updateProfile()` | Profile settings |

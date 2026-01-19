# TODO: Fix Login Issue

## Problem
Setelah login, aplikasi kembali ke menu awal (login screen) instead of navigating to home screen.

## Tasks
- [x] Fix AuthWrapper logic in lib/main.dart
- [x] Add explicit navigation in lib/screens/auth/login_screen.dart
- [ ] Test login functionality

## Changes Made

### 1. lib/screens/auth/login_screen.dart
**Changes:**
- Added imports for `StudentHomeScreen` and `AdminHomeScreen`
- Modified `_handleLogin()` method to include explicit navigation after successful login
- Added role-based routing using `Navigator.pushReplacement()` to prevent back navigation to login screen
- Reduced SnackBar duration to 1 second for better UX

**Why this fixes the issue:**
- Explicit navigation ensures the app moves to the correct home screen after login
- `pushReplacement` removes login screen from navigation stack, preventing back button issues

### 2. lib/main.dart
**Changes:**
- Simplified `AuthWrapper` widget
- Removed `isLoading` check that was causing the app to get stuck
- Removed redundant `isAuthenticated` check
- Streamlined user role routing logic

**Why this fixes the issue:**
- The `isLoading` state was preventing proper navigation after login
- Simplified logic makes state changes more predictable
- Direct user null check is more reliable than `isAuthenticated` property

## How It Works Now

1. User enters credentials and clicks "Masuk"
2. `_handleLogin()` calls `authProvider.signIn()`
3. After successful authentication, user data is loaded
4. Success message is shown briefly (1 second)
5. App navigates to appropriate home screen based on user role:
   - Student → `StudentHomeScreen`
   - Admin → `AdminHomeScreen`
   - Company → Placeholder screen
6. Login screen is removed from navigation stack (can't go back)

## Testing Checklist
- [ ] Test login with student account
- [ ] Test login with admin account
- [ ] Verify navigation to correct home screen
- [ ] Verify cannot go back to login screen after successful login
- [ ] Test with invalid credentials (should show error)
- [ ] Test with network issues
- [ ] Test logout and login again

## Next Steps
1. Test the login functionality with actual Firebase accounts
2. If issues persist, check Firebase Console for:
   - Authentication is enabled (Email/Password)
   - Firestore rules are deployed
   - User documents exist in Firestore

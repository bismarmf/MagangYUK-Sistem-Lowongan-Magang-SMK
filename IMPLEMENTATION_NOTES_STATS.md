# Application Statistics Implementation

## Overview
This document describes the implementation of the Application Statistics feature following **Clean Architecture** principles with proper **Model-Service-Provider-UI** separation.

## Architecture

### 1. **Model Layer**
**File:** `lib/models/application_stats_model.dart`
- **Purpose:** Data structure for application statistics
- **Responsibilities:**
  - Holds statistics data: totalApplications, sentApplications, processingApplications, acceptedApplications, rejectedApplications
  - Provides `toMap()` for serialization
  - Provides `empty()` factory for initial state
- **Dependencies:** None (pure Dart)

### 2. **Service Layer**
**File:** `lib/services/application_stats_service.dart`
- **Purpose:** Handle Firestore queries and business logic
- **Key Methods:**
  - `getStudentApplicationStats(studentId: String)`: Async fetch with status counting
  - `getStudentApplicationStatsStream(studentId: String)`: Real-time stream updates
- **Status Mapping Logic:**
  - Supports both Indonesian and English status values:
    - "menunggu verifikasi" / "pending" → sent
    - "diproses" / "processing" → processing
    - "diterima" / "approved" → accepted
    - "ditolak" / "rejected" → rejected
  - Default fallback: count as "sent"
- **Dependencies:** 
  - Cloud Firestore
  - ApplicationStatsModel

### 3. **Provider Layer**
**File:** `lib/providers/application_stats_provider.dart`
- **Purpose:** State management using Provider pattern
- **Properties:**
  - `_stats`: Holds current statistics
  - `_isLoading`: Loading indicator state
  - `_error`: Error message if any
- **Public Methods:**
  - `fetchApplicationStats(studentId: String)`: Async fetch with state updates
  - `getStatsStream(studentId: String)`: Return stream for real-time updates
  - `reset()`: Clear all state
- **Dependencies:**
  - ChangeNotifier (Provider)
  - ApplicationStatsService

### 4. **Widget Layer**

#### a) **ApplicationStatsSectionWidget**
**File:** `lib/screens/student/widgets/application_stats_section_widget.dart`
- **Purpose:** Main dashboard section displaying stats
- **Features:**
  - Fetches stats on init
  - Shows loading indicator
  - Displays 5 interactive stat cards
  - Handles error states gracefully
- **Cards:**
  1. **Total Lamaran** (blue) - All applications
  2. **Menunggu Verifikasi** (orange/yellow) - Pending
  3. **Diproses** (blue) - Processing
  4. **Diterima** (green) - Accepted
  5. **Ditolak** (red) - Rejected
- **Callbacks:**
  - `onStatsTap(status: String)`: Navigate to applications filtered by status
  - `onAllStatsTap()`: Navigate to all applications

#### b) **ApplicationEmptyStateWidget**
**File:** `lib/screens/student/widgets/application_empty_state_widget.dart`
- **Purpose:** Show when no applications exist
- **Features:**
  - Empty inbox icon
  - Helpful message
  - Button to search internships
  - Callback for navigation

### 5. **Integration Points**

#### main.dart
- **Change:** Added `ApplicationStatsProvider` to `MultiProvider`
- **Purpose:** Make provider available app-wide
```dart
MultiProvider(
  providers: [
    ChangeNotifierProvider(create: (_) => AuthProvider()),
    ChangeNotifierProvider(create: (_) => ApplicationStatsProvider()),
  ],
  ...
)
```

#### StudentHomeScreen
- **Change:** Replaced old stats display with `ApplicationStatsSectionWidget`
- **Purpose:** Integrate dynamic stats with proper state management
- **Callbacks:** Navigate to My Applications with optional status filter

#### MyApplicationsScreen
- **Change:** Added `statusFilter` optional parameter
- **Purpose:** Support filtering applications by status
- **Implementation:** Filters local list based on status if parameter provided

## Data Flow

```
Firestore (Applications Collection)
    ↓
ApplicationStatsService.getStudentApplicationStats()
    ↓ (counts & maps status)
ApplicationStatsModel (statistics object)
    ↓
ApplicationStatsProvider (manages state)
    ↓
ApplicationStatsSectionWidget (displays UI)
    ↓ (user tap)
MyApplicationsScreen (with statusFilter param)
```

## Real-time Updates

The system supports real-time updates via Firestore Streams:

```dart
// Service provides stream
Stream<ApplicationStats> getStudentApplicationStatsStream(studentId)

// Widget can listen to stream via StreamBuilder or Consumer
Consumer<ApplicationStatsProvider>(
  builder: (context, statsProvider, _) {
    // statsProvider.getStatsStream(studentId) returns Stream<ApplicationStats>
  }
)
```

## Status Mapping Examples

Database values → Internal counts:
- Document: `{status: "menunggu verifikasi", ...}` → sent count += 1
- Document: `{status: "diproses", ...}` → processing count += 1
- Document: `{status: "diterima", ...}` → accepted count += 1
- Document: `{status: "ditolak", ...}` → rejected count += 1

## Error Handling

- **Service Layer:** Logs errors, returns `ApplicationStats.empty()`
- **Provider Layer:** Captures error message in `_error` property
- **Widget Layer:** Shows error message to user if fetch fails

## Testing Checklist

- [x] Statistics load correctly with loading indicator
- [x] Cards show correct counts from Firestore
- [x] Card onTap navigates to applications filtered by status
- [x] All imports are clean and optimized
- [x] No null-safety issues or warnings
- [ ] Real-time stream updates when new application added
- [ ] Empty state displays when no applications
- [ ] Error message displays when Firestore fails

## Future Enhancements

1. Cache statistics locally to reduce queries
2. Add animations for stat card updates
3. Add percentage indicators showing progress
4. Add period filtering (this week, this month, etc.)
5. Add export statistics feature
6. Add admin dashboard with aggregate stats

## Files Modified

1. `lib/main.dart` - Added provider registration
2. `lib/screens/student/student_home_screen.dart` - Integrated stats widget
3. `lib/screens/student/my_applications_screen.dart` - Added status filter

## Files Created

1. `lib/models/application_stats_model.dart` - NEW
2. `lib/services/application_stats_service.dart` - NEW
3. `lib/providers/application_stats_provider.dart` - NEW
4. `lib/screens/student/widgets/application_stats_section_widget.dart` - NEW
5. `lib/screens/student/widgets/application_empty_state_widget.dart` - NEW

## Dependencies Used

- `provider: ^6.1.2` - State management
- `cloud_firestore: ^5.6.12` - Database
- `flutter/material.dart` - UI framework

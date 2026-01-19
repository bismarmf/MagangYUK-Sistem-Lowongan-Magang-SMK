# Application Statistics Architecture Diagram

## Data Flow

```
┌─────────────────────────────────────────────────────────────┐
│                    FIRESTORE DATABASE                       │
│  ┌──────────────────────────────────────────────────────┐  │
│  │  collections/applications                           │  │
│  │  ├─ docId: {                                         │  │
│  │  │   studentId: "xyz123",                            │  │
│  │  │   status: "menunggu verifikasi" | "diproses"..    │  │
│  │  │   appliedAt: timestamp,                           │  │
│  │  │   ...                                             │  │
│  │  │ }                                                 │  │
│  └──────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
                          ↓
        ┌─────────────────────────────────────────────┐
        │  ApplicationStatsService                     │
        │  ✓ getStudentApplicationStats()             │
        │  ✓ getStudentApplicationStatsStream()       │
        │  ✓ Status Mapping Logic                     │
        │    - "menunggu verifikasi" → sent           │
        │    - "diproses" → processing                │
        │    - "diterima" → accepted                  │
        │    - "ditolak" → rejected                   │
        └─────────────────────────────────────────────┘
                          ↓
        ┌─────────────────────────────────────────────┐
        │  ApplicationStatsModel                       │
        │  {                                           │
        │    totalApplications: int                    │
        │    sentApplications: int                     │
        │    processingApplications: int              │
        │    acceptedApplications: int                │
        │    rejectedApplications: int                │
        │  }                                           │
        └─────────────────────────────────────────────┘
                          ↓
        ┌─────────────────────────────────────────────┐
        │  ApplicationStatsProvider                    │
        │  (ChangeNotifier)                           │
        │  ✓ _stats: ApplicationStats                 │
        │  ✓ _isLoading: bool                         │
        │  ✓ _error: String?                          │
        │  ✓ fetchApplicationStats(studentId)         │
        │  ✓ getStatsStream(studentId)                │
        └─────────────────────────────────────────────┘
                          ↓
   ┌──────────────────────────────────────────────────────┐
   │        UI Layer - Widget Composition                  │
   │  ┌────────────────────────────────────────────────┐  │
   │  │  StudentHomeScreen                             │  │
   │  │  ├─ ApplicationStatsSectionWidget              │  │
   │  │  │  ├─ _buildStatCard (Total)                  │  │
   │  │  │  ├─ _buildStatCard (Menunggu Verifikasi)   │  │
   │  │  │  ├─ _buildStatCard (Diproses)              │  │
   │  │  │  ├─ _buildStatCard (Diterima)              │  │
   │  │  │  └─ _buildStatCard (Ditolak)               │  │
   │  │  └─ OR ApplicationEmptyStateWidget              │  │
   │  │     (when no applications)                      │  │
   │  └────────────────────────────────────────────────┘  │
   └──────────────────────────────────────────────────────┘
                          ↓
         ┌──────────────────────────────────┐
         │ User Taps Stats Card             │
         │ → onStatsTap(status)             │
         │ → Navigate to MyApplicationsScreen│
         │   with statusFilter parameter    │
         └──────────────────────────────────┘
                          ↓
    ┌────────────────────────────────────────────┐
    │  MyApplicationsScreen                       │
    │  ✓ studentId                               │
    │  ✓ statusFilter (optional)                 │
    │  ✓ Filters local list by status            │
    │  ✓ Displays matching applications          │
    └────────────────────────────────────────────┘
```

## Component Interaction

```
┌─────────────────────────────────────────────────────────────────┐
│                    Application Bootstrap                         │
│  ┌───────────────────────────────────────────────────────────┐ │
│  │  main.dart                                                │ │
│  │  MultiProvider([                                          │ │
│  │    AuthProvider(),                                        │ │
│  │    ApplicationStatsProvider() ← NEW                       │ │
│  │  ])                                                       │ │
│  └───────────────────────────────────────────────────────────┘ │
└─────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────┐
│              StudentHomeScreen Lifecycle                        │
│  1. _StudentHomeScreenState.initState()                        │
│  2. _HomeTab.initState()                                       │
│  3. ApplicationStatsSectionWidget.initState()                  │
│  4. → calls statsProvider.fetchApplicationStats(userId)       │
│  5. → ApplicationStatsService queries Firestore               │
│  6. → ApplicationStatsModel returned                           │
│  7. → Provider updates state (_stats, _isLoading = false)    │
│  8. → Consumer<ApplicationStatsProvider> rebuilds widget      │
│  9. → 5 stat cards rendered with counts                       │
│  10. User taps card                                           │
│  11. → onStatsTap callback fired                              │
│  12. → Navigate to MyApplicationsScreen(statusFilter)         │
│  13. → MyApplicationsScreen filters applications by status    │
│  14. → Displays filtered list to user                         │
└─────────────────────────────────────────────────────────────────┘
```

## Status Mapping Process

```
┌──────────────────────────────────────┐
│     Firestore Document Field         │
│     status: String                   │
└──────────────────────────────────────┘
            ↓
    ┌───────────────────┐
    │  .toLowerCase()   │
    └───────────────────┘
            ↓
    ┌───────────────────────────────────────┐
    │  switch(statusLower) {                │
    │    "menunggu verifikasi"              │
    │    case "pending"                     │
    │      → sentCount++                    │
    │                                       │
    │    case "diproses"                    │
    │    case "processing"                  │
    │      → processingCount++              │
    │                                       │
    │    case "diterima"                    │
    │    case "approved"                    │
    │      → acceptedCount++                │
    │                                       │
    │    case "ditolak"                     │
    │    case "rejected"                    │
    │      → rejectedCount++                │
    │                                       │
    │    default: sentCount++               │
    │  }                                    │
    └───────────────────────────────────────┘
            ↓
┌──────────────────────────────────────┐
│  ApplicationStats {                  │
│    totalApplications: int            │
│    sentApplications: int             │
│    processingApplications: int       │
│    acceptedApplications: int         │
│    rejectedApplications: int         │
│  }                                   │
└──────────────────────────────────────┘
```

## State Management Lifecycle

```
Application Start
    ↓
main.dart registers providers
    ↓
StudentHomeScreen builds
    ↓
Consumer<ApplicationStatsProvider> reads initial state
    ↓
ApplicationStatsSectionWidget.initState()
    ↓
fetchApplicationStats(studentId) called
    ↓
┌─────────────────────────────────────┐
│  Provider State: _isLoading = true  │
│  Widget: Shows CircularProgressIndicator
└─────────────────────────────────────┘
    ↓
ApplicationStatsService.getStudentApplicationStats()
    ↓
Firestore query executes
    ↓
Status mapping logic
    ↓
ApplicationStats object created
    ↓
┌──────────────────────────────────────┐
│  Provider State:                     │
│  _isLoading = false                  │
│  _stats = ApplicationStats(...)      │
│  _error = null                       │
└──────────────────────────────────────┘
    ↓
Consumer notified of state change
    ↓
Widget rebuilds with 5 stat cards
    ↓
Cards displayed with counts
    ↓
User can tap cards
    ↓
onStatsTap(status) → Navigate
```

## Error Handling Flow

```
Fetch Attempt
    ↓
Exception Caught
    ↓
┌──────────────────────────────────────┐
│  Service returns:                    │
│  ApplicationStats.empty()            │
│  (all counts = 0)                    │
└──────────────────────────────────────┘
    ↓
Provider updates state:
├─ _isLoading = false
├─ _error = errorMessage
└─ _stats = ApplicationStats.empty()
    ↓
Widget checks if (statsProvider.error != null)
    ↓
Shows error container with message:
"Gagal memuat statistik: [error details]"
    ↓
User sees error and can retry
```

## Real-time Update Flow

```
Existing Application → Status Changes in Firestore
            ↓
Firestore listener detects change
            ↓
getStudentApplicationStatsStream() fires new event
            ↓
Stream.map() updates counts
            ↓
ApplicationStats object emitted
            ↓
Provider receives new stats
            ↓
Consumer widgets rebuild
            ↓
UI updates with new counts
            ↓
User sees updated statistics
```

## File Organization

```
lib/
├─ main.dart ← Provider registration
├─ models/
│  └─ application_stats_model.dart ✨ NEW
├─ services/
│  └─ application_stats_service.dart ✨ NEW
├─ providers/
│  └─ application_stats_provider.dart ✨ NEW
└─ screens/student/
   ├─ student_home_screen.dart ← Integration
   ├─ my_applications_screen.dart ← Filter support
   └─ widgets/
      ├─ application_stats_section_widget.dart ✨ NEW
      └─ application_empty_state_widget.dart ✨ NEW
```

## Testing Data Example

```
Firestore Collections/applications:
├─ doc1: { studentId: "user123", status: "menunggu verifikasi", ... }
├─ doc2: { studentId: "user123", status: "diproses", ... }
├─ doc3: { studentId: "user123", status: "diterima", ... }
├─ doc4: { studentId: "user123", status: "ditolak", ... }
└─ doc5: { studentId: "user123", status: "menunggu verifikasi", ... }

Expected ApplicationStats for user123:
{
  totalApplications: 5,
  sentApplications: 2,        (menunggu verifikasi)
  processingApplications: 1,  (diproses)
  acceptedApplications: 1,    (diterima)
  rejectedApplications: 1     (ditolak)
}

Display:
[Total Lamaran: 5] [Menunggu Verifikasi: 2] [Diproses: 1] [Diterima: 1] [Ditolak: 1]
```

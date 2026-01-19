# Application Statistics Testing Guide

## Quick Start Testing

### Prerequisite
- Have Firebase project configured correctly
- Have test student account with at least one application in Firestore

## Test Scenarios

### Test 1: Dashboard Stats Display ✅

**Steps:**
1. Login as student with applications
2. Go to Beranda (Home) tab
3. Scroll down to see "STATISTIK LAMARAN ANDA" section

**Expected Result:**
- See 5 stat cards: Total, Menunggu Verifikasi, Diproses, Diterima, Ditolak
- Each card shows a number (0 or more)
- Each card has distinct color:
  - Total: Primary Blue
  - Menunggu Verifikasi: Yellow/Orange
  - Diproses: Light Blue
  - Diterima: Green
  - Ditolak: Red

**Data Verification:**
- Count should match number of applications in Firestore for this student
- Status breakdown should match applications in database

### Test 2: Loading State ✅

**Steps:**
1. Login and navigate to Beranda
2. Observe initial render

**Expected Result:**
- Loading indicator appears briefly while stats fetch
- Once loaded, displays stat cards

**Console Check:**
```
[ApplicationStatsService] Fetching stats for student: {studentId}
[ApplicationStatsService] Found X total applications
[ApplicationStatsService] Statistics Summary:
  - Total: X
  - Sent: X
  - Processing: X
  - Accepted: X
  - Rejected: X
```

### Test 3: Card Tap Navigation 🔗

**Steps:**
1. On Beranda, tap "Total Lamaran" card
2. Observe navigation

**Expected Result:**
- Navigate to "Lamaran Saya" (My Applications) tab
- Shows ALL applications for this student

**Test 3b: Status Filter Navigation**
1. On Beranda, tap "Menunggu Verifikasi" card

**Expected Result:**
- Navigate to "Lamaran Saya" tab
- Shows ONLY applications with status "menunggu verifikasi"
- Other status applications hidden

**Test 3c: Diproses Filter**
1. Tap "Diproses" card

**Expected Result:**
- Shows only applications with status "diproses"

**Test 3d: Diterima Filter**
1. Tap "Diterima" card

**Expected Result:**
- Shows only applications with status "diterima"

**Test 3e: Ditolak Filter**
1. Tap "Ditolak" card

**Expected Result:**
- Shows only applications with status "ditolak"

### Test 4: Empty State 📭

**Steps:**
1. Create new test student account
2. Don't submit any applications
3. Login as new account
4. Go to Beranda tab

**Expected Result:**
- See "STATISTIK LAMARAN ANDA" with all zeros:
  - Total: 0
  - Menunggu Verifikasi: 0
  - Diproses: 0
  - Diterima: 0
  - Ditolak: 0

OR

- See "Belum Ada Lamaran" empty state message
- Shows inbox icon
- Has "Cari Lowongan Magang" button
- Button takes to internship search

### Test 5: Real-time Updates ⚡

**Setup:**
- Have app open showing stats
- Have Firestore console open

**Steps:**
1. Keep app on Beranda showing stats (5-10 seconds)
2. In Firestore console, manually create new application document:
   ```
   {
     studentId: "{currentStudentId}",
     status: "menunggu verifikasi",
     internshipId: "test123",
     appliedAt: {current timestamp},
     ...
   }
   ```
3. Watch app screen

**Expected Result:**
- Stats update automatically WITHOUT user refreshing
- Total count increases by 1
- Menunggu Verifikasi count increases by 1

**Note:** May take 1-3 seconds for Firestore listener to trigger

### Test 6: Status Mapping Validation 🔄

**Steps:**
1. In Firestore, create applications with different status formats:
   - Document 1: status = "menunggu verifikasi"
   - Document 2: status = "diproses"
   - Document 3: status = "diterima"
   - Document 4: status = "ditolak"
   - Document 5: status = "pending" (English variant)
   - Document 6: status = "processing" (English variant)

2. Go to Beranda and check stats

**Expected Result:**
- Total: 6
- Menunggu Verifikasi/Sent: 2 (includes "pending")
- Diproses/Processing: 2 (includes "processing")
- Diterima/Accepted: 1
- Ditolak/Rejected: 1

**Verification:**
Check console logs to see all statuses were mapped correctly

### Test 7: Error Handling ⚠️

**Steps:**
1. Temporarily disable Firebase connection (offline mode)
2. Login and go to Beranda

**Expected Result:**
- Shows loading indicator briefly
- Then shows error message: "Gagal memuat statistik: [error details]"
- Error message is displayed in red container

**Reconnection:**
1. Re-enable connection
2. Refresh page

**Expected Result:**
- Stats load successfully

### Test 8: Filter & List Accuracy 📋

**Setup:**
- Have 5 applications in Firestore for test student:
  - App1: status="menunggu verifikasi"
  - App2: status="menunggu verifikasi"
  - App3: status="diproses"
  - App4: status="diterima"
  - App5: status="ditolak"

**Test Case 1: Total View**
1. Tap "Total Lamaran" card
2. On "Lamaran Saya" tab

**Expected:**
- Shows 5 application cards
- No filtering applied

**Test Case 2: Pending Filter**
1. Go back to Beranda
2. Tap "Menunggu Verifikasi" card

**Expected:**
- Shows ONLY 2 applications
- Both have status "menunggu verifikasi"
- Other 3 applications hidden

**Test Case 3: Multiple Filters**
1. Try each status filter sequentially
2. Verify counts match

**Expected:**
- "Diproses": 1 app shown
- "Diterima": 1 app shown
- "Ditolak": 1 app shown

### Test 9: UI Responsiveness

**Device Tests:**
- [ ] Test on phone (portrait)
- [ ] Test on phone (landscape)
- [ ] Test on tablet
- [ ] Test on web browser

**Expected:**
- Stats cards display properly on all sizes
- Horizontal scroll if needed on small screens
- No overflow or layout issues

### Test 10: Performance

**Steps:**
1. Create student with 50+ applications
2. Go to Beranda
3. Measure load time

**Expected:**
- Stats load within 2-3 seconds
- UI remains responsive
- No freezes or stutters

## Console Debugging

When testing, check browser/device console for:

```
[ApplicationStatsService] Fetching stats for student: xyz123
[ApplicationStatsService] Found 5 total applications
[ApplicationStatsService] Application status: menunggu verifikasi
[ApplicationStatsService] Application status: diproses
[ApplicationStatsService] Application status: diterima
[ApplicationStatsService] Statistics Summary:
  - Total: 5
  - Sent: 1
  - Processing: 1
  - Accepted: 1
  - Rejected: 1
```

If you see errors like:
```
[ApplicationStatsService] Error fetching stats: ...
```

This indicates a problem fetching from Firestore.

## Common Issues & Solutions

### Issue: Stats show all zeros
**Cause:** No applications in Firestore for this student
**Solution:** Create test applications or check studentId is correct

### Issue: Stats don't match application count
**Cause:** Status values not recognized
**Solution:** Check Firestore - ensure status field exists and has expected values

### Issue: Navigation doesn't work after tap
**Cause:** Callback not properly connected
**Solution:** Check student_home_screen.dart callbacks are correct

### Issue: Filter shows wrong applications
**Cause:** Status comparison case-sensitive
**Solution:** Confirmed fixed - comparison uses .toLowerCase()

### Issue: Infinite loading
**Cause:** Firebase not connected or query failing
**Solution:** Check Firebase configuration, check network connection

## Automated Testing Checklist

- [ ] Stats calculate correctly for various numbers of applications
- [ ] Filter navigation works for each status type
- [ ] Empty state displays when appropriate
- [ ] Loading indicator shows during fetch
- [ ] Error message displays on failure
- [ ] Real-time stream updates work
- [ ] Card visuals are correct
- [ ] No console errors or warnings
- [ ] App doesn't crash on edge cases

## Data Validation

### Minimum Test Data Set
```
Student: student123
Applications in Firestore:
1. { studentId: "student123", status: "menunggu verifikasi", internshipId: "int1", appliedAt: now }
2. { studentId: "student123", status: "diproses", internshipId: "int2", appliedAt: now }
3. { studentId: "student123", status: "diterima", internshipId: "int3", appliedAt: now }
4. { studentId: "student123", status: "ditolak", internshipId: "int4", appliedAt: now }
```

**Expected Stats:**
- Total: 4
- Menunggu Verifikasi: 1
- Diproses: 1
- Diterima: 1
- Ditolak: 1

## Success Criteria

✅ All tests pass
✅ No console errors
✅ Stats accurate vs. Firestore
✅ Navigation works
✅ Empty state displays
✅ Real-time updates work
✅ Performance acceptable
✅ Responsive design works

## Regression Testing

After any changes to:
- `application_stats_service.dart`
- `application_stats_provider.dart`
- `application_stats_section_widget.dart`
- `my_applications_screen.dart`

Re-run all tests to ensure no regression.

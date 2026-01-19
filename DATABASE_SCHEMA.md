# Database Schema - Sistem Magang SMK

## Firestore Collections

### 1. users
Menyimpan data pengguna (siswa, admin, perusahaan)

```
users/{userId}
├── id: string
├── email: string
├── name: string
├── role: string (student/admin/company)
├── phone: string (optional)
├── school: string (optional, untuk student)
├── major: string (optional, untuk student)
├── grade: string (optional, untuk student)
├── address: string (optional)
├── photoUrl: string (optional)
└── createdAt: timestamp
```

**Indexes:**
- role (ascending)
- createdAt (descending)

---

### 2. companies
Menyimpan data perusahaan yang menyediakan magang

```
companies/{companyId}
├── id: string
├── name: string
├── email: string
├── phone: string (optional)
├── address: string (optional)
├── description: string (optional)
├── website: string (optional)
├── logoUrl: string (optional)
└── createdAt: timestamp
```

**Indexes:**
- name (ascending)
- createdAt (descending)

---

### 3. internships
Menyimpan data lowongan magang

```
internships/{internshipId}
├── id: string
├── companyId: string
├── companyName: string
├── title: string
├── description: string
├── requirements: string
├── location: string
├── duration: number (dalam bulan)
├── quota: number
├── applicants: number
├── startDate: timestamp
├── endDate: timestamp
├── createdAt: timestamp
└── isActive: boolean
```

**Indexes:**
- companyId (ascending) + createdAt (descending)
- isActive (ascending) + createdAt (descending)
- createdAt (descending)

---

### 4. applications
Menyimpan data lamaran magang siswa

```
applications/{applicationId}
├── id: string
├── studentId: string
├── studentName: string
├── studentEmail: string
├── internshipId: string
├── internshipTitle: string
├── companyId: string
├── companyName: string
├── status: string (pending/approved/rejected/completed)
├── coverLetter: string (optional)
├── cvUrl: string (optional)
├── certificateUrl: string (optional)
├── transcriptUrl: string (optional)
├── adminNotes: string (optional)
├── appliedAt: timestamp
└── reviewedAt: timestamp (optional)
```

**Indexes:**
- studentId (ascending) + appliedAt (descending)
- companyId (ascending) + appliedAt (descending)
- internshipId (ascending) + appliedAt (descending)
- status (ascending) + appliedAt (descending)
- appliedAt (descending)

**Composite Indexes:**
- studentId (ascending) + internshipId (ascending)

---

## Firebase Storage Structure

```
storage/
├── cvs/
│   └── cv_{studentId}_{timestamp}.pdf
├── certificates/
│   └── certificate_{studentId}_{timestamp}.pdf
├── transcripts/
│   └── transcript_{studentId}_{timestamp}.pdf
├── profiles/
│   └── profile_{userId}_{timestamp}.jpg
└── logos/
    └── logo_{companyId}_{timestamp}.png
```

---

## Security Rules

### Firestore Rules

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    
    // Helper functions
    function isSignedIn() {
      return request.auth != null;
    }
    
    function isOwner(userId) {
      return request.auth.uid == userId;
    }
    
    function isAdmin() {
      return isSignedIn() && 
             get(/databases/$(database)/documents/users/$(request.auth.uid)).data.role == 'admin';
    }
    
    function isStudent() {
      return isSignedIn() && 
             get(/databases/$(database)/documents/users/$(request.auth.uid)).data.role == 'student';
    }
    
    // Users collection
    match /users/{userId} {
      allow read: if isSignedIn();
      allow create: if isSignedIn() && isOwner(userId);
      allow update: if isSignedIn() && (isOwner(userId) || isAdmin());
      allow delete: if isAdmin();
    }
    
    // Companies collection
    match /companies/{companyId} {
      allow read: if isSignedIn();
      allow write: if isAdmin();
    }
    
    // Internships collection
    match /internships/{internshipId} {
      allow read: if isSignedIn();
      allow write: if isAdmin();
    }
    
    // Applications collection
    match /applications/{applicationId} {
      allow read: if isSignedIn() && 
                     (isAdmin() || 
                      resource.data.studentId == request.auth.uid);
      allow create: if isSignedIn() && isStudent();
      allow update: if isAdmin();
      allow delete: if isAdmin();
    }
  }
}
```

### Storage Rules

```javascript
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    
    function isSignedIn() {
      return request.auth != null;
    }
    
    function isAdmin() {
      return isSignedIn();
    }
    
    // CV files
    match /cvs/{fileName} {
      allow read: if isSignedIn();
      allow write: if isSignedIn();
    }
    
    // Certificate files
    match /certificates/{fileName} {
      allow read: if isSignedIn();
      allow write: if isSignedIn();
    }
    
    // Transcript files
    match /transcripts/{fileName} {
      allow read: if isSignedIn();
      allow write: if isSignedIn();
    }
    
    // Profile photos
    match /profiles/{fileName} {
      allow read: if isSignedIn();
      allow write: if isSignedIn();
    }
    
    // Company logos
    match /logos/{fileName} {
      allow read: if isSignedIn();
      allow write: if isAdmin();
    }
  }
}
```

---

## Initial Data Setup

### Admin User
Buat admin user pertama melalui Firebase Console:

1. Buka Firebase Console > Authentication
2. Tambah user baru dengan email dan password
3. Catat UID user tersebut
4. Buka Firestore Database
5. Tambah document di collection `users` dengan ID = UID user:

```json
{
  "email": "admin@example.com",
  "name": "Administrator",
  "role": "admin",
  "createdAt": "2024-01-01T00:00:00.000Z"
}
```

### Sample Company Data

```json
{
  "name": "PT. Teknologi Maju",
  "email": "info@teknologimaju.com",
  "phone": "081234567890",
  "address": "Jl. Sudirman No. 123, Jakarta",
  "description": "Perusahaan teknologi terkemuka di Indonesia",
  "website": "https://teknologimaju.com",
  "createdAt": "2024-01-01T00:00:00.000Z"
}
```

### Sample Internship Data

```json
{
  "companyId": "company_id_here",
  "companyName": "PT. Teknologi Maju",
  "title": "Web Developer Intern",
  "description": "Kesempatan magang sebagai web developer untuk siswa SMK",
  "requirements": "- Siswa SMK jurusan RPL\n- Menguasai HTML, CSS, JavaScript\n- Dapat bekerja dalam tim",
  "location": "Jakarta",
  "duration": 3,
  "quota": 5,
  "applicants": 0,
  "startDate": "2024-07-01T00:00:00.000Z",
  "endDate": "2024-09-30T00:00:00.000Z",
  "createdAt": "2024-01-01T00:00:00.000Z",
  "isActive": true
}
```

---

## Query Examples

### Get Active Internships
```dart
FirebaseFirestore.instance
  .collection('internships')
  .where('isActive', isEqualTo: true)
  .orderBy('createdAt', descending: true)
  .snapshots();
```

### Get Student Applications
```dart
FirebaseFirestore.instance
  .collection('applications')
  .where('studentId', isEqualTo: userId)
  .orderBy('appliedAt', descending: true)
  .snapshots();
```

### Get Pending Applications
```dart
FirebaseFirestore.instance
  .collection('applications')
  .where('status', isEqualTo: 'pending')
  .orderBy('appliedAt', descending: true)
  .snapshots();
```

### Get Applications by Company
```dart
FirebaseFirestore.instance
  .collection('applications')
  .where('companyId', isEqualTo: companyId)
  .orderBy('appliedAt', descending: true)
  .snapshots();

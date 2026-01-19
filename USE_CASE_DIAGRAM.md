# 📊 USE CASE DIAGRAM - Sistem Magang SMK

## 🎭 Aktor dalam Sistem

1. **Siswa (Student)** - Pengguna utama aplikasi
2. **Admin Sekolah** - Verifikasi dan manage data siswa
3. **Perusahaan (Company)** - Post lowongan dan terima pelamar
4. **Sistem** - Backend Firebase & services

---

## 🔄 USE CASE OVERVIEW

```
                    ┌─────────────────────────────────────────────┐
                    │        SISTEM MAGANG SMK                    │
                    └─────────────────────────────────────────────┘

┌──────────────┐                                           ┌──────────────┐
│    Siswa     │                                           │ Admin Sekolah│
└──────────────┘                                           └──────────────┘
       │                                                           │
       │  ┌─────────────────────────────────────┐                 │
       │  │   Register & Login                  │                 │
       │  │   Edit Profil                       │                 │
       │  │   Upload Dokumen (CV, SK)           │                 │
       │  │   Lihat Lowongan                    │                 │
       │  │   Apply Lamaran                     │                 │
       │  │   Lihat Status Lamaran              │                 │
       │  │   Bookmark Lowongan                 │                 │
       │  └─────────────────────────────────────┘                 │
       │                                                           │
       │                  ┌──────────────────────┐                │
       │                  │  Verifikasi Lamaran  │                │
       │                  │  Kelola Siswa        │◄───────────────┤
       │                  │  Generate Laporan    │                │
       │                  │  Manage Perusahaan   │                │
       │                  └──────────────────────┘                │
       │
       │                                                  ┌──────────────┐
       │                                                  │ Perusahaan   │
       │                                                  └──────────────┘
       │                                                           │
       └───────────────────────────────┬─────────────────────────┘
                                       │
                    ┌──────────────────┴──────────────────┐
                    │   Post Lowongan                    │
                    │   View Applicants                  │
                    │   Accept / Reject Lamaran         │
                    │   Rate Siswa                       │
                    └────────────────────────────────────┘
```

---

## 📝 DETAIL USE CASE

### UC-1: AUTHENTICATION

#### Use Case: Register Siswa

```
Actor: Siswa (tidak terauthentikasi)
Precondition: Belum memiliki akun
Flow:
1. Sistem tampilkan register form
2. Siswa input email, password, data diri
3. Sistem validate input
4. Sistem create akun di Firebase Auth
5. Sistem create user document di Firestore
6. Sistem kirim verification email
7. Siswa redirect ke Login
Postcondition: Akun berhasil dibuat, siap login

Alternative:
- Email sudah terdaftar → Error "Email already in use"
- Validasi gagal → Error message & form reset
- Network error → Retry logic
```

#### Use Case: Login Siswa

```
Actor: Siswa (tidak terauthentikasi)
Flow:
1. Sistem tampilkan login form
2. Siswa input email & password
3. Sistem authenticate via Firebase Auth
4. Sistem fetch user data dari Firestore
5. Siswa redirect ke Dashboard
Postcondition: Siswa terauthentikasi, session active

Alternative:
- Email/password salah → Error "Invalid credentials"
- User belum di Firestore → Create document otomatis
```

---

### UC-2: PROFILE MANAGEMENT

#### Use Case: View Profil

```
Actor: Siswa
Precondition: Terauthentikasi
Flow:
1. Siswa buka menu "Akun Saya"
2. Sistem fetch user data dari Firestore
3. Sistem hitung kelengkapan profil (%)
4. Sistem tampilkan profil dalam mode READ-ONLY
5. Tampilkan upload dokumen status
Postcondition: Profil ditampilkan dengan informasi lengkap
```

#### Use Case: Edit Profil

```
Actor: Siswa
Precondition: Terauthentikasi, viewing profil
Flow:
1. Siswa click tombol [Edit Profil]
2. Sistem switch ke mode EDIT (form editable)
3. Siswa edit data (nama, telpon, sekolah, dll)
4. Siswa click [Simpan]
5. Sistem validate input
6. Sistem update user document di Firestore
7. Sistem update progress bar kelengkapan
8. Sistem switch kembali ke mode VIEW
Postcondition: Profil berhasil diupdate

Alternative:
- Input validation fail → Error & form tetap di edit mode
- Firestore update fail → Retry logic & error message
```

#### Use Case: Upload Dokumen

```
Actor: Siswa
Precondition: Terauthentikasi, di profil edit mode
Flow:
1. Siswa click [Upload] untuk CV / Surat Pengantar
2. Sistem tampilkan file picker (PDF, JPG, max 5MB)
3. Siswa pilih file
4. Sistem validate file (type, size)
5. Sistem upload ke Firebase Storage
6. Sistem simpan file URL ke Firestore (users.documents)
7. Sistem update kelengkapan profil %
8. Sistem tampilkan "Upload successful"
Postcondition: File berhasil diupload

Alternative:
- File terlalu besar → Error "Max size 5MB"
- File type invalid → Error "Only PDF/JPG allowed"
- Upload fail → Retry dengan backoff exponential
```

---

### UC-3: INTERNSHIP MANAGEMENT

#### Use Case: View Lowongan (Dashboard)

```
Actor: Siswa
Precondition: Terauthentikasi
Flow:
1. Siswa buka tab Dashboard
2. Sistem fetch:
   - User stats (total lowongan, lamaran sent, processed, accepted)
   - Active internships dari Firestore (where: isActive=true)
   - Sort by createdAt descending (client-side)
3. Sistem tampilkan dashboard dengan:
   - Stats cards
   - Educational banner (slider)
   - Lowongan list dengan pagination
4. Sistem tampilkan profile incomplete alert jika perlu
Postcondition: Dashboard ditampilkan dengan data terkini

Alternative:
- Lowongan kosong → Show "Belum ada lowongan" message
- Profile incomplete → Show warning alert dengan button
```

#### Use Case: Filter Lowongan

```
Actor: Siswa
Precondition: Di Dashboard, sedang view lowongan list
Flow:
1. Siswa click [Filter]
2. Sistem tampilkan filter modal:
   - Jurusan (checkbox multi-select)
   - Lokasi (checkbox multi-select)
   - Durasi (checkbox multi-select)
   - Bidang Usaha (checkbox multi-select)
3. Siswa pilih filter criteria
4. Siswa click [Terapkan Filter]
5. Sistem filter internships di client-side
6. Sistem update lowongan list dengan hasil filter
Postcondition: Lowongan list ter-filter sesuai criteria

Example:
- Selected: TKJ + Jakarta + 1-3 bulan
- Query: internships.filter(j => 
    (j.major == 'TKJ') && 
    (j.location == 'Jakarta') && 
    (j.duration <= 3)
  )
```

#### Use Case: Search Lowongan

```
Actor: Siswa
Flow:
1. Siswa input keyword di search bar
2. Sistem search di:
   - company.name
   - internship.position
   - internship.description
   - company.industry
3. Sistem tampilkan hasil search (client-side filter)
4. Sistem highlight search term di hasil
Postcondition: Search results ditampilkan
```

---

### UC-4: APPLICATION MANAGEMENT

#### Use Case: Apply Lamaran

```
Actor: Siswa
Precondition: Terauthentikasi, profile complete (100%), view internship detail
Flow:
1. Siswa lihat detail lowongan
2. Siswa click [Lamar Sekarang]
3. Sistem check:
   - Profile complete? (Yes/No)
   - Already applied? (Duplicate check)
   - Firestore rules allow?
4. Jika validation pass:
   - Sistem create Application document di Firestore
   - Set status = "Menunggu Verifikasi"
   - Set appliedAt = now()
   - Increment internship.applicants counter
5. Sistem tampilkan success message
6. Sistem redirect ke Riwayat Lamaran
Postcondition: Lamaran berhasil dikirim

Alternative:
- Profile tidak lengkap → Alert "Lengkapi profil dulu"
- Sudah apply sebelumnya → Alert "Sudah apply, tunggu hasilnya"
- Firestore permission error → "Admin perlu verifikasi"
```

#### Use Case: View Application Status

```
Actor: Siswa
Precondition: Terauthentikasi
Flow:
1. Siswa buka "Riwayat Lamaran"
2. Sistem fetch applications berdasarkan studentId
3. Sistem sort by appliedAt descending (client-side)
4. Sistem tampilkan lamaran list dengan:
   - Company name & position
   - Status badge (🟡🔵🟢🔴)
   - Applied date
   - Last update
5. Siswa bisa filter by status
Postcondition: Riwayat lamaran ditampilkan
```

#### Use Case: View Application Detail

```
Actor: Siswa
Precondition: Terauthentikasi, lihat application di list
Flow:
1. Siswa click [Detail] pada aplikasi
2. Sistem fetch application document lengkap
3. Sistem tampilkan:
   - Company info
   - Position
   - Status timeline
   - Student data yang dikirim
   - Document links (CV, SK)
4. Sistem tampilkan next steps based on current status
Postcondition: Detail aplikasi ditampilkan
```

---

### UC-5: BOOKMARK FEATURE

#### Use Case: Bookmark Lowongan

```
Actor: Siswa
Precondition: View internship detail
Flow:
1. Siswa click [❤️ Simpan] button
2. Sistem add internship ID ke user.bookmarks array
3. Sistem update Firestore users.bookmarks
4. Sistem ubah icon jadi [❤️ Tersimpan] (filled)
5. Sistem tampilkan "Tersimpan ke bookmark"
Postcondition: Lowongan ditambah ke bookmark

Alternative:
- Sudah di-bookmark → Click lagi akan remove dari bookmark
```

#### Use Case: View Bookmarks

```
Actor: Siswa
Flow:
1. Siswa buka "Bookmark" section (dalam dashboard atau menu terpisah)
2. Sistem fetch internship IDs dari user.bookmarks
3. Sistem fetch internship documents berdasarkan IDs
4. Sistem tampilkan bookmark list
5. Siswa bisa [Lamar] atau [Hapus dari Bookmark]
Postcondition: Bookmark list ditampilkan
```

---

### UC-6: ADMIN SCHOOL FEATURES

#### Use Case: Verify Application

```
Actor: Admin Sekolah
Precondition: Terauthentikasi sebagai admin
Flow:
1. Admin buka "Verifikasi Lamaran"
2. Sistem fetch applications dengan status = "Menunggu Verifikasi"
3. Sistem tampilkan aplikasi list
4. Admin klik [Verifikasi] atau [Tolak]
5. Jika [Verifikasi]:
   - Sistem update application.status = "Diproses"
   - Sistem update application.verifiedAt = now()
   - Sistem notify siswa & perusahaan
6. Jika [Tolak]:
   - Sistem update application.status = "Ditolak"
   - Sistem update application.rejectionReason = admin input
   - Sistem notify siswa
Postcondition: Aplikasi berhasil di-verify atau ditolak
```

#### Use Case: Generate Report

```
Actor: Admin Sekolah
Flow:
1. Admin buka "Laporan"
2. Admin pilih filter (bulan, jurusan, status)
3. Sistem generate report mencakup:
   - Jumlah siswa per jurusan
   - Jumlah lamaran per status
   - Perusahaan mitra
   - Statistik acceptance rate
4. Admin click [Export PDF] atau [Export Excel]
5. Sistem generate file & download
Postcondition: Report berhasil di-generate
```

---

### UC-7: COMPANY FEATURES

#### Use Case: Post Internship

```
Actor: Perusahaan (Company)
Precondition: Terauthentikasi sebagai company
Flow:
1. Company click [+ Buat Lowongan Baru]
2. Sistem tampilkan internship form:
   - Position name
   - Description
   - Requirements
   - Salary range (optional)
   - Location
   - Duration
   - Major requirements (checkbox)
   - Qualification level
3. Company fill form & click [Post]
4. Sistem validate input
5. Sistem create Internship document di Firestore
6. Sistem set isActive = true
7. Sistem notify siswa sesuai major requirement
Postcondition: Lowongan berhasil dipost
```

#### Use Case: Review Applicants

```
Actor: Perusahaan
Precondition: Terauthentikasi, ada aplikasi masuk
Flow:
1. Company buka "Pelamar"
2. Sistem fetch applications untuk internship company
3. Sistem tampilkan applicants list dengan:
   - Nama siswa
   - Sekolah & jurusan
   - Status
4. Company click [Detail] untuk lihat CV & data
5. Company click [Terima] atau [Tolak]
6. Sistem update application.status & notify siswa
Postcondition: Applicants review complete
```

---

## 📊 DATA FLOW DIAGRAM (Level 1)

```
┌──────────────┐
│   Siswa      │
└──────────────┘
       │
       │ Register/Login/Apply
       ▼
┌──────────────────────────┐
│   Firebase Auth          │
│   - User Authentication  │
└──────────────────────────┘
       │
       ▼
┌──────────────────────────┐
│   Firestore Database     │
│   - Users Collection     │
│   - Internships          │
│   - Applications         │
│   - Companies            │
└──────────────────────────┘
       │
       ▼
┌──────────────────────────┐
│   Firebase Storage       │
│   - Documents (CV, SK)   │
│   - Images               │
└──────────────────────────┘
```

---

## 🔐 SECURITY REQUIREMENTS

✅ **Authentication:**
- Firebase Auth untuk login/register
- Session management
- Password reset flow

✅ **Authorization (Firestore Rules):**
- Siswa hanya bisa baca/edit data mereka sendiri
- Admin bisa verify & generate report
- Company hanya bisa baca aplikasi untuk lowongan mereka

✅ **Data Validation:**
- Input validation (email, phone, length)
- File type & size validation (CV, SK)
- Duplicate check (already applied?)

✅ **Privacy:**
- Email verification
- Data encryption at rest (Firebase)
- HTTPS only communication

---

## 🔄 INTEGRATION POINTS

| System | Integration | Method |
|--------|-----------|--------|
| Firebase Auth | Siswa login | REST API |
| Firestore | CRUD Data | Real-time listeners |
| Cloud Storage | Upload Dokumen | Signed URLs |
| Cloud Functions | Notifikasi | Background tasks |
| Google Drive | Export Report | Integration API |


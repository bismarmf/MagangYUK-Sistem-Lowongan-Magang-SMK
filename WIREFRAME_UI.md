# 🎨 WIREFRAME - Sistem Magang SMK

## 📱 Wireframe Student/Siswa

---

### 1️⃣ DASHBOARD (Beranda Baru)

```
┌─────────────────────────────────────────┐
│  ← Lowongan Magang         ⟳    ⋮      │
├─────────────────────────────────────────┤
│                                         │
│  STATISTIK LAMARAN ANDA                 │
│  ┌──────┬──────┬──────┬──────┐         │
│  │ 📄12 │📌 3  │ ⏳ 1 │ ✅ 0 │         │
│  │Total │Sent  │Wait  │Accept│         │
│  └──────┴──────┴──────┴──────┘         │
│                                         │
├─────────────────────────────────────────┤
│  ⚠️ PROFIL INCOMPLETE                   │
│  Lengkapi profil untuk apply lamaran    │
│              [Lengkapi Sekarang]        │
├─────────────────────────────────────────┤
│  TIPS & EDUKASI                         │
│  < 💡 Tips Memilih Tempat... >          │
│                                         │
├─────────────────────────────────────────┤
│  LOWONGAN TERSEDIA (12)                 │
│                                         │
│  [Semua] [TKJ] [RPL] [MM]               │
│  [🔍 Search] [⚙️ Filter]                │
│                                         │
│  1. PT ABC - Posisi IT Support          │
│     📍 Jakarta | ⏱️ 3 bln                │
│     [❤️] [Detail]                       │
│                                         │
│  2. PT XYZ - Posisi Networking          │
│     📍 Bandung | ⏱️ 4 bln                │
│     [❤️] [Detail]                       │
│                                         │
│  ... (scroll untuk lebih)               │
│                                         │
├─────────────────────────────────────────┤
│ [🏠 Home] [📋 Lamaran] [👤 Profil]     │
└─────────────────────────────────────────┘
```

---

### 2️⃣ LAMARAN SAYA (Riwayat Lamaran)

```
┌─────────────────────────────────────────┐
│  ← Riwayat Lamaran                      │
├─────────────────────────────────────────┤
│                                         │
│  FILTER:                                │
│  [Semua] [🟡 Menunggu] [🔵 Proses]    │
│          [🟢 Terima] [🔴 Tolak]        │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│  ┌─────────────────────────────────┐   │
│  │ PT MAJU JAYA                    │   │
│  │ 🟡 Menunggu Verifikasi          │   │
│  │ 📅 Dikirim: 12 Jan 2026         │   │
│  │ ⏱️ Update: 3 hari lalu           │   │
│  │              [Detail] [Lamar Ulang]│
│  └─────────────────────────────────┘   │
│                                         │
│  ┌─────────────────────────────────┐   │
│  │ PT ABC                          │   │
│  │ 🔵 Diproses                     │   │
│  │ 📅 Dikirim: 10 Jan 2026         │   │
│  │ ⏱️ Update: 1 hari lalu           │   │
│  │              [Detail] [Lamar Ulang]│
│  └─────────────────────────────────┘   │
│                                         │
│  ┌─────────────────────────────────┐   │
│  │ PT XYZ                          │   │
│  │ 🔴 Ditolak                      │   │
│  │ 📅 Dikirim: 5 Jan 2026          │   │
│  │ 📝 Alasan: Posisi sudah penuh   │   │
│  │              [Detail] [Lamar Ulang]│
│  └─────────────────────────────────┘   │
│                                         │
├─────────────────────────────────────────┤
│ [🏠 Home] [📋 Lamaran] [👤 Profil]     │
└─────────────────────────────────────────┘
```

---

### 3️⃣ DETAIL LAMARAN (Modal/Full Screen)

```
┌─────────────────────────────────────────┐
│  ← PT MAJU JAYA - IT Support            │
├─────────────────────────────────────────┤
│                                         │
│  STATUS LAMARAN                         │
│  🟡 Menunggu Verifikasi                 │
│                                         │
│  TIMELINE:                              │
│  ✅ 12 Jan - Lamaran Dikirim            │
│     Lamaran berhasil dikirim            │
│                                         │
│  ⏳ 13 Jan - Diverifikasi Sekolah       │
│     Menunggu verifikasi dari sekolah    │
│                                         │
│  ⏳ XX Jan - Ditinjau Perusahaan        │
│     Est. 5-7 hari kerja                 │
│                                         │
│  ⏳ XX Jan - Keputusan Akhir            │
│     Menunggu keputusan dari PT          │
│                                         │
├─────────────────────────────────────────┤
│  DATA LAMARAN:                          │
│  Nama: Hikmal Fauzan                    │
│  Email: hikmal15@gmail.com              │
│  No HP: 0887-4372-1691                  │
│  Sekolah: SMK Negeri 1                  │
│  Jurusan: TKJ                           │
│                                         │
├─────────────────────────────────────────┤
│  DOKUMEN:                               │
│  📄 CV                    [Download]    │
│  📄 Surat Pengantar       [Download]    │
│                                         │
├─────────────────────────────────────────┤
│            [Hubungi Sekolah] [Batal]    │
└─────────────────────────────────────────┘
```

---

### 4️⃣ PROFIL SAYA (Akun Saya - View Mode)

```
┌─────────────────────────────────────────┐
│  ← Akun Saya                   [Edit]   │
├─────────────────────────────────────────┤
│                                         │
│  KELENGKAPAN PROFIL: 70%                │
│  ████████░░░░░░░░░░░░░░░░░░ 7/10       │
│                                         │
├─────────────────────────────────────────┤
│  DATA PRIBADI                           │
│  👤 Nama: Hikmal Fauzan                 │
│  📧 Email: hikmal15@gmail.com           │
│  📱 Telpon: 0887-4372-1691              │
│  🎓 Sekolah: SMK Negeri 1               │
│  📚 Jurusan: TKJ                        │
│  📖 Kelas: 12                           │
│                                         │
├─────────────────────────────────────────┤
│  DOKUMEN PENDUKUNG                      │
│                                         │
│  📄 CV / Daftar Riwayat Hidup           │
│     ✅ magang_cv_hikmal.pdf             │
│     [Download] [Ganti]                  │
│                                         │
│  📄 Surat Pengantar Sekolah             │
│     ❌ Belum Upload                     │
│     [Upload]                            │
│                                         │
│  🏆 Sertifikat (Opsional)               │
│     ❌ Belum Ada                        │
│     [+ Tambah]                          │
│                                         │
├─────────────────────────────────────────┤
│  [✏️ Edit Profil] [🚪 Logout]           │
└─────────────────────────────────────────┘
```

---

### 5️⃣ EDIT PROFIL (Edit Mode)

```
┌─────────────────────────────────────────┐
│  ← Edit Profil                          │
├─────────────────────────────────────────┤
│                                         │
│  DATA PRIBADI                           │
│                                         │
│  Nama Lengkap *                         │
│  [Hikmal Fauzan________________]         │
│                                         │
│  Email *                                │
│  [hikmal15@gmail.com___________]        │
│                                         │
│  Nomor Telepon *                        │
│  [0887-4372-1691_______________]        │
│                                         │
│  Nama Sekolah *                         │
│  [SMK Negeri 1_________________]        │
│                                         │
│  Jurusan *                              │
│  [TKJ____________________▼]             │
│                                         │
│  Kelas *                                │
│  [12_____________________▼]             │
│                                         │
│  Upload Foto Profil                     │
│  [🖼️ Pilih Foto] atau [📷 Ambil Foto] │
│                                         │
├─────────────────────────────────────────┤
│  [💾 Simpan] [❌ Batal]                 │
└─────────────────────────────────────────┘
```

---

### 6️⃣ FILTER LOWONGAN (Modal)

```
┌─────────────────────────────────────────┐
│  Filter Lowongan                    [✕] │
├─────────────────────────────────────────┤
│                                         │
│  JURUSAN                                │
│  ☑ TKJ                                  │
│  ☐ RPL                                  │
│  ☐ MM                                   │
│  ☐ Elektronika                          │
│  ☐ Mesin                                │
│                                         │
│  LOKASI                                 │
│  ☐ Jabodetabek (<50km)                  │
│  ☑ Bandung                              │
│  ☐ Surabaya                             │
│  ☐ Medan                                │
│                                         │
│  DURASI                                 │
│  ☑ 1-3 Bulan                            │
│  ☐ 3-6 Bulan                            │
│  ☐ >6 Bulan                             │
│                                         │
│  BIDANG USAHA                           │
│  ☑ IT                                   │
│  ☐ Manufaktur                           │
│  ☐ Retail                               │
│                                         │
├─────────────────────────────────────────┤
│  [🔄 Reset] [✅ Terapkan Filter]       │
└─────────────────────────────────────────┘
```

---

## 📋 ADMIN SCHOOL (Sekolah)

### Admin Dashboard

```
┌─────────────────────────────────────────┐
│  ← Admin Sekolah              ⟳   ⋮   │
├─────────────────────────────────────────┤
│                                         │
│  STATISTIK PKL                          │
│  ┌──────┬──────┬──────┬──────┐         │
│  │ 📊50 │✅ 12 │ ⏳ 25 │🔴 13 │        │
│  │Total │Done  │Wait  │Fail │         │
│  └──────┴──────┴──────┴──────┘         │
│                                         │
├─────────────────────────────────────────┤
│  VERIFIKASI LAMARAN                     │
│                                         │
│  [Perlu Verifikasi: 8]                  │
│                                         │
│  1. Hikmal Fauzan - PT ABC              │
│     [Verifikasi] [Tolak]                │
│                                         │
│  2. Rina Sari - PT XYZ                  │
│     [Verifikasi] [Tolak]                │
│                                         │
├─────────────────────────────────────────┤
│  SISWA                                  │
│  [Kelola Siswa] [Import CSV]            │
│                                         │
│  PERUSAHAAN MITRA                       │
│  [Kelola Perusahaan] [Tambah Baru]      │
│                                         │
│  LAPORAN                                │
│  [Export Laporan PKL] [Cetak]           │
│                                         │
├─────────────────────────────────────────┤
│ [📊 Dashboard] [👥 Siswa] [🏢 PT]      │
└─────────────────────────────────────────┘
```

---

## 🏢 PERUSAHAAN (Company)

### Company Dashboard

```
┌─────────────────────────────────────────┐
│  ← Halaman Perusahaan                   │
├─────────────────────────────────────────┤
│                                         │
│  LOWONGAN AKTIF: 3                      │
│                                         │
│  1. IT Support - 10 pelamar             │
│     Status: Buka                        │
│     [Lihat Pelamar] [Edit] [Tutup]      │
│                                         │
│  2. Network Admin - 5 pelamar           │
│     Status: Buka                        │
│     [Lihat Pelamar] [Edit] [Tutup]      │
│                                         │
│  [+ Buat Lowongan Baru]                 │
│                                         │
├─────────────────────────────────────────┤
│  PELAMAR MASUK                          │
│  [Baru] [Diproses] [Diterima] [Ditolak]│
│                                         │
│  🟡 Hikmal Fauzan                       │
│     IT Support | SMK Negeri 1           │
│     [Terima] [Tolak]                    │
│                                         │
├─────────────────────────────────────────┤
│ [📊 Dashboard] [📝 Lowongan] [👥 Pelamar]
└─────────────────────────────────────────┘
```

---

## 🔐 AUTH SCREENS

### Login

```
┌─────────────────────────────────────────┐
│                                         │
│          🎓 SISTEM MAGANG               │
│                                         │
│          Masuk ke Akun Anda             │
│                                         │
│  Email:                                 │
│  [___________________________]           │
│                                         │
│  Password:                              │
│  [___________________________] 👁️       │
│                                         │
│  [Lupa Password?]                       │
│                                         │
│  ┌─────────────────────────────┐       │
│  │     [MASUK]                 │       │
│  └─────────────────────────────┘       │
│                                         │
│  Belum punya akun? [Daftar Sekarang]   │
│                                         │
└─────────────────────────────────────────┘
```

### Register

```
┌─────────────────────────────────────────┐
│  ← Daftar Akun Baru                     │
├─────────────────────────────────────────┤
│                                         │
│  PILIH TIPE AKUN:                       │
│  [●] Siswa    [○] Admin    [○] PT      │
│                                         │
│  Nama Lengkap *                         │
│  [_______________________________]       │
│                                         │
│  Email *                                │
│  [_______________________________]       │
│                                         │
│  Nomor Telepon *                        │
│  [_______________________________]       │
│                                         │
│  Sekolah *                              │
│  [_______________________________]       │
│                                         │
│  Jurusan *                              │
│  [_______________________________]       │
│                                         │
│  Kelas *                                │
│  [12__________________▼]                │
│                                         │
│  Password *                             │
│  [_______________________________] 👁️   │
│                                         │
│  Konfirmasi Password *                  │
│  [_______________________________] 👁️   │
│                                         │
│  ┌─────────────────────────────┐       │
│  │     [DAFTAR]                │       │
│  └─────────────────────────────┘       │
│                                         │
│  Sudah punya akun? [Masuk]              │
│                                         │
└─────────────────────────────────────────┘
```

---

## 📐 RESPONSIVE BREAKPOINTS

**Mobile (360px - 600px):** Portrait + Landscape  
**Tablet (600px - 1024px):** Portrait + Landscape  
**Desktop (>1024px):** Full width

---

## 🎨 COLOR PALETTE

| Status | Color | Hex |
|--------|-------|-----|
| Menunggu | Yellow | #FFC107 |
| Proses | Blue | #2196F3 |
| Terima | Green | #4CAF50 |
| Tolak | Red | #F44336 |
| Primary | Blue | #1976D2 |
| Secondary | Teal | #00897B |

---

## 📏 SPACING & TYPOGRAPHY

- **Padding Standard:** 16px (medium), 8px (small), 24px (large)
- **Border Radius:** 8px (normal), 12px (large)
- **Font:** Roboto (Android), SF Pro Display (iOS)
- **Heading 1:** 24px Bold
- **Heading 2:** 20px Semi-bold
- **Body:** 16px Regular
- **Caption:** 12px Regular

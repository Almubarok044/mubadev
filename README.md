# 👨‍💻 Mubadev Portfolio

Portfolio website dan aplikasi personal berbasis **Flutter** 🚀 yang menampilkan profil, proyek, keahlian, pengalaman profesional, kontak, serta Curriculum Vitae / Resume interaktif yang dapat diunduh dalam dua bahasa (Indonesia & English).

Aplikasi ini dirancang sebagai platform personal responsif multi-platform (Web, Android, iOS, Desktop) yang dilengkapi dengan tema Gelap/Terang (Dark/Light mode) yang persisten, lokalisasi Bahasa Indonesia 🇮🇩 dan Inggris 🇬🇧, efek kursor interaktif, serta integrasi cetak/ekspor PDF resume standar ATS.

---

## 📌 Ringkasan Proyek

Proyek ini dibuat untuk menampilkan identitas dan karya dari **Mohamad Almubarok** sebagai Mobile & Web Software Engineer. UI utamanya terdiri dari:

- 🏠 **Halaman Beranda (Hero Section)**: Perkenalan, highlight proyek dengan preview mockup, dan navigasi cepat.
- 👤 **Halaman Tentang Saya**: Profil mendalam, visi rekayasa perangkat lunak, dan latar belakang personal.
- ⚡ **Halaman Keahlian**: Visualisasi keahlian teknologi dengan animasi *marquee* dan kategori tech-stack.
- 💼 **Halaman Pengalaman**: Timeline perjalanan profesional (Proyek Tugas Akhir IoT, Magang IT, Solusi Digital UMKM & Klien).
- 📂 **Halaman Portofolio**: Showcase proyek interaktif dengan kartu thumbnail mockup, tahun, dan negara.
- 🔍 **Halaman Detail Proyek**: Studi kasus proyek lengkap, tautan Live Demo, fitur utama, teknologi, serta kartu informasi metadata (Durasi, Tim & Peran, Status).
- 📄 **Halaman Resume & CV**: Pratinjau CV profesional bilingual dengan fitur unduh langsung PDF (ID/EN) dan pratinjau cetak.
- 📬 **Halaman Kontak**: Saluran komunikasi langsung via form dan tautan media sosial / profesional.

📱💻 **Dukungan Platform**: Web, Android, iOS, Linux, macOS, dan Windows.

---

## 🛠️ Teknologi dan Dependensi

- 💙 **Flutter SDK** (Cross-platform Framework)
- 🎯 **Dart** (Object-Oriented Language)
- 🎨 **Material 3 Design** dengan adaptasi responsif mobile/desktop
- 🌐 **easy_localization**: Manajemen multi-bahasa (ID/EN) real-time dengan persistensi lokal
- 💾 **shared_preferences**: Penyimpanan persisten untuk preferensi tema dan bahasa
- 📄 **pdf & printing**: Pembuatan dokumen PDF resume secara dinamis dan pratinjau cetak
- 🖼️ **flutter_svg**: Rendering aset ikon berbasis vektor SVG
- 🔗 **url_launcher**: Pembuka tautan eksternal (Live Demo, GitHub, LinkedIn, WhatsApp)
- 🎨 **font_awesome_flutter**: Ikon UI komplementer

---

## 📂 Struktur Folder

```text
mubadev/
├── 🤖 android/
├── 🍎 ios/
├── 🐧 linux/
├── 💻 macos/
├── 🪟 windows/
├── 🌐 web/
├── 📦 assets/
│   ├── 🎨 icon/             # Ikon tech-stack, SVG, dan logo brand
│   ├── 🖼️ images/           # Tangkapan layar proyek resolusi tinggi
│   ├── 📱 mockup/           # Thumbnail mockup perangkat untuk showcase
│   └── 🌐 translations/     # Kamus translasi ID dan EN
├── 🧠 lib/
│   ├── ⚙️ core/
│   │   ├── 🎨 constants/    # Konstanta aplikasi
│   │   ├── 🎭 theme/        # AppColors (WCAG compliant) & ThemeManager persisten
│   │   └── 🧩 widgets/      # PageLayout, CustomNavbar, CustomFooter, ResponsiveLayout, dll.
│   ├── 🍱 features/
│   │   ├── 👤 about/        # AboutScreen, SkillsScreen, ExperienceScreen
│   │   ├── 📬 contact/      # ContactScreen
│   │   ├── 🏠 home/         # HomeScreen
│   │   ├── 📂 portfolio/    # PortfolioScreen, ProjectDetailScreen, ProjectModel
│   │   └── 📄 resume/       # ResumeScreen, ResumeData, PdfResumeService
│   └── 🏁 main.dart         # Titik masuk aplikasi, inisialisasi & routing
├── 📋 analysis_options.yaml # Aturan linter Flutter
├── 📦 pubspec.yaml          # Konfigurasi dependensi dan aset
└── 🧪 test/                 # Pengujian unit, widget, dan lokalisasi
```

---

## 🏗️ Arsitektur Aplikasi

### 1. 🏁 Entry Point & Inisialisasi
Pada `lib/main.dart`:
* Memastikan inisialisasi binding Flutter (`WidgetsFlutterBinding.ensureInitialized()`).
* Menginisialisasi `EasyLocalization` dengan locale default dan fallback.
* Memuat preferensi tema pengguna melalui `ThemeManager.init()`.
* Mendaftarkan seluruh rute halaman melalui `onGenerateRoute`.
* Membungkus aplikasi dengan `InteractiveCursor` untuk kenyamanan navigasi desktop.

### 2. 🎭 Tema & Aksesibilitas
* **Kontras Warna WCAG**: Teks sekunder pada mode terang menggunakan Slate-600 (`#475569`) yang memberikan rasio kontras > 7:1 (memenuhi standar WCAG AAA).
* **Persistensi Tema**: Mode Gelap/Terang disimpan ke `SharedPreferences` sehingga tetap bertahan setelah halaman dimuat ulang.

### 3. 📱 Responsivitas Layout
* **Breakpoint Desktop**: Menggunakan lebar viewport (`>= 1024 px` untuk desktop, `768–1023 px` untuk tablet, `< 768 px` untuk mobile) sehingga layar laptop 1366×768 dan monitor Full HD 1920×1080 terdeteksi dengan tepat.
* **Bottom Navbar Mobile**: Disesuaikan dengan batas lebar maksimal dan *scale down* otomatis sehingga bebas dari error layout overflow pada layar sempit 320–360 px.

---

## 🛣️ Rute Navigasi

| Route | Layar / Screen | Deskripsi |
| :--- | :--- | :--- |
| `/` | 🏠 `HomeScreen` | Halaman Utama / Hero Showcase |
| `/work` | 📂 `PortfolioScreen` | Portofolio Proyek |
| `/project_detail` | 🔍 `ProjectDetailScreen` | Detail Studi Kasus Proyek |
| `/about` | 👤 `AboutScreen` | Profil & Latar Belakang |
| `/skills` | ⚡ `SkillsScreen` | Penguasaan Keahlian & Teknologi |
| `/experience` | 💼 `ExperienceScreen` | Riwayat Pengalaman Profesional |
| `/resume` | 📄 `ResumeScreen` | Curriculum Vitae & Unduh PDF ATS |
| `/contact` | 📬 `ContactScreen` | Kontak & Kolaborasi |

---

## 📊 Data Proyek

Data proyek dikelola di `lib/features/portfolio/models/project_model.dart` dengan metadata faktual:

1. 🌿 **Hidroponik App** (Tugas Akhir Skripsi / IoT & Mobile Researcher, 2024–2026, Status: Selesai)
2. 🧾 **Invoice-Based Sales System** (Magang PT Ricky Putra Globalindo, Tbk / IT Intern, Sep 2023, Status: Selesai)
3. 🛠️ **Welding Workshop - Bengkel Las 999** (Freelance Web Developer, 2025, Status: Live / Produksi)
4. 🍦 **Ice Mambo Lasmi** (Freelance Mobile & UI Designer, 2025, Status: Live / Produksi)

---

## 🚀 Menjalankan Aplikasi

### 1. 📥 Mengambil Dependensi
```bash
flutter pub get
```

### 2. ▶️ Menjalankan di Mode Development
```bash
# Jalankan di Google Chrome (Web)
flutter run -d chrome

# Jalankan di Linux Desktop
flutter run -d linux
```

### 3. 🧪 Menjalankan Pengujian
```bash
flutter analyze
flutter test
```

### 4. 📦 Build Produksi Web
```bash
flutter build web --release
```

---

## 🤝 Lisensi & Kontak

Dibuat dengan dedikasi oleh **Mohamad Almubarok**.
- Email: almubarok.dev@gmail.com
- GitHub: [Almubarok044](https://github.com/Almubarok044)

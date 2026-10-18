class ResumeExperience {
  final String role;
  final String company;
  final String period;
  final String location;
  final List<String> highlights;
  final List<String> technologies;

  const ResumeExperience({
    required this.role,
    required this.company,
    required this.period,
    required this.location,
    required this.highlights,
    required this.technologies,
  });
}

class ResumeProject {
  final String title;
  final String role;
  final String description;
  final List<String> tech;
  final String? url;

  const ResumeProject({
    required this.title,
    required this.role,
    required this.description,
    required this.tech,
    this.url,
  });
}

class ResumeEducation {
  final String institution;
  final String degree;
  final String period;
  final String location;
  final String description;

  const ResumeEducation({
    required this.institution,
    required this.degree,
    required this.period,
    required this.location,
    required this.description,
  });
}

class ResumeData {
  final String fullName;
  final String title;
  final String location;
  final String email;
  final String phone;
  final String linkedin;
  final String linkedinUrl;
  final String github;
  final String githubUrl;
  final String portfolio;
  final String portfolioUrl;
  final String summary;
  final List<ResumeExperience> experiences;
  final List<ResumeEducation> educations;
  final List<ResumeProject> projects;
  final Map<String, List<String>> skills;
  final List<Map<String, String>> languages;

  const ResumeData({
    required this.fullName,
    required this.title,
    required this.location,
    required this.email,
    required this.phone,
    required this.linkedin,
    required this.linkedinUrl,
    required this.github,
    required this.githubUrl,
    required this.portfolio,
    required this.portfolioUrl,
    required this.summary,
    required this.experiences,
    required this.educations,
    required this.projects,
    required this.skills,
    required this.languages,
  });

  static ResumeData get({required bool isEnglish}) {
    if (isEnglish) {
      return const ResumeData(
        fullName: 'Mohamad Almubarok',
        title: 'Mobile & Web Developer (Flutter / Cross-Platform)',
        location: 'Bogor, West Java, Indonesia',
        email: 'mohamadalmubarok044@gmail.com',
        phone: '+62 838 1890 8892',
        linkedin: 'linkedin.com/in/mohamad-almubarok-107259284',
        linkedinUrl: 'https://www.linkedin.com/in/mohamad-almubarok-107259284',
        github: 'github.com/Almubarok044',
        githubUrl: 'https://github.com/Almubarok044',
        portfolio: 'mubadev.web.app',
        portfolioUrl: 'https://mubadev.web.app',
        summary:
            'Dedicated Software Engineer and Mobile Developer specializing in Flutter, Dart, and modern web solutions. Proven hands-on track record spanning enterprise IT internship at a manufacturing firm (PT Ricky Putra Globalindo, Tbk), real-time IoT architecture research, and freelance digital systems for commercial businesses. Committed to clean code architecture, cloud backend integration (Firebase / Supabase), and building responsive, high-performance user interfaces.',
        experiences: [
          ResumeExperience(
            role: 'Information Technology Intern',
            company: 'PT Ricky Putra Globalindo, Tbk',
            period: 'Sep 2023',
            location: 'Bogor, Indonesia',
            highlights: [
              'Designed and developed an Android "Invoice-Based Sales System" application to digitize internal sales recording workflows from legacy desktop systems.',
              'Engineered customer profile management, product catalog tracking, and automated multi-tier discount calculation modules.',
              'Implemented native export functionality to generate professional, print-ready PDF invoices directly on mobile devices.',
              'Configured CI/CD automation pipelines via GitHub Actions and executed automated widget tests to safeguard code stability.',
            ],
            technologies: [
              'Flutter',
              'Dart',
              'Android SDK',
              'CI/CD Actions',
              'PDF Invoicing',
              'FVM',
            ],
          ),
          ResumeExperience(
            role: 'IoT & Mobile Project Researcher',
            company: 'Pakuan University (Undergraduate Thesis Project)',
            period: '2024 - 2026',
            location: 'Bogor, Indonesia',
            highlights: [
              'Engineered a smart IoT automation and monitoring architecture for hydroponic agriculture using ESP32/Arduino microcontrollers.',
              'Built a Flutter mobile application integrated with Firebase Realtime Database for live telemetry monitoring of water pH, TDS nutrient levels, and temperature.',
              'Implemented remote actuator pump controls and automated alert triggers whenever telemetry fell outside optimal agricultural thresholds.',
            ],
            technologies: [
              'Flutter',
              'IoT / ESP32',
              'Firebase',
              'Real-time Sync',
              'Sensors',
            ],
          ),
          ResumeExperience(
            role: 'Freelance Mobile & Web Developer',
            company: 'Client & UMKM Digital Solutions',
            period: '2025 - Present',
            location: 'Bogor, Indonesia (Remote / Hybrid)',
            highlights: [
              'Architected and deployed multi-platform applications and modern websites for commercial clients (H. Abd Rohmat Clinic, Es Mambo Lasmi, Bengkel Las 999).',
              'Authored Product Requirements Documents (PRD), system flowcharts, and interactive Figma prototypes.',
              'Integrated WhatsApp Direct Order APIs, dynamic catalog showcases, and Local SEO optimizations to maximize customer conversions.',
            ],
            technologies: [
              'Flutter',
              'Dart',
              'Tailwind CSS',
              'Riverpod',
              'Local SEO',
              'PRD',
              'Firebase',
            ],
          ),
        ],
        educations: [
          ResumeEducation(
            institution: 'Pakuan University',
            degree: 'Bachelor of Computer Science / Informatics (S.Kom)',
            period: '2022 - 2026 (Expected)',
            location: 'Bogor, West Java, Indonesia',
            description:
                'Focus: Mobile & Web Development, Software Engineering, Relational Database Management, Data Structures & Algorithms, Object-Oriented Programming (OOP), and Internet of Things (IoT).',
          ),
        ],
        projects: [
          ResumeProject(
            title: 'Invoice-Based Sales System',
            role: 'Lead Mobile Developer',
            description:
                'Enterprise Android solution for sales representatives to manage invoices, products, and customer databases with instant PDF generation.',
            tech: ['Flutter', 'Dart', 'PDF Generation', 'CI/CD Actions'],
            url: 'https://penjualanberbasisfaktur.web.app/',
          ),
          ResumeProject(
            title: 'Smart Hydroponics IoT Ecosystem',
            role: 'Full Stack & IoT Engineer',
            description:
                'Automated IoT cultivation system with cloud-synced telemetry (pH, TDS, temperature) and mobile remote pump actuators.',
            tech: ['Flutter', 'ESP32 / Arduino', 'Firebase', 'Real-time Sync'],
            url: 'https://skripsihidroponik-with-iot.web.app/',
          ),
          ResumeProject(
            title: 'Welding Workshop Digital Platform',
            role: 'Web Developer',
            description:
                'Responsive commercial web platform with product showcase, Local SEO, and direct WhatsApp transaction integration.',
            tech: ['Flutter Web', 'Responsive UI', 'WhatsApp API', 'Local SEO'],
            url: 'https://bengkellas999.netlify.app/',
          ),
        ],
        skills: {
          'Mobile Development': [
            'Flutter',
            'Dart',
            'Android SDK',
            'Riverpod',
            'State Management',
          ],
          'Web & Frontend': [
            'HTML5',
            'CSS3',
            'JavaScript',
            'Tailwind CSS',
            'Responsive Layouts',
          ],
          'Cloud & Backend': [
            'Firebase (Auth, Firestore, Hosting)',
            'Supabase',
            'REST APIs',
            'MySQL / Relational DB',
          ],
          'Hardware & IoT': [
            'ESP32',
            'Arduino IDE',
            'Sensors (pH, TDS, Temp)',
            'Actuator Controls',
          ],
          'Tools & Workflow': [
            'Git',
            'GitHub Actions (CI/CD)',
            'Android Studio',
            'VS Code',
            'Figma',
            'Linux / Ubuntu',
          ],
        },
        languages: [
          {'name': 'Bahasa Indonesia', 'level': 'Native / Bilingual'},
          {'name': 'English', 'level': 'Professional Working Proficiency'},
        ],
      );
    } else {
      return const ResumeData(
        fullName: 'Mohamad Almubarok',
        title: 'Mobile & Web Developer (Flutter / Cross-Platform)',
        location: 'Bogor, Jawa Barat, Indonesia',
        email: 'mohamadalmubarok044@gmail.com',
        phone: '+62 838 1890 8892',
        linkedin: 'linkedin.com/in/mohamad-almubarok-107259284',
        linkedinUrl: 'https://www.linkedin.com/in/mohamad-almubarok-107259284',
        github: 'github.com/Almubarok044',
        githubUrl: 'https://github.com/Almubarok044',
        portfolio: 'mubadev.web.app',
        portfolioUrl: 'https://mubadev.web.app',
        summary:
            'Software Engineer & Mobile Developer yang berdedikasi dengan spesialisasi pengembangan aplikasi lintas platform berkinerja tinggi menggunakan Flutter & Dart, serta solusi web modern. Memiliki rekam jejak praktis dari magang IT di perusahaan manufaktur (PT Ricky Putra Globalindo, Tbk), perancangan sistem IoT real-time untuk riset skripsi, serta pengerjaan website & sistem digital freelance untuk UMKM. Berorientasi pada kode bersih, arsitektur yang skalabel, dan pengalaman pengguna (UI/UX) yang intuitif.',
        experiences: [
          ResumeExperience(
            role: 'Information Technology Intern',
            company: 'PT Ricky Putra Globalindo, Tbk',
            period: 'Sep 2023',
            location: 'Bogor, Indonesia',
            highlights: [
              'Merancang dan membangun aplikasi Android "Sistem Penjualan Berbasis Faktur" untuk mendigitalkan alur pencatatan penjualan dan penerbitan faktur dari sistem desktop lama.',
              'Mengembangkan modul manajemen data pelanggan, inventaris produk, dan kalkulasi diskon otomatis multi-level.',
              'Mengimplementasikan fitur ekspor dokumen faktur ke format PDF yang rapi dan siap cetak langsung dari perangkat mobile.',
              'Mengonfigurasi alur kerja CI/CD menggunakan GitHub Actions serta pengujian widget & unit test untuk menjaga stabilitas rilis aplikasi.',
            ],
            technologies: [
              'Flutter',
              'Dart',
              'Android SDK',
              'CI/CD Actions',
              'PDF Invoicing',
              'FVM',
            ],
          ),
          ResumeExperience(
            role: 'IoT & Mobile Project Researcher',
            company: 'Universitas Pakuan (Final Project / Skripsi)',
            period: '2024 - 2026',
            location: 'Bogor, Indonesia',
            highlights: [
              'Mengembangkan sistem otomasi dan pemantauan budidaya hidroponik cerdas berbasis mikrokontroler (ESP32/Arduino) terintegrasi internet.',
              'Membangun aplikasi mobile Flutter dengan sinkronisasi telemetri real-time (pH air, kadar nutrisi TDS, dan suhu) melalui cloud Firebase.',
              'Mengintegrasikan kontrol aktuator pompa nutrisi otomatis dan kendali jarak jauh dengan notifikasi peringatan jika kualitas air tidak optimal.',
            ],
            technologies: [
              'Flutter',
              'IoT / ESP32',
              'Firebase',
              'Real-time Sync',
              'Sensors',
            ],
          ),
          ResumeExperience(
            role: 'Freelance Mobile & Web Developer',
            company: 'Solusi Digital Klien & UMKM',
            period: '2025 - Sekarang',
            location: 'Bogor, Indonesia (Remote / Hybrid)',
            highlights: [
              'Merancang arsitektur dan mendeploy aplikasi multi-platform serta website modern untuk klien komersial (Klinik H. Abd Rohmat, Es Mambo Lasmi, Bengkel Las 999).',
              'Menyusun Product Requirements Document (PRD), alur sistem terstruktur, dan desain prototipe interaktif di Figma.',
              'Mengintegrasikan tombol pesanan instan via WhatsApp API, dynamic interactive UI, dan implementasi Local SEO untuk memaksimalkan konversi pelanggan.',
            ],
            technologies: [
              'Flutter',
              'Dart',
              'Tailwind CSS',
              'Riverpod',
              'Local SEO',
              'PRD',
              'Firebase',
            ],
          ),
        ],
        educations: [
          ResumeEducation(
            institution: 'Universitas Pakuan',
            degree: 'Sarjana Ilmu Komputer / Teknik Informatika (S.Kom)',
            period: '2022 - 2026 (Diharapkan)',
            location: 'Bogor, Jawa Barat, Indonesia',
            description:
                'Fokus Studi: Pengembangan Aplikasi Mobile, Rekayasa Perangkat Lunak, Basis Data Relasional, Struktur Data & Algoritma, Pemrograman Berorientasi Objek (OOP), dan Internet of Things (IoT).',
          ),
        ],
        projects: [
          ResumeProject(
            title: 'Invoice-Based Sales System',
            role: 'Lead Mobile Developer',
            description:
                'Aplikasi Android perusahaan untuk sales lapangan mengelola faktur, inventaris produk, dan data pelanggan dengan pembuatan faktur PDF instan.',
            tech: ['Flutter', 'Dart', 'PDF Generation', 'CI/CD Actions'],
            url: 'https://penjualanberbasisfaktur.web.app/',
          ),
          ResumeProject(
            title: 'Smart Hydroponics IoT Ecosystem',
            role: 'Full Stack & IoT Engineer',
            description:
                'Sistem budidaya otomatis IoT dengan sinkronisasi telemetri cloud (pH, TDS, suhu) dan aktuasi pompa jarak jauh via mobile.',
            tech: ['Flutter', 'ESP32 / Arduino', 'Firebase', 'Real-time Sync'],
            url: 'https://skripsihidroponik-with-iot.web.app/',
          ),
          ResumeProject(
            title: 'Welding Workshop Digital Platform',
            role: 'Web Developer',
            description:
                'Platform website responsif komersial dengan showcase produk, Local SEO, dan integrasi pesanan langsung via WhatsApp.',
            tech: ['Flutter Web', 'Responsive UI', 'WhatsApp API', 'Local SEO'],
            url: 'https://bengkellas999.netlify.app/',
          ),
        ],
        skills: {
          'Mobile Development': [
            'Flutter',
            'Dart',
            'Android SDK',
            'Riverpod',
            'State Management',
          ],
          'Web & Frontend': [
            'HTML5',
            'CSS3',
            'JavaScript',
            'Tailwind CSS',
            'Responsive Layouts',
          ],
          'Cloud & Backend': [
            'Firebase (Auth, Firestore, Hosting)',
            'Supabase',
            'REST APIs',
            'MySQL / Relational DB',
          ],
          'Hardware & IoT': [
            'ESP32',
            'Arduino IDE',
            'Sensors (pH, TDS, Temp)',
            'Actuator Controls',
          ],
          'Tools & Workflow': [
            'Git',
            'GitHub Actions (CI/CD)',
            'Android Studio',
            'VS Code',
            'Figma',
            'Linux / Ubuntu',
          ],
        },
        languages: [
          {'name': 'Bahasa Indonesia', 'level': 'Penutur Asli (Native)'},
          {'name': 'Bahasa Inggris', 'level': 'Kemahiran Kerja Profesional'},
        ],
      );
    }
  }
}

import 'package:flutter/material.dart';

/// Detail entry displayed on a learning menu's detail screen.
class MenuDetailEntry {
  final String title;
  final String subtitle;
  final String badge;

  const MenuDetailEntry({
    required this.title,
    required this.subtitle,
    required this.badge,
  });
}

/// Data model for each card in the Learning Menu grid.
class LearningMenuItem {
  final String title;
  final String subtitle;
  final String description;
  final IconData icon;
  final Color backgroundColor;
  final Color iconColor;
  final List<MenuDetailEntry> entries;

  const LearningMenuItem({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.icon,
    required this.backgroundColor,
    required this.iconColor,
    required this.entries,
  });
}

const List<LearningMenuItem> learningMenuItems = [
  LearningMenuItem(
    title: 'Flutter',
    subtitle: 'Framework & Dart Basics',
    description:
        'Pelajari fundamental Flutter mulai dari Widget tree, Material 3, layouting, hingga state management.',
    icon: Icons.code,
    backgroundColor: Color(0xFFDCEEFF),
    iconColor: Colors.blue,
    entries: [
      MenuDetailEntry(
        title: 'Stateless & Stateful Widget',
        subtitle: 'Memahami lifecycle widget dan pembaruan UI dengan setState().',
        badge: 'Modul 1',
      ),
      MenuDetailEntry(
        title: 'Layouting: Column, Row & GridView',
        subtitle: 'Menyusun antarmuka responsif dan terstruktur.',
        badge: 'Modul 2',
      ),
      MenuDetailEntry(
        title: 'Navigasi Multi-Halaman',
        subtitle: 'Berpindah halaman dengan Navigator.push dan NavigationBar.',
        badge: 'Modul 3',
      ),
    ],
  ),
  LearningMenuItem(
    title: 'Courses',
    subtitle: 'Daftar Mata Kuliah Aktif',
    description:
        'Ringkasan mata kuliah yang sedang ditempuh pada semester ini beserta jadwal dan SKS.',
    icon: Icons.school,
    backgroundColor: Color(0xFFFFEFD9),
    iconColor: Colors.orange,
    entries: [
      MenuDetailEntry(
        title: 'Pemrograman Perangkat Bergerak',
        subtitle: 'Selasa, 12:30 - 15:00 • 3 SKS',
        badge: '75%',
      ),
      MenuDetailEntry(
        title: 'konsep Kecerdasan Artifisial',
        subtitle: 'Rabu, 15:30 - 17:30 • 3 SKS',
        badge: '65%',
      ),
      MenuDetailEntry(
        title: 'Perancangan Perangkat Lunak',
        subtitle: 'Rabu, 12:30 - 15:00 • 3 SKS',
        badge: '82%',
      ),
      MenuDetailEntry(
        title: 'Sistem Operasi dan Jaringan Komputer',
        subtitle: 'Rabu, 07:00 - 09:30 • 3 SKS',
        badge: '77%',
      ), MenuDetailEntry(
        title: 'Perancangan Analisis dan Algoritma',
        subtitle: 'Kamis, 09:30 - 12:00 • 3 SKS',
        badge: '80%',
      ), MenuDetailEntry(
        title: 'Teori Graf',
        subtitle: 'Kamis, 07:00 - 09:30 • 3 SKS',
        badge: '80%',
      ),
    ],
  ),
  LearningMenuItem(
    title: 'Materials',
    subtitle: 'Modul & Referensi Belajar',
    description:
        'Kumpulan slide perkuliahan, modul praktikum, dan referensi dokumentasi resmi.',
    icon: Icons.menu_book,
    backgroundColor: Color(0xFFDCF9DF),
    iconColor: Colors.green,
    entries: [
      MenuDetailEntry(
        title: 'HOL Student Dashboard — Flutter & Dart',
        subtitle: 'Panduan praktikum membangun aplikasi Student Dashboard.',
        badge: 'PDF',
      ),
      MenuDetailEntry(
        title: 'Material 3 Design Guidelines',
        subtitle: 'Penerapan ColorScheme.fromSeed dan komponen modern.',
        badge: 'Docs',
      ),
      MenuDetailEntry(
        title: 'Asset & Image Handling in Flutter',
        subtitle: 'Konfigurasi pubspec.yaml dan fallback errorBuilder.',
        badge: 'Slide',
      ),
    ],
  ),
  LearningMenuItem(
    title: 'Assignments',
    subtitle: 'Tugas & Tenggat Waktu',
    description:
        'Pantau daftar tugas praktikum dan proyek yang harus diselesaikan tepat waktu.',
    icon: Icons.assignment,
    backgroundColor: Color(0xFFEDE1FF),
    iconColor: Colors.deepPurple,
    entries: [
      MenuDetailEntry(
        title: 'Praktikum Student Dashboard (PPB)',
        subtitle: 'Refactor struktur folder, tambah menu Grades & navigasi.',
        badge: 'Aktif',
      ),
      MenuDetailEntry(
        title: 'Implementasi Game & Solver BFS (PAA)',
        subtitle: 'Pengembangan game Ular Tangga Python dan pengujian unit test.',
        badge: 'Aktif',
      ),
      MenuDetailEntry(
        title: 'Pemodelan Domain-Driven Design (PPL)',
        subtitle: 'Penyusunan Bounded Context Canvas, Context Map, dan Ubiquitous Language.',
        badge: 'Review',
      ),
      MenuDetailEntry(
        title: 'Agen AI Minimax & Alpha-Beta (KKA)',
        subtitle: 'Implementasi algoritma pencarian dan evaluasi heuristik permainan Congklak.',
        badge: 'Selesai',
      ),
      MenuDetailEntry(
        title: 'Skrip Otomasi Backup & Jaringan (Sisop & Jarkom)',
        subtitle: 'Pembuatan skrip Bash backup/restore serta konfigurasi routing jaringan.',
        badge: 'Selesai',
      ),
      MenuDetailEntry(
        title: 'Analisis Lintasan & Pewarnaan Graf (Teori Graf)',
        subtitle: 'Studi kasus optimasi rute dan algoritma Graph Coloring.',
        badge: 'Selesai',
      ),
    ],
  ),
  LearningMenuItem(
    title: 'Grades',
    subtitle: 'Rekap Nilai & IPK',
    description:
        'Lihat capaian nilai tugas, kuis, UTS/UAS, dan indeks prestasi sementara.',
    icon: Icons.grade,
    backgroundColor: Color(0xFFC6ECFF),
    iconColor: Colors.blueAccent,
    entries: [
      MenuDetailEntry(
        title: 'konsep Kecerdasan Artifisial',
        subtitle: 'Rekap Nilai Semester 3',
        badge: 'A',
      ),
      MenuDetailEntry(
        title: 'Perancangan Perangkat Lunak',
        subtitle: 'Rekap Nilai Semester 3',
        badge: 'A',
      ),
      MenuDetailEntry(
        title: 'Sistem Operasi dan Jaringan Komputer',
        subtitle: 'Rekap Nilai Semester 3',
        badge: 'A',
      ), MenuDetailEntry(
        title: 'Perancangan Analisis dan Algoritma',
        subtitle: 'Rekap Nilai Semester 3',
        badge: 'A',
      ), MenuDetailEntry(
        title: 'Teori Graf',
        subtitle: 'Rekap Nilai Semester 3',
        badge: 'A',
      ),
    ],
  ),
];

import 'package:flutter/material.dart';

/// Data model representing a course taken in the current semester.
class Course {
  final String code;
  final String title;
  final String lecturer;
  final int credits;
  final double progress;
  final String schedule;
  final Color accentColor;

  const Course({
    required this.code,
    required this.title,
    required this.lecturer,
    required this.credits,
    required this.progress,
    required this.schedule,
    required this.accentColor,
  });
}

const List<Course> semesterCourses = [
  Course(
    code: 'IF-103',
    title: 'Pemrograman Perangkat Bergerak',
    lecturer: 'Fajar Baskoro, S.Kom., M.T.',
    credits: 3,
    progress: 0.75,
    schedule: 'Selasa, 12:30 - 15:00',
    accentColor: Color(0xFF0866E8),
  ),
  Course(
    code: 'IF-101',
    title: 'Sistem Operasi dan Jaringan Komputer',
    lecturer: 'Moch. Nafkhan Alzamzami, S.T, M.T.',
    credits: 4,
    progress: 0.68,
    schedule: 'Rabu, 07:00 - 09:30',
    accentColor: Colors.deepPurple,
  ),
  Course(
    code: 'IF-112',
    title: 'Perancangan Perangkat Lunak',
    lecturer: 'Dr. Sarwosri, S.Kom., M.T. & Adhatus Solichah Ahmadiyah, S.Kom., M.Sc.',
    credits: 3,
    progress: 0.82,
    schedule: 'Rabu, 12:30 - 15:00',
    accentColor: Colors.green,
  ),
  Course(
    code: 'IF-305',
    title: 'Konsep Kecerdasan Artifisial',
    lecturer: 'Imam Mustafa Kamal, S.ST., Ph.D.',
    credits: 3,
    progress: 0.70,
    schedule: 'Rabu, 15:30 - 18:00 (LP 1)',
    accentColor: Colors.redAccent,
  ),
  Course(
    code: 'IF-112',
    title: 'Teori Graf',
    lecturer: 'Victor Hariadi, S.Si, M.Kom.',
    credits: 3,
    progress: 0.78,
    schedule: 'Kamis, 07:00 - 09:30',
    accentColor: Colors.orange,
  ),
  Course(
    code: 'IF-102',
    title: 'Perancangan dan Analisis Algoritma',
    lecturer: 'Ir. Misbakhul Munir Irfan Subakti, S.Kom, M.Sc., M.Phil.',
    credits: 3,
    progress: 0.80,
    schedule: 'Kamis, 09:40 - 12:10',
    accentColor: Colors.teal,
  ),
];

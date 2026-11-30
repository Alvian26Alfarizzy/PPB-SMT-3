import 'package:flutter/material.dart';

import '../models/student.dart';
import '../widgets/profile_avatar.dart';

/// Profile tab displaying detailed student information and favorite status.
class ProfileScreen extends StatelessWidget {
  final Student student;
  final bool isFavorite;
  final VoidCallback onToggleFavorite;

  const ProfileScreen({
    super.key,
    required this.student,
    required this.isFavorite,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF0879F9),
                  Color(0xFF0756D8),
                ],
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              children: [
                ProfileAvatar(
                  assetPath: student.avatarAssetPath,
                  radius: 48,
                ),
                const SizedBox(height: 16),
                Text(
                  student.name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  student.programAndClass,
                  style: const TextStyle(
                    fontSize: 15,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 14),
                FilledButton.icon(
                  onPressed: onToggleFavorite,
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF0866E8),
                  ),
                  icon: Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_border,
                  ),
                  label: Text(
                    isFavorite ? 'Profil Favorit' : 'Tandai Favorit',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: const Color(0xFFE0E7F2)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Informasi Mahasiswa',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF101828),
                  ),
                ),
                const SizedBox(height: 16),
                _ProfileInfoRow(
                  icon: Icons.person_outline,
                  label: 'Nama Lengkap',
                  value: student.name,
                ),
                _ProfileInfoRow(
                  icon: Icons.badge_outlined,
                  label: 'NRP',
                  value: student.nrp,
                ),
                _ProfileInfoRow(
                  icon: Icons.school_outlined,
                  label: 'Program Studi',
                  value: student.studyProgram,
                ),
                _ProfileInfoRow(
                  icon: Icons.class_outlined,
                  label: 'Kelas',
                  value: student.className,
                ),
                _ProfileInfoRow(
                  icon: Icons.calendar_today_outlined,
                  label: 'Semester',
                  value: student.semester,
                ),
                _ProfileInfoRow(
                  icon: Icons.email_outlined,
                  label: 'Email',
                  value: student.email,
                ),
                _ProfileInfoRow(
                  icon: isFavorite ? Icons.favorite : Icons.favorite_border,
                  label: 'Status Favorit',
                  value: isFavorite ? 'Favorit' : 'Belum Favorit',
                  isLast: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileInfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool isLast;

  const _ProfileInfoRow({
    required this.icon,
    required this.label,
    required this.value,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            children: [
              Icon(icon, color: const Color(0xFF0866E8), size: 22),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.blueGrey,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      value,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF101828),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (!isLast)
          const Divider(
            height: 1,
            color: Color(0xFFEAEFF7),
          ),
      ],
    );
  }
}

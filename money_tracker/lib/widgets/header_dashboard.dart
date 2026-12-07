import 'package:flutter/material.dart';

import '../utils/formatters.dart';

/// Reusable widget berisi sapaan pengguna dan subjudul.
///
/// Dipakai di Dashboard (Beranda), Analitik, dan Profil.
class HeaderDashboard extends StatelessWidget {
  final String greeting;
  final String subtitle;
  final String? avatarText;
  final Widget? trailing;

  const HeaderDashboard({
    super.key,
    required this.greeting,
    required this.subtitle,
    this.avatarText,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (avatarText != null) ...[
          CircleAvatar(
            radius: 24,
            backgroundColor: AppColors.primary.withValues(alpha: 0.12),
            child: Text(
              avatarText!,
              style: const TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ),
          const SizedBox(width: 12),
        ],
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                greeting,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: AppColors.textMuted),
              ),
            ],
          ),
        ),
        if (trailing != null) ...[
          const SizedBox(width: 8),
          trailing!,
        ],
      ],
    );
  }
}

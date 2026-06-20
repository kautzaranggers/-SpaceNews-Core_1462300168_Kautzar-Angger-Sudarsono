import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static final List<Map<String, String>> _notifications = [
    {
      'title': 'Berita Baru Tersedia',
      'body': 'SpaceX meluncurkan roket terbaru ke orbit ISS.',
      'time': '2 menit lalu',
      'icon': 'rocket',
    },
    {
      'title': 'Breaking News',
      'body': 'NASA mengumumkan penemuan exoplanet baru mirip Bumi.',
      'time': '15 menit lalu',
      'icon': 'star',
    },
    {
      'title': 'Update Misi Artemis',
      'body': 'Misi Artemis III dijadwalkan ulang ke 2026.',
      'time': '1 jam lalu',
      'icon': 'public',
    },
    {
      'title': 'SpaceNews Core',
      'body': 'Selamat datang! Nikmati berita luar angkasa terkini.',
      'time': '3 jam lalu',
      'icon': 'notifications',
    },
    {
      'title': 'Galaksi Baru Ditemukan',
      'body': 'Teleskop James Webb berhasil mengabadikan galaksi terjauh.',
      'time': '5 jam lalu',
      'icon': 'star',
    },
    {
      'title': 'Misi Mars 2025',
      'body': 'ESA mengkonfirmasi misi ke Mars akan diluncurkan akhir tahun ini.',
      'time': '1 hari lalu',
      'icon': 'rocket',
    },
  ];

  IconData _getIcon(String name) {
    switch (name) {
      case 'rocket':
        return Icons.rocket_launch;
      case 'star':
        return Icons.star;
      case 'public':
        return Icons.public;
      default:
        return Icons.notifications;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: _notifications.length,
      separatorBuilder: (_, __) => const Divider(color: Color(0xFF1D1E33)),
      itemBuilder: (ctx, i) {
        final n = _notifications[i];
        return ListTile(
          contentPadding: const EdgeInsets.symmetric(vertical: 8),
          leading: CircleAvatar(
            backgroundColor: Colors.blueAccent.withValues(alpha: 0.2),
            child: Icon(_getIcon(n['icon']!), color: Colors.blueAccent),
          ),
          title: Text(
            n['title']!,
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.w600),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 4),
              Text(n['body']!,
                  style: const TextStyle(color: Colors.grey, fontSize: 13)),
              const SizedBox(height: 4),
              Text(n['time']!,
                  style: const TextStyle(
                      color: Colors.blueAccent, fontSize: 11)),
            ],
          ),
        );
      },
    );
  }
}

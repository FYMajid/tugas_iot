import 'package:flutter/material.dart';
import '../models/index.dart';
import '../widgets/index.dart';

class ContentBuilder extends StatelessWidget {
  final int selectedIndex;
  final List<Device> devices;
  final List<NotificationModel> notifications;
  final Function(int) onToggleDevice;

  const ContentBuilder({
    super.key,
    required this.selectedIndex,
    required this.devices,
    required this.notifications,
    required this.onToggleDevice,
  });

  @override
  Widget build(BuildContext context) {
    return switch (selectedIndex) {
      0 => _buildDashboard(context),
      1 => _buildActivity(context),
      2 => _buildSettings(context),
      _ => _buildDashboard(context),
    };
  }

  Widget _buildDashboard(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;

    // Determine responsive layout
    int crossAxisCount;
    double childAspectRatio;
    double spacing;
    double mainAxisSpacing;
    int notificationCount;
    double sectionSpacing;
    double smallSpacing;

    if (screenWidth < 600) {
      // Mobile: balanced spacing for clean look without overflow
      crossAxisCount = 2;
      childAspectRatio = 0.9;
      spacing = 10;
      mainAxisSpacing = 10;
      notificationCount = 2;
      sectionSpacing = 16;
      smallSpacing = 8;
    } else if (screenWidth < 1200) {
      // Tablet: 3 columns with balanced spacing
      crossAxisCount = 3;
      childAspectRatio = 1.0;
      spacing = 18;
      mainAxisSpacing = 18;
      notificationCount = 3;
      sectionSpacing = 24;
      smallSpacing = 10;
    } else {
      // Desktop: 4 columns with compact cards
      crossAxisCount = 4;
      childAspectRatio = 0.95;
      spacing = 20;
      mainAxisSpacing = 20;
      notificationCount = 3;
      sectionSpacing = 28;
      smallSpacing = 12;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Status Cards
        GridView.count(
          crossAxisCount: crossAxisCount,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: spacing,
          mainAxisSpacing: mainAxisSpacing,
          childAspectRatio: childAspectRatio,
          children: [
            StatusCard(
              title: 'Suhu Ruangan',
              value: '25.2°C',
              subtitle: '+0.2 dari tadi',
              icon: Icons.thermostat,
              backgroundColor: isDark
                  ? const Color(0xFF2D2416)
                  : const Color(0xFFFFF3E0),
              iconColor: const Color(0xFFFF9800),
            ),
            StatusCard(
              title: 'Kelembapan',
              value: '60.7%',
              subtitle: 'Normal',
              icon: Icons.opacity,
              backgroundColor: isDark
                  ? const Color(0xFF162A47)
                  : const Color(0xFFE3F2FD),
              iconColor: const Color(0xFF2196F3),
            ),
            StatusCard(
              title: 'Status Jendela',
              value: 'Terbuka',
              subtitle: 'WARNING',
              icon: Icons.window,
              backgroundColor: isDark
                  ? const Color(0xFF332810)
                  : const Color(0xFFFFF8E1),
              iconColor: const Color(0xFFFFC107),
            ),
            StatusCard(
              title: 'Status Alarm',
              value: 'Aktif',
              subtitle: 'DANGER',
              icon: Icons.notifications_active,
              backgroundColor: isDark
                  ? const Color(0xFF3D1818)
                  : const Color(0xFFFFEBEE),
              iconColor: const Color(0xFFF44336),
            ),
          ],
        ),
        SizedBox(height: sectionSpacing),
        Text(
          'Control Perangkat',
          style: TextStyle(
            fontSize: screenWidth < 600 ? 16 : 18,
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
        SizedBox(height: smallSpacing),
        ...devices.asMap().entries.map(
          (e) => DeviceCard(
            device: e.value,
            onToggle: () => onToggleDevice(e.key),
          ),
        ),
        SizedBox(height: sectionSpacing),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Notifikasi Terbaru',
              style: TextStyle(
                fontSize: screenWidth < 600 ? 16 : 18,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.black,
              ),
            ),
            if (screenWidth >= 600)
              TextButton(
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 0,
                  ),
                  minimumSize: const Size(0, 0),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                onPressed: () {},
                child: Text(
                  'Hapus',
                  style: TextStyle(
                    fontSize: 12,
                    color: isDark
                        ? const Color(0xFF8B5CF6)
                        : const Color(0xFF6366F1),
                  ),
                ),
              ),
          ],
        ),
        SizedBox(height: smallSpacing),
        ...notifications
            .take(notificationCount)
            .map((n) => NotificationCard(notification: n)),
        SizedBox(height: sectionSpacing),
      ],
    );
  }

  Widget _buildActivity(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ActivityItem(
          title: 'Lampu Ruang Tinggal',
          action: 'Diaktifkan',
          time: '10:30 AM',
          icon: Icons.lightbulb,
        ),
        ActivityItem(
          title: 'Alarm Keamanan',
          action: 'Dinonaktifkan',
          time: '09:15 AM',
          icon: Icons.security,
        ),
        ActivityItem(
          title: 'Jendela Utama',
          action: 'Ditutup',
          time: '08:45 AM',
          icon: Icons.window,
        ),
        ActivityItem(
          title: 'Pintu Depan',
          action: 'Dibuka',
          time: '08:00 AM',
          icon: Icons.door_front_door,
        ),
      ],
    );
  }

  Widget _buildSettings(BuildContext context) {
    return Column(
      children: [
        SettingItem(
          icon: Icons.notifications,
          title: 'Notifikasi',
          subtitle: 'Atur preferensi notifikasi',
        ),
        SettingItem(
          icon: Icons.security,
          title: 'Keamanan',
          subtitle: 'Ubah password & keamanan',
        ),
        SettingItem(
          icon: Icons.info,
          title: 'Tentang',
          subtitle: 'Informasi aplikasi SmartHome',
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import '../models/index.dart';
import '../providers/theme_provider.dart';
import 'content_builder.dart';

class MobileLayout extends StatelessWidget {
  final int selectedNavIndex;
  final Function(int) onNavChanged;
  final List<Device> devices;
  final List<NotificationModel> notifications;
  final Function(int) onToggleDevice;
  final ThemeProvider themeProvider;

  const MobileLayout({
    super.key,
    required this.selectedNavIndex,
    required this.onNavChanged,
    required this.devices,
    required this.notifications,
    required this.onToggleDevice,
    required this.themeProvider,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'SmartHome',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        centerTitle: false,
        elevation: 2,
        shadowColor: Colors.black12,
        actions: [
          IconButton(
            icon: Icon(
              themeProvider.isDarkMode ? Icons.light_mode : Icons.dark_mode,
              size: 24,
            ),
            onPressed: () => themeProvider.toggleTheme(),
            tooltip: themeProvider.isDarkMode ? 'Light Mode' : 'Dark Mode',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _getNavTitle(selectedNavIndex),
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors.white
                    : Colors.black,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              _getNavSubtitle(selectedNavIndex),
              style: TextStyle(
                fontSize: 13,
                color: Theme.of(context).brightness == Brightness.dark
                    ? const Color(0xFF9CA3AF)
                    : Colors.grey,
              ),
            ),
            const SizedBox(height: 20),
            ContentBuilder(
              selectedIndex: selectedNavIndex,
              devices: devices,
              notifications: notifications,
              onToggleDevice: onToggleDevice,
            ),
            const SizedBox(height: 14),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedNavIndex,
        onTap: onNavChanged,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: 'Aktivitas',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Pengaturan',
          ),
        ],
      ),
    );
  }

  String _getNavTitle(int index) =>
      ['Monitoring IoT', 'Log Aktivitas', 'Pengaturan'][index];

  String _getNavSubtitle(int index) => [
    'Selamat datang kembali, kontrol rumah Anda di sini.',
    'Riwayat aktivitas perangkat Anda',
    'Kelola preferensi dan keamanan',
  ][index];
}

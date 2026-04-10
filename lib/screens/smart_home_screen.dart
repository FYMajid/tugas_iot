import 'package:flutter/material.dart';
import '../models/index.dart';
import '../providers/theme_provider.dart';
import '../layouts/mobile_layout.dart';
import '../layouts/tablet_layout.dart';
import '../layouts/desktop_layout.dart';

class SmartHomeScreen extends StatefulWidget {
  final ThemeProvider themeProvider;

  const SmartHomeScreen({super.key, required this.themeProvider});

  @override
  State<SmartHomeScreen> createState() => _SmartHomeScreenState();
}

class _SmartHomeScreenState extends State<SmartHomeScreen> {
  int _selectedNavIndex = 0;
  late List<Device> devices;
  late List<NotificationModel> notifications;

  @override
  void initState() {
    super.initState();
    _initializeData();
  }

  void _initializeData() {
    devices = [
      Device(
        id: '1',
        name: 'Jendela Utama',
        description: 'Buka atau tutup jendela secara remote.',
        icon: Icons.window,
        isEnabled: true,
        status: 'BUKA',
        color: const Color(0xFFE8F0FE),
      ),
      Device(
        id: '2',
        name: 'Alarm Keamanan',
        description: 'Matikan alarm jika terjadi kesalahan deteksi.',
        icon: Icons.notifications_active,
        isEnabled: false,
        status: 'AKTIF',
        color: const Color(0xFFFEE8E8),
      ),
      Device(
        id: '3',
        name: 'Lampu Otomatis',
        description: 'Nyalakan lampu otomatis saat gelap terdeteksi.',
        icon: Icons.lightbulb,
        isEnabled: true,
        status: 'AUTO',
        color: const Color(0xFFE8F8FE),
      ),
    ];

    notifications = [
      NotificationModel(
        id: '1',
        title: 'Jendela Terbuka',
        time: '05:22 PM',
        type: 'warning',
      ),
      NotificationModel(
        id: '2',
        title: 'Jendela Tertutup',
        time: '05:22 PM',
        type: 'success',
      ),
      NotificationModel(
        id: '3',
        title: 'Jendela Terbuka',
        time: '05:22 PM',
        type: 'warning',
      ),
      NotificationModel(
        id: '4',
        title: 'Jendela Tertutup',
        time: '05:22 PM',
        type: 'success',
      ),
      NotificationModel(
        id: '5',
        title: 'Jendela Terbuka',
        time: '05:22 PM',
        type: 'warning',
      ),
    ];
  }

  void _toggleDevice(int index) {
    setState(() {
      devices[index].isEnabled = !devices[index].isEnabled;
    });
  }

  void _setSelectedNavIndex(int index) {
    setState(() {
      _selectedNavIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    final isTablet =
        MediaQuery.of(context).size.width >= 600 &&
        MediaQuery.of(context).size.width < 1200;

    if (isMobile) {
      return MobileLayout(
        selectedNavIndex: _selectedNavIndex,
        onNavChanged: _setSelectedNavIndex,
        devices: devices,
        notifications: notifications,
        onToggleDevice: _toggleDevice,
        themeProvider: widget.themeProvider,
      );
    } else if (isTablet) {
      return TabletLayout(
        selectedNavIndex: _selectedNavIndex,
        onNavChanged: _setSelectedNavIndex,
        devices: devices,
        notifications: notifications,
        onToggleDevice: _toggleDevice,
        themeProvider: widget.themeProvider,
      );
    } else {
      return DesktopLayout(
        selectedNavIndex: _selectedNavIndex,
        onNavChanged: _setSelectedNavIndex,
        devices: devices,
        notifications: notifications,
        onToggleDevice: _toggleDevice,
        themeProvider: widget.themeProvider,
      );
    }
  }
}

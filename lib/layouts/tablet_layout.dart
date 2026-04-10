import 'package:flutter/material.dart';
import '../models/index.dart';
import '../providers/theme_provider.dart';
import 'content_builder.dart';

class TabletLayout extends StatelessWidget {
  final int selectedNavIndex;
  final Function(int) onNavChanged;
  final List<Device> devices;
  final List<NotificationModel> notifications;
  final Function(int) onToggleDevice;
  final ThemeProvider themeProvider;

  const TabletLayout({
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
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        elevation: 2,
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
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Tablet view: limit max width for better layout
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1000),
              child: ContentBuilder(
                selectedIndex: selectedNavIndex,
                devices: devices,
                notifications: notifications,
                onToggleDevice: onToggleDevice,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

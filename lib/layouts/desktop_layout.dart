import 'package:flutter/material.dart';
import '../models/index.dart';
import '../providers/theme_provider.dart';
import 'content_builder.dart';

class DesktopLayout extends StatelessWidget {
  final int selectedNavIndex;
  final Function(int) onNavChanged;
  final List<Device> devices;
  final List<NotificationModel> notifications;
  final Function(int) onToggleDevice;
  final ThemeProvider themeProvider;

  const DesktopLayout({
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final sidebarColor = isDark
        ? const Color(0xFF1A1A2E)
        : const Color(0xFFF8F9FA);
    final accentColor = const Color(0xFF8B5CF6);

    return Scaffold(
      body: Row(
        children: [
          // Sidebar
          Container(
            width: 280,
            color: sidebarColor,
            child: Column(
              children: [
                _buildSidebarHeader(accentColor, isDark),
                Divider(
                  color: isDark
                      ? Colors.white.withValues(alpha: 0.08)
                      : const Color(0xFFE0E0E0),
                ),
                Expanded(
                  child: ListView(
                    children: [
                      _buildNavItem(
                        'Dashboard',
                        Icons.dashboard,
                        0,
                        isDark,
                        accentColor,
                      ),
                      _buildNavItem(
                        'Log Aktivitas',
                        Icons.history,
                        1,
                        isDark,
                        accentColor,
                      ),
                      _buildNavItem(
                        'Pengaturan',
                        Icons.settings,
                        2,
                        isDark,
                        accentColor,
                      ),
                    ],
                  ),
                ),
                _buildSidebarFooter(accentColor, isDark),
              ],
            ),
          ),
          // Main Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(32),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1400),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ContentBuilder(
                        selectedIndex: selectedNavIndex,
                        devices: devices,
                        notifications: notifications,
                        onToggleDevice: onToggleDevice,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSidebarHeader(Color accentColor, bool isDark) {
    return Container(
      height: 80,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [accentColor, const Color(0xFF7C3AED)],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.home, color: Colors.white),
          ),
          const SizedBox(width: 12),
          Text(
            'SmartHome',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(
    String title,
    IconData icon,
    int index,
    bool isDark,
    Color accentColor,
  ) {
    final isSelected = selectedNavIndex == index;
    return ListTile(
      leading: Icon(
        icon,
        color: isSelected
            ? accentColor
            : (isDark ? const Color(0xFF6B7280) : Colors.grey),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          color: isSelected
              ? accentColor
              : (isDark ? const Color(0xFFE5E7EB) : Colors.black),
        ),
      ),
      onTap: () => onNavChanged(index),
      selected: isSelected,
    );
  }

  Widget _buildSidebarFooter(Color accentColor, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: isDark
                ? Colors.white.withValues(alpha: 0.08)
                : const Color(0xFFE0E0E0),
          ),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [accentColor, const Color(0xFF7C3AED)],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(Icons.person, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Raihan H.',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black,
                      ),
                    ),
                    Text(
                      'Admin',
                      style: TextStyle(
                        fontSize: 12,
                        color: isDark ? const Color(0xFF9CA3AF) : Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: accentColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: accentColor.withValues(alpha: 0.2)),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => themeProvider.toggleTheme(),
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 8,
                    horizontal: 12,
                  ),
                  child: Row(
                    children: [
                      Icon(
                        themeProvider.isDarkMode
                            ? Icons.light_mode
                            : Icons.dark_mode,
                        color: accentColor,
                        size: 18,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        themeProvider.isDarkMode ? 'Light' : 'Dark',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: accentColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

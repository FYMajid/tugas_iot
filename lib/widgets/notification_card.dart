import 'package:flutter/material.dart';
import '../models/notification_model.dart';

class NotificationCard extends StatelessWidget {
  final NotificationModel notification;

  const NotificationCard({super.key, required this.notification});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isWarning = notification.type == 'warning';
    final screenWidth = MediaQuery.of(context).size.width;
    final cardPadding = screenWidth < 600 ? 8.0 : 14.0;
    final bottomSpacing = screenWidth < 600 ? 6.0 : 12.0;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomSpacing),
      child: Container(
        padding: EdgeInsets.all(cardPadding),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1A1A2E) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isDark
                ? Colors.white.withValues(alpha: 0.1)
                : Colors.white.withValues(alpha: 0.3),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.12 : 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: screenWidth < 600 ? 36 : 40,
              height: screenWidth < 600 ? 36 : 40,
              decoration: BoxDecoration(
                color: isWarning
                    ? (isDark
                          ? const Color(0xFF4D3620)
                          : const Color(0xFFFFF3E0))
                    : (isDark
                          ? const Color(0xFF1F3A2D)
                          : const Color(0xFFE8F5E9)),
                borderRadius: BorderRadius.circular(9),
                boxShadow: [
                  BoxShadow(
                    color:
                        (isWarning
                                ? const Color(0xFFFFB74D)
                                : const Color(0xFF66BB6A))
                            .withValues(alpha: 0.15),
                    blurRadius: 6,
                  ),
                ],
              ),
              child: Icon(
                isWarning ? Icons.warning_rounded : Icons.check_circle_rounded,
                color: isWarning
                    ? const Color(0xFFFFB74D)
                    : const Color(0xFF66BB6A),
                size: screenWidth < 600 ? 18 : 20,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    notification.title,
                    style: TextStyle(
                      fontSize: screenWidth < 600 ? 12 : 13,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white : Colors.black,
                      letterSpacing: -0.2,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    notification.time,
                    style: TextStyle(
                      fontSize: screenWidth < 600 ? 10 : 11,
                      color: isDark ? const Color(0xFF9CA3AF) : Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:user_side/core/theme/app_theme.dart';

class ProgressStep extends StatelessWidget {
  final String title;
  final bool isCompleted;
  final bool isCurrent;
  final bool isLast;

  const ProgressStep({
    super.key,
    required this.title,
    required this.isCompleted,
    this.isCurrent = false,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            // Step indicator circle
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: isCurrent
                    ? LinearGradient(
                        colors: [AppTheme.primaryColor, AppTheme.secondaryColor])
                    : null,
                color: isCompleted
                    ? AppTheme.primaryColor
                    : Colors.grey.shade300,
                border: isCurrent
                    ? Border.all(color: AppTheme.primaryColor, width: 3)
                    : null,
              ),
              child: isCompleted
                  ? const Icon(Icons.check, color: Colors.white, size: 16)
                  : null,
            ),
            // Connector line
            if (!isLast)
              Container(
                width: 4,
                height: 36,
                margin: const EdgeInsets.symmetric(vertical: 4),
                decoration: BoxDecoration(
                  color: isCompleted ? AppTheme.primaryColor : Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
          ],
        ),
        const SizedBox(width: 16),
        // Step title
        Padding(
          padding: const EdgeInsets.only(top: 2.0),
          child: Text(
            title,
            style: TextStyle(
              fontWeight: isCompleted || isCurrent ? FontWeight.w600 : FontWeight.normal,
              color: isCompleted || isCurrent ? Colors.black87 : Colors.grey.shade600,
              fontSize: 15,
            ),
          ),
        ),
      ],
    );
  }
}

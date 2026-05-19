import 'package:flutter/material.dart';
import '../models/order_model.dart';

class StatusTimeline extends StatelessWidget {
  final OrderStatus currentStatus;

  const StatusTimeline({Key? key, required this.currentStatus}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final statuses = OrderStatus.values;
    final currentIndex = statuses.indexOf(currentStatus);

    return Column(
      children: List.generate(statuses.length, (index) {
        final status = statuses[index];
        final isCompleted = index <= currentIndex;
        final isLast = index == statuses.length - 1;
        
        String title = status.toString().split('.').last;
        title = title[0].toUpperCase() + title.substring(1);

        return _buildTimelineTile(
          context,
          title: title,
          isCompleted: isCompleted,
          isLast: isLast,
        );
      }),
    );
  }

  Widget _buildTimelineTile(
    BuildContext context, {
    required String title,
    required bool isCompleted,
    required bool isLast,
  }) {
    final theme = Theme.of(context);
    final color = isCompleted ? theme.colorScheme.primary : theme.colorScheme.surfaceContainerHighest;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color,
                border: Border.all(
                  color: isCompleted ? theme.colorScheme.primary : theme.colorScheme.outline,
                  width: 2,
                ),
              ),
              child: isCompleted
                  ? Icon(Icons.check, size: 14, color: theme.colorScheme.onPrimary)
                  : null,
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 40,
                color: isCompleted ? theme.colorScheme.primary : theme.colorScheme.surfaceContainerHighest,
              ),
          ],
        ),
        const SizedBox(width: 16),
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Text(
            title,
            style: theme.textTheme.titleMedium?.copyWith(
              color: isCompleted ? theme.colorScheme.onSurface : theme.colorScheme.onSurfaceVariant,
              fontWeight: isCompleted ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ],
    );
  }
}

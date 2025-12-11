import 'package:flutter/material.dart';

class AvailabilityCard extends StatelessWidget {
  const AvailabilityCard({
    Key key,
    this.openForWork = true,
    this.onChanged,
    this.onViewResume,
  }) : super(key: key);

  final bool openForWork;
  final ValueChanged<bool> onChanged;
  final VoidCallback onViewResume;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                const Text(
                  'Availability',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                Switch(
                  value: openForWork,
                  onChanged: onChanged,
                ),
              ],
            ),
            Text(
              openForWork
                  ? 'Actively taking briefs this month.'
                  : 'Heads-down on a sprint, but happy to chat.',
            ),
            const SizedBox(height: 8),
            Row(
              children: <Widget>[
                OutlinedButton.icon(
                  icon: const Icon(Icons.file_open),
                  label: const Text('View resume'),
                  onPressed: onViewResume,
                ),
                const SizedBox(width: 8),
                OutlinedButton.icon(
                  icon: const Icon(Icons.calendar_today),
                  label: const Text('Book intro'),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Calendar link shared shortly.'),
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}


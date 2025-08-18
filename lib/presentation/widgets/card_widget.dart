import 'package:absence_manager/domain/models/absences.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CardWidget extends ConsumerWidget {
  final Absences absence;
  const CardWidget({required this.absence, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Header row: Name + Status
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  absence.memberName,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: absence.statusColor().withOpacity(0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    absence.status?.name ?? '',
                    style: TextStyle(
                      color: absence.statusColor(),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            /// Absence Type + Period
            Row(
              children: [
                Chip(
                  label: Text(absence.type.name),
                  backgroundColor: Colors.blue.shade50,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    absence.period,
                    textAlign: TextAlign.right,
                    style: TextStyle(color: Colors.grey.shade700),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            /// Member note (optional)
            if (absence.memberNote.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  "Member note: ${absence.memberNote}",
                  style: const TextStyle(fontStyle: FontStyle.italic),
                ),
              ),

            /// Admitter note (optional)
            if (absence.admitterNote.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  "Admitter note: ${absence.admitterNote}",
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

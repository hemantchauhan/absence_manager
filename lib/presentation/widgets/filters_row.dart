import 'package:absence_manager/domain/models/absences.dart';
import 'package:absence_manager/presentation/provider/absence_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FiltersRow extends ConsumerWidget {
  const FiltersRow({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.watch(absenceNotifierProvider.notifier);
    final typeFilter = ref.watch(
      absenceNotifierProvider.select((s) => notifier.typeFilter),
    );
    final dateFilter = ref.watch(
      absenceNotifierProvider.select((s) => notifier.dateFilter),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Absence Type Chips
        Wrap(
          spacing: 8,
          children: [
            ChoiceChip(
              label: const Text('All'),
              selected: typeFilter == null,
              onSelected: (_) => notifier.setTypeFilter(null),
            ),
            ChoiceChip(
              label: const Text('Vacation'),
              selected: typeFilter == AbsenceType.vacation,
              onSelected: (_) => notifier.setTypeFilter(AbsenceType.vacation),
            ),
            ChoiceChip(
              label: const Text('Sickness'),
              selected: typeFilter == AbsenceType.sickness,
              onSelected: (_) => notifier.setTypeFilter(AbsenceType.sickness),
            ),
          ],
        ),

        const SizedBox(height: 12),

        // Date Range Chips
        Wrap(
          spacing: 8,
          children: [
            ChoiceChip(
              label: const Text('Last Month'),
              selected: dateFilter == DateRangeFilter.lastMonth,
              onSelected:
                  (_) => notifier.setDateFilter(DateRangeFilter.lastMonth),
            ),
            ChoiceChip(
              label: const Text('Last 3 Months'),
              selected: dateFilter == DateRangeFilter.last3Months,
              onSelected:
                  (_) => notifier.setDateFilter(DateRangeFilter.last3Months),
            ),
            ChoiceChip(
              label: const Text('All Time'),
              selected: dateFilter == DateRangeFilter.allTime,
              onSelected:
                  (_) => notifier.setDateFilter(DateRangeFilter.allTime),
            ),
          ],
        ),
      ],
    );
  }
}

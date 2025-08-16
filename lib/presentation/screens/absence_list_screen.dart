import 'package:absence_manager/domain/models/absences.dart';
import 'package:absence_manager/presentation/provider/absence_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AbsenceListScreen extends ConsumerStatefulWidget {
  const AbsenceListScreen({super.key});

  @override
  ConsumerState<AbsenceListScreen> createState() => _AbsenceListScreenState();
}

class _AbsenceListScreenState extends ConsumerState<AbsenceListScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    _scrollController.addListener(() {
      final notifier = ref.read(absenceNotifierProvider.notifier);
      if (!notifier.isLoadingMore &&
          notifier.hasMoreData &&
          _scrollController.position.pixels >=
              _scrollController.position.maxScrollExtent) {
        notifier.loadMore();
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final absencesState = ref.watch(absenceNotifierProvider);
    final absencesNotifier = ref.read(absenceNotifierProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('Absence Manager')),
      body: absencesState.when(
        data:
            (absences) => Column(
              children: [
                //filterRow(absencesNotifier),
                Expanded(
                  child: ListView.builder(
                    controller: _scrollController,
                    physics: const AlwaysScrollableScrollPhysics(),
                    itemCount:
                        absences.length +
                        (absencesNotifier.isLoadingMore ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index >= absences.length) {
                        return const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: Center(child: CircularProgressIndicator()),
                        );
                      }
                      final absence = absences[index];
                      return card(absence);
                    },
                  ),
                ),
              ],
            ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error: $err')),
      ),
    );
  }

  Widget card(Absences absence) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Member name
            Row(
              children: [
                const Icon(Icons.person, size: 20),
                const SizedBox(width: 6),
                Text(
                  absence.memberName ?? '',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),

            // Type of absence
            Row(
              children: [
                const Icon(Icons.label, size: 18),
                const SizedBox(width: 6),
                Text(absence.type.name),
              ],
            ),
            const SizedBox(height: 6),

            // Period
            Row(
              children: [
                const Icon(Icons.calendar_today, size: 18),
                const SizedBox(width: 6),
                Text(absence.period),
              ],
            ),
            const SizedBox(height: 6),

            // Member note (if available)
            if (absence.memberNote.isNotEmpty)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.notes, size: 18),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      'Member note: ${absence.memberNote}',
                      style: const TextStyle(fontStyle: FontStyle.italic),
                    ),
                  ),
                ],
              ),
            if (absence.memberNote.isNotEmpty) const SizedBox(height: 6),

            // Status with color
            Row(
              children: [
                Icon(
                  Icons.circle,
                  size: 12,
                  color: _statusColor(absence.status),
                ),
                const SizedBox(width: 6),
                Text(
                  absence.status?.name ?? '',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: _statusColor(absence.status),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),

            // Admitter note (if available)
            if (absence.admitterNote.isNotEmpty)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.assignment_turned_in, size: 18),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      'Admitter note: ${absence.admitterNote}',
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Color _statusColor(AbsenceStatus? status) {
    switch (status) {
      case AbsenceStatus.requested:
        return Colors.orange;
      case AbsenceStatus.approved:
        return Colors.green;
      case AbsenceStatus.rejected:
        return Colors.red;
      case null:
        return Colors.grey;
    }
  }

  Widget filterRow(AbsenceNotifier absenceListProvider) {
    return SizedBox(
      height: 100,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          DropdownButton<AbsenceType?>(
            hint: const Text("Type"),
            value: absenceListProvider.typeFilter,
            items: [
              const DropdownMenuItem(value: null, child: Text("All")),
              ...AbsenceType.values.map(
                (t) => DropdownMenuItem(value: t, child: Text(t.name)),
              ),
            ],
            onChanged: (value) {
              absenceListProvider.setTypeFilter(value);
            },
          ),
          const SizedBox(width: 18),
          DropdownButton<DateRangeFilter>(
            hint: const Text("Date"),
            value: absenceListProvider.dateFilter,
            items: [
              const DropdownMenuItem(value: null, child: Text("All")),
              ...DateRangeFilter.values.map(
                (s) => DropdownMenuItem(value: s, child: Text(s.name)),
              ),
            ],
            onChanged: (value) {
              absenceListProvider.setDateFilter(value!);
            },
          ),
        ],
      ),
    );
  }
}

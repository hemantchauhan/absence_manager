import 'package:absence_manager/domain/models/absences.dart';
import 'package:absence_manager/presentation/provider/absence_provider.dart';
import 'package:absence_manager/presentation/widgets/card_widget.dart';
import 'package:absence_manager/presentation/widgets/error_widget.dart';
import 'package:absence_manager/presentation/widgets/filters_row.dart';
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
            (absences) => Padding(
              padding: const EdgeInsets.only(left: 12.0, right: 12.0),
              child: Column(
                children: [
                  totalCountText(absencesNotifier),
                  const SizedBox(height: 12),
                  FiltersRow(),
                  const SizedBox(height: 12),
                  absences.isEmpty
                      ? Center(
                        child: Text(
                          'No absences found',
                          style: TextStyle(color: Colors.grey),
                        ),
                      )
                      : Expanded(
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
                                child: Center(
                                  child: CircularProgressIndicator(),
                                ),
                              );
                            }
                            final absence = absences[index];
                            return CardWidget(absence: absence);
                          },
                        ),
                      ),
                ],
              ),
            ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => ErrorStateWidget(),
      ),
    );
  }

  Widget totalCountText(AbsenceNotifier absenceListProvider) {
    return Text("Total absences: ${absenceListProvider.totalCount}");
  }
}

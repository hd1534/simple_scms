import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:simple_scms/core/providers/mock_data_provider.dart';

class CustomerListScreen extends ConsumerStatefulWidget {
  const CustomerListScreen({super.key});

  @override
  ConsumerState<CustomerListScreen> createState() => _CustomerListScreenState();
}

class _CustomerListScreenState extends ConsumerState<CustomerListScreen> {
  late final List<PlutoColumn> columns;
  PlutoGridStateManager? stateManager;

  @override
  void initState() {
    super.initState();

    columns = [
      PlutoColumn(
        title: 'ID',
        field: 'id',
        type: PlutoColumnType.text(),
        readOnly: true,
        width: 80,
      ),
      PlutoColumn(title: '이름', field: 'name', type: PlutoColumnType.text()),
      PlutoColumn(title: '연락처', field: 'phone', type: PlutoColumnType.text()),
      PlutoColumn(
        title: '최근 방문일',
        field: 'recentDate',
        type: PlutoColumnType.date(),
      ),
      PlutoColumn(
        title: '상태',
        field: 'status',
        type: PlutoColumnType.select(['예약금대기', '예약확정', '촬영완료', '보정중', '출고완료']),
      ),
      PlutoColumn(
        title: '메모',
        field: 'memo',
        type: PlutoColumnType.text(),
        width: 300,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final customers = ref.watch(mockCustomersProvider);

    // React to data changes (for demo, simple transform)
    final rows = customers.map((c) {
      return PlutoRow(
        cells: {
          'id': PlutoCell(value: c.id),
          'name': PlutoCell(value: c.name),
          'phone': PlutoCell(value: c.phone),
          'recentDate': PlutoCell(value: c.recentDate),
          'status': PlutoCell(value: c.status),
          'memo': PlutoCell(value: c.memo),
        },
      );
    }).toList();

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '고객 목록',
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: PlutoGrid(
                columns: columns,
                rows: rows,
                onLoaded: (PlutoGridOnLoadedEvent event) {
                  stateManager = event.stateManager;
                  stateManager?.setShowColumnFilter(true);
                },
                onRowDoubleTap: (event) {
                  final id = event.row.cells['id']!.value.toString();
                  // 상세 페이지로 이동
                  context.push('/customers/$id');
                },
                configuration: PlutoGridConfiguration(
                  style: PlutoGridStyleConfig(
                    gridBackgroundColor: Theme.of(context).colorScheme.surface,
                    rowColor: Theme.of(context).colorScheme.surface,
                    gridBorderColor: Theme.of(
                      context,
                    ).colorScheme.outlineVariant,
                    borderColor: Theme.of(context).colorScheme.outlineVariant,
                    oddRowColor: Theme.of(
                      context,
                    ).colorScheme.surfaceContainerLow,
                    evenRowColor: Theme.of(context).colorScheme.surface,
                    activatedColor: Theme.of(
                      context,
                    ).colorScheme.primaryContainer,
                    columnTextStyle: Theme.of(context).textTheme.titleSmall!,
                    cellTextStyle: Theme.of(context).textTheme.bodyMedium!,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

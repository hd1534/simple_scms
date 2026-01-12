import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:simple_scms/core/providers/mock_data_provider.dart';
import 'package:simple_scms/presentation/widgets/stat_card.dart';
import 'package:simple_scms/presentation/widgets/status_badge.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reservations = ref.watch(mockReservationsProvider);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '대시보드',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 16),
          // 통계 카드 영역 (반응형 그리드)
          LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              int crossAxisCount = 1;
              if (width > 1200) {
                crossAxisCount = 4;
              } else if (width > 800) {
                crossAxisCount = 2;
              }

              return GridView.count(
                crossAxisCount: crossAxisCount,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 1.8,
                children: const [
                  StatCard(
                    title: '오늘의 촬영',
                    value: '3건',
                    icon: Icons.camera_alt,
                    iconColor: Colors.blue,
                    subtext: '오전 2건, 오후 1건',
                  ),
                  StatCard(
                    title: '보정 대기',
                    value: '12건',
                    icon: Icons.edit_note,
                    iconColor: Colors.purple,
                    subtext: '마감 임박 2건',
                  ),
                  StatCard(
                    title: '잔금 미납',
                    value: '5건',
                    icon: Icons.attach_money,
                    iconColor: Colors.red,
                    subtext: '총 1,250,000원',
                  ),
                  StatCard(
                    title: '이달의 매출',
                    value: '₩4.5M',
                    icon: Icons.trending_up,
                    iconColor: Colors.green,
                    subtext: '전월 대비 +15%',
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 32),
          Text(
            '최근 예약',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 16),
          Card(
            clipBehavior: Clip.antiAlias,
            elevation: 1,
            child: ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: reservations.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final r = reservations[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                    child: Icon(
                      Icons.calendar_today,
                      color: Theme.of(context).colorScheme.onPrimaryContainer,
                      size: 20,
                    ),
                  ),
                  title: Text('${r.customerName} - ${r.type}'),
                  subtitle: Text(
                    '${r.date.year}.${r.date.month}.${r.date.day} ${r.date.hour > 0 ? '${r.date.hour}시' : ''}',
                  ),
                  trailing: StatusBadge.fromStatus(r.status),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

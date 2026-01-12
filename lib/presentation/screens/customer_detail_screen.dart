import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:simple_scms/core/providers/mock_data_provider.dart';
import 'package:simple_scms/presentation/widgets/customer_avatar.dart';
import 'package:simple_scms/presentation/widgets/status_badge.dart';

class CustomerDetailScreen extends ConsumerWidget {
  final String id;
  const CustomerDetailScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Mock Data Fetch logic
    final customers = ref.watch(mockCustomersProvider);
    final customer = customers.firstWhere((c) => c.id == id, orElse: () => customers.first);

    // 연관 예약 데이터 찾기 (이름 매칭 - 데모용)
    final allReservations = ref.watch(mockReservationsProvider);
    final customerReservations = allReservations.where((r) => r.customerName == customer.name).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(customer.name),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            Row(
              children: [
                CustomerAvatar(name: customer.name, size: 80),
                const SizedBox(width: 24),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        customer.name,
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(Icons.phone, size: 16, color: Theme.of(context).colorScheme.outline),
                          const SizedBox(width: 8),
                          Text(
                            customer.phone,
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(Icons.calendar_today, size: 16, color: Theme.of(context).colorScheme.outline),
                          const SizedBox(width: 8),
                          Text(
                            '최근 방문: ${customer.recentDate}',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                StatusBadge.fromStatus(customer.status),
              ],
            ),
            const SizedBox(height: 32),
            
            // Memo Card
            Card(
              elevation: 0,
              color: Theme.of(context).colorScheme.surfaceContainerHigh,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '메모',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: Theme.of(context).colorScheme.primary
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(customer.memo.isNotEmpty ? customer.memo : '메모가 없습니다.'),
                  ],
                ),
              ),
            ),
             const SizedBox(height: 32),

            // Children Section
            Text(
              '자녀 정보',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            if (customer.children.isEmpty)
              const Text('등록된 자녀가 없습니다.')
            else
              Wrap(
                spacing: 8,
                children: customer.children.map((childName) => Chip(
                  avatar: const Icon(Icons.child_care, size: 18),
                  label: Text(childName),
                  backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
                  labelStyle: TextStyle(color: Theme.of(context).colorScheme.onSecondaryContainer),
                  side: BorderSide.none,
                )).toList(),
              ),
            
             const SizedBox(height: 32),

            // Timeline Section (Reservations)
            Text(
              '예약 히스토리',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: customerReservations.length,
              itemBuilder: (context, index) {
                final r = customerReservations[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        children: [
                          Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.primary,
                              shape: BoxShape.circle,
                            ),
                          ),
                          Container(
                            width: 2,
                            height: 60, // approximate height line
                            color: Theme.of(context).colorScheme.outlineVariant,
                          ),
                        ],
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Card(
                          margin: EdgeInsets.zero,
                          elevation: 1,
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      r.type,
                                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      '${r.date.year}-${r.date.month}-${r.date.day}',
                                      style: Theme.of(context).textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                StatusBadge.fromStatus(r.status),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

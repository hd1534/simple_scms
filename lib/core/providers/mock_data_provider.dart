import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'mock_data_provider.g.dart';

class MockCustomer {
  final String id;
  final String name;
  final String phone;
  final String recentDate;
  final String status;
  final String memo;
  final List<String> children;

  MockCustomer({
    required this.id,
    required this.name,
    required this.phone,
    required this.recentDate,
    required this.status,
    this.memo = '',
    this.children = const [],
  });
}

class MockReservation {
  final String id;
  final String customerName;
  final DateTime date;
  final String type; // 돌, 백일 등
  final String status;

  MockReservation({
    required this.id,
    required this.customerName,
    required this.date,
    required this.type,
    required this.status,
  });
}

@riverpod
List<MockCustomer> mockCustomers(Ref ref) {
  return [
    MockCustomer(
      id: '1',
      name: '김민서',
      phone: '010-1234-5678',
      recentDate: '2023-10-15',
      status: '예약확정',
      memo: '첫째 때 방문하셨음. 자연스러운 컨셉 선호.',
      children: ['김지우 (3살)', '김이준 (100일)'],
    ),
    MockCustomer(
      id: '2',
      name: '이준호',
      phone: '010-9876-5432',
      recentDate: '2023-10-18',
      status: '예약금대기',
      children: ['이서아 (돌)'],
    ),
    MockCustomer(
      id: '3',
      name: '박지영',
      phone: '010-5555-4444',
      recentDate: '2023-09-20',
      status: '촬영완료',
      children: ['박도윤 (50일)'],
    ),
    MockCustomer(
      id: '4',
      name: '최현우',
      phone: '010-1111-2222',
      recentDate: '2023-08-30',
      status: '보정중',
      children: ['최수민 (두돌)'],
    ),
    MockCustomer(
      id: '5',
      name: '정수진',
      phone: '010-7777-8888',
      recentDate: '2023-10-01',
      status: '출고완료',
      children: ['정하준 (성장앨범)'],
    ),
     MockCustomer(
      id: '6',
      name: '황보윤',
      phone: '010-1234-1234',
      recentDate: '2023-11-11',
      status: '예약확정',
      children: ['황보람 (백일)'],
    ),
  ];
}

@riverpod
List<MockReservation> mockReservations(Ref ref) {
  return [
     MockReservation(id: '101', customerName: '김민서', date: DateTime.now(), type: '백일', status: '예약확정'),
     MockReservation(id: '102', customerName: '이준호', date: DateTime.now().add(const Duration(days: 2)), type: '돌', status: '예약금대기'),
     MockReservation(id: '103', customerName: '박지영', date: DateTime.now().subtract(const Duration(days: 1)), type: '50일', status: '촬영완료'),
     MockReservation(id: '104', customerName: '이서진', date: DateTime.now().add(const Duration(days: 5)), type: '주니어', status: '예약확정'),
     MockReservation(id: '105', customerName: '최예나', date: DateTime.now().add(const Duration(days: 7)), type: '가족사진', status: '예약확정'),
  ];
}

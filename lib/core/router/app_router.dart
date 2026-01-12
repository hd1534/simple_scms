import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../presentation/widgets/app_shell.dart';
import '../../presentation/screens/dashboard_screen.dart';
import '../../presentation/screens/customer_list_screen.dart';
import '../../presentation/screens/customer_detail_screen.dart';
import '../../presentation/screens/calendar_screen.dart';
import '../../presentation/screens/statistics_screen.dart';

part 'app_router.g.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

@riverpod
GoRouter appRouter(Ref ref) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/',
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppShell(
            body: navigationShell,
            selectedIndex: navigationShell.currentIndex,
            onDestinationSelected: (index) {
              navigationShell.goBranch(
                index,
                initialLocation: index == navigationShell.currentIndex,
              );
            },
          );
        },
        branches: [
          // 0: Dashboard
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/',
                builder: (context, state) => const DashboardScreen(),
              ),
            ],
          ),
          // 1: Customers
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/customers',
                builder: (context, state) => const CustomerListScreen(),
                routes: [
                  GoRoute(
                    path: ':id',
                    parentNavigatorKey: _rootNavigatorKey, // 상세 화면은 Shell 위로 덮도록 설정 (선택사항, 여기선 Shell 유지할지 결정 필요. 보통 상세는 Shell 덮는게 깔끔할 수 있음. 하지만 태블릿/데스크탑에선 옆에 뜨는게 좋을 수도. 일단은 Shell 내부 유지를 위해 parentKey 제거하거나 rootKey 사용. 여기서는 rootKey 사용하여 전체 화면 덮기 시도)
                    // 데모의 디자인 결정: 상세 화면도 Navigation 유지하는게 좋으므로 parentNavigatorKey 제거.
                    builder: (context, state) {
                      final id = state.pathParameters['id']!;
                      return CustomerDetailScreen(id: id);
                    },
                  ),
                ],
              ),
            ],
          ),
          // 2: Calendar
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/calendar',
                builder: (context, state) => const CalendarScreen(),
              ),
            ],
          ),
          // 3: Statistics
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/statistics',
                builder: (context, state) => const StatisticsScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

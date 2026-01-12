# Tasks: Create Demo UI

## Prerequisites

- [x] **T0: 프로젝트 의존성 설치**
  - `flutter pub add go_router` (라우팅)
  - `flutter pub add flutter_riverpod` (상태 관리)
  - `flutter pub add riverpod_annotation` (코드 생성)
  - `flutter pub add pluto_grid` (데이터 그리드)
  - `flutter pub add table_calendar` (캘린더)
  - `flutter pub add fl_chart` (차트)
  - `flutter pub add dev:build_runner` (코드 생성)
  - `flutter pub add dev:riverpod_generator` (Riverpod 코드 생성)
  - **Validation:** `flutter pub get` 성공

---

## Phase 1: 테마 및 기반 구조 (Foundation)

- [x] **T1: Material Design 3 테마 설정**
  - `lib/presentation/theme/app_theme.dart` 생성
  - Light/Dark ColorScheme 정의 (seedColor: Deep Purple 계열)
  - Typography, Shape 테마 정의
  - **Validation:** 앱 실행 시 M3 스타일 적용 확인

- [x] **T2: 반응형 AppShell 구현**
  - `lib/presentation/widgets/app_shell.dart` 생성
  - Breakpoint 상수 정의 (mobile: <600, tablet: 600-1200, desktop: >1200)
  - Desktop: Permanent NavigationDrawer
  - Tablet: NavigationRail
  - Mobile: BottomNavigationBar
  - **Validation:** 창 크기 조절 시 레이아웃 전환 확인

- [x] **T3: GoRouter 설정**
  - `lib/core/router/app_router.dart` 생성
  - 기본 라우트 정의 (/, /customers, /calendar, /statistics)
  - AppShell과 통합 (ShellRoute 사용)
  - **Validation:** 네비게이션 클릭 시 화면 전환 확인

---

## Phase 2: 공통 컴포넌트 (Components)

- [x] **T4: StatCard 위젯**
  - `lib/presentation/widgets/stat_card.dart` 생성
  - 아이콘, 타이틀, 값, 서브텍스트 표시
  - M3 Surface 색상 및 elevation 적용
  - **Validation:** 위젯 테스트 작성

- [x] **T5: StatusBadge 위젯**
  - `lib/presentation/widgets/status_badge.dart` 생성
  - 상태별 색상 (예약대기: amber, 확정: green, 완료: blue)
  - Chip 스타일 적용
  - **Validation:** 위젯 테스트 작성

- [x] **T6: CustomerAvatar 위젯**
  - `lib/presentation/widgets/customer_avatar.dart` 생성
  - 이름 이니셜 표시, 랜덤 배경색
  - CircleAvatar 기반
  - **Validation:** 위젯 테스트 작성

---

## Phase 3: 목업 데이터 (Mock Data)

- [x] **T7: 목업 데이터 모델 및 Provider**
  - `lib/core/providers/mock_data_provider.dart` 생성
  - MockCustomer, MockReservation, MockChild 데이터 클래스
  - 샘플 데이터 10-20건 생성
  - **Validation:** Provider 접근 시 데이터 반환 확인

---

## Phase 4: 화면 구현 (Screens)

- [x] **T8: Dashboard Screen**
  - `lib/presentation/screens/dashboard_screen.dart` 생성
  - 통계 카드 그리드 (오늘 예약, 보정 대기, 잔금 미납, 월간 매출)
  - 최근 예약 리스트 (5건)
  - 오늘의 일정 요약
  - **Validation:** 반응형 레이아웃 확인 (모바일에서 세로 배치)

- [x] **T9: Customer List Screen (PlutoGrid)**
  - `lib/presentation/screens/customer_list_screen.dart` 생성
  - PlutoGrid로 고객 목록 표시
  - 컬럼: 이름, 연락처, 최근 촬영일, 상태
  - M3 색상 테마 적용
  - **Validation:** 정렬/필터링 동작 확인

- [x] **T10: Customer Detail Screen**
  - `lib/presentation/screens/customer_detail_screen.dart` 생성
  - 고객 정보 카드 (이름, 연락처, 메모)
  - 자녀 정보 리스트
  - 예약 이력 타임라인
  - **Validation:** 라우트 파라미터로 데이터 표시 확인

- [x] **T11: Calendar Screen (TableCalendar)**
  - `lib/presentation/screens/calendar_screen.dart` 생성
  - TableCalendar 월별 뷰
  - 촬영 일정 마커 (파란색), 보정 마감 마커 (빨간색)
  - 날짜 선택 시 하단에 상세 일정 표시
  - **Validation:** 이벤트 마커 및 상호작용 확인

- [x] **T12: Statistics Screen (FL Chart)**
  - `lib/presentation/screens/statistics_screen.dart` 생성
  - 월별 예약 건수 BarChart
  - 패키지 유형 비율 PieChart
  - 매출 추이 LineChart
  - **Validation:** 차트 렌더링 및 애니메이션 확인

---

## Phase 5: 통합 및 마무리 (Integration)

- [x] **T13: main.dart 업데이트**
  - ProviderScope 래핑
  - MaterialApp.router 적용
  - 테마 적용 (light/dark)
  - **Validation:** 앱 전체 동작 확인

- [x] **T14: 테마 토글 기능**
  - 설정 또는 앱바에서 라이트/다크 모드 전환
  - ThemeMode StateProvider 구현
  - **Validation:** 테마 전환 시 모든 화면 반영 확인

# Design: Demo UI Architecture

## Overview

이 문서는 Material Design 3 기반 데모 UI의 아키텍처 결정 사항을 기술합니다.

## Architecture Decisions

### 1. 테마 시스템

#### 결정사항

Flutter 3.x의 `ColorScheme.fromSeed()`와 M3 `useMaterial3: true`를 사용합니다.

#### 근거

- M3의 Dynamic Color는 단일 시드 색상에서 조화로운 팔레트 자동 생성
- Light/Dark 모드 자동 지원
- 접근성(대비 비율) 자동 보장

#### 구현

```dart
// lib/presentation/theme/app_theme.dart
final lightTheme = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFF6750A4), // Deep Purple
    brightness: Brightness.light,
  ),
);

final darkTheme = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFF6750A4),
    brightness: Brightness.dark,
  ),
);
```

### 2. 반응형 레이아웃 전략

#### Breakpoints

| Name    | Width      | Layout                        |
| ------- | ---------- | ----------------------------- |
| Mobile  | < 600px    | Bottom Navigation             |
| Tablet  | 600-1200px | Navigation Rail               |
| Desktop | > 1200px   | Navigation Drawer (permanent) |

#### 구현 패턴

`LayoutBuilder`와 공통 `AppShell` 위젯을 사용하여 반응형 처리를 중앙화합니다.

```dart
// lib/presentation/widgets/app_shell.dart
class AppShell extends StatelessWidget {
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= 1200) {
          return _DesktopLayout();
        } else if (constraints.maxWidth >= 600) {
          return _TabletLayout();
        } else {
          return _MobileLayout();
        }
      },
    );
  }
}
```

### 3. 상태 관리 (데모 단계)

#### 결정사항

데모 단계에서는 **정적 목업 데이터**와 간단한 `StateProvider`만 사용합니다.

#### 근거

- 데모의 목적은 UI/UX 검증
- 복잡한 상태 관리는 실제 DB 연동 시 구현
- 목업 데이터로 화면 구성 빠르게 확인 가능

#### 구현

```dart
// lib/core/providers/mock_data_provider.dart
@riverpod
List<MockCustomer> mockCustomers(MockCustomersRef ref) => [
  MockCustomer(id: 1, name: '김민서', phone: '010-1234-5678', ...),
  // ...
];
```

### 4. 네비게이션

#### 결정사항

`go_router`를 사용하되, 데모 단계에서는 간단한 라우트 구조만 구현합니다.

#### 라우트 구조

```
/                   → Dashboard (메인 대시보드)
/customers          → CustomerList (고객 목록)
/customers/:id      → CustomerDetail (고객 상세)
/calendar           → Calendar (캘린더 뷰)
/statistics         → Statistics (통계 차트)
```

### 5. 컴포넌트 구조

```
lib/presentation/
├── theme/
│   └── app_theme.dart           # M3 테마 정의
├── widgets/
│   ├── app_shell.dart           # 반응형 쉘
│   ├── stat_card.dart           # 통계 카드
│   ├── status_badge.dart        # 상태 배지
│   └── customer_avatar.dart     # 고객 아바타
└── screens/
    ├── dashboard_screen.dart    # 대시보드
    ├── customer_list_screen.dart # 고객 목록
    ├── customer_detail_screen.dart # 고객 상세
    ├── calendar_screen.dart     # 캘린더
    └── statistics_screen.dart   # 통계
```

## Trade-offs

### 선택: PlutoGrid vs. Flutter DataTable

**PlutoGrid 선택 이유:**

- 엑셀 사용자에게 익숙한 UX
- 셀 직접 수정 지원
- 고급 필터링/정렬 내장
- 대량 데이터 처리 성능

**Trade-off:**

- M3 스타일과 완벽히 맞지 않을 수 있음 → 커스텀 테마로 해결

### 선택: 반응형 vs. 별도 앱

**반응형 선택 이유:**

- 단일 코드베이스 유지
- 데스크톱/태블릿/모바일 모두 지원
- srs.md에서 Cross-Platform 명시

**Trade-off:**

- 복잡도 증가 → AppShell 컴포넌트로 추상화

## Open Questions

1. PlutoGrid의 기본 테마를 M3 색상으로 커스터마이징 가능한지 확인 필요
2. TableCalendar의 M3 통합 수준 확인 필요

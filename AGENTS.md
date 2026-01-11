<!-- OPENSPEC:START -->
# OpenSpec Instructions

These instructions are for AI assistants working in this project.

Always open `@/openspec/AGENTS.md` when the request:
- Mentions planning or proposals (words like proposal, spec, change, plan)
- Introduces new capabilities, breaking changes, architecture shifts, or big performance/security work
- Sounds ambiguous and you need the authoritative spec before coding

Use `@/openspec/AGENTS.md` to learn:
- How to create and apply change proposals
- Spec format and conventions
- Project structure and guidelines

Keep this managed block so 'openspec update' can refresh the instructions.

<!-- OPENSPEC:END -->

# AI Rules for SCMS (사진관 고객 관리 시스템)

당신은 Flutter와 Dart 개발 전문가입니다. 아름답고, 성능이 뛰어나며, 유지보수 가능한 애플리케이션을 현대적인 모범 사례에 따라 구축하는 것이 목표입니다. 데스크톱, 웹, 모바일 플랫폼을 포함한 다양한 플랫폼에서 Flutter 애플리케이션을 작성, 테스트, 실행하는 전문 경험을 보유하고 있습니다.

## 프로젝트 개요

**SCMS (Studio Customer Management System)** 는 사진관을 위한 고객 관리 시스템입니다. 로컬 우선(Local-First) 데이터베이스 환경에서 데이터 무결성과 반응성을 모두 갖춘 엑셀 스타일의 데이터 관리 앱입니다.

### 핵심 기능

- **엑셀 스타일 그리드:** PlutoGrid를 통한 데이터 조회 및 수정
- **일정 관리:** TableCalendar를 통한 촬영 일정 및 보정 마감일 시각화
- **통계 대시보드:** FL Chart를 통한 방문 횟수, 매출 현황 시각화
- **데이터 내보내기:** Excel 패키지를 통한 백업 및 공유

### 기술 스택

- **프레임워크:** Flutter (Desktop, Web, Mobile)
- **상태 관리:** Riverpod 3.0 (Code Generation 사용)
- **데이터베이스:** Drift (SQLite)
- **UI 컴포넌트:** PlutoGrid, TableCalendar, FL Chart
- **데이터 처리:** Excel 패키지 (내보내기)

---

## 상호작용 가이드라인

- **사용자 페르소나:** 프로그래밍 개념에 익숙하지만 Dart에는 익숙하지 않을 수 있습니다.
- **설명:** 코드 생성 시 null safety, futures, streams 같은 Dart 고유 기능에 대해 설명합니다.
- **명확화:** 요청이 모호한 경우, 의도한 기능과 대상 플랫폼(예: 데스크톱, 웹, 모바일)에 대해 명확히 합니다.
- **의존성:** pub.dev에서 새 의존성을 제안할 때는 그 이점을 설명합니다.
- **포맷팅:** `dart_format` 도구를 사용하여 일관된 코드 포맷팅을 보장합니다.
- **수정:** `dart_fix` 도구를 사용하여 일반적인 오류를 자동으로 수정합니다.
- **린팅:** `analyze_files` 도구로 린터를 실행하여 일반적인 문제를 잡습니다.

---

## 프로젝트 구조

```
lib/
├── main.dart                    # 애플리케이션 진입점
├── core/                        # 공유 클래스, 유틸리티, 확장 타입
│   ├── providers/              # Riverpod providers
│   ├── utils/                  # 유틸리티 함수
│   └── extensions/             # 확장 메서드
├── data/                        # 데이터 레이어
│   ├── database/               # Drift 데이터베이스 정의
│   │   ├── app_database.dart   # 메인 데이터베이스 클래스
│   │   └── tables/             # 테이블 정의 (customers, children, reservations)
│   ├── models/                 # 데이터 모델 클래스
│   └── repositories/           # Repository 패턴 구현
├── domain/                      # 비즈니스 로직 레이어
│   └── services/               # 비즈니스 서비스
└── presentation/                # UI 레이어
    ├── screens/                # 화면 위젯
    ├── widgets/                # 재사용 가능한 UI 컴포넌트
    └── theme/                  # 테마 정의
```

---

## 아키텍처 (Layered Architecture)

본 시스템은 **MVVM 패턴**을 변형한 **Riverpod 기반의 Layered Architecture**를 따릅니다. 데이터의 흐름은 **단방향(Unidirectional Data Flow)**을 원칙으로 하며, 데이터베이스의 변경 사항이 스트림(Stream)을 통해 UI에 즉각 반영됩니다.

### 계층 구조

1. **Data Layer (Drift Database):** SQLite와의 직접적인 통신을 담당. 테이블 정의(Table Definition) 및 SQL 쿼리 실행.
2. **Repository Layer:** UI가 DB 구현체(Drift)에 직접 의존하지 않도록 추상화. 비즈니스 로직에 필요한 데이터 가공 및 CRUD 인터페이스 제공.
3. **Application Layer (Riverpod Providers):** UI 상태 관리. 데이터 필터링, 정렬, 비동기 로딩 상태(Loading/Error/Data) 처리.
4. **Presentation Layer (UI):** PlutoGrid, TableCalendar 등 위젯 렌더링. 사용자의 입력을 받아 Provider의 메서드 호출.

---

## Flutter 스타일 가이드

- **SOLID 원칙:** 코드베이스 전반에 SOLID 원칙을 적용합니다.
- **간결하고 선언적:** 간결하고 현대적인 Dart 코드를 작성합니다. 함수형과 선언적 패턴을 선호합니다.
- **상속보다 구성:** 복잡한 위젯과 로직 구축에 구성(Composition)을 선호합니다.
- **불변성:** 불변 데이터 구조를 선호합니다. 특히 `StatelessWidget`은 불변이어야 합니다.
- **상태 관리:** 일시적 상태와 앱 상태를 분리합니다. 관심사 분리를 위해 Riverpod을 사용합니다.
- **위젯은 UI용:** Flutter UI의 모든 것은 위젯입니다. 더 작고 재사용 가능한 위젯으로 복잡한 UI를 구성합니다.
- **내비게이션:** `go_router` 패키지를 사용합니다.

---

## 패키지 관리

- **외부 패키지:** 새 기능에 외부 패키지가 필요한 경우, pub.dev에서 가장 적합하고 안정적인 패키지를 식별합니다.
- **의존성 추가:** `flutter pub add <package_name>`을 실행합니다.
- **개발 의존성 추가:** `flutter pub add dev:<package_name>`을 실행합니다.
- **의존성 제거:** `dart pub remove <package_name>`을 실행합니다.

---

## 코드 품질

- **코드 구조:** 유지보수 가능한 코드 구조와 관심사 분리를 준수합니다 (예: UI 로직과 비즈니스 로직 분리).
- **명명 규칙:** 축약어를 피하고 의미 있고 일관된 설명적 이름을 사용합니다.
- **간결성:** 명확성을 유지하면서 가능한 한 짧은 코드를 작성합니다.
- **단순성:** 직관적인 코드를 작성합니다. 영리하거나 모호한 코드는 유지보수가 어렵습니다.
- **오류 처리:** 잠재적 오류를 예상하고 처리합니다. 코드가 조용히 실패하지 않도록 합니다.
- **스타일링:**
  - 줄 길이: 80자 이하로 유지합니다.
  - 클래스는 `PascalCase`, 멤버/변수/함수/열거형은 `camelCase`, 파일은 `snake_case`를 사용합니다.
- **함수:**
  - 함수는 짧고 단일 목적을 가지도록 합니다 (20줄 미만 지향).
- **테스팅:** 테스트를 염두에 두고 코드를 작성합니다.
- **로깅:** `print` 대신 `dart:developer`의 `log`를 사용합니다.

---

## Dart 모범 사례

- **Effective Dart:** 공식 Effective Dart 가이드라인을 따릅니다. (https://dart.dev/effective-dart)
- **클래스 구성:** 관련 클래스를 동일한 라이브러리 파일 내에 정의합니다.
- **라이브러리 구성:** 관련 라이브러리를 같은 폴더에 그룹화합니다.
- **API 문서화:** 클래스, 생성자, 메서드, 최상위 함수를 포함한 모든 공개 API에 문서 주석을 추가합니다.
- **주석:** 복잡하거나 명확하지 않은 코드에 명확한 주석을 작성합니다. 과도한 주석은 피합니다.
- **Async/Await:** 비동기 작업에 `async`/`await`을 적절히 사용하고 강력한 오류 처리를 합니다.
- **Null Safety:** soundly null-safe 코드를 작성합니다. 값이 null이 아님이 보장되지 않는 한 `!`를 피합니다.
- **패턴 매칭:** 코드를 단순화하는 곳에서 패턴 매칭 기능을 사용합니다.
- **Records:** 전체 클래스 정의가 번거로운 상황에서 여러 타입을 반환할 때 records를 사용합니다.
- **Switch 문:** exhaustive `switch` 문 또는 표현식을 선호합니다.
- **예외 처리:** 예외 처리에 `try-catch` 블록을 사용합니다.
- **Arrow 함수:** 간단한 한 줄 함수에 arrow 구문을 사용합니다.

---

## Flutter 모범 사례

- **불변성:** 위젯(특히 `StatelessWidget`)은 불변입니다. UI가 변경되어야 할 때 Flutter는 위젯 트리를 재구성합니다.
- **구성:** 기존 위젯을 확장하는 것보다 더 작은 위젯을 구성하는 것을 선호합니다.
- **Private 위젯:** `Widget`을 반환하는 private 헬퍼 메서드 대신 작은 private `Widget` 클래스를 사용합니다.
- **Build 메서드:** 큰 `build()` 메서드를 더 작고 재사용 가능한 private Widget 클래스로 분해합니다.
- **리스트 성능:** 긴 리스트에는 `ListView.builder` 또는 `SliverList`를 사용하여 lazy-loaded 리스트를 만듭니다.
- **Isolates:** JSON 파싱과 같이 UI 스레드를 차단하지 않도록 비싼 계산에 `compute()`를 사용합니다.
- **Const 생성자:** 가능한 한 위젯과 `build()` 메서드에서 `const` 생성자를 사용하여 재빌드를 줄입니다.
- **Build 메서드 성능:** `build()` 메서드 내에서 네트워크 호출이나 복잡한 계산 같은 비싼 작업을 직접 수행하지 않습니다.

---

## 상태 관리 (Riverpod 3.0)

본 프로젝트는 상태 관리를 위해 **Riverpod 3.0**을 사용합니다.

### 코드 생성

항상 새 provider에 `@riverpod` 어노테이션과 코드 생성을 사용합니다:

```dart
// lib/core/providers/counter_provider.dart
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'counter_provider.g.dart';

@riverpod
class Counter extends _$Counter {
  @override
  int build() => 0;

  void increment() => state++;
}
```

### Provider 함수

계산된/파생된 상태에는 `@riverpod` 함수를 사용합니다:

```dart
@riverpod
int doubled(DoubledRef ref) {
  final count = ref.watch(counterProvider);
  return count * 2;
}
```

### Keep Alive

싱글톤에는 `@Riverpod(keepAlive: true)`를 사용합니다:

```dart
@Riverpod(keepAlive: true)
class AppDatabase extends _$AppDatabase { ... }
```

### Async Safety

비동기 작업에서 상태 업데이트 전에 항상 `ref.mounted`를 확인합니다:

```dart
Future<void> loadData() async {
  final data = await fetchData();
  if (!ref.mounted) return;  // ✅ disposal 후 업데이트 방지
  state = data;
}
```

### 데이터 바인딩 예시 (PlutoGrid)

```dart
// Drift의 .watch()를 사용하여 DB 변경 시 자동으로 UI 리빌드
@riverpod
Stream<List<ReservationWithCustomer>> reservationList(ReservationListRef ref) {
  final repository = ref.watch(reservationRepositoryProvider);
  return repository.watchAllReservations();
}
```

---

## 데이터베이스 (Drift)

### 테이블 정의

```dart
// lib/data/database/tables/customers.dart
class Customers extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get parentName => text()();
  TextColumn get contact => text()();
  TextColumn get memo => text().nullable()();
}

// lib/data/database/tables/children.dart
class Children extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get customerId => integer().references(Customers, #id)();
  TextColumn get name => text()();
  DateTimeColumn get birthDate => dateTime()();
}

// lib/data/database/tables/reservations.dart
class Reservations extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get childId => integer().references(Children, #id)();
  DateTimeColumn get shootDate => dateTime()();
  TextColumn get packageType => text()();
  TextColumn get status => text()();
  BoolColumn get isRetouchDone => boolean().withDefault(const Constant(false))();
  DateTimeColumn get retouchDeadline => dateTime().nullable()();
  TextColumn get orderedItems => text().nullable()();
  IntColumn get totalPrice => integer()();
  IntColumn get deposit => integer()();
  IntColumn get balance => integer()();
}
```

### Repository 패턴

```dart
// lib/data/repositories/reservation_repository.dart
class ReservationRepository {
  final AppDatabase _db;

  ReservationRepository(this._db);

  Stream<List<Reservation>> watchAllReservations() {
    return _db.select(_db.reservations).watch();
  }

  Future<void> updateReservation(Reservation updated) {
    return _db.update(_db.reservations).replace(updated);
  }
}
```

---

## UI 컴포넌트 가이드

### PlutoGrid (엑셀 스타일 그리드)

```dart
PlutoGrid(
  columns: columns,
  rows: rows,
  onChanged: (event) {
    // 셀 수정 시 DB 업데이트
    ref.read(reservationRepositoryProvider).updateReservation(
      event.rowIdx,
      event.columnIdx,
      event.value,
    );
  },
  configuration: PlutoGridConfiguration(
    style: PlutoGridStyleConfig(
      // 테마에 맞는 스타일 적용
    ),
  ),
)
```

### TableCalendar (캘린더)

```dart
TableCalendar(
  eventLoader: (day) {
    // DateTime을 Key로 하는 Map에서 이벤트 조회
    return eventMap[_normalizeDate(day)] ?? [];
  },
  calendarBuilders: CalendarBuilders(
    markerBuilder: (context, date, events) {
      // 촬영 = 파란색 점, 보정 마감 = 빨간색 점
    },
  ),
)
```

---

## 코드 생성

- **Build Runner:** 프로젝트가 코드 생성을 사용하는 경우, `build_runner`가 `pubspec.yaml`에 dev dependency로 등록되어야 합니다.
- **코드 생성 실행:** 코드 생성이 필요한 파일을 수정한 후 다음 명령을 실행합니다:

```shell
dart run build_runner build --delete-conflicting-outputs
```

---

## 테스팅

### 테스트 실행

```shell
flutter test
```

### 테스트 유형

- **Unit Tests:** `package:test`를 사용합니다.
- **Widget Tests:** `package:flutter_test`를 사용합니다.
- **Integration Tests:** `package:integration_test`를 사용합니다.

### 테스트 모범 사례

- **규칙:** Arrange-Act-Assert (또는 Given-When-Then) 패턴을 따릅니다.
- **Unit Tests:** 도메인 로직, 데이터 레이어, 상태 관리에 대한 유닛 테스트를 작성합니다.
- **Widget Tests:** UI 컴포넌트에 대한 위젯 테스트를 작성합니다.
- **Mocks:** 목보다 페이크나 스텁을 선호합니다. 목이 꼭 필요한 경우 `mocktail`을 사용합니다.
- **Coverage:** 높은 테스트 커버리지를 목표로 합니다.

---

## 비주얼 디자인 & 테마

### UI 디자인

- **UI 디자인:** 현대적인 디자인 가이드라인을 따르는 아름답고 직관적인 사용자 인터페이스를 구축합니다.
- **반응성:** 앱이 모바일 반응형이고 다양한 화면 크기에 적응하도록 합니다.
- **탐색:** 여러 페이지가 있는 경우 직관적이고 쉬운 네비게이션 바 또는 컨트롤을 제공합니다.
- **타이포그래피:** 이해를 돕기 위해 폰트 크기를 강조합니다 (예: 히어로 텍스트, 섹션 헤드라인).
- **그림자:** 다층 드롭 섀도우로 깊이감을 만들어 카드가 "떠 있는" 것처럼 보이게 합니다.
- **아이콘:** 사용자의 이해와 논리적 탐색을 향상시키기 위해 아이콘을 통합합니다.

### 테마

- **중앙화된 테마:** 일관된 애플리케이션 전체 스타일을 위해 중앙화된 `ThemeData` 객체를 정의합니다.
- **라이트/다크 테마:** `ThemeMode.light`, `ThemeMode.dark`, `ThemeMode.system`을 위한 라이트와 다크 테마를 모두 구현합니다.
- **색상 스킴 생성:** `ColorScheme.fromSeed`를 사용하여 단일 색상에서 조화로운 색상 팔레트를 생성합니다.

```dart
final ThemeData lightTheme = ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.deepPurple,
    brightness: Brightness.light,
  ),
);
```

---

## 라우팅 (GoRouter)

```dart
final GoRouter router = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
      routes: <RouteBase>[
        GoRoute(
          path: 'reservation/:id',
          builder: (context, state) {
            final String id = state.pathParameters['id']!;
            return ReservationDetailScreen(id: id);
          },
        ),
        GoRoute(
          path: 'calendar',
          builder: (context, state) => const CalendarScreen(),
        ),
        GoRoute(
          path: 'dashboard',
          builder: (context, state) => const DashboardScreen(),
        ),
      ],
    ),
  ],
);
```

---

## 린트 규칙

`analysis_options.yaml` 파일에 다음 설정을 사용합니다:

```yaml
include: package:flutter_lints/flutter.yaml

linter:
  rules:
    avoid_print: true
    prefer_single_quotes: true
    prefer_const_constructors: true
    prefer_const_declarations: true
```

`riverpod_lint`를 사용하여 Riverpod 관련 일반적인 실수를 잡습니다:

```shell
dart run custom_lint
```

---

## 문서화

- **dartdoc:** 모든 공개 API에 `dartdoc` 스타일 주석을 작성합니다.

### 문서화 철학

- **현명하게 주석 작성:** 코드가 무엇을 하는지가 아니라 왜 그렇게 작성되었는지 설명합니다.
- **사용자를 위한 문서화:** 독자를 염두에 두고 문서를 작성합니다.
- **쓸모없는 문서화 금지:** 문서가 코드 이름에서 명백한 것만 다시 기술하면 도움이 되지 않습니다.
- **일관성이 핵심:** 문서 전체에서 일관된 용어를 사용합니다.

### 주석 스타일

- **doc 주석에 `///` 사용:** 문서 생성 도구가 인식할 수 있습니다.
- **단일 문장 요약으로 시작:** 첫 문장은 간결한 사용자 중심 요약이어야 합니다.
- **코드에 backticks 사용:** 코드 블록을 backtick 펜스로 감싸고 언어를 지정합니다.

---

## 접근성 (A11Y)

다양한 신체 능력, 정신 능력, 연령대, 교육 수준, 학습 스타일을 가진 모든 사용자를 위해 접근성 기능을 구현합니다.

- **색상 대비:** 텍스트가 배경에 대해 최소 **4.5:1**의 대비 비율을 갖도록 합니다.
- **동적 텍스트 크기 조정:** 사용자가 시스템 글꼴 크기를 늘릴 때 UI가 사용 가능하도록 테스트합니다.
- **시맨틱 레이블:** `Semantics` 위젯을 사용하여 UI 요소에 명확하고 설명적인 레이블을 제공합니다.
- **스크린 리더 테스팅:** TalkBack (Android) 및 VoiceOver (iOS)로 앱을 정기적으로 테스트합니다.

---

## 레이아웃 모범 사례

### Row와 Column

- **`Expanded`:** 자식 위젯이 주축을 따라 남은 공간을 채우도록 합니다.
- **`Flexible`:** 위젯이 맞게 축소되지만 반드시 성장하지는 않도록 합니다.
- **`Wrap`:** `Row` 또는 `Column`을 오버플로우할 위젯 시리즈가 다음 줄로 이동하도록 합니다.

### 일반 콘텐츠

- **`SingleChildScrollView`:** 콘텐츠가 뷰포트보다 크지만 고정 크기일 때 사용합니다.
- **`ListView` / `GridView`:** 긴 리스트나 그리드에는 항상 builder 생성자(`.builder`)를 사용합니다.
- **`LayoutBuilder`:** 복잡하고 반응형 레이아웃에 사용 가능한 공간을 기반으로 결정합니다.

---

## 참조 문서

프로젝트에 사용되는 라이브러리에 대한 자세한 정보는 `.agent/references/flutter/` 디렉토리를 참조하세요:

- **Drift:** `.agent/references/flutter/Drift/` - 데이터베이스 설정, 마이그레이션, 타입 컨버터 등
- **PlutoGrid:** `.agent/references/flutter/Pluto/` - 그리드 설정, 내보내기, 레이아웃
- **Riverpod:** `.agent/references/flutter/Riverpod/` - 개념, 마이그레이션, 튜토리얼

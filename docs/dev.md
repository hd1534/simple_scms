제시해주신 기술 스택(**Flutter + Riverpod + Drift**)과 라이브러리(**PlutoGrid, TableCalendar, FLChart, Excel**) 조합은 로컬 우선(Local-First) 데이터베이스 환경에서 **데이터 무결성**과 **반응성(Reactivity)**을 모두 잡을 수 있는 매우 견고한 아키텍처입니다.

요청하신 대로, **데이터 바인딩(Data Binding) 로직**과 **상태 관리 흐름**을 중심으로 구체화된 기획안(SRS ver 2.0)을 정리해 드립니다.

---

# 사진관 고객 관리 시스템 (SCMS) 개발 기획서 (Ver 2.0)

## 1. 시스템 아키텍처 개요 (System Architecture Overview)

본 시스템은 **MVVM (Model-View-ViewModel)** 패턴을 변형한 **Riverpod 기반의 Layered Architecture**를 따릅니다. 데이터의 흐름은 단방향(Unidirectional Data Flow)을 원칙으로 하며, 데이터베이스의 변경 사항이 스트림(Stream)을 통해 UI에 즉각 반영되는 구조입니다.

### 1.1 계층 구조 (Layer Structure)

1. **Data Layer (Drift Database):** SQLite와의 직접적인 통신을 담당. 테이블 정의(Table Definition) 및 SQL 쿼리 실행.
2. **Repository Layer:** UI가 DB 구현체(Drift)에 직접 의존하지 않도록 추상화. 비즈니스 로직에 필요한 데이터 가공 및 CRUD 인터페이스 제공.
3. **Application Layer (Riverpod Providers):** UI 상태 관리. 데이터 필터링, 정렬, 비동기 로딩 상태(Loading/Error/Data) 처리.
4. **Presentation Layer (UI):** `PlutoGrid`, `TableCalendar` 등 위젯 렌더링. 사용자의 입력을 받아 Provider의 메서드 호출.

---

## 2. 데이터베이스 스키마 설계 (Drift Tables)

Drift의 Table 클래스를 정의하여 스키마를 생성합니다. (주요 필드 위주)

```dart
// 1. Customers: 부모 정보
class Customers extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get parentName => text()(); // 홍길동
  TextColumn get contact => text()(); // 010-xxxx-xxxx
  TextColumn get memo => text().nullable()();
  // ...주소, 이메일 등
}

// 2. Children: 아기 정보 (기념일 자동 계산의 기준)
class Children extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get customerId => integer().references(Customers, #id)();
  TextColumn get name => text()(); // 아기 이름
  DateTimeColumn get birthDate => dateTime()(); // 생년월일
  // ...성별 등
}

// 3. Reservations: 촬영 및 작업 흐름 (핵심 테이블)
class Reservations extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get childId => integer().references(Children, #id)();
  DateTimeColumn get shootDate => dateTime()(); // 촬영 날짜
  TextColumn get packageType => text()(); // 돌, 백일, 1패키지 등
  TextColumn get status => text()(); // 예약확정, 촬영완료, 보정중, 출고완료

  // 작업 흐름 (Workflow) 관련 필드
  BoolColumn get isRetouchDone => boolean().withDefault(const Constant(false))(); // 보정 완료 여부
  DateTimeColumn get retouchDeadline => dateTime().nullable()(); // 보정 마감일
  TextColumn get orderedItems => text().nullable()(); // 액자, 앨범 등 (JSON string or comma separated)

  // 결제 관련
  IntColumn get totalPrice => integer()();
  IntColumn get deposit => integer()();
  IntColumn get balance => integer()(); // 잔금
}

```

---

## 3. 기능별 데이터 바인딩 및 로직 (Data Binding Logic)

### 3.1 메인 화면: 엑셀 스타일 그리드 (PlutoGrid)

- **목표:** 엑셀처럼 데이터를 조회하고, 셀을 직접 수정하여 DB에 즉시 반영.
- **Riverpod Provider 설계:**
- `reservationListProvider`: `StreamProvider<List<ReservationWithCustomer>>` 형태로 정의. Drift의 `.watch()` 메서드를 사용하여 DB 변경 시 자동으로 UI를 리빌드(Rebuild)함.
- `gridFilterProvider`: `StateProvider`로 검색어, 날짜 범위, 상태 필터 조건을 관리.

- **데이터 바인딩 로직:**

1. **Read:** `ref.watch(reservationListProvider)`가 데이터를 구독. 데이터가 로드되면 `PlutoGrid`의 `rows`에 매핑.
2. **Filter:** `PlutoGrid` 자체 필터링을 사용하거나, 데이터 양이 많을 경우 Drift 쿼리 단계에서 `WHERE` 절을 동적으로 생성하여 Provider에 전달.
3. **Update (Cell Edit):** 사용자가 그리드 셀 수정 -> `onChanged` 콜백 발생 -> `ReservationRepository.updateReservation(id, newValue)` 호출 -> Drift DB 업데이트 -> **Stream이 변경을 감지하고 Provider에 전파 -> 그리드 자동 갱신.**

### 3.2 일정 관리: 캘린더 (TableCalendar)

- **목표:** 월별 촬영 일정 및 보정 마감일 시각화.
- **Riverpod Provider 설계:**
- `calendarEventsProvider`: `FutureProvider.family<List<Event>, DateTime>` 형태로, 월(Month)이 바뀔 때마다 해당 월의 예약 데이터를 비동기로 페칭(Fetching).

- **데이터 바인딩 로직:**

1. **Loader:** `TableCalendar`의 `eventLoader` 속성에 Provider가 반환한 데이터 리스트를 연결. `DateTime`을 Key로 하는 Map 형태로 변환하여 빠른 조회(O(1)) 보장.
2. **Visual Logic:**

- `Reservation.shootDate` == 달력 날짜: **파란색 점** (촬영)
- `Reservation.retouchDeadline` == 달력 날짜: **빨간색 점** (보정 마감)

3. **Interaction:** 날짜 탭 시 -> 하단에 `ListView`로 해당 날짜의 상세 스케줄 표시.

### 3.3 통계 대시보드 (FL Chart)

- **목표:** 방문 횟수, 매출 현황 시각화.
- **데이터 바인딩 로직:**

1. **Data Processing:** UI 스레드가 아닌 Repository 레벨에서 Drift의 통계 함수(`countAll`, `sum`)를 사용하여 가공된 데이터(DTO)를 반환.

- 예: `Stream<List<MonthlySalesData>>`

2. **Rendering:**

- `BarChart`: 월별 촬영 건수 (`List<MonthlySalesData>`의 x:월, y:건수 매핑)
- `PieChart`: 패키지 유형 비율 (돌/백일/성장앨범 등)

### 3.4 데이터 내보내기 (Excel Package)

- **로직:**

1. 현재 `PlutoGrid`에 표시된(필터링된) 데이터 리스트를 가져옴.
2. `excel` 패키지를 사용하여 메모리에 새로운 `.xlsx` 객체 생성.
3. Loop를 돌며 Cell에 데이터 쓰기.
4. `path_provider`를 이용해 로컬 스토리지에 파일 저장 및 `share_plus`로 공유.

---

## 4. 개발 로드맵 (Development Roadmap)

### Phase 1: 기반 구축 및 그리드 구현 (최우선 순위)

1. **Drift DB 구축:** 위 스키마를 바탕으로 `.g.dart` 코드 생성.
2. **CSV Migration:** 기존 엑셀 데이터를 파싱하여 SQLite에 초기 적재하는 스크립트 작성.
3. **PlutoGrid 연동:** 메인 화면에서 전체 예약 리스트 조회 및 수정(Update) 기능 구현.

- _Check Point:_ 셀을 수정했을 때 DB가 업데이트되고 앱을 재실행해도 유지되는가?

### Phase 2: 일정 관리 및 상세 기능

1. **TableCalendar 연동:** 달력 뷰 생성 및 날짜별 이벤트 바인딩.
2. **자동 계산 로직:** 아기 생년월일 입력 시 50일, 100일, 돌 날짜 자동 계산하여 필드에 채워넣는 로직 구현.
3. **CRM 기능:** "보정 마감 임박" 리스트 별도 탭 구현 (필터링 쿼리 활용).

### Phase 3: 고도화

1. **FL Chart 대시보드:** 매출 및 예약 통계 페이지 구현.
2. **Excel Export:** 백업 및 공유 기능 구현.
3. **pdf Export:** PlutoGridExport
4. **Firebase 연동 준비:** Drift 데이터를 Firestore 구조로 매핑하는 설계 검토.

---

## 5. 개발자(LLM)에게 요청할 수 있는 프롬프트 예시

실제 코드를 작성하실 때 다음과 같이 요청하시면 제가 더 정확한 코드를 드릴 수 있습니다.

- **DB 셋업:** "Drift를 사용해서 `Customer`, `Child`, `Reservation` 테이블을 만들고 싶어. 특히 `Reservation` 테이블은 외래키로 `Child`를 참조해야 해. 전체 코드를 작성해줘."
- **그리드 연동:** "Riverpod의 `StreamProvider`로 Drift의 모든 예약 데이터를 가져와서 `PlutoGrid`에 뿌려주는 위젯 코드를 짜줘. 셀이 변경(`onChanged`)되면 DB를 업데이트하는 함수도 포함해줘."
- **캘린더 로직:** "`TableCalendar`를 쓰는데, Drift에서 가져온 `Reservation` 리스트를 `Map<DateTime, List<Event>>` 형태로 변환하는 유틸리티 함수를 만들어줘."

이 기획안을 바탕으로 바로 개발 환경 설정(Flutter 프로젝트 생성 및 패키지 설치)부터 시작하시면 됩니다. 추가적으로 수정하고 싶은 부분이 있으신가요?

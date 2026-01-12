# demo-ui Specification

## Purpose
TBD - created by archiving change create-demo-ui. Update Purpose after archive.
## Requirements
### Requirement: M3 테마 시스템

시스템은 Material Design 3 디자인 언어를 사용한 일관된 테마를 제공해야 합니다(MUST).

#### Scenario: 라이트 모드 적용

- **Given** 사용자가 라이트 모드를 선택했을 때
- **When** 앱이 렌더링될 때
- **Then** 모든 UI 요소가 M3 라이트 색상 스킴을 사용해야 한다

#### Scenario: 다크 모드 적용

- **Given** 사용자가 다크 모드를 선택했을 때
- **When** 앱이 렌더링될 때
- **Then** 모든 UI 요소가 M3 다크 색상 스킴을 사용해야 한다

#### Scenario: 테마 전환

- **Given** 사용자가 앱을 사용 중일 때
- **When** 테마 토글 버튼을 클릭할 때
- **Then** 즉시 라이트/다크 테마가 전환되어야 한다

---

### Requirement: 반응형 레이아웃

시스템은 데스크톱, 태블릿, 모바일 화면 크기에 적응하는 반응형 레이아웃을 제공해야 합니다(MUST).

#### Scenario: 데스크톱 레이아웃 (>1200px)

- **Given** 화면 너비가 1200px를 초과할 때
- **When** 앱이 렌더링될 때
- **Then** 고정된 NavigationDrawer와 넓은 콘텐츠 영역이 표시되어야 한다

#### Scenario: 태블릿 레이아웃 (600-1200px)

- **Given** 화면 너비가 600px 이상 1200px 이하일 때
- **When** 앱이 렌더링될 때
- **Then** NavigationRail과 콘텐츠 영역이 표시되어야 한다

#### Scenario: 모바일 레이아웃 (<600px)

- **Given** 화면 너비가 600px 미만일 때
- **When** 앱이 렌더링될 때
- **Then** BottomNavigationBar와 전체 화면 콘텐츠가 표시되어야 한다

---

### Requirement: 대시보드 화면

시스템은 주요 지표를 한눈에 파악할 수 있는 대시보드를 제공해야 합니다(MUST).

#### Scenario: 통계 카드 표시

- **Given** 사용자가 대시보드에 접근할 때
- **When** 화면이 로드될 때
- **Then** 오늘 예약, 보정 대기, 잔금 미납, 월간 매출 통계 카드가 표시되어야 한다

#### Scenario: 최근 예약 리스트

- **Given** 사용자가 대시보드에 접근할 때
- **When** 화면이 로드될 때
- **Then** 최근 예약 5건이 리스트로 표시되어야 한다

---

### Requirement: 고객 목록 화면

시스템은 엑셀 스타일의 데이터 그리드로 고객 목록을 제공해야 합니다(MUST).

#### Scenario: 그리드 표시

- **Given** 사용자가 고객 목록에 접근할 때
- **When** 화면이 로드될 때
- **Then** PlutoGrid 기반의 데이터 테이블이 표시되어야 한다

#### Scenario: 컬럼 정렬

- **Given** 고객 목록이 표시된 상태에서
- **When** 사용자가 컬럼 헤더를 클릭할 때
- **Then** 해당 컬럼 기준으로 오름차순/내림차순 정렬이 적용되어야 한다

#### Scenario: 고객 상세 이동

- **Given** 고객 목록이 표시된 상태에서
- **When** 사용자가 특정 고객 행을 더블클릭할 때
- **Then** 해당 고객의 상세 화면으로 이동해야 한다

---

### Requirement: 캘린더 화면

시스템은 촬영 일정을 캘린더 형태로 시각화해야 합니다(MUST).

#### Scenario: 월별 캘린더 표시

- **Given** 사용자가 캘린더 화면에 접근할 때
- **When** 화면이 로드될 때
- **Then** TableCalendar 기반의 월별 캘린더가 표시되어야 한다

#### Scenario: 이벤트 마커 표시

- **Given** 특정 날짜에 촬영 예약이 있을 때
- **When** 캘린더가 렌더링될 때
- **Then** 해당 날짜에 파란색 마커가 표시되어야 한다

#### Scenario: 보정 마감 마커

- **Given** 특정 날짜가 보정 마감일일 때
- **When** 캘린더가 렌더링될 때
- **Then** 해당 날짜에 빨간색 마커가 표시되어야 한다

#### Scenario: 날짜 선택 시 상세 표시

- **Given** 캘린더가 표시된 상태에서
- **When** 사용자가 특정 날짜를 탭할 때
- **Then** 하단에 해당 날짜의 일정 상세가 표시되어야 한다

---

### Requirement: 통계 화면

시스템은 차트를 통해 비즈니스 지표를 시각화해야 합니다(MUST).

#### Scenario: 월별 예약 차트

- **Given** 사용자가 통계 화면에 접근할 때
- **When** 화면이 로드될 때
- **Then** 월별 예약 건수를 보여주는 BarChart가 표시되어야 한다

#### Scenario: 패키지 비율 차트

- **Given** 사용자가 통계 화면에 접근할 때
- **When** 화면이 로드될 때
- **Then** 패키지 유형별 비율을 보여주는 PieChart가 표시되어야 한다

---

### Requirement: 고객 상세 화면

시스템은 개별 고객의 상세 정보를 제공해야 합니다(MUST).

#### Scenario: 고객 정보 표시

- **Given** 사용자가 고객 상세 화면에 접근할 때
- **When** 화면이 로드될 때
- **Then** 고객 이름, 연락처, 메모 등 기본 정보가 표시되어야 한다

#### Scenario: 자녀 정보 표시

- **Given** 고객에게 등록된 자녀가 있을 때
- **When** 고객 상세 화면이 로드될 때
- **Then** 자녀 목록과 각 자녀의 생년월일, 기념일이 표시되어야 한다

#### Scenario: 예약 이력 표시

- **Given** 고객에게 예약 이력이 있을 때
- **When** 고객 상세 화면이 로드될 때
- **Then** 예약 이력이 타임라인 형태로 표시되어야 한다


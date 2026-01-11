**사진관 고객 관리 시스템 (Studio Customer Management System, 이하 SCMS)** 개발을 위한 소프트웨어 요구사항 명세서(SRS)의 초안입니다.

본 명세서는 **Flutter** 프레임워크와 **SQLite** 데이터베이스를 기반으로 한 로컬 우선(Local-First) 아키텍처를 채택하며, 향후 **Firebase** 동기화를 고려한 확장성 있는 설계를 지향합니다.

---

# 사진관 고객 관리 시스템 (SCMS) 요구사항 명세서

## 1. 서론 (Introduction)

### 1.1 목적 (Purpose)

본 시스템은 기존 엑셀(Excel) 기반의 수기 데이터 관리 방식이 가지는 데이터 무결성 훼손, 검색의 비효율성, 일정 관리의 어려움을 해결하기 위해 고안되었습니다. 고객 상담부터 촬영, 보정, 상품 출고에 이르는 전 과정을 모바일 애플리케이션으로 전산화하여 업무 효율성을 극대화하고, 고객 생애 주기(Life-cycle)에 맞춘 능동적 CRM(Customer Relationship Management) 기능을 제공하는 것을 목적으로 합니다.

### 1.2 범위 (Scope)

- **플랫폼:** Flutter 기반의 Cross-Platform Application (Android/iOS)
- **데이터베이스:** SQLite (로컬 저장소) / 추후 Firebase Firestore 연동을 위한 Repository Pattern 적용
- **핵심 기능:**
- 엑셀 형태의 그리드(Grid) 뷰 및 고급 필터링
- 고객 및 아기 정보를 기반으로 한 촬영 일정 자동 계산 (D-Day)
- 패키지 상품 및 단품 상품의 진행 단계(Workflow) 트래킹
- 데이터 내보내기 (Export to CSV/JSON)

---

## 2. 데이터 모델링 및 스키마 설계 (Data Modeling)

제공해주신 6개의 CSV 파일(`상담예약`, `예약내역`, `연도별 스케줄`, `패키지회원`, `보정`, `알림문구`)을 분석하여 정규화(Normalization)된 관계형 데이터 모델을 제안합니다.

### 2.1 주요 엔티티 (Entities)

1. **Customers (고객)**

- _Fields:_ `customer_id` (PK), `parent_name` (예약자명), `contact_info`, `email`, `address`, `tags` (고객 성향 태그), `memo`

2. **Children (자녀 - 고객의 하위 엔티티)**

- _Fields:_ `child_id` (PK), `customer_id` (FK), `name`, `gender`, `birth_date` (생년월일), `expected_date` (출산예정일)
- _Derived:_ 50일, 100일, 돌(365일), 두 돌(730일) 계산 필드

3. **Reservations (예약 및 촬영)**

- _Fields:_ `reservation_id` (PK), `child_id` (FK), `shoot_date`, `shoot_time`, `concept` (컨셉), `status` (예약금대기/예약확정/촬영완료/취소), `visit_count` (N회차 방문)

4. **Packages (패키지 계약 정보)**

- _Fields:_ `package_id` (PK), `customer_id` (FK), `package_type` (1패키지, 2패키지, 올인원 등), `total_price`, `deposit`, `balance`, `contract_date`
- _Relation:_ 하나의 패키지는 여러 개의 `Reservations`와 연결됩니다. (예: 1패키지 -> 100일 촬영 + 돌 촬영)

5. **Workflows (작업 진행 상황 - 보정 및 상품)**

- _Fields:_ `workflow_id` (PK), `reservation_id` (FK), `retouch_status` (보정전/진행중/완료), `retouch_deadline`, `items_ordered` (액자, 앨범 등), `delivery_status` (출고여부)

---

## 3. 기능적 요구사항 (Functional Requirements)

### 3.1 메인 대시보드 및 데이터 그리드 (Main Dashboard & Data Grid)

- **REQ-3.1.1 (UI 구성):** 엑셀 사용 경험의 연속성을 위해 `DataGrid` 위젯을 사용하여 행(Row)과 열(Column) 형태로 데이터를 표시해야 한다.
- **REQ-3.1.2 (필터링 및 정렬):** 각 컬럼 헤더(날짜, 이름, 진행 상태 등)를 탭하여 오름차순/내림차순 정렬 및 다중 조건 필터링(SQL `WHERE`절 매핑)이 가능해야 한다.
- **REQ-3.1.3 (가시성):** '보정 대기' 혹은 '잔금 미납' 등 주의가 필요한 행은 조건부 서식(Conditional Formatting)을 적용하여 시각적으로 강조(Highlight) 처리한다.

### 3.2 패키지 및 일정 관리 (Package & Schedule Management)

- **REQ-3.2.1 (패키지 트래킹):** '홍길동' 고객 조회 시, 선택한 패키지 종류와 해당 패키지에 포함된 하위 촬영(백일, 돌 등)의 수행 여부를 한눈에 파악할 수 있어야 한다.
- **REQ-3.2.2 (결제 관리):** 총 상품 금액, 기납부 예약금, 잔금을 계산하여 표시하고, 완납 여부를 Boolean Flag로 관리한다.
- **REQ-3.2.3 (품목 관리):** 성장 앨범, 액자 등의 신청 여부와 제작 상태를 체크박스 혹은 상태 코드로 관리한다.

### 3.3 작업 흐름 및 상태 관리 (Workflow Tracking)

- **REQ-3.3.1 (진행 상태 모니터링):** 촬영 후 단계인 `셀렉` -> `보정` -> `컨펌` -> `출고` 단계를 시각화한다.
- **REQ-3.3.2 (마감 기한 관리):** 보정 완료 예정일(Deadline)을 설정하고, 기한 임박 시 알림을 제공하거나 리스트 상단에 노출한다. ("어디까지 했더라?" 문제 해결)

### 3.4 CRM 및 자동 알림 시스템 (Automated CRM)

- **REQ-3.4.1 (기념일 자동 산출):** 입력된 아기의 생년월일(`birth_date`)을 기준으로 50일, 100일, 365일(돌), 730일(두 돌) 날짜를 자동 연산한다.
- **REQ-3.4.2 (타겟 리스팅):** 현재 날짜 기준으로 특정 기념일이 D-30 ~ D-60일 이내에 도래하는 고객 리스트를 자동 추출하여 "연락 권장 리스트" 탭에 노출한다.
- **REQ-3.4.3 (성향 태그):** 고객 상담 내용이나 과거 이력을 바탕으로 태그(예: `#까다로움`, `#추가구매성향`, `#반려동물동반`)를 지정하고 검색 시 활용한다.

### 3.5 데이터 입출력 (I/O Operations)

- **REQ-3.5.1 (데이터 내보내기):** 현재 필터링된 화면의 데이터를 CSV, Excel(.xlsx), 또는 JSON 포맷으로 변환하여 공유 및 저장이 가능해야 한다.

---

## 4. 시스템 아키텍처 및 기술적 고려사항 (System Architecture)

### 4.1 기술 스택 (Tech Stack)

- **Frontend:** Flutter (Dart)
- **State Management:** BLoC 또는 Riverpod (복잡한 필터링 상태 및 비동기 DB 처리에 유리함)
- **Database:** `sqflite` (SQLite 플러그인) 또는 `drift` (ORM 사용 시 권장, Type-safety 보장)
- **Migration:** 기존 CSV 데이터를 파싱하여 SQLite DB로 초기 적재(Seeding)하는 로직 구현 필요.

### 4.2 확장성 설계 (Scalability for Firebase)

- **Repository Pattern 적용:** UI 레이어와 데이터 레이어를 엄격히 분리한다. 추후 SQLite 구현체를 Firestore 구현체로 교체하거나, 두 소스를 동기화(Sync)하는 로직을 추가할 때 기존 UI 코드를 수정하지 않도록 설계한다.

### 4.3 데이터 처리 로직 (Logic Flow)

1. **앱 실행 시:** SQLite DB 인스턴스 초기화.
2. **메인 화면 로드:** `LIMIT`, `OFFSET`을 사용한 페이지네이션(Pagination) 쿼리 실행 (대량 데이터 성능 최적화).
3. **날짜 계산:** Dart의 `DateTime` 라이브러리를 사용하여 생년월일 기준 `DateTime.add(Duration(days: 100))` 등의 연산을 수행하고 이를 View Model에 바인딩.

---

## 5. 결론 및 기대 효과 (Conclusion)

본 시스템 구축을 통해 귀사는 기존의 파편화된 엑셀 파일 관리 방식에서 벗어나, 데이터 간의 유기적인 연결(Relation)을 통해 업무 누락을 방지할 수 있습니다. 특히, 아기의 생년월일을 기점으로 한 **자동화된 기념일 계산 및 타겟팅 기능**은 별도의 광고 비용 없이 기존 고객의 재방문율(Retention Rate)을 획득하는 핵심 비즈니스 로직이 될 것입니다.

---

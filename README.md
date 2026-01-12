# 📸 SCMS (Studio Customer Management System)

**사진관 고객 관리 시스템** - 로컬 우선 데이터베이스 기반의 Flutter 크로스 플랫폼 애플리케이션

[![Flutter](https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat-square&logo=dart&logoColor=white)](https://dart.dev/)
[![Material Design 3](https://img.shields.io/badge/Material%20Design%203-757575?style=flat-square&logo=materialdesign&logoColor=white)](https://m3.material.io/)

---

## 🎯 프로젝트 목적

기존 엑셀 기반 수기 데이터 관리 방식의 문제점을 해결하기 위해 고안된 시스템입니다:

- **데이터 무결성 훼손** → 관계형 데이터베이스로 일관성 보장
- **검색의 비효율성** → 고급 필터링 및 정렬 기능
- **일정 관리의 어려움** → 캘린더 기반 시각화 및 자동 기념일 계산

고객 상담부터 촬영, 보정, 상품 출고에 이르는 전 과정을 전산화하여 업무 효율성을 극대화합니다.

---

## ✨ 핵심 기능

| 기능                      | 설명                                                 |
| ------------------------- | ---------------------------------------------------- |
| 🗂️ **엑셀 스타일 그리드** | PlutoGrid 기반의 데이터 조회/수정, 필터링, 정렬      |
| 📅 **일정 관리**          | TableCalendar를 통한 촬영 일정 및 보정 마감일 시각화 |
| 📊 **통계 대시보드**      | FL Chart를 활용한 매출 및 예약 현황 시각화           |
| 👶 **기념일 자동 계산**   | 아기 생년월일 기준 50일, 100일, 돌, 두 돌 자동 연산  |
| 🔔 **CRM 기능**           | 기념일 임박 고객 리스트 자동 추출                    |
| 📤 **데이터 내보내기**    | CSV/Excel/JSON 포맷 지원 (예정)                      |

---

## 🏗️ 시스템 아키텍처

**Riverpod 기반 Layered Architecture**를 따르며, 단방향 데이터 흐름(Unidirectional Data Flow)을 원칙으로 합니다.

```
┌─────────────────────────────────────────────────────────────┐
│                  Presentation Layer (UI)                    │
│     PlutoGrid  │  TableCalendar  │  FL Chart  │  Widgets    │
└────────────────────────────┬────────────────────────────────┘
                             │
┌────────────────────────────▼────────────────────────────────┐
│              Application Layer (Riverpod Providers)         │
│         상태 관리, 필터링, 정렬, 비동기 로딩 처리              │
└────────────────────────────┬────────────────────────────────┘
                             │
┌────────────────────────────▼────────────────────────────────┐
│                    Repository Layer                         │
│            DB 추상화, CRUD 인터페이스, 비즈니스 로직           │
└────────────────────────────┬────────────────────────────────┘
                             │
┌────────────────────────────▼────────────────────────────────┐
│                 Data Layer (Drift Database)                 │
│              SQLite 통신, 테이블 정의, 쿼리 실행              │
└─────────────────────────────────────────────────────────────┘
```

---

## 🛠️ 기술 스택

### Core

- **Framework:** Flutter (Desktop, Web, Mobile)
- **Language:** Dart 3.10+
- **State Management:** Riverpod 3.0 (Code Generation)
- **Database:** Drift (SQLite ORM) - _예정_

### UI Components

- **Data Grid:** [PlutoGrid](https://pub.dev/packages/pluto_grid)
- **Calendar:** [TableCalendar](https://pub.dev/packages/table_calendar)
- **Charts:** [FL Chart](https://pub.dev/packages/fl_chart)
- **Navigation:** [GoRouter](https://pub.dev/packages/go_router)

### Design

- **Design System:** Material Design 3
- **Theme:** Dynamic Color with Light/Dark mode

---

## 📁 프로젝트 구조

```
lib/
├── main.dart                    # 애플리케이션 진입점
├── core/                        # 공유 클래스, 유틸리티
│   ├── providers/              # Riverpod providers
│   └── router/                 # GoRouter 설정
├── data/                        # 데이터 레이어 (예정)
│   ├── database/               # Drift 데이터베이스 정의
│   ├── models/                 # 데이터 모델 클래스
│   └── repositories/           # Repository 패턴 구현
└── presentation/                # UI 레이어
    ├── screens/                # 화면 위젯
    ├── widgets/                # 재사용 가능한 UI 컴포넌트
    └── theme/                  # 테마 정의
```

---

## 🚀 시작하기

### 필수 조건

- Flutter SDK 3.10 이상
- Dart SDK 3.10 이상

### 설치 및 실행

```bash
# 의존성 설치
flutter pub get

# 코드 생성 (Riverpod providers)
dart run build_runner build --delete-conflicting-outputs

# 앱 실행 (웹)
flutter run -d chrome

# 앱 실행 (macOS)
flutter run -d macos

# 앱 실행 (모든 플랫폼 확인)
flutter devices
```

---

## 📚 문서

| 문서                         | 설명                                       |
| ---------------------------- | ------------------------------------------ |
| [docs/srs.md](./docs/srs.md) | 소프트웨어 요구사항 명세서 (SRS)           |
| [docs/dev.md](./docs/dev.md) | 개발 기획서 (아키텍처, 데이터 바인딩 로직) |
| [AGENTS.md](./AGENTS.md)     | AI 어시스턴트 가이드라인                   |
| [openspec/](./openspec/)     | OpenSpec 변경 사항 관리                    |

---

## 📱 지원 플랫폼

| 플랫폼     | 상태    |
| ---------- | ------- |
| 🌐 Web     | ✅ 지원 |
| 🖥️ macOS   | ✅ 지원 |
| 🪟 Windows | ✅ 지원 |
| 🐧 Linux   | ✅ 지원 |
| 📱 Android | ✅ 지원 |
| 🍎 iOS     | ✅ 지원 |

---

## 🔄 개발 로드맵

### Phase 1: 기반 구축 ✅

- [x] Material Design 3 테마 시스템
- [x] 반응형 레이아웃 (Desktop/Tablet/Mobile)
- [x] 데모 UI 화면 구성
- [x] PlutoGrid, TableCalendar, FL Chart 통합

### Phase 2: 데이터베이스 연동 🔜

- [ ] Drift 데이터베이스 스키마 구축
- [ ] Repository 패턴 구현
- [ ] CRUD 기능 연동

### Phase 3: 고도화 📋

- [ ] 기념일 자동 계산 로직
- [ ] CRM 기능 (연락 권장 리스트)
- [ ] Excel/CSV 내보내기
- [ ] Firebase 동기화 준비

---

## 📝 최근 업데이트 (2026-01-12)

### `create-demo-ui` - Material Design 3 기반 반응형 데모 UI

이번 업데이트에서는 전체 앱의 디자인 시스템과 화면 레이아웃을 확립했습니다:

#### 🎨 테마 시스템

- Material Design 3 (`useMaterial3: true`)
- Light/Dark 모드 지원 및 토글 기능
- Deep Purple 시드 컬러 기반 Dynamic Color

#### 📐 반응형 레이아웃

| 화면 크기           | 네비게이션              |
| ------------------- | ----------------------- |
| Desktop (>1200px)   | NavigationDrawer (고정) |
| Tablet (600-1200px) | NavigationRail          |
| Mobile (<600px)     | BottomNavigationBar     |

#### 📄 구현된 화면

1. **대시보드** - 통계 카드, 최근 예약 리스트
2. **고객 목록** - PlutoGrid 기반 엑셀 스타일 그리드
3. **고객 상세** - 프로필, 자녀 정보, 예약 타임라인
4. **캘린더** - TableCalendar 기반 일정 시각화
5. **통계** - FL Chart 기반 BarChart, PieChart

#### 🧩 공통 컴포넌트

- `StatCard` - 통계 카드 위젯
- `StatusBadge` - 상태 배지 위젯
- `CustomerAvatar` - 고객 아바타 위젯
- `AppShell` - 반응형 레이아웃 쉘

---

## 📄 라이선스

이 프로젝트는 [MIT 라이선스](./LICENSE)로 배포됩니다.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

---

## 🙋 문의

프로젝트 관련 문의사항은 이슈를 통해 남겨주세요.

# ASIST 진행자 매뉴얼 (iOS)

청소년 자해행동 예방과 개입 프로그램 **ASIST**(Adolescent Self-injury
Intervention Skills Training)의 **진행자 매뉴얼 및 안내서**(개정판)를
디지털화한 iOS 앱입니다. 진행자(임상가·상담자·교사)가 회기를 진행하며
목표·활동·진행 스크립트·배경 지식·정답 키를 즉시 참고할 수 있습니다.

> 이 앱은 진행자 보조 도구이며, 전문적 수련과 임상적 판단을 대체하지 않습니다.
> 청소년용 활동지 작성은 별도의 **ASIST 청소년 워크북** 앱에서 진행합니다.

## 주요 기능

- **회기별 진행 가이드** — 기본모듈 4회기 + SNS 별첨 + 심화모듈 2회기
  - 회기 목표(회기 목표 체크리스트)
  - 단계별 활동: 예상 소요시간, 참조 워크북 번호(#), 진행 스크립트(진행자 대사)와 지시문
  - 주안점/유의사항 강조 표시
- **O/X 퀴즈 정답 키** — 워크북 #6·#7 정답과 근거(예: ‘습관적으로가 중요’)
- **진행자 안내서(배경 지식)** — DSM-5 기준, 위험/보호 요인, CBT·정서 조절·
  감정표현불능증 등 근거 요약
- **교육과정 안내** — 전체 회기·활동·소요시간·참조 워크북을 한눈에
- **위기 자원 탭** — 자살예방상담전화(109), 청소년전화(1388) 등 실제 공공
  상담 번호로 원터치 연결 + 전문 기관 연계 안내

## 에디션

| 에디션 | 프로젝트 | 대상 기기 | 색상 테마 |
|--------|----------|-----------|-----------|
| iPhone/iPad 공용 | `ASISTManual.xcodeproj` | iPhone · iPad | 틸블루 + 바이올렛 + 앰버 |
| **iPad 전용** | `ASISTManual-iPad.xcodeproj` | iPad 전용 | 인디고 + 플럼 + 그린 |

두 에디션은 **레이아웃·기능이 완전히 동일**하며 **색상 테마만 다릅니다**.
iPad 전용 에디션은 소스가 `ASISTManual-iPad/` 폴더에 있고 `Theme.swift`의
색상 값만 교체되어 있습니다.

## 기술 스택

- SwiftUI (iOS 16+)
- 순수 데이터 기반(외부 의존성 없음), 네트워크 사용 안 함

## 빌드 방법

1. macOS + **Xcode 16 이상**에서 `ASISTManual.xcodeproj`를 엽니다.
2. Signing & Capabilities → Team을 본인 계정으로 설정합니다.
3. 시뮬레이터 또는 기기를 선택하고 실행(⌘R)합니다.

> Xcode 16의 *file-system synchronized group* 형식을 사용하므로,
> `ASISTManual/` 폴더에 Swift 파일을 추가하면 자동으로 타깃에 포함됩니다.

## 프로젝트 구조

```
ASISTManual/
├─ ASISTManualApp.swift        앱 진입점
├─ Theme.swift                 색상·카드 스타일
├─ Model/
│  └─ ManualModels.swift       회기/활동/스크립트/안내/정답 모델
├─ Content/
│  ├─ ManualContent.swift      전체 매뉴얼 데이터(6회기 + 별첨)
│  └─ CrisisResources.swift    위기·연계 자원
└─ Views/
   ├─ RootTabView.swift        탭 + 회기 목록
   ├─ SessionDetailView.swift  회기 상세(목표·활동·정답·안내)
   ├─ CurriculumView.swift     교육과정 안내표
   ├─ CrisisView.swift         위기 자원
   └─ AboutView.swift          프로그램 정보·참고문헌
docs/
└─ manual.pdf                  원본 진행자 매뉴얼 PDF(참고용)
```

## 출처 / 저작

- 프로그램: 청소년 자해행동 예방과 개입 프로그램 ASIST (진행자 매뉴얼 및 안내서, 개정판)
- 지은이: 서울대학교 어린이병원 기분과 불안 클리닉(MAY)
- 발행처: 국립정신건강센터
- 본 매뉴얼은 보건복지부 정신건강 R&D사업 지원으로 개발되었습니다(HL19C0035).

앱은 원 저작물의 내용을 진행 편의를 위해 디지털로 옮긴 것으로,
콘텐츠 저작권은 원 저작권자에게 있습니다.

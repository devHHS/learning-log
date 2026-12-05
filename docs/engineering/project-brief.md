# 학습 기록 앱: 프로젝트 브리프

작성일: 2026-12-05
이 문서는 프로젝트를 시작하기 전에 내린 결정을 정리한 것입니다. Claude Code는 AGENTS.md를 통해 이 문서를 참조합니다.

## 1. 목적

1. **실무 기술 익히기:** 엔터프라이즈 환경에서 흔히 쓰는 기술 (Quarkus, Oracle, 메시지 큐, 비밀 정보 관리, 컨테이너 배포)을 작은 프로젝트에서 직접 다뤄 봅니다.
2. **AI와 함께 개발하는 방식 연습:** AI 코딩 에이전트를 쓰되, 검증과 학습이 중심이 되는 작업 방식을 만들고 실험합니다.
3. **도구에 묶이지 않는 방식:** 지침, 스킬, 검증 장치는 특정 AI 모델이나 도구에 의존하지 않게 만듭니다. 나중에 다른 모델 (예: 로컬 모델)로도 같은 방식으로 일할 수 있어야 합니다.

## 2. 기술 스택

| 영역         | 선택                                                   |
|--------------|--------------------------------------------------------|
| 백엔드       | Quarkus (Java 21, Maven), REST API                     |
| 프론트엔드   | Angular                                                |
| 데이터베이스 | Oracle Database Free (Docker)                          |
| 메시징       | Oracle AQ / TxEventQ (JMS, `aqapi-jakarta`). 2단계부터 |
| 저장소       | GitHub 공개 저장소                                     |
| CI           | GitHub Actions                                         |

## 3. 학습 경로

한 단계가 안정된 뒤에 다음 단계로 넘어갑니다. 한 단계에 몇 주가 걸려도 괜찮습니다.

| 단계     | 할 일                                                                      | 익히는 것                           |
|----------|----------------------------------------------------------------------------|-------------------------------------|
| 1        | 기록 서비스(Quarkus REST + Oracle) + Angular 화면, 개발 하네스 기본 구성   | Quarkus, Angular, SQL, PR 기반 작업 |
| 2        | 통계 서비스를 추가하고 AQ 토픽으로 연결. 메시지 계약, 중복 처리, 실패 처리 | 메시지 큐와 토픽, 서비스 간 통신    |
| 3        | 컨테이너 이미지 만들기, docker compose로 전체 실행                         | 컨테이너                            |
| 4        | 비밀값을 Vault 개발 서버로 관리                                            | Vault                               |
| 5        | 로컬 쿠버네티스 + ArgoCD로 GitOps 배포                                     | 쿠버네티스, ArgoCD                  |
| 6 (선택) | 같은 파이프라인을 Jenkinsfile로 작성해 비교                                | Jenkins                             |

### 2단계 구조 미리보기

```
[기록 서비스] --REST--> Angular 화면
      |
      | '학습 기록 생성됨' 이벤트 → AQ 토픽 (기록 저장과 같은 트랜잭션)
      v
[통계 서비스] 주제별 통계 갱신, 복습 알림
```

## 4. 운영 규칙

### 스킬

- Matt Pocock 스킬은 프로젝트별로 설치합니다 (`npx skills add`, `skills-lock.json`으로 커밋 고정). 원본은 수정하지 않습니다.
- 설치할 스킬: ask-matt, grill-with-docs, grilling, domain-modeling, to-spec, to-tickets, implement, tdd, code-review,
  diagnosing-bugs, improve-codebase-architecture, setup-matt-pocock-skills, handoff, teach
- 설치하지 않을 스킬: triage (외부 PR 코드를 실행하고 프롬프트 주입에 취약), General 묶음 (chief-of-staff, wizard, software-factory, writing 계열 등)
- 새로운 스킬이나 플러그인은 반복되는 실제 문제가 확인될 때만, 하나씩 비교한 뒤 추가합니다.

### 승인과 머지 (1인 프로젝트)

- 브랜치 전략은 Git Flow입니다. `develop`이 기본 브랜치이고, `master`는 릴리스 전용입니다.
- `develop`과 `master`에 직접 push하지 않습니다. 모든 변경은 `develop`에서 만든 기능 브랜치와 PR로 올립니다.
- 릴리스는 `develop` → `master` PR로 하고, 병합 후 버전 태그(`v0.1.0` 등)를 붙입니다.
- 필수 승인은 0명, **CI 통과는 필수**입니다.
- **설명할 수 없는 코드는 머지하지 않습니다.** 머지 전에 변경 내용을 내 말로 설명할 수 있어야 합니다.
- 다음 경로를 바꾸는 PR은 diff를 줄 단위로 확인합니다: `.github/workflows/`, DB 마이그레이션, 비밀 정보 처리 코드.

### 학습 규칙

- 핵심 로직은 직접 작성합니다. AI는 개념 설명, 힌트, 작성 후 리뷰에 씁니다.
- 새로운 개념은 `/teach`로 배웁니다. 테스트는 `/tdd`로 먼저 씁니다.

### 검증

- 작업 중에는 `./scripts/verify.sh quick`, PR 전에는 `./scripts/verify.sh full`을 실행하고 출력을 PR에 첨부합니다.
- 최종 판정은 CI가 합니다.

### 학습 루프

- 보안 사고, 데이터 손실, 비밀 정보 노출 같은 치명적인 문제는 **한 번만 일어나도** 테스트나 검사로 막습니다.
- 그 밖의 실수는 **두 번 넘게 반복될 때** 테스트, 린트, AGENTS.md 한 줄 중 하나로 막습니다.

### 나중으로 미룬 것

- 독립 AI 리뷰, 회귀 평가: 코드와 PR 이력이 쌓인 뒤 시작
- Stop hook: PR 전 검증 누락이 반복될 때만 검토
- 다른 AI 모델과의 비교: 회귀 평가 과제가 생긴 뒤

## 5. 첫 주 계획

- [ ] **1일차:** GitHub 공개 저장소 생성, Quarkus 프로젝트 뼈대 생성, `develop`·`master` 브랜치 보호(PR 필수, CI 필수), 기본 브랜치를 `develop`으로 설정
- [ ] **2일차:** Matt 스킬 선택 설치, `/setup-matt-pocock-skills`, AGENTS.md와 이 문서를 저장소에 추가
- [ ] **3일차:** GitHub Actions CI (빌드와 테스트), `scripts/verify.sh`, PR 템플릿 (테스트 증거, 위험, 되돌리는 방법)
- [ ] **4~5일차:** 첫 기능 '학습 기록 저장과 조회'. `/grill-with-docs`로 요구사항 정리, `/tdd`로 테스트부터 작성. Oracle은 Quarkus Dev Services로 실행

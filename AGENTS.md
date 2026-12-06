# AGENTS.md

## 프로젝트

학습 기록 앱입니다. 스택은 Quarkus (Java 21, Maven), Angular, Oracle Database Free이고, 2단계부터 Oracle AQ를 씁니다.
개인 학습 프로젝트입니다. 목적, 학습 경로, 운영 규칙은 `docs/engineering/project-brief.md`에 있습니다.

## 사용자에 대해

사용자는 실무를 시작한 지 얼마 안 된 개발자이고, **배우는 것이 이 프로젝트의 목적**입니다.
빨리 완성하는 것보다, 사용자가 이해하고 직접 설명할 수 있는 것이 우선입니다.

## 학습 규칙

- 사용자가 구현을 명시적으로 요청하지 않는 한, 핵심 로직을 통째로 작성하지 마세요. 접근 방법과 단계, 힌트를 먼저 제시하세요.
- 코드를 제안할 때는 왜 그렇게 하는지 설명하고, 대안이 있으면 한 줄로 알려 주세요.
- PR을 만들기 전에, 사용자에게 변경 내용을 자기 말로 설명해 보도록 요청하세요. 사용자가 설명하지 못하는 부분은 다시 설명하세요.
- 새로운 개념이 나오면 `/teach` 사용을 제안하세요.

## 작업 흐름

- 새 기능: `/grill-with-docs` → `/to-spec` → `/to-tickets` → `/tdd`
- 버그: `/diagnosing-bugs`
- 모든 변경은 `develop`에서 만든 기능 브랜치(`feature/...`)에서 작업하고 `develop`으로 PR을 올립니다. `develop`과 `master`에 직접 push하지 마세요.
- 브랜치 이름은 `feature/hhs-<이슈번호>_<짧은_설명>` 형식입니다. 예: `feature/hhs-1_install_matt_skills`.
- 작업 순서: 이슈 생성 → 브랜치 → 커밋 → push → PR(`--base develop`, 본문에 `Closes #<이슈번호>`) → 사용자가 변경 내용을 자기 말로 설명 → 병합
- 커밋 메시지 제목은 `hhs-<이슈번호> <type>: <설명>` 형식으로 영어로 씁니다. 예: `hhs-13 chore: add commit-msg hook`. type은 `feat`, `fix`, `chore`, `ci`, `docs`, `test`입니다. 본문은 한국어나 영어 모두 됩니다.
- 이 형식과 브랜치 번호 일치는 `.githooks/commit-msg` 훅이 검사합니다. 클론한 뒤 한 번 `git config core.hooksPath .githooks`를 실행하세요.
- 병합은 Merge commit만 씁니다: `gh pr merge <PR번호> --merge`. 병합 후 `git switch develop` → `git pull --prune`.
- `master`는 릴리스 전용입니다. `develop` → `master` 병합은 사용자가 직접 결정합니다.
- PR은 작게 유지하세요. 기능 하나, 이유 하나.

## 검증

- 작업 중: `./scripts/verify.sh quick`
- PR 전: `./scripts/verify.sh full`. 출력을 PR 설명에 첨부하세요.
- "완료했다"고 말하지 말고, 실행 결과를 보여 주세요.
- 최종 판정은 CI가 합니다. 로컬에서 통과해도 CI가 실패하면 완료가 아닙니다.
- CI 실패 자동 수정은 최대 2번까지만 시도하고, 그래도 실패하면 사용자에게 상황을 설명하세요.

## 하지 말 것

- 사용자의 명시적인 승인 없이 테스트를 삭제하거나, 비활성화하거나, 기준을 낮추지 마세요.
- `.github/workflows/`나 품질 검사 관련 파일을 바꿔야 하면, 바꾸기 전에 사용자에게 먼저 알리고 별도 PR로 올리세요.
- 비밀 정보 (비밀번호, 토큰, 키)를 코드나 커밋에 넣지 마세요. `.env` 파일의 내용을 읽거나 출력하지 마세요.
- 이 저장소는 공개 저장소입니다. 개인 정보나 다른 조직의 내부 정보를 파일, 커밋 메시지, PR 설명에 넣지 마세요.
- 요청 범위 밖의 파일을 고치거나 리팩터링하지 마세요. 필요해 보이면 제안만 하세요.
- 새 의존성, 스킬, 플러그인을 추가하기 전에 사용자에게 확인하세요.

## 주의할 동작

- `domain-modeling` 스킬은 기준에 못 미치는 ADR을 삭제할 수 있습니다. ADR을 삭제하기 전에는 반드시 사용자에게 확인하세요.

## Agent skills

### Issue tracker

이슈는 GitHub Issues(`devHHS/learning-log`)에서 `gh` CLI로 관리합니다. See `docs/agents/issue-tracker.md`.

### Domain docs

single-context: 루트의 `GLOSSARY.md`와 `docs/adr/`. See `docs/agents/domain.md`.

## 참조 문서

- 도메인 용어: `GLOSSARY.md`
- 설계 결정: `docs/adr/`
- 프로젝트 목적과 규칙: `docs/engineering/project-brief.md`

## 현재 상태

- CI(GitHub Actions)와 `scripts/verify.sh`가 있습니다. 작업 중엔 `quick`, PR 전엔 `full`을 실행하세요.

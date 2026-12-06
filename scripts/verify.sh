#!/usr/bin/env bash
# Local verification script
# 로컬 검증 스크립트
# Usage / 사용법: ./scripts/verify.sh quick|full

# Exit on error, undefined variable, or pipe failure
# 오류, 정의되지 않은 변수, 파이프 실패 시 즉시 종료
set -euo pipefail

# Move to the repository root so the script works from any directory
# 어느 위치에서 실행해도 동작하도록 저장소 루트로 이동
cd "$(dirname "$0")/.."

# Print usage to stderr and exit with failure
# 사용법을 오류 출력으로 보여 주고 실패로 종료
usage() {
    echo "Usage / 사용법: $0 quick|full" >&2
    echo "  quick  Compile + unit tests / 컴파일 + 단위 테스트" >&2
    echo "  full   Full check before a PR, same as CI / PR 전 전체 검사, CI와 동일" >&2
    exit 1
}

case "${1:-}" in
    # Quick check while working: compile + unit tests
    # 작업 중 빠른 검사: 컴파일 + 단위 테스트
    quick)
        ./mvnw -B test
        ;;
    # Full check before a PR: same as CI
    # PR 전 전체 검사: CI와 동일
    full)
        ./mvnw -B verify
        ;;
    # Anything else: show usage
    # 그 외: 사용법 출력
    *)
        usage
        ;;
esac

---
name: implement-ticket
description: 티켓을 별도 worktree에서 구현하고 검증해 PR로 올려 달라고 할 때 사용한다. "572 마저 구현해보자", "566으로 시작해", "이 티켓 구현 시작해줘"처럼 티켓 번호나 티켓을 가리키는 요청이 해당한다. 티켓의 구현 방법·순서·상태를 묻는 질문이나 티켓을 만들어 달라는 요청(to-tickets)에는 쓰지 않는다.
---

# implement-ticket

티켓의 구현과 실제 동작·코드 품질 검증을 마치고 PR을 준비합니다. 확인한 결과와 남은 항목을 PR에 적습니다. 필요한 검증이 모두 끝났으면 사람이 병합을 판단할 수 있습니다. [implement](../implement/SKILL.md)에 티켓 단계(완료 조건을 이슈에서 읽기, 선행 작업 확인, Status 관리)를 더한 스킬입니다.

시작할 때는 [공유 규칙](../agent-loop/CONTRACT.md)만 읽고, 다음 문서는 해당 작업을 할 때 읽습니다.

- Status를 바꿀 때: [트래커 규칙](../agent-loop/references/tracker.md)
- worktree를 준비하거나 커밋할 때: [작업 환경](../agent-loop/references/workspace.md)
- 완료 조건의 뜻을 확인할 때: [완료 조건 작성 기준](../agent-loop/references/ticket-criteria.md)
- 구현·검증하고 PR을 준비할 때: [구현하고 PR 준비하기](../agent-loop/references/implementation.md)
- 코드를 쓰기 전과 코드 품질을 확인할 때: 저장소의 프로젝트 코드 품질 스킬(`.agents/skills/code-quality/`)
- 검증하고 PR에 기록할 때: [검증과 기록 방법](../agent-loop/references/verification.md)
- PR 본문을 쓸 때: [write-pr](../write-pr/SKILL.md)

## 구현할 티켓과 작업 폴더 확인

- `implement-ticket <N> [--base <branch>]`는 지정한 티켓을 구현합니다. 나머지 인자는 이번 작업에 대한 추가 지시입니다.
- 티켓을 지정하지 않았으면 [후보 고르기](references/candidates.md)에 따라 목록을 보여 주고 선택받습니다. 이번 세션에서 이미 지정한 티켓을 다시 묻지 않습니다.
- 이슈와 완료 조건, 기존 PR과 브랜치를 읽습니다. 처음 구현하는 티켓인지, 기존 작업을 이어가는지 확인합니다. 기존 작업은 같은 PR과 worktree에서 이어갑니다. 다른 구현이나 리뷰가 진행 중이면 동시에 브랜치를 고치지 않습니다.
- 처음 구현할 때는 선행 티켓이 실제로 끝났고 연결된 PR도 머지됐는지 확인합니다. 아직 열려 있으면 시작하지 않습니다. 기존 작업을 이어갈 때도 새 선행 작업이 추가됐는지 확인합니다.
- 완료 조건이 모호하면 [완료 조건 작성 기준](../agent-loop/references/ticket-criteria.md)으로 뜻을 확인합니다. 본문·코멘트·연결된 PR에 아직 정해지지 않은 것이 있으면 사용자에게 묻고, 그 부분만 보류한 채 영향받지 않는 조사와 준비는 계속합니다.
- Status를 `In Progress`로 바꿉니다. 새 작업의 base는 사용자가 지정한 브랜치나 메인 체크아웃의 현재 로컬 브랜치로 정합니다. `main`이라고 가정하지 않습니다.

`SKILL_DIR`은 이 `SKILL.md`가 있는 폴더의 실제 경로로 바꿉니다. 스킬이 특정 홈 폴더에 설치돼 있다고 가정하지 않습니다.

```bash
bash "$SKILL_DIR/../agent-loop/scripts/prepare-worktree.sh" <ascii-slug> [<base>]
```

기존 작업을 이어갈 때는 PR head 브랜치에서 `agent/` 뒤를 slug로 넘기고 base를 생략합니다. 로컬 변경이나 아직 원격에 올리지 않은 커밋이 있으면 보존하고 어느 작업에서 만든 것인지 확인합니다. 기존 PR의 worktree를 원격 브랜치에 맞출 때는 작업 환경 문서의 fast-forward 규칙을 따릅니다.

## 구현하고 PR 준비하기

[구현하고 PR 준비하기](../agent-loop/references/implementation.md)를 따릅니다. 완료 조건은 이슈의 `## 완료 조건`이라 PR에 다시 적지 않고, PR 첫 줄에 `Closes`로 티켓을 연결합니다.

## Status와 남은 일

- PR과 검증 결과가 준비됐으면 Status를 `In Review`로 바꿉니다. 남은 결정·오류·충돌은 PR의 `정해야 할 것`과 `완료 조건 검증`에 적고 사용자에게 보고합니다. PR이 아직 없으면 구현을 이어가 PR부터 준비합니다.
- 남은 검증은 `verify <N>`으로 이어갈 수 있다고 안내합니다.

이슈의 완료 조건 체크박스는 바꾸지 않습니다.

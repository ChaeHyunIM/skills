# skills

Claude Code · Codex 등 코딩 에이전트가 읽는 스킬입니다.

## 스킬

### 작업 흐름

요구사항을 티켓으로 나누고, 구현·검증해 PR로 올리고, 병합하고 정리하기까지를 나눠 맡습니다.
서로를 상대 경로로 읽으므로 한 벌로 설치합니다.

| 스킬 | 하는 일 |
|---|---|
| `to-tickets` | 승인된 목표를 트래커 티켓으로 나눠 올립니다 |
| `implement` | 요구사항을 별도 worktree에서 구현·검증해 PR로 올립니다. 완료 조건을 먼저 승인받습니다 |
| `implement-ticket` | `implement`에 티켓 단계를 더합니다. 완료 조건을 이슈에서 읽고 선행 작업과 Status를 관리합니다 |
| `verify` | 남은 완료 조건을 검증하거나 다시 확인해 PR에 기록합니다. 제품 코드는 고치지 않습니다 |
| `land` | 지정한 PR에 최신 base를 반영하고 검사한 뒤 병합합니다 |
| `teardown` | 끝난 작업의 worktree·브랜치·슬롯(로컬 DB·시뮬레이터)·서버를 지웁니다 |
| `code-quality` | React·TanStack Query·PostgreSQL·Turborepo·웹 UI 코드에 맞는 기준을 고릅니다 |
| `write-pr` | PR 본문을 쓰고 전후 비교·검증 기록물을 붙입니다 |
| `agent-loop` | 위 스킬들이 함께 읽는 공유 규칙과 스크립트입니다. 직접 호출하지 않습니다 |

### 그 밖

| 스킬 | 하는 일 |
|---|---|
| `taxi` | worktree 없이 현재 브랜치에서 바로 고치고 커밋합니다. 사용자가 직접 호출할 때만 씁니다 |
| `explain` | 직전 답변에서 이해하지 못한 부분을 빠진 맥락을 채워 다시 설명합니다 |
| `reorg-commits` | 두 커밋 사이의 커밋을 관심사별로 다시 묶습니다 |
| `write-worklog` | 개발 세션을 워크로그 파일로 남깁니다 |
| `sweep-mac` | Mac 디스크에서 지워도 되는 것을 찾아 승인받고 지웁니다 |

## 구조

```
skills/<이름>/                  직접 만든 스킬. 런타임 중립이라 어느 에이전트에서도 돕니다
  SKILL.md                      스킬 본문. frontmatter 의 description 으로 호출 여부가 정해집니다
  references/                   필요할 때만 읽는 자세한 기준
  scripts/                      스킬이 실행하는 스크립트
  evals/                        스킬이 지켜야 할 상황별 기대 동작
  agents/openai.yaml            Codex 용 표시 이름과 호출 정책. Claude Code 는 읽지 않습니다
external/
  README.md                     외부 스킬의 출처·설치 명령 (파일은 포함하지 않습니다)
```

**`agent-loop`** — 작업 흐름 스킬과 `write-pr` · `code-quality` 가 `../agent-loop/…` 로 읽는 공유 규칙입니다.
SKILL.md 가 있어야 `skills` CLI 가 설치하므로 두되, 직접 호출되지 않게 막아 두었습니다.

**외부 스킬** — 타인이 작성한 스킬은 이 저장소에 포함하지 않고, `external/README.md`에 출처와 설치 명령만 기록합니다.
이 저장소의 스킬이 외부 스킬을 참조할 때는 `~/.agents/skills/<이름>/SKILL.md` 경로로 지정합니다.

**문체 문서** — 스킬에는 특정 문체 문서의 경로를 명시하지 않습니다. "사용자 지침에 지정된 문체 문서가 있으면 이를 참조한다"고만 기재합니다.
문서의 위치나 실행 환경이 바뀌어도 스킬이 영향을 받지 않게 하기 위함입니다.

## 설치

### 스킬만 쓸 때

```bash
npx skills add ChaeHyunIM/skills -g
```

갱신은 `npx skills update -g`로 합니다. 새로 생긴 스킬은 `npx skills add ChaeHyunIM/skills -g --skill <이름>` 으로 받습니다.

`--skill` 로 일부만 고를 때는 「작업 흐름」 묶음을 한 번에 받습니다. 하나라도 빠지면 남은 스킬의 링크가 깨집니다.

```bash
npx skills add ChaeHyunIM/skills -g --skill agent-loop to-tickets implement implement-ticket verify land code-quality write-pr teardown
```

### 권장 도구

스킬은 없는 도구를 새로 설치하지 않으므로 미리 깔아 두어야 합니다.

| 도구 | 쓰는 곳 | 설치 |
|---|---|---|
| `gh` (로그인까지) | `write-pr` PR 저장·기록물 첨부, `agent-loop` 규칙을 따르는 `implement` · `verify` · `land` 의 PR 확인 | `brew install gh` → `gh auth login` |
| ImageMagick | `write-pr` PR 이미지에 번호·화살표 표시 | `brew install imagemagick` |
| Node 22.18 이상 | `write-pr` 이미지 표시 스크립트와 call tree 추출(`calldiff`) | nvm 등으로 설치 |

`agent-loop` 스크립트를 고쳤으면 `cd skills/agent-loop && python3 -m unittest discover -s tests` 로 테스트합니다.

## 스킬을 새로 만들 때

`skills/<이름>/SKILL.md` 를 만들어 push 한 뒤 `npx skills add ChaeHyunIM/skills -g --skill <이름>` 으로 받습니다.
`~/.agents/skills`, `~/.claude/skills` 에 설치된 사본은 고치지 않습니다. 다음 갱신 때 덮어쓰이기 때문입니다.

위 스킬 표에도 한 줄 추가합니다.

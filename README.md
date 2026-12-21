# skills

Claude Code · Codex 등 코딩 에이전트가 읽는 스킬과 전역 지침 문서.
런타임 설정(`settings.json`, MCP, 플러그인 목록 등)은 여기 두지 않는다.

## 스킬

### 작업 흐름

요구사항을 티켓으로 나누고, 구현·검증해 PR로 올리고, 병합하고 정리하기까지를 나눠 맡는다.
서로를 상대 경로로 읽으므로 한 벌로 설치한다.

| 스킬 | 하는 일 |
|---|---|
| `to-tickets` | 승인된 목표를 트래커 티켓으로 나눠 올린다 |
| `implement` | 요구사항을 별도 worktree에서 구현·검증해 PR로 올린다. 완료 조건을 먼저 승인받는다 |
| `implement-ticket` | `implement`에 티켓 단계를 더한다. 완료 조건을 이슈에서 읽고 선행 작업과 Status를 관리한다 |
| `verify` | 남은 완료 조건을 검증하거나 다시 확인해 PR에 기록한다. 제품 코드는 고치지 않는다 |
| `land` | 지정한 PR에 최신 base를 반영하고 검사한 뒤 병합한다 |
| `teardown` | 끝난 작업의 worktree·브랜치·슬롯(로컬 DB·시뮬레이터)·서버를 지운다 |
| `code-quality` | React·TanStack Query·PostgreSQL·Turborepo·웹 UI 코드에 맞는 기준을 고른다 |
| `write-pr` | PR 본문을 쓰고 전후 비교·검증 기록물을 붙인다 |
| `agent-loop` | 위 스킬들이 함께 읽는 공유 규칙과 스크립트. 직접 호출하지 않는다 |

### 그 밖

| 스킬 | 하는 일 |
|---|---|
| `taxi` | worktree 없이 현재 브랜치에서 바로 고치고 커밋한다. 사용자가 직접 호출할 때만 쓴다 |
| `explain` | 직전 답변에서 이해하지 못한 부분을 빠진 맥락을 채워 다시 설명한다 |
| `reorg-commits` | 두 커밋 사이의 커밋을 관심사별로 다시 묶는다 |
| `write-worklog` | 개발 세션을 워크로그 파일로 남긴다 |
| `sweep-mac` | Mac 디스크에서 지워도 되는 것을 찾아 승인받고 지운다 |
| `workflow-tiering` | **Claude Code 전용.** Workflow 스크립트와 서브에이전트의 model·effort를 단계마다 정한다 |

## 구조

```
skills/<이름>/                  직접 만든 스킬, 런타임 중립 — 어느 에이전트에서도 돈다
  SKILL.md                      스킬 본문. frontmatter 의 description 으로 호출 여부가 정해진다
  references/                   필요할 때만 읽는 자세한 기준
  scripts/                      스킬이 실행하는 스크립트
  evals/                        스킬이 지켜야 할 상황별 기대 동작
  agents/openai.yaml            Codex 용 표시 이름과 호출 정책. Claude Code 는 읽지 않는다
claude/
  CLAUDE.md                     공통 지침을 불러오는 Claude Code 전역 지침
  skills/<이름>/                직접 만든 스킬, Claude Code 전용 — Workflow · Agent · Artifact 에 의존
agents/
  AGENTS.md                     Codex·Claude Code 공통 전역 지침
  SOUL.md                       채현의 말투·소통 방식 공통 원본
external/
  README.md                     받아온 스킬의 출처·설치 명령 (파일은 두지 않는다)
```

**`skills/` 와 `claude/skills/`** — Workflow · Agent · Artifact 처럼 Claude Code 에만 있는 기능을 쓰는 스킬만 `claude/skills/` 에 둔다.
`skills` CLI 는 `claude/skills/` 를 찾지 않는다. `.claude-plugin` manifest 는 두지 않는다. `skills` CLI 가 이걸 모든 에이전트에 읽는다.

**`agent-loop`** — 작업 흐름 스킬과 `write-pr` · `code-quality` 가 `../agent-loop/…` 로 읽는 공유 규칙이다.
SKILL.md 가 있어야 `skills` CLI 가 설치하므로 두되, 직접 호출되지 않게 막아 둔다.

**받아온 스킬** — 남이 만든 스킬은 여기 넣지 않고 `external/README.md` 에 출처와 설치 명령만 적는다.
이 저장소의 스킬이 받아온 스킬을 읽을 때는 `~/.agents/skills/<이름>/SKILL.md` 로 가리킨다.

**말투 문서** — `agents/SOUL.md` 는 다른 사람에게 전달할 글을 쓸 때 읽는다. `agents/AGENTS.md` 에서 연결한다.
스킬은 이 파일을 직접 가리키지 않고 "사용자 지침이 말투 문서를 지정했으면 읽는다"고만 적는다.

## 설치

### 스킬만 쓸 때

```bash
# 런타임 중립 스킬 전부
npx skills add ChaeHyunIM/skills -g

# Claude Code 전용 스킬. --copy 가 없으면 다른 에이전트에도 보인다
npx skills add https://github.com/ChaeHyunIM/skills/tree/main/claude/skills/workflow-tiering -g -a claude-code --copy
```

갱신은 `npx skills update -g`. `--skill` 로 일부만 고를 때는 「작업 흐름」 묶음을 한 번에 받는다. 하나라도 빠지면 남은 스킬의 링크가 깨진다.

```bash
npx skills add ChaeHyunIM/skills -g --skill agent-loop to-tickets implement implement-ticket verify land code-quality write-pr teardown
```

### 고쳐 쓸 때

클론한 저장소 루트에서 링크를 건다. 고친 내용이 다시 설치하지 않아도 바로 반영된다.

```bash
ln -sfn "$PWD/claude/CLAUDE.md" ~/.claude/CLAUDE.md
ln -sfn "$PWD/agents/AGENTS.md" ~/.codex/AGENTS.md

mkdir -p ~/.agents/skills ~/.claude/skills
for d in skills/*/; do
  n=$(basename "$d")
  ln -sfn "$PWD/skills/$n" ~/.agents/skills/$n
  ln -sfn ../../.agents/skills/$n ~/.claude/skills/$n
done
for d in claude/skills/*/; do
  ln -sfn "$PWD/claude/skills/$(basename "$d")" ~/.claude/skills/$(basename "$d")
done
```

`-f` 는 목적지를 말없이 지우므로 실파일이 있으면 먼저 옮겨 둔다. 받아올 스킬은 `external/README.md` 대로 설치한다.

### 권장 도구

스킬은 없는 도구를 새로 설치하지 않으므로 미리 깔아 둔다.

| 도구 | 쓰는 곳 | 설치 |
|---|---|---|
| `gh` (로그인까지) | `write-pr` PR 저장·기록물 첨부, `agent-loop` 규칙을 따르는 `implement` · `verify` · `land` 의 PR 확인 | `brew install gh` → `gh auth login` |
| ImageMagick | `write-pr` PR 이미지에 번호·화살표 표시 | `brew install imagemagick` |
| Node 22.18 이상 | `write-pr` 이미지 표시 스크립트와 call tree 추출(`calldiff`) | nvm 등으로 설치 |

`agent-loop` 스크립트를 고쳤으면 `cd skills/agent-loop && python3 -m unittest discover -s tests` 로 테스트한다.

## 스킬을 새로 만들 때

저장소 루트에서 만들고 링크한다.

```bash
mkdir -p skills/<이름>
ln -s "$PWD/skills/<이름>" ~/.agents/skills/<이름>
ln -s ../../.agents/skills/<이름> ~/.claude/skills/<이름>
```

Claude Code 전용이면 `claude/skills/<이름>/` 에 만들고 `~/.claude/skills/<이름>` 에 직접 링크한다. `~/.agents/skills` 는 거치지 않는다. 「스킬만 쓸 때」에 설치 명령을 더한다.

어느 쪽이든 위 스킬 표에 한 줄 더한다.

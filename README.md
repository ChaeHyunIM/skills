# skills

Claude Code · Codex 등 코딩 에이전트에서 사용하는 스킬입니다.

각 스킬의 작업 흐름은 [SKILL MAP](https://chaehyun.im/skill-map)에서 자세하게 확인할 수 있습니다.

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
| `write-pr` | PR 본문을 쓰고 전후 비교·검증 기록물을 붙입니다 |
| `agent-loop` | 위 스킬들이 함께 읽는 공유 규칙과 스크립트입니다. 직접 호출하지 않습니다 |

### 프로젝트 설정

프로젝트에 맞는 코드 품질 기준을 만들고 갱신하는 스킬입니다. 기준은 각 저장소의 `.agents/skills/code-quality/`에 저장합니다.
작업 흐름 스킬은 이 기준에 맞춰 코드를 작성하고 검증합니다. 기준이 없으면 프로젝트 지침과 주변 코드의 관례를 따릅니다.

| 스킬 | 하는 일 |
|---|---|
| `create-code-quality` | 저장소를 조사해 스택과 관례에 맞는 코드 품질 스킬을 만듭니다. 사용자가 직접 호출할 때만 씁니다 |
| `maintain-code-quality` | 만든 코드 품질 스킬을 현재 코드·스택과 대조해 갱신합니다. 사용자가 직접 호출할 때만 씁니다 |

두 스킬의 구성은 [pstack](https://github.com/cursor/plugins/tree/main/pstack)의 `create-verification-skill` · `maintain-verification-skill`에서 영감을 받았습니다.

### 그 밖

| 스킬 | 하는 일 |
|---|---|
| `taxi` | worktree 없이 현재 브랜치에서 바로 고치고 커밋합니다. 사용자가 직접 호출할 때만 씁니다 |
| `explain` | 직전 답변에서 이해하지 못한 부분을 빠진 맥락을 채워 다시 설명합니다 |
| `reorg-commits` | 지정한 구간의 커밋을 관심사별로 재구성해 새 브랜치에 만듭니다. 최종 코드는 바뀌지 않습니다 |
| `polish-korean` | 한국어 글을 문체 기준에 맞춰 쓰거나 다듬고, 내보내기 전에 대조합니다 |
| `write-worklog` | 개발 세션을 워크로그 파일로 남깁니다. 기본 위치는 `~/worklog`이며, [원하는 위치로 바꿀 수 있습니다](#워크로그-위치) |
| `sweep-mac` | Mac 디스크에서 지워도 되는 것을 찾아 승인받고 지웁니다 |

## 구조

```
skills/<이름>/                  직접 만든 스킬. 런타임 중립이라 어느 에이전트에서도 돕니다
  SKILL.md                      스킬 본문. frontmatter 의 description 으로 호출 여부가 정해집니다
  references/                   필요할 때만 읽는 자세한 기준
  scripts/                      스킬이 실행하는 스크립트
  agents/openai.yaml            Codex 용 표시 이름과 호출 정책. Claude Code 는 읽지 않습니다
evals/<이름>/                   스킬이 지켜야 할 상황별 기대 동작. 스킬과 함께 설치되지 않습니다
AGENTS.md                       이 저장소를 고치는 에이전트가 따르는 규칙
```

일부 스킬은 외부 스킬을 함께 읽습니다. 필요한 외부 스킬과 설치 명령은 「외부 스킬 의존성」에 있습니다.
다른 사람에게 보낼 글을 쓰는 스킬은 사용자 지침에 지정된 문체 문서가 있으면 따릅니다.

## 설치

```bash
npx skills add ChaeHyunIM/skills -g
```

갱신은 `npx skills update -g`로 합니다. 새로 생긴 스킬은 `npx skills add ChaeHyunIM/skills -g --skill <이름>` 으로 받습니다.

`--skill` 로 일부만 고를 때는 「작업 흐름」 묶음을 한 번에 받습니다. 하나라도 빠지면 남은 스킬의 링크가 깨집니다.

```bash
npx skills add ChaeHyunIM/skills -g --skill agent-loop to-tickets implement implement-ticket verify land write-pr teardown
```

> [!WARNING]
> `verify`는 Claude Code의 내장 `/verify`와 이름이 같습니다. `-g`로 설치하면 `/verify`를 입력했을 때 내장 스킬 대신 이 스킬이 실행됩니다.
>
> 프로젝트의 `.claude/skills/verify`도 실행되지 않습니다. 계속 사용하려면 `verify-<앱 이름>`처럼 다른 이름으로 바꿉니다.

### 저장소별 첫 설정

`implement` · `implement-ticket` · `land`는 대상 저장소의 `.agents/agent-loop/config`를 읽어 worktree를 준비합니다. 이 파일이 없으면 에이전트가 초안을 만들어 보여 주고, 승인받은 뒤 worktree를 준비합니다.

직접 만들려면 아래 순서로 설정합니다.

1. [config.example](skills/agent-loop/templates/config.example)을 대상 저장소의 `.agents/agent-loop/config`로 복사합니다.
2. `INSTALL_CMD`에 의존성 설치 명령을 기재합니다. 설치가 필요 없으면 비웁니다.
3. `COPY_FROM_MAIN`에 메인 체크아웃에서 복사할 생성 파일을 지정합니다. 없으면 비웁니다.
4. `.gitignore`에 `.agents/worktrees/`를 추가합니다.

### 워크로그 위치

`write-worklog`는 워크로그를 `~/worklog`에 저장합니다. 다른 위치를 쓰려면 사용자 지침(`~/.claude/CLAUDE.md`, `~/.codex/AGENTS.md` 등)에 원하는 경로를 기재합니다.

```markdown
워크로그는 `~/Documents/worklog`에 저장한다.
```

한 번만 다른 위치에 저장하려면 요청할 때 경로를 함께 지정합니다.

### 외부 스킬 의존성

아래 외부 스킬은 이 저장소에 포함하지 않으므로 따로 설치합니다.

| 외부 스킬 | 참조하는 스킬 | 없을 때 |
|---|---|---|
| `show-me` | `write-pr` | PR 본문에 넣을 다이어그램의 형식별 예시(파일 트리, mermaid 등)를 참조하지 못합니다. PR 작성은 가능합니다 |
| `create-verification-skill`, `maintain-verification-skill` | `agent-loop` | 프로젝트 검증 스킬을 직접 작성해야 합니다 |

```bash
npx skills add humanlayer/skills -g --skill show-me
npx skills add https://github.com/cursor/plugins/tree/main/pstack/skills/create-verification-skill -g
npx skills add https://github.com/cursor/plugins/tree/main/pstack/skills/maintain-verification-skill -g
```

### 권장 도구

스킬은 없는 도구를 새로 설치하지 않으므로 미리 깔아 두어야 합니다.

| 도구 | 쓰는 곳 | 설치 |
|---|---|---|
| `gh` (로그인까지) | `write-pr` PR 저장·기록물 첨부, `agent-loop` 규칙을 따르는 `implement` · `verify` · `land` 의 PR 확인 | `brew install gh` → `gh auth login` |
| ImageMagick | `write-pr` PR 이미지에 번호·화살표 표시 | `brew install imagemagick` |
| Node 22.18 이상 | `write-pr` 이미지 표시 스크립트와 call tree 추출(`calldiff`), `implement` · `verify` · `land`의 검증 기록 확인 | nvm 등으로 설치 |

## 라이선스

[MIT](LICENSE)

# skills

Claude Code · Codex 등 여러 코딩 에이전트가 읽는 글을 모은 저장소. 스킬과 전역 지침 문서다.
원래 [dotfiles](https://github.com/ChaeHyunIM/dotfiles) 안에 있었는데 떼어냈다.

가르는 기준은 **읽는 주체**다. 에이전트가 읽고 그대로 행동하는 글은 여기 오고, 런타임이
파싱해 기능을 켜고 끄는 값은 dotfiles 에 남는다. 그래서 `CLAUDE.md` 는 여기 있고
`settings.json` 은 저기 있다. 플러그인 목록·MCP 서버·테마는 에이전트에게 하는 말이 아니다.

## 구조

```
skills/                         직접 만든 스킬, 런타임 중립 — 어느 에이전트에서도 돈다
claude/
  CLAUDE.md                     공통 지침을 불러오는 Claude Code 전역 지침
  skills/                       직접 만든 스킬, Claude Code 전용 — Workflow · Agent · Artifact 에 의존
external/
  README.md                     받아온 스킬의 출처·설치 명령 (파일은 두지 않는다)
agents/
  AGENTS.md                     Codex·Claude Code 공통 전역 지침
  SOUL.md                       채현의 말투·소통 방식 공통 원본
codex/
  AGENTS.md                     기존 설치용 심볼릭 링크
```

`skills/<이름>/SKILL.md` 는 [`skills` CLI](https://github.com/vercel-labs/skills) 가 기본으로 찾는 위치다.
anthropics/skills, vercel-labs/agent-skills 같은 공개 스킬 저장소도 같은 구조를 쓴다.

**internal 과 external** — 직접 만든 스킬만 `skills/` 와 `claude/skills/` 에 둔다. 남이 만든 스킬은 파일을 들고 있지 않고
`external/README.md` 에 출처와 설치 명령만 적는다. 받은 스킬은 `skills` CLI 가 설치·갱신하고,
설치 기록(`~/.agents/.skill-lock.json`)도 그 도구 몫이다.

**`skills/` 와 `claude/skills/` 를 나누는 기준** — Workflow · Agent · Artifact 처럼 Claude Code 에만 있는 기능을 쓰면
`claude/skills/` 에 둔다. 다른 런타임에서는 돌지 않기 때문이다. 나머지는 모두 `skills/` 에 두고 여러 런타임이 같이 쓴다.
`skills` CLI 는 `claude/skills/` 를 찾지 않으므로 저장소 전체를 받아도 Claude 전용 스킬은 빠진다.
`.claude-plugin` manifest 로 나누지 않는 이유는 `skills` CLI 가 그 manifest 를 모든 에이전트에 똑같이 읽기 때문이다.

**`agent-loop`** — `to-tickets` · `implement` · `implement-ticket` · `verify` · `land` 가 `../agent-loop/…` 로 읽는 공유 규칙이다.
`skills` CLI 는 SKILL.md 가 있는 폴더만 설치하므로 `agent-loop` 에도 SKILL.md 를 두되, 직접 호출되지 않게 막아 둔다.
이 스킬들은 서로를 형제 경로로 읽으므로 한 벌로 같이 설치한다.

`agents/SOUL.md`는 다른 사람에게 전달할 글을 쓸 때 읽는 공통 문서다. Slack·DM,
이슈·PR 본문과 코멘트, 리뷰 답글, 공지, 복사해 보낼 초안에 적용한다. 별도 호출 스킬로
만들지 않고 공통 전역 지침인 `agents/AGENTS.md`에서 연결한다.
이 저장소의 스킬(`agent-loop` 계약, `write-pr`)은 이 파일을 가리키지 않고
"사용자 지침이 지정한 말투 문서가 있으면 읽는다"고만 적는다. 그래서 다른 사람은 자기 말투 문서를 전역 지침에 연결해 쓴다.
필수 양식과 사실관계를 보존하면서 말투에 적용하며, 게시 승인 규칙은 별도로 따른다.
상대 링크는 심볼릭 링크를 따라간 원본 파일 위치를 기준으로 해석한다.

이 저장소의 스킬이 받아온 스킬을 읽을 때는 상대 경로가 아니라 설치 위치 `~/.agents/skills/<이름>/SKILL.md` 로 가리킨다.
받아온 스킬은 저장소 밖에 있어서 상대 경로로는 찾을 수 없다.

## 설치

### 스킬만 쓸 때

`skills` CLI 로 받는다. 받은 스킬은 복사본이라 `npx skills update -g` 로 갱신한다.

```bash
# 런타임 중립 스킬 전부
npx skills add ChaeHyunIM/skills -g

# Claude Code 전용 스킬. --copy 로 받아야 ~/.agents/skills 를 거치지 않아 다른 에이전트에 안 보인다
npx skills add https://github.com/ChaeHyunIM/skills/tree/main/claude/skills/workflow-tiering -g -a claude-code --copy
```

`--skill` 로 일부만 고를 때는 서로를 형제 경로로 읽는 아래 묶음을 한 번에 받는다. 하나라도 빠지면 남은 스킬의 링크가 깨진다.

```bash
npx skills add ChaeHyunIM/skills -g --skill agent-loop to-tickets implement implement-ticket verify land code-quality write-pr teardown
```

### 이 저장소를 고칠 때

원하는 곳에 클론한다. 아래 명령은 클론한 경로를 `REPO` 에 넣고 쓴다. 이 맥은 `~/Desktop/skills` 다.

```bash
REPO=~/Desktop/skills
git clone https://github.com/ChaeHyunIM/skills.git "$REPO"

# 지침 문서
ln -sfn "$REPO/claude/CLAUDE.md" ~/.claude/CLAUDE.md
ln -sfn "$REPO/agents/AGENTS.md" ~/.codex/AGENTS.md

# 스킬. 저장소를 직접 가리키게 링크해 고친 내용이 다시 설치하지 않아도 바로 반영된다
mkdir -p ~/.agents/skills ~/.claude/skills
for d in "$REPO"/skills/*/; do
  n=$(basename "$d")
  ln -sfn "$REPO/skills/$n" ~/.agents/skills/$n
  ln -sfn ../../.agents/skills/$n ~/.claude/skills/$n
done
for d in "$REPO"/claude/skills/*/; do
  ln -sfn "$REPO/claude/skills/$(basename "$d")" ~/.claude/skills/$(basename "$d")
done
```

`-f` 는 목적지를 말없이 지운다. 이미 뭔가 있는 머신이라면 `ls -la` 로 먼저 본다.
심링크면 덮어써도 되고, 실파일이면 옮겨 두고 건다. 받아올 스킬은 `external/README.md` 대로 설치한다.

`npx skills add "$REPO"` 로 설치하지 않는 이유: 로컬 경로에서 받아도 복사본을 만들기 때문에 고칠 때마다 다시 설치해야 한다.
위 심링크 구성은 `skills` CLI 가 `sync` 에서 쓰는 link 방식과 같다.

이 맥은 이렇게 걸려 있다.

- `~/.agents/skills/` 는 실제 디렉터리다. 받아온 스킬은 실파일로, `skills/<이름>` 은 스킬마다 절대 경로 심링크로 들어간다.
- `~/.claude/skills/<이름>` 은 `../../.agents/skills/<이름>` 상대 심링크다. Claude 전용은 `claude/skills/<이름>` 을 직접 가리킨다.
- Codex 는 중립 스킬을 `~/.agents/skills` 에서 읽는다.

### 권장 도구

이 저장소의 스킬이 실행하는 명령줄 도구다. 스킬은 없는 도구를 새로 설치하지 않으므로 사람이 미리 깔아 둔다.

| 도구 | 쓰는 곳 | 설치 |
|---|---|---|
| `gh` (로그인까지) | `write-pr` PR 저장·기록물 첨부, `agent-loop` 검증 커밋 확인 | `brew install gh` → `gh auth login` |
| ImageMagick | `write-pr` PR 이미지에 번호·화살표 표시 | `brew install imagemagick` |
| Node | `write-pr` 이미지 표시 스크립트 | nvm 등으로 설치 |
| `pnpm` | `write-pr` call tree 추출(`calldiff`) | `brew install pnpm` |

## 스킬을 새로 만들 때

기본은 `skills/<이름>/SKILL.md` 로 만들고 `~/.agents/skills/<이름>` 에 심링크를 거는 것이다.
Claude Code 전용 기능에 기대야만 `claude/skills/` 로 보내고 `~/.claude/skills/<이름>` 에 직접 링크한다.
위 「스킬만 쓸 때」 절의 Claude 전용 설치 명령에 새 스킬 경로를 더한다.

남의 스킬을 받으면 파일을 여기 넣지 않고 `external/README.md` 에 출처와 고른 스킬을 적는다.

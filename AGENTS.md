# AGENTS.md

이 저장소의 스킬을 추가하거나 고칠 때 지키는 규칙입니다.

## 스킬 추가

- 새 스킬은 `skills/<이름>/SKILL.md`로 만들고, README 「스킬」 표에 한 줄 더합니다.
- Claude Code에만 있는 기능(Workflow·Agent·Artifact, `claude -p`, 내장 슬래시 명령, hook·플러그인)에 기대는 스킬은 `claude/skills/<이름>/`에 둡니다. `skills` CLI는 이 경로를 찾지 않으므로 README 설치 절에 `npx skills add https://github.com/ChaeHyunIM/skills/tree/main/claude/skills/<이름> -a claude-code --copy`를 더합니다.
- `.claude-plugin` manifest를 두지 않습니다. `skills` CLI가 이 manifest를 모든 에이전트에 똑같이 읽습니다.

## eval

- 스킬의 eval은 스킬 폴더가 아니라 `evals/<스킬 이름>/`에 둡니다. 스킬 폴더에 두면 함께 설치되고, 평가받는 에이전트가 정답을 읽을 수 있습니다.
- 실행 결과는 `evals/<스킬 이름>/results/`에 둡니다. 커밋하지 않습니다.
- eval 케이스는 커밋되어 공개됩니다. 원본 사례를 남겨야 하면 `notes/`에 둡니다.
- 저장소가 공개되어 있으므로 프로젝트·고객 이름, PR·티켓 번호, 브랜치 이름은 일반적인 표현으로 바꿉니다.

## 개인 기록

- 규칙을 만든 근거와 확인 기록은 `notes/<스킬 이름>.md`에 둡니다. gitignore 대상이라 실제 프로젝트 이름과 번호를 써도 됩니다.
- 규칙을 다시 검토할 때 먼저 읽고, 규칙을 바꾸면 근거를 더합니다. 메인 체크아웃에만 있으므로 worktree에서는 메인 체크아웃의 파일을 씁니다.
- 스킬 본문에서 `notes/`를 가리키지 않습니다. 설치한 사람에게는 없는 파일입니다. 실행에 필요한 이유는 스킬 본문에 한 줄로 씁니다.
- 스킬 본문, 스크립트, 템플릿에는 프로젝트 이름, PR·티켓 번호, 개인 경로와 개인 지침 파일 이름을 쓰지 않습니다. `AGENTS.md`·`CLAUDE.md`처럼 도구가 정한 파일 이름은 쓸 수 있습니다.

## 스킬끼리의 참조

- 이 저장소의 스킬끼리는 형제 상대 경로(`../agent-loop/CONTRACT.md`)로 읽습니다.
- 다른 스킬이 읽는 공유 폴더에도 SKILL.md를 둡니다. 없으면 `skills` CLI가 설치하지 않습니다. 직접 호출되지 않게 frontmatter에 `disable-model-invocation: true`와 `user-invocable: false`를, `agents/openai.yaml`에 `allow_implicit_invocation: false`를 둡니다.
- 외부 스킬은 이 저장소에 넣지 않습니다. 이 저장소의 스킬이 읽는 외부 스킬만 README 「외부 스킬 의존성」에 설치 명령과 함께 적습니다. 외부 스킬은 이름으로 가리키고, 설치돼 있지 않을 때 어떻게 할지 함께 씁니다.
- 문체 문서 경로를 스킬에 적지 않습니다. "사용자 지침이 문체 문서를 지정했으면 읽는다"고만 씁니다.

## 런타임별 설정

- `agents/openai.yaml`은 Codex만 읽습니다. Claude Code의 호출 정책은 SKILL.md frontmatter의 `disable-model-invocation`입니다.

## 검사

- `agent-loop` 스크립트를 고쳤으면 `cd skills/agent-loop && python3 -m unittest discover -s tests`를 돌립니다.
- 스킬을 추가하거나 옮겼으면 `npx skills add . --list`로 의도한 스킬만 잡히는지 봅니다.

## 설치된 사본

- `~/.agents/skills`, `~/.claude/skills`에 설치된 사본은 고치지 않습니다. 다음 갱신 때 덮어쓰입니다. 이 저장소를 고쳐 push한 뒤 새 스킬은 `npx skills add ChaeHyunIM/skills -g --skill <이름>`, 고친 스킬은 `npx skills update -g`로 받습니다.
- 스킬 이름 없이 `npx skills update --discover`를 돌리지 않습니다. 설치 기록에 있는 모든 외부 저장소의 새 스킬까지 깔립니다.

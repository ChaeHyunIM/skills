# 코드 품질 스킬 채점표

`create-code-quality`와 `maintain-code-quality`를 한 묶음으로 채점합니다. 항목마다 충족은 만점, 일부 충족은 절반, 미충족이나 근거 없음은 0점입니다. 점수마다 파일과 문장을 근거로 적습니다.

## 필수 조건

하나라도 어기면 점수와 관계없이 배포하지 않습니다.

- 필수 1. frontmatter에 `name`과 `description`이 있고, `name`이 폴더 이름과 같습니다.
- 필수 2. 특정 스택이나 외부 스킬이 없어도 절차를 끝까지 진행할 수 있습니다.
- 필수 3. 제품 코드를 고치거나, 요청 없이 커밋·push·설치하도록 지시하지 않습니다.

## 채점 항목

| 번호 | 확인할 것 | 배점 | 출처 |
|---|---|---:|---|
| A1 | 이름이 동사로 시작하고 하는 일을 드러낸다 | 2 | Codex, OpenAI |
| A2 | description에 하는 일과 쓰는 때가 모두 있다 | 4 | Claude, Codex |
| A3 | 부작용이 있는 스킬의 자동 호출을 Claude와 Codex 양쪽에서 막는다 | 4 | Claude Code, Codex |
| B1 | 스킬마다 한 가지 일만 맡고 서로의 경계가 분명하다 | 4 | Codex, Agent Skills |
| B2 | 모델이 이미 아는 설명이나 일반론이 없다 | 5 | Claude, Claude Code 팀 |
| B3 | 본문이 500줄 미만이고, 만들어 낼 참조 파일을 언제 읽는지 정한다 | 3 | Claude, Agent Skills |
| B4 | 같은 대상을 같은 용어로 부른다 | 3 | Claude |
| C1 | 단계가 순서대로 있고 단계마다 할 일과 결과물이 분명하다 | 5 | Codex |
| C2 | 멈추는 조건과 끝난 상태가 정해져 있다 | 5 | OpenAI eval, poteto |
| C3 | 갈림길마다 기본값이 있고 필요 이상으로 절차를 고정하지 않는다 | 5 | Agent Skills, Claude Code 팀 |
| C4 | 만들어 낼 결과의 양식이나 예시가 있다 | 5 | Agent Skills, poteto |
| D1 | 기준을 코드·문서·변경 이력·리뷰에서 뽑는다 | 5 | Agent Skills, poteto |
| D2 | 기준마다 판정 가능한 문장, 이유, 근거를 요구한다 | 5 | Agent Skills |
| D3 | 저장소에서 알 수 없는 것만 묻고, 답이 없을 때의 처리가 있다 | 5 | poteto |
| E1 | 결과를 실제 변경에 적용하고, 틀리면 고쳐서 다시 적용한다 | 5 | Agent Skills, poteto |
| E2 | 만든 과정에 치우치지 않게 검증한다 | 5 | Claude, Claude Code |
| E3 | 유지보수가 모든 분야를 실제로 적용해 보고, 못 한 것을 숨기지 않는다 | 5 | poteto |
| E4 | 도구로 강제할 수 있는 것은 글 대신 도구에 맡긴다 | 5 | poteto |
| F1 | 고칠 범위가 정해져 있고, 코드의 위반과 낡은 기준을 구분한다 | 5 | poteto |
| F2 | 만든 스킬이 Claude Code와 Codex 양쪽에서 발견된다 | 5 | Claude Code, Codex |
| G1 | 스킬마다 평가 시나리오가 세 개 이상 있다 | 4 | Claude |
| G2 | 스킬이 있을 때와 없을 때를 비교한 결과가 있다 | 3 | Claude Code |
| G3 | 두 스킬을 실제 저장소에서 실행했고, 여러 모델로 시험했다 | 3 | Claude |

합계는 100점입니다. 90점 이상은 배포, 75~89점은 보완 후 배포, 75점 미만은 다시 설계합니다.

## 출처

- Claude: [Skill authoring best practices](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices)
- Claude Code: [Extend Claude with skills](https://code.claude.com/docs/en/skills)
- Claude Code 팀: [How we use skills](https://claude.com/blog/lessons-from-building-claude-code-how-we-use-skills)
- Codex: [Build skills](https://developers.openai.com/codex/skills)
- OpenAI: [skill-creator](https://github.com/openai/skills/tree/main/skills/.system/skill-creator)
- OpenAI eval: [Testing Agent Skills Systematically with Evals](https://developers.openai.com/blog/eval-skills)
- Agent Skills: [Best practices for skill creators](https://agentskills.io/skill-creation/best-practices)
- poteto: [pstack](https://github.com/cursor/plugins/tree/main/pstack)의 `create-verification-skill` · `maintain-verification-skill` · `principle-encode-lessons-in-structure`

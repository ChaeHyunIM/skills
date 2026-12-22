# polish-korean eval

사용자가 실제로 문체를 지적한 사례로 만든 eval입니다. 저장소가 공개되어 있어 회사·고객 이름과 내부 구조는 일반적인 표현으로 바꿨습니다.

| 파일 | 내용 |
|---|---|
| `evals.json` | 프롬프트 12개, 정답 예시, 판정 문장 44개 |
| `trigger-queries.json` | 호출되어야 하는 요청 10개와 호출되면 안 되는 요청 10개 |

형식은 [skill-creator](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/skill-creator)와 [agentskills.io](https://agentskills.io/skill-creation/evaluating-skills)의 `evals.json`을 따릅니다.

## 실행 기준

- 사례마다 새 세션에서 스킬이 있을 때와 없을 때를 3회씩 실행합니다. 전역 지침에 같은 문체 규칙이 있으면 비교가 흐려지므로 사용자 설정을 읽지 않게 합니다.
- 정답 예시는 여러 정답 가운데 하나입니다. 문구가 달라도 판정 문장을 충족하면 통과입니다.
- 판정할 수 없으면 통과로 처리하지 않고 미정으로 남깁니다.
- 점수를 보기 전에 실패한 출력과 채점 근거를 직접 읽습니다. 모든 실행에서 실패하는 문장은 eval이 잘못됐는지부터 확인합니다.
- 양쪽에서 모두 통과하는 7·9·11·12번은 뜻과 말투가 훼손되지 않는지 보는 회귀 검사입니다. 스킬의 효과를 보여 주지는 않습니다.

기준의 출처: [Skill authoring best practices](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices), [Demystifying evals for AI agents](https://www.anthropic.com/engineering/demystifying-evals-for-ai-agents), [Claude Code skills](https://code.claude.com/docs/en/skills)

## 최근 결과

2026-12-22, 실행과 채점 모두 Sonnet, 3회씩입니다.

| 조건 | 통과 |
|---|---|
| 스킬 있음 | 131/132 |
| 스킬 없음 | 108/132 |

- 차이가 큰 사례는 1번(한자어 동사), 5번(문장 나누기), 6번(피동), 10번(결론 먼저)입니다.
- 8번의 사실 오류 지적은 스킬이 있어도 3회 중 1회 실패했습니다.
- 11·12번은 이 결과를 측정한 뒤 수치와 소재를 바꿨습니다. 바꾼 문구로는 아직 실행하지 않았습니다.
- `trigger-queries.json`은 아직 실행하지 않았습니다. Haiku와 Opus로도 실행하지 않았습니다.

## 제외한 기준

"~를 통해"는 번역투 예시에서 제외했습니다. 2026-08-20 조사에서 번역하지 않은 한국어 글에 더 많이 쓰인다는 결과가 나왔습니다.

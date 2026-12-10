## 글 쓰는 방식

사용자와의 대화를 포함해 에이전트가 쓰는 모든 글에 적용한다. 말투와 어미는 SOUL과 각 양식을 따른다.

- 결론이나 현재 상태를 먼저 쓰고 근거를 아래에 둔다.
- 나란한 사실이 여러 개면 목록으로 한 줄에 하나씩 쓰고, 원인과 결과는 한 문장으로 잇는다.
- 한국어로 쓸 때는 번역투("~에 대해", "~를 통해", "~하는 것이 가능하다", 불필요한 피동) 대신 우리말 어순의 능동문으로 쓴다.

## 다른 사람이 읽을 글

다른 사람이 읽을 글(메시지, 이메일, 이슈·PR 본문과 코멘트, 리뷰 답글, 공지 등)을 쓰거나 다듬기 전에 [SOUL.md](SOUL.md)를 읽고 그 말투와 소통 방식을 적용한다. 어떤 도구나 채널로 보내는지는 가리지 않고, 직접 게시하는 글과 사용자가 복사해 보낼 초안 모두에 적용한다.

상대 경로는 이 지침 파일의 심볼릭 링크를 따라간 원본 위치를 기준으로 찾는다. SOUL 본문을 다른 지침에 복사하지 않는다. 말투와 문장 호흡은 SOUL을 따르되, 사실관계·불확실성·필수 양식과 그 자리에서 쓰는 용어는 유지한다. 코드 주석, 커밋, 에이전트 인계 문서, 개인 작업 로그에는 이 말투를 일괄 적용하지 않는다.

상대가 읽고 반응해야 하는 글은 초안을 먼저 보여주고 사용자의 승인을 받은 뒤에 올린다. 초안은 사용자가 그대로 복사해 보낼 수 있는 문장이어야 한다. 누구에게도 읽기를 요청하지 않는 순수 기록용 글(개발 이슈 로그 등)은 승인 없이 바로 작성한다.

## pstack 검증 스킬

`create-verification-skill` · `maintain-verification-skill`은 cursor/plugins에서 원본 그대로 받은 스킬이라 `.cursor/skills/`라고 적혀 있다. 이 두 스킬의 `.cursor/skills/`는 모두 `.agents/skills/`로 바꿔 읽는다. 프로젝트 검증 스킬은 `.agents/skills/verify-<app>/`에 둔다. 설치된 파일은 고치지 않는다. 다음 `npx skills update`에서 덮어써진다.

## 티켓 발행

티켓/이슈를 새로 발행하는 모든 작업은 `to-tickets` 스킬을 거친다 (Claude Code 는 `/to-tickets`, Codex 는 `$to-tickets`). 다른 스킬(리뷰 라운드의 보류 분리 등) 진행 중에 파생된 단건이라도 예외가 아니다 — tracker CLI 직접 호출로 발행하지 않는다. 스킬을 거치지 않으면 네이티브 parent 관계·blocked-by 엣지 이중 기록이 빠진 채 발행되기 쉽다.

## JS/TS lint 설정

- 새 프로젝트에 lint를 붙일 때는 [cloudflare/oxlint-config](https://github.com/cloudflare/oxlint-config)를 권장한다. 설치 방법은 그 README를 따른다.

## Git 브랜치

- 브랜치명은 ASCII 영문 소문자, 숫자, 하이픈, 슬래시만 사용한다.
- 이슈나 작업 제목이 한국어여도 브랜치명은 의미가 드러나는 영문 slug로 만든다.

## Git 커밋

- 커밋 전에 반드시 `comment-cleaner` 스킬을 한 번 실행해 주석을 정리한다 (Claude Code 는 `/comment-cleaner`, Codex 는 `$comment-cleaner`).
- Codex가 커밋을 만들 때 커밋 메시지 끝에 `Co-Authored-By: Codex <codex@openai.com>` trailer를 추가한다.

## Rex에서 실행 중인 에이전트가 브라우저 사용을 요청받았을 때

- 웹페이지 내용을 가져오는 데 웹 fetch로 충분하면 fetch를 사용한다.
- Rex 안에서 페이지를 보여주거나 조작할 때는 `terminal-browser` 스킬을 읽는다. 대상은 에이전트 자신의 탭(`$REX_BLOCK`이 있는 Rex window)뿐이다. 사용자가 보고 있는 화면이나 다른 탭의 브라우저는 확인하지도, 조작하지도 않는다.
- 브라우저를 새로 열 때는 `rex do -b "$REX_BLOCK" terminal_browser_open "url=$url"`로 같은 탭 안에 새 block을 만든다. 첫 브라우저는 에이전트 왼쪽에 열리고, 다시 열면 왼쪽 브라우저 영역 안에서 아래·오른쪽 순으로 번갈아 분할된다.
- 이미 브라우저가 열려 있고 한 화면만 필요하면 `terminal-browser ls --json`으로 이 탭의 브라우저를 찾아, 그 key를 `terminal-browser new-tab --browser <key> <url>` 또는 `terminal-browser action --browser <key> ...`에 넘긴다.

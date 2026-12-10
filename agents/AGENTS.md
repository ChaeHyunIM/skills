## 다른 사람에게 전달할 글은 SOUL을 참고한다

Slack 메시지·DM, Linear·GitHub 이슈와 PR의 본문·코멘트, 리뷰 답글, 공지처럼 다른 사람에게 전달할 글을 작성하거나 다듬기 전에 [SOUL.md](SOUL.md)를 읽고 채현의 말투와 소통 방식을 적용한다. 실제 게시뿐 아니라 사용자가 복사해 보낼 초안에도 적용하며, 태그 유무로 적용 여부를 나누지 않는다. 전용 스킬 없이 도구로 직접 작성할 때도 같다.

상대 경로는 이 지침 파일의 심볼릭 링크를 따라간 원본 위치를 기준으로 찾는다. SOUL 본문을 다른 지침에 복사하지 않는다. 말투와 문장 호흡은 SOUL을 따르되, 사실관계·불확실성·필수 양식과 프로젝트 용어는 유지한다. 코드 주석, 커밋, 에이전트 인계 문서, 개인 작업 로그에는 이 말투를 일괄 적용하지 않는다.

SOUL을 참고하는 것은 게시 승인이 아니다. 게시 여부는 아래 승인 규칙과 현재 사용자의 지시를 따른다.

## 글 쓰는 방식

사용자와의 대화를 포함해 에이전트가 쓰는 모든 글에 적용한다. 말투와 어미는 SOUL과 각 양식을 따른다.

- 결론이나 현재 상태를 먼저 쓰고 근거를 아래에 둔다.
- 나란한 사실이 여러 개면 목록으로 한 줄에 하나씩 쓰고, 원인과 결과는 한 문장으로 잇는다.
- 한국어로 쓸 때는 번역투("~에 대해", "~를 통해", "~하는 것이 가능하다", 불필요한 피동) 대신 우리말 어순의 능동문으로 쓴다.

## pstack 검증 스킬

`create-verification-skill` · `maintain-verification-skill`은 cursor/plugins에서 원본 그대로 받은 스킬이라 `.cursor/skills/`라고 적혀 있다. 이 두 스킬의 `.cursor/skills/`는 모두 `.agents/skills/`로 바꿔 읽는다. 프로젝트 검증 스킬은 `.agents/skills/verify-<app>/`에 둔다. 설치된 파일은 고치지 않는다. 다음 `npx skills update`에서 덮어써진다.

## 사람이 읽는 코멘트는 승인받고 올린다

**팀원이 최소 1명 태그되어 읽어야 하는 글이면** — Linear 이슈 코멘트, PR 코멘트, Slack 메시지 무엇이든 — 에이전트가 직접 게시하지 않는다. 초안만 내놓고 사람의 승인을 받은 뒤에 올린다.

초안은 짧고 압축적으로, 사람이 말하듯 쓴다. 사용자가 그 문장을 그대로 복사해 쓸 수 없으면 실패한 초안이다. AI 가 쓴 티가 나는 긴 설명·라벨 나열·과잉 친절은 읽는 사람에게 해독 비용만 남긴다.

사람 태그 없이 순수 기록용으로 남기는 개발 이슈 로그는 예외 — 에이전트가 그냥 작성해도 된다.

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

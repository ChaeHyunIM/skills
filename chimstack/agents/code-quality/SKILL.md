---
name: code-quality
description: React·TanStack Query·PostgreSQL·Turborepo·웹 UI 코드를 작성하기 전과 리뷰할 때, 스택에 맞는 기준을 고르기 위해 사용한다. React 코드에서는 다른 React 스킬보다 먼저 읽는다.
---

# code-quality

다루는 코드가 걸치는 분야를 보고, 프로젝트가 쓰는 스택에 맞는 기준을 읽어 적용한다.

- **코드를 작성하기 전**: 해당 기준을 읽고 그에 맞춰 구조를 잡는다.
- **코드를 검토할 때**: 같은 기준으로 변경 코드를 확인하고 결과를 기록한다.

## 순서

1. **다루는 코드의 분야를 정한다.** 작성할 코드나 diff가 「분야별 기준」의 어느 분야에 걸치는지 본다. 여러 분야에 걸칠 수 있다.
2. **프로젝트의 스택을 확인한다.** 그 코드가 속한 패키지의 의존성과 설정 파일을 본다. 표에서 「스택」이 맞는 행만 적용한다.
3. **표에 없는 스택을 찾는다.** 「표에 없는 스택」에 따라 세션의 스킬에서 더 고른다.
4. **프로젝트가 정한 기준을 더한다.** 「프로젝트가 정한 기준」을 따른다.
5. **고른 기준을 읽고 적용한다.** 스킬이 요구하는 선행 스킬도 읽는다. 참고 문서는 다루는 코드에 필요한 부분만 읽는다. 설치·배포 같은 별도 작업 절차는 시작하지 않는다.

## 분야별 기준

프로젝트에 그 스택이 있을 때만 해당 기준을 참고한다. 링크로 적힌 기준은 이 스킬 안에 있는 문서이고, 이름만 적힌 기준은 따로 설치된 스킬이다.

### 프런트엔드

| 스택 | 다루는 코드 | 기준 |
|---|---|---|
| React (`react` 의존성) | 컴포넌트·훅 | [React 기준](references/react/react.md) |
| React + TypeScript | 컴포넌트 props 타입 | `narrow-react-prop-types` |
| TanStack Query (`@tanstack/react-query` 의존성) | 조회·캐시·mutation·낙관적 갱신 | [TanStack 기준](references/tanstack/tanstack.md) |
| TanStack Router·Start 등 그 밖의 `@tanstack/*` | 해당 라이브러리를 쓰는 코드 | [TanStack 기준](references/tanstack/tanstack.md) |
| 브라우저에서 도는 웹 UI | HTML·CSS·브라우저 API | `modern-web-guidance` |
| 브라우저에서 도는 웹 UI | 폼·키보드 조작·접근성·인터랙션 | `web-design-guidelines` |
| 브라우저에서 도는 React 웹 UI | 렌더링·번들·데이터 로딩 성능 | `vercel-react-best-practices` |

`narrow-react-prop-types`는 다루는 컴포넌트의 props 타입에 판단 기준만 적용한다. 그 스킬의 CI 설정과 응답 양식은 따르지 않는다.

`vercel-react-best-practices`는 성능 규칙이다. 메모이제이션이나 버전별 API에서 React 기준과 다르게 말하면 React 기준을 따른다. Next.js 전용 규칙은 Next.js 프로젝트에만 적용한다.

### 데이터베이스

| 스택 | 다루는 코드 | 기준 |
|---|---|---|
| PostgreSQL | 스키마·쿼리·트랜잭션 | `postgres` |

### 빌드·저장소 구조

| 스택 | 다루는 코드 | 기준 |
|---|---|---|
| Turborepo (`turbo.json`) | 태스크·캐시·환경변수·패키지 경계 | `turborepo` |

## 표에 없는 스택

표는 자주 쓰는 스택만 담는다. 현재 세션에서 사용 가능한 스킬의 이름과 description을 살펴, 프로젝트의 스택·설정과 다루는 코드에 해당하는 전문 스킬을 더 고른다. 라이브러리뿐 아니라 코드에 사용된 패턴도 선택 근거로 삼는다.

## 프로젝트가 정한 기준

프로젝트 지침(`AGENTS.md`, `CLAUDE.md`)이 특정 코드에 읽을 스킬이나 문서를 정해 두었으면 함께 적용한다. 표와 겹치면 프로젝트 지침을 따른다.

## 스킬을 찾는 곳

이름만 적힌 기준은 스킬 이름으로 찾는다. 프로젝트의 `.agents/skills/<이름>/SKILL.md`를 먼저 보고, 없으면 `~/.agents/skills/<이름>/SKILL.md`를 본다.

스택은 맞는데 스킬이 어디에도 없으면 건너뛴다. 검토 중이면 기록에 그 스킬을 적용하지 못했다고 적는다. 스킬을 설치하지 않는다.

## 기록

검토 결과는 PR `## 완료 조건 검증` 끝의 `### 코드 품질`에 적는다. 양식은 [검증과 기록 방법](../agent-loop/references/verification.md)의 「코드 품질 소절」. 작성 전에 기준을 읽은 것은 기록하지 않는다.

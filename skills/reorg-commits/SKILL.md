---
name: reorg-commits
description: 두 해시 사이의 커밋을 관심사별로 다시 묶거나, 나누거나, 정리해 달라고 할 때 사용한다 (커밋 재구성).
---

# reorg-commits

지정한 구간의 커밋을 관심사별로 묶어 다시 만듭니다.

**입력**: `<start-hash> <end-hash>` (인자 또는 사용자 요청에서 확인합니다)

## 순서

### 1. 입력 확인

```bash
git cat-file -t <start> && git cat-file -t <end>
git merge-base --is-ancestor <start> <end>
git log --merges --oneline <start>^..<end>
```

- 두 해시가 모두 존재하는지 확인합니다.
- `<start>`가 `<end>`의 ancestor인지 확인합니다. 아니면 **중단**하고 "start가 end의 ancestor가 아닙니다. 해시 순서를 확인해주세요."라고 알립니다.
- merge commit이 있으면 **중단**하고 "커밋 범위에 merge commit이 포함되어 있습니다. 선형 이력만 지원합니다."라고 알립니다.

### 2. worktree 생성

사용자의 현재 체크아웃을 전환하거나 수정하지 않고, git 명령으로 worktree를 직접 생성합니다.

```bash
REORG_BRANCH="reorg/$(git branch --show-current)-$(date +%Y%m%d%H%M%S)"
WORKTREE_DIR=".agents/worktrees/${REORG_BRANCH//\//-}"
git worktree add "$WORKTREE_DIR" -b "$REORG_BRANCH" <start>^
```

이후의 모든 git 작업에는 `-C "$WORKTREE_DIR"`를 사용합니다.

### 3. 분석

`git diff --name-status <start>^..<end>`와 `git log --oneline --name-only <start>^..<end>`를 실행해 `{ file -> changeType, touchedInCommits[] }`를 구성합니다.

[references/algorithm.md](references/algorithm.md)에 따라 파일마다 관심사 그룹을 정하고, 아래 형식으로 그룹 구성안을 작성합니다.

```
Group 1: feat(db): <설명>
  - packages/db/src/schema/foo.ts (M)
  - packages/db/src/schema/bar.ts (A)

Group 2: feat(web): <설명>
  - apps/web/src/components/Foo.tsx (M)
  - apps/web/src/app/bar/page.tsx (A)
```

### 4. 제시하고 확인받기

실행 중인 런타임의 일반적인 질문 방식으로 그룹 구성안을 제시하고 확인을 요청합니다. 사용자가 답할 때까지 멈춥니다. 구성안에는 다음을 포함합니다.

- 그룹 이름 (아래 커밋 메시지 규칙을 따릅니다)
- 그룹별 파일과 변경 유형
- 커밋 순서 (의존 관계의 아래쪽부터)

사용자는 승인하거나 중단할 수 있습니다. 그룹을 바꾸려면 중단한 뒤 원하는 방향을 함께 지정해 다시 호출합니다.

### 5. 다시 커밋

worktree에 최종 상태를 적용하고 그룹별로 다시 커밋합니다.

```bash
# 최종 상태 적용 (추가·수정·삭제를 모두 올바르게 처리)
git -C "$WORKTREE_DIR" read-tree -m -u <start>^ <end>
git -C "$WORKTREE_DIR" reset HEAD
```

그다음 순서대로 그룹마다 실행합니다.

```bash
# 추가·수정한 파일
git -C "$WORKTREE_DIR" add <files-in-group>
# 삭제한 파일
git -C "$WORKTREE_DIR" rm <deleted-files-in-group>
# 커밋
git -C "$WORKTREE_DIR" commit -m "<commit message>"
```

커밋 메시지는 저장소의 규칙을 따릅니다. 규칙이 없으면 한국어 Conventional Commits를 사용합니다.

### 6. 검증 (필수 통과)

```bash
git diff <new-HEAD-in-worktree> <end>
```

**출력이 반드시 비어 있어야 합니다.** 차이가 있으면 중단하고 그 내용을 보고합니다. 이때 원인을 조사할 수 있도록 worktree를 정리하지 않고 보존합니다.

### 7. 보고

다음을 출력합니다.

- 브랜치 이름
- worktree 경로
- 새 커밋 로그 (`git log --oneline`)
- 안내 명령

```bash
# 재정립된 브랜치 확인
git log --oneline $REORG_BRANCH

# 현재 작업 위로 올리기 (새 작업이 end commit 이후에 있는 경우)
git rebase --onto $REORG_BRANCH <end> HEAD

# worktree 정리
git worktree remove "$WORKTREE_DIR"
```

## 제약

- **파일 단위로만 묶습니다** (v1). 파일 하나는 그룹 하나에만 속합니다.
- **구간에 merge commit이 없어야 합니다.** 있으면 거부하고 알립니다.
- **조상 관계가 필요합니다.** start는 end의 ancestor여야 합니다.
- **최종 tree가 같아야 합니다.** 최종 tree는 원래 end 커밋과 정확히 일치해야 합니다.
- **현재 체크아웃을 변경하지 않습니다.** 재구성은 `git worktree add`로 직접 생성한 별도 worktree에서 합니다.
- **커밋 메시지는 저장소의 규칙을 따릅니다.** 규칙이 없으면 한국어 Conventional Commits를 사용합니다.

## 그룹 기준

분류 기준, 병합 규칙, 커밋 순서, 예외 상황은 [references/algorithm.md](references/algorithm.md)를 참조합니다.

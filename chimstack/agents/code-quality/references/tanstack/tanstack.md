# TanStack

Take TanStack guidance from the official docs, read through the CLI at the time you write or review the code. This file only says how to look it up and which pages to open.

## Look It Up

Match the docs to the installed major version: check `package.json` of the package that owns the code (and the workspace catalog in a monorepo).

Run `@tanstack/cli` with any package runner available.

```bash
export TANSTACK_CLI_TELEMETRY_DISABLED=1
bunx @tanstack/cli@latest doc <library> <path>                       # read one page
bunx @tanstack/cli@latest search-docs "<terms>" --library <library> --framework react --json
bunx @tanstack/cli@latest libraries --json                           # library IDs
```

- For an older major, add `--docs-version v4` (or the matching `v<major>`) to `doc`. `latest` is the default.
- `search-docs` returns titles and URLs only. Read the page with `doc`: the path is the URL after `/docs/`, without the `#...` anchor.

If the docs cannot be fetched with any runner, say in the review record that the TanStack criteria were not applied.

## TanStack Query Pages

Open every row that matches the code being written or reviewed: `doc query framework/react/guides/<page>`.

| Code in front of you | `<page>` |
|---|---|
| Any query | `important-defaults`, `query-keys` |
| Sharing keys and functions across call sites | `query-options` |
| `staleTime`, `gcTime`, cache lifetime | `caching` |
| Mutation | `mutations`, `invalidations-from-mutations`, `query-invalidation` |
| Writing a mutation response into the cache | `updates-from-mutation-responses` |
| Optimistic update and rollback | `optimistic-updates`, `query-cancellation` |
| Prefetching, sequential requests | `prefetching`, `request-waterfalls` |
| Server rendering, hydration | `ssr`, `advanced-ssr` |
| Paginated or infinite list | `paginated-queries`, `infinite-queries` |
| Rerender cost, `select` | `render-optimizations` |

## Router, Start, and Other Libraries

Find the page with `search-docs --library router` (or `start`, `table`, `form`, `virtual`), then read it with `doc`.

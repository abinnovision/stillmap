# stillmap

Server-side map rendering for TypeScript with a React-shaped API.

The design and its rationale live in `.superpowers/specs/`, which is deliberately
not committed: it records how the code came to be, not how to use it. If you have
a copy locally, read it before changing any public type. If you do not, the rules
below are the parts that must hold regardless.

## Layout

| Path                | Contents                                                        |
| ------------------- | --------------------------------------------------------------- |
| `packages/core`     | Engine. No React, no native dependency. Owns every shared type. |
| `packages/sources`  | Tile sources and schema adapters.                               |
| `packages/react`    | JSX declaration API and `renderMap()`.                          |
| `packages/serve`    | HTTP surface: caching, signed URLs, `Request` to `Response`.    |
| `packages/styles`   | Ready-made styles and their palettes. JSX only.                 |
| `packages/cli`      | `stillmap dev`, the preview server. Bundles with esbuild.       |
| `packages/tsconfig` | Private shared TypeScript base. Never published.                |
| `examples/basic`    | Runnable example and golden-image regression suite.             |
| `examples/nextjs`   | Next.js app serving cached renders over HTTP.                   |

Dependencies run one way only. `cli`, `serve` and `styles` all sit on top of
`react`, which sits on `sources`, which sits on `core`. Nothing below ever
imports something above it, and the three top packages never import each other.
`serve` in particular depends on no web framework: it is Web `Request` in,
`Response` out, so a framework adapter would be a wrapper around a one-liner.

## Commands

| Command                                       | Effect                              |
| --------------------------------------------- | ----------------------------------- |
| `yarn install`                                | Install. Never use npm or pnpm.     |
| `yarn build`                                  | Build every package through turbo.  |
| `yarn check`                                  | Format, lint, and typecheck.        |
| `yarn fix`                                    | Auto-fix formatting and lint.       |
| `yarn test-unit`                              | Every unit test, with coverage.     |
| `yarn workspace @stillmap/core run test-unit` | One package only.                   |
| `yarn bench`                                  | Run the core benchmarks.            |
| `yarn bench:baseline`                         | Save a local benchmark baseline.    |
| `yarn bench:compare`                          | Compare benchmarks to the baseline. |
| `yarn bench:memory`                           | Print heap and RSS over 50 renders. |

Benchmark baselines are per-machine and gitignored, one file per case under
`packages/core/bench/.baseline/`. The bench fixtures only cover the z13 Hamburg
tiles, so most of the dense canvas is empty on purpose.

`mise run setup-dev` sets up a checkout: it installs the tools pinned in
`.config/mise.toml` (yarn follows `packageManager`), the dependencies and the
git hooks in `.config/hk.pkl`, then builds the packages. `yarn start:dev` runs
`examples/nextjs`.

## Rules

- ESM only. Every package sets `"type": "module"`.
- Relative imports inside `packages/*` carry a `.js` extension, because `module`
  is `nodenext`. `examples/*` is the exception: it runs straight from source
  under Node's type stripping, which resolves specifiers literally, so it sets
  `allowImportingTsExtensions` and imports `.ts`. `examples/nextjs` is a further
  exception in the other direction: it runs under a bundler rather than type
  stripping, so it uses `moduleResolution: "bundler"`, `jsx: "preserve"`, and
  extensionless imports. Every strictness flag in the shared base still applies.
- The shared base sets `"types": ["node"]` explicitly. TypeScript 6 does not
  auto-discover `@types` hoisted to the workspace root, and naming the types
  keeps the ambient surface deterministic. Every package lists `@types/node`.
- Tabs, 80 columns. Prettier is authoritative; run `yarn fix` rather than
  arguing with it.
- Conventional Commits. Never add `Co-Authored-By` trailers or mention tooling in
  commit messages or pull request bodies. The `commit-msg` hook in
  `.config/hk.pkl` checks the format.
- Public types are `readonly` throughout and live in `@stillmap/core`.
  Discriminated unions use a `kind` field.
- No enums. `isolatedModules` is on and enums do not tree-shake.
- Attribution is structural. There is no way to disable it, and no API should
  ever add one.
- Fonts are passed as file paths, never buffers: resvg's musl build accepts
  `fontBuffers` and silently ignores them.
- Never add a network call to a unit test. Tile fixtures live in
  `packages/core/test/fixtures/`.
- `.yarnrc.yml` pins the `abinnovision` scope to npmjs.org. That entry is about
  consuming the shared config packages, not publishing; removing it breaks
  `yarn install` for anyone whose global yarnrc routes the scope elsewhere.

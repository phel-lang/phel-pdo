# phel-pdo

PDO wrapper for [Phel](https://phel-lang.org), in pure Phel. It wraps `\PDO` and `\PDOStatement`, so callers never touch PHP interop.

## Layout

```
src/pdo.phel             connection side of the public API, both structs, the loader
src/pdo/statement.phel   statement side, starts with (in-ns phel.pdo)
tests/pdo_test.phel      one deftest per behavior; sqlite by default, other drivers through PHEL_PDO_DSN
bench/                   reproducible performance numbers
docs/                    user docs; docs/contributing.md has the contributor flow
phel-config.php          consumers need it: Phel finds a dependency's namespaces through it
```

- `connection {:pdo :owned :state}`: opened by `pdo/connect`. `:owned` tells `connect` from `from-connection`. `:state` is an atom with the closed flag, the savepoint counter and the statement cache.
- `statement {:stmt :bindings}`: returned by `prepare` and `query`. `:bindings` is the `bind-column` to atom map that `fetch-bound` reads.
- Both `defstruct` forms stay in `src/pdo.phel`: its functions need them before `statement.phel` loads.

There is no PHP source, so no PHPUnit, Rector, cs-fixer or PHPStan. Do not add them.

## Commands

- `composer test`: every test. One test while working: `vendor/bin/phel test --filter=<name>`.
- `composer format`: format Phel source. `composer format:check` is the CI gate.
- `composer lint`: CI fails on any issue, warnings included.

## Git

- Conventional commits: `feat:`, `fix:`, `ref:`, `chore:`, `docs:`, `test:`, `ci:`. No AI mention.
- Branch prefixes: `feat/`, `fix/`, `ref/`, `docs/`.
- User-facing changes update `## [Unreleased]` in `CHANGELOG.md` and the API tables in `README.md`.
- PRs: assign `@me`, one label of `bug`, `enhancement`, `documentation`, `dependencies`, and `Closes #N` when it applies.

Edit specs under `.agnostic-ai/`, then run `agnostic-ai sync`. Never edit `CLAUDE.md`, `AGENTS.md`, `.claude/`, `.codex/` or `.agents/` by hand. Paths in the specs are relative to the repository root.

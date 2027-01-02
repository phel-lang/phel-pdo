---
description: Use when editing Phel source or tests in phel-pdo.
globs: src/**,tests/**
---

# Phel conventions

## Source

- kebab-case names. `defn-` and `def-` for everything outside the public API.
- Public functions have a one-line docstring before the parameters. Return tags (`^bool`, `^int`, `^string`) follow the PDO return type.
- PDO calls use the method shorthand: `(.exec (conn-pdo conn) sql)`. Constants: `\PDO/FETCH_ASSOC`.
- Cross the PHP boundary with `phel->php` and `php->phel`. Options with integer keys go through `options->php`.
- `src/pdo.phel` ends with `(load "pdo/statement")`. A function used across both files gets a `(declare ...)` before it.
- Only PDO calls have side effects. No globals.

## Tests

- `(use-fixtures :each db-fixture)` binds `*conn*` to a fresh connection per `deftest`. Reuse `create-t1`, `insert-name` and `seed-t1`; add a table only for a new schema.
- One behavior per `deftest`, named after it (`commit-persists-changes`). Section comments (`;; ----`) group related tests.
- Mutators: assert that the chain still returns the struct.
- PDO errors: wrap the call in `(try ... (catch \PDOException _e nil))`, then assert `pdo/error-code` or `pdo/error-info`.
- Never mock PDO: `sqlite::memory:` is fast enough.

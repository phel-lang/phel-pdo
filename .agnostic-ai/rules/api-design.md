---
description: Use when adding or changing a public phel.pdo function.
globs: src/**
---

# API design

- One Phel function per PDO method, in kebab-case (`lastInsertId` is `last-insert-id`).
- First argument: the wrapped struct (`conn` or `stmt`). Then the PDO arguments in PHP order, then `& [optional]`.
- Optional arguments get their default in the body with `(or x \PDO/DEFAULT)`.
- Statement mutators (`execute`, `bind-value`) return the struct, so they thread with `->`. `set-attribute`, `begin`, `commit` and `rollback` return the `bool` of PDO.
- Reads (`fetch`, `fetch-all`, `row-count`) return Phel data. Route every raw row through `row->map`, so keys become keywords.
- User maps and vectors go through `phel->php` before they reach PDO. Values never go into the SQL string.
- Errors: `connect` sets `ERRMODE_EXCEPTION`. Do not wrap `\PDOException` again.
- No public function returns a raw `\PDO` or `\PDOStatement`.

The PDO surface is fully wrapped: check the API tables in `README.md` before adding a method. The `new-wrapper` skill has the steps.

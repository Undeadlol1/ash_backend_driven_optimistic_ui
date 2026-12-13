# Changelog

## 0.1.1 — 2026-12-14

- Text and dates can be compared in a rule. `expr(name < "m")` and date comparisons used
  to fail, because every compared value was turned into a number.
- A nil value compares the way Ash does: `!=`, `==` and `in` are false when a side is nil,
  and `<` `>` `<=` `>=` on nil are false and no longer raise.
- A rule the client cannot run is reported when the resource compiles, not on the first
  request.
- Derived sets follow `set_attribute` options (`new?: true`, `set_when_nil?: false`) and
  attribute defaults.
- Two resources with the same rule key raise with both names. One used to overwrite the
  other silently.
- Docs: a before/after video at the top of the README, and several false statements fixed.

## 0.1.0 — 2026-11-16

First release.

- `AshBackendDrivenOptimisticUi.Resource` extension with the `optimistic_ui` block:
  `optimistic` rules, `on` reactions and `not_optimistic` opt-outs, with the effects
  `set`, `push`, `where`, `insert`, `remove`, `edit` and `clear`.
- Rules are compiled to JSON Logic. The evaluator follows the full JSON Logic standard,
  checked by the official test suite, plus five documented custom operations.
- `AshBackendDrivenOptimisticUi.RuleSet`: a ready Ash resource whose `:rules` action returns
  the rules. List it in a domain and your API layer serves it like any other action.
- `AshBackendDrivenOptimisticUi.PushCollector` carries the pushes and retractions of a
  request on any transport.
- `mix igniter.install ash_backend_driven_optimistic_ui` does the setup.
- `mix optimistic_ui.explain` and `mix optimistic_ui.snapshot`.
- `AshBackendDrivenOptimisticUi.Test` helpers: `assert_snapshots_current/1` checks every
  rule's snapshot in one test, and `optimistic` runs a rule.
- The library's `.formatter.exs` exports the DSL's no-parens names; adopters add
  `import_deps: [:ash_backend_driven_optimistic_ui]`.
- Docs: README, topic guides, a generated DSL reference and `usage-rules.md`.

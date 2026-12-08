# foolproof

Lean examples of ways to prove the wrong thing: theorems that Lean accepts but
that do not say what was meant.

| # | Category | File |
|---|----------|------|
| 1 | The assumptions contain the conclusion | [`Foolproof/AssumptionsContainConclusion.lean`](Foolproof/AssumptionsContainConclusion.lean) |

## Build

The examples need only core Lean (see [`lean-toolchain`](lean-toolchain)), not
Mathlib.

```bash
lake build --wfail
```

# foolproof

Lean examples of ways to prove the wrong thing: theorems that Lean accepts but
that do not say what was meant.

| Spec | Failure mode | File |
|------|--------------|------|
| A bank balance never goes negative | The assumptions contain the conclusion | [`Foolproof/NonNegativeBalance.lean`](Foolproof/NonNegativeBalance.lean) |
| Whoever sees a post also sees its photo | The assumptions contain the conclusion (tautology) | [`Foolproof/PostPhotoVisibility.lean`](Foolproof/PostPhotoVisibility.lean) |

## Build

The examples need only core Lean (see [`lean-toolchain`](lean-toolchain)), not
Mathlib.

```bash
lake build --wfail
```

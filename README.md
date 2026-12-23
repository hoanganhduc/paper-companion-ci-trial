# paper-companion CI trial

This repository is a temporary trial. It checks whether the comparator gate of
[ai-agents-skills](https://github.com/hoanganhduc/ai-agents-skills)
(`lean-strict-verification-gate`) can judge Lean proofs on a GitHub-hosted
runner. The result decides how companion repositories of papers check their
main theorems in continuous integration.

## What is judged

Each folder under `Audit/` holds a frozen statement (`Challenge.lean`, proved by
`sorry`) and a proof under the same name (`Solution.lean`).

| Pair | Imports | Expected result |
|---|---|---|
| `Audit/Core` | core Lean only | accepted |
| `Audit/WithMathlib` | Mathlib | accepted |
| `Audit/Weak` | core Lean only | rejected with `statement_mismatch`: the solution proves `n ≤ n + 1`, the challenge asks for `n < n + 1` |

## What the workflow does

[`.github/workflows/comparator.yml`](.github/workflows/comparator.yml):

1. frees disk space by removing preinstalled tools;
2. fetches the gate at a pinned commit of ai-agents-skills;
3. installs Lean 4.37.0 from its release archive, checked against its sha256,
   without elan;
4. builds bubblewrap 0.12.0 from its release source, checked against its
   sha256, because the gate needs bubblewrap 0.12.0 or later and the runner
   ships an older one;
5. allows unprivileged user namespaces and starts a user session, so that the
   sandbox and the memory limit work;
6. runs `doctor --probe` and stops unless the sandbox starts;
7. builds a trusted Mathlib store at Mathlib commit `b19a33d` with Mathlib's
   prebuilt files;
8. freezes each challenge on the runner and judges each solution in its own
   run, both with `--paranoid` so the five kernels bundled with Lean run too,
   with a 30-minute limit, 8 GB of memory and at least 2 GB of free disk. These
   limits were proposed by the agent for this trial; they are not defaults;
9. writes a summary table and uploads the gate's JSON output.

## Credits

- `lake comparator` and the bundled kernels are part of
  [Lean](https://github.com/leanprover/lean4); the Mathlib challenge uses
  [Mathlib](https://github.com/leanprover-community/mathlib4); the sandbox is
  [bubblewrap](https://github.com/containers/bubblewrap).
- The pairing of a frozen `Challenge.lean` with a `Solution.lean` is inspired by
  [HighContrastHomogenization](https://github.com/scottnarmstrong/HighContrastHomogenization).
- Removing preinstalled tools to make room for Mathlib on a GitHub runner is
  inspired by
  [LeanAutoformalizationSkills](https://github.com/scottnarmstrong/LeanAutoformalizationSkills).

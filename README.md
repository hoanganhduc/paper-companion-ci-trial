<!-- SPDX-License-Identifier: Apache-2.0 -->
# Sums of odd numbers and of cubes

This is the companion repository of the paper *Sums of odd numbers and of cubes* by Sample Author,
[arXiv:0000.00000](https://arxiv.org/abs/0000.00000). It holds the LaTeX
source of the paper, a Lean 4 formalization of its main results, the GitHub
Actions that check the Lean code, and the source of the companion website.

This is a test repository of [ai-agents-skills](https://github.com/hoanganhduc/ai-agents-skills). The paper is
a sample that an AI assistant (Claude) wrote to try the paper-companion template; it contains no new
mathematics, it is not on arXiv, and the arXiv number above is a placeholder.

Website: https://hoanganhduc.github.io/paper-companion-ci-trial/

[![verify-lean](https://github.com/hoanganhduc/paper-companion-ci-trial/actions/workflows/verify-lean.yml/badge.svg?branch=main)](https://github.com/hoanganhduc/paper-companion-ci-trial/actions/workflows/verify-lean.yml)
[![comparator](https://github.com/hoanganhduc/paper-companion-ci-trial/actions/workflows/comparator.yml/badge.svg?branch=main)](https://github.com/hoanganhduc/paper-companion-ci-trial/actions/workflows/comparator.yml)

A badge shows only whether the latest run of a workflow on the main branch
passed. A red badge can also mean that the runner failed, for example because
it ran out of disk or the sandbox did not start.

## Main results

| In the paper | Lean name | File |
|---|---|---|
| Theorem 1.1 (Nicomachus's theorem) | `SamplePaper.nicomachus` | [SamplePaper/Cubes.lean](SamplePaper/Cubes.lean) |

[CORRESPONDENCE.md](CORRESPONDENCE.md) puts each printed statement next to its
Lean statement and records who compared them, and when.

## Scope and faithfulness

- Theorem 1.1 and Corollary 3.3: the Lean statements write the sum $0 + 1 + \dots + n$ as
  `triangular n` (Definition 2.1), and the integers $n \ge 0$ are natural numbers.
- Corollary 3.2: the Lean statement gives the sum of the odd numbers $2i + 1$ with
  $T_n \le i < T_{n+1}$; it does not state that there are $n + 1$ of them, which follows from
  `triangular_succ`.

No person has yet compared the statements; see [CORRESPONDENCE.md](CORRESPONDENCE.md).

## Consistency checks of the definitions

This repository does not yet check that its definitions are non-vacuous. A
definition copied into a Challenge can be vacuous without the comparator
noticing, because the Challenge and the proof use the same definition.

## Checks against frozen statements

| Statement | Main theorem | Proved in |
|---|---|---|
| [audit/Nicomachus](audit/Nicomachus) | `SamplePaper.nicomachus` | [SamplePaper/Cubes.lean](SamplePaper/Cubes.lean) |

Each `audit/<Theorem>/` is a frozen statement of a main theorem, called the
Challenge. Its root file `AASChallenge.lean` states the theorem and ends in
`sorry`; the other files copy, under the same module names, the declarations
the statement uses from this library and its dependencies, with the same
import lines, so that Lean elaborates them as it does here. The Challenge
imports nothing else outside Mathlib. The comparator accepts the library's
proof only if it proves exactly the frozen statement, with the same
definitions, uses only the permitted axioms, and every kernel bundled with Lean
accepts it.

## How to build and check

Measured on a 4-core aarch64 machine with `LEAN_NUM_THREADS=2` and the prebuilt Mathlib files:
the build took 30 seconds, `challenge-freeze` 170 seconds and `comparator --paranoid` 28 seconds.

1. Install the Lean release named in `lean-toolchain`.
2. Fetch the prebuilt Mathlib files: `lake exe cache get`.
3. Before anything is compiled, scan the Lean sources with the scan of the
   lean-strict-verification-gate of
   [ai-agents-skills](https://github.com/hoanganhduc/ai-agents-skills), at the
   commit stored in the repository variable `AAS_COMMIT`. The scan refuses what
   runs code, or widens what the proofs rest on, when Lean compiles or checks a
   file: `#eval`, `#exit`, `#check_failure`, `#guard_msgs`, `IO.Process`,
   `run_cmd`, `run_tac`, `elab`, `elab_rules`, `by_elab`, elaborator
   attributes (`command_elab`, `term_elab`, `tactic`), `initialize`,
   `@[extern]` and other foreign declarations, `axiom`, `unsafe`,
   `native_decide`, `decide +native`, `ofReduceBool`, `ofReduceNat`,
   `trustCompiler`, `reduceBool` and `reduceNat`; in the library, also
   `sorry`, `admit` and `sorryAx`. A file of the library may import only Lean's
   own modules, the packages `lake-manifest.json` pins and the library itself;
   a Challenge file, only Lean's own modules, Mathlib, the packages Mathlib pins
   and the files of its Challenge.
4. Build the library: `lake build -q --iofail`. A good build prints no warning
   and no info message, so no declaration uses `sorry`; `--iofail` makes info
   messages, such as the output of `#eval`, fail the build, which `-q` alone
   would hide.
5. Print the axioms of the main theorems:
   `lake env lean SamplePaper/Meta/AxiomsAudit.lean`. Each main theorem
   should depend on no axiom, or only on some of `propext`, `Classical.choice`
   and `Quot.sound`.
6. Audit the axioms of every theorem and lemma of the library, and of every
   other declaration the paper marks, with the gate's `axiom-audit --strict`,
   and replay every module of the library in Lean's kernel with the gate's
   `kernel-check --strict`.
7. Judge each main theorem with the gate:
   `challenge-freeze --source-dir audit/<Theorem>`, which builds and exports
   the Challenge in a sandbox, then `comparator --paranoid`.

The paper-companion lane of ai-agents-skills runs steps 3 to 6 with its command
`lean-checks` and step 7 with `judge`, as the workflows below do; its `check`
runs both on the author's machine.

## What GitHub Actions checks

- `verify-lean.yml`, on every push to `main`, on pull requests and by hand:
  installs the pinned Lean release, checked against its sha256; builds the
  library and fails on any warning, info message or `sorry`; checks that every
  main theorem in `companion/correspondence.json` appears exactly once in the
  output of `AxiomsAudit.lean` and uses only the axioms listed for it. It saves
  the results, with the fingerprint of the Lean content they belong to and the
  facts of the marked Lean names that the site's cards show, as the artifact
  `verify-lean-results`.
- `comparator.yml`, on every push to `main` and by hand, never on pull requests:
  freezes each Challenge on the runner, where the gate builds and exports it in
  a bubblewrap sandbox, and judges the library's proof against it with the
  gate, with `--paranoid`, in the same sandbox. A theorem without a Challenge is
  reported as "no frozen statement".
- `site.yml`: by hand only, on `main`. It gathers the latest results of
  `verify-lean` and `comparator` whose Lean content matches this commit,
  including results that failed, from runs started by a push or by hand,
  never from pull requests, into `verification.json`; builds the PDF, the
  Lean view and the visual view with the paper-companion lane of
  ai-agents-skills at the commit in `AAS_COMMIT`; and writes a summary that
  lists failures first. It publishes to GitHub Pages only when the run is
  started with "publish" ticked; give the `github-pages` environment a required
  reviewer so that publishing also waits for the author's approval.

The results that `verify-lean` and `comparator` save are artifacts, which GitHub
deletes after the repository's retention period (90 days unless the repository
sets fewer). Run `site.yml` before then, or keep the results elsewhere.

## Limits of the Lean checks

- The checks trust the Lean kernel, Mathlib, the pinned Lean release,
  bubblewrap, the gate at the pinned commit of ai-agents-skills, and the machine
  that ran them (a GitHub runner, or the author's machine).
- The main theorems may use the axioms `propext`, `Classical.choice` and
  `Quot.sound`.
- No machine checks that a Lean statement means the same as the printed one.
  [CORRESPONDENCE.md](CORRESPONDENCE.md) records who compared them, and when.
- The comparator compares statements symbol by symbol, and it checks only the
  main theorems that have a Challenge.
- The axiom audit names declarations one by one, so it cannot check a private
  declaration; `verification.json` lists what it could not check individually.
- A definition can be vacuous; see "Consistency checks of the definitions".
- The sha256 of each Challenge is stored in this repository, so it only catches
  accidental edits. The author keeps the Challenges correct.
- A result produced on the author's machine is the author's report. Logs on
  GitHub expire.

## Imported formalizations

None; the library depends only on Mathlib.

## Repository layout

- `paper/`: LaTeX source of the paper. Passages that match a Lean declaration
  are wrapped in `% lax begin <Lean name>` and `% lax end`.
- `SamplePaper/`: the Lean library; `SamplePaper/Meta/AxiomsAudit.lean`
  prints the axioms of the main theorems.
- `audit/`: one frozen statement (Challenge) per main theorem, outside the
  Lake project; the comparator gate builds each in a workspace of its own.
- `companion/correspondence.json`: for each main theorem, its label in the
  paper, its Lean name, its Challenge and sha256, its permitted axioms and the
  state of the comparison with the paper.
- `.github/workflows/`: the three workflows above.

## Website build tools

The site is built by `site.yml` with pdfLaTeX, biber, pandoc, poppler and
Graphviz from Ubuntu, and with pdf.js, Shiki and KaTeX at the versions that
`tools/paper-companion/package-lock.json` of ai-agents-skills pins at the
commit in `AAS_COMMIT`. Lean code is coloured and formulas are written when the
site is built; of these libraries, only pdf.js is published with the pages.

## Citation and licence

- Citation: [CITATION.cff](CITATION.cff).
- Licence: the code is under the Apache License 2.0 ([LICENSE](LICENSE)); the
  paper text in `paper/` is under CC-BY-4.0 ([paper/LICENSE](paper/LICENSE)).

## Credits

**Paper and Lean view.** The view of the paper beside its Lean statements, and
the passage markers `% lax begin <name>` and `% lax end`, follow the design of
the Lax archive, https://laxarchive.org (Édouard Bonnet, Jan Dreier, Clemens
Kuske). This site is an independent implementation, is not part of Lax, and
uses no code, styles, interface text, fonts or other assets of Lax.

**Visual paper.** The visual paper follows the visual-paper method in
math-paper-skills, https://github.com/amelieloher/math-paper-skills, skill
`visual-paper`, commit fb1899d. Copyright (c) 2026 Scott Armstrong and Amélie
Loher. Licensed under the Creative Commons Attribution 4.0 International
License, https://creativecommons.org/licenses/by/4.0/. We restated the method in
our own words and changed it: the site is built from the paper's own
repository, prepared locally and published after the author's review; there is
no arXiv watcher and no automatic deployment; audit verdicts use the
claim-ledger values of ai-agents-skills (`imprecise` is recorded as `partial`);
each explanation sentence shows its citations and its check on the page; pages
are static, one per statement, with static graph pictures; Lean status comes
from this repository's own verification records; figures are made with our own
tools; planted-error trials run only with the author's consent for each trial,
and rates and sample sizes are the author's choice; pages are checked in
Chromium only, not in WebKit; site prose follows the author's writing rules.
The design is also inspired by two visual companions:
https://scottnarmstrong.github.io/hcp-visual-paper/, to Armstrong, Kuusi and
Loher, *Homogenization at a polynomial scale in high contrast*, and
https://amelieloher.github.io/DF-visual-paper/, to Loher, Mooney and Mouhot,
*Döblin–Fourier cancellation and kinetic Aleksandrov estimates*. We found no
licence that grants reuse of those sites' own code, styles, text or images, and
this site uses none of them.

**Lean checks and README.** The README layout, the correspondence table, the
axiom-audit module and the frozen Challenge statements that the comparator
checks the library against are modelled on HighContrastHomogenization,
https://github.com/scottnarmstrong/HighContrastHomogenization (Armstrong, Kuusi,
Loher; Apache-2.0). Files adapted from it keep its licence notice and state what
was changed. The comparator checks run Lean's `lake comparator` through the
lean-strict-verification-gate of ai-agents-skills. Removing preinstalled tools to
make room for Mathlib on a GitHub runner is inspired by
LeanAutoformalizationSkills,
https://github.com/scottnarmstrong/LeanAutoformalizationSkills.

**Third-party software.** The website publishes pdf.js (Apache-2.0) with its
licence text; [THIRD_PARTY_LICENSES.txt](THIRD_PARTY_LICENSES.txt) lists every
third-party file published with the website.

**Related tools.** Dependency graphs of formalization projects are familiar
from leanblueprint, https://github.com/PatrickMassot/leanblueprint; this site
does not use it.

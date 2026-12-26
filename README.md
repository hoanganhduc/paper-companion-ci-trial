# Sums of odd numbers and of cubes

**[Companion website](https://hoanganhduc.github.io/paper-companion-ci-trial/):** the pages of the paper with the Lean statement next to each formalized passage, and a page for each numbered statement.

## 1. Overview and pinned paper

This Lean project formalizes results from *Sums of odd numbers and of cubes* by Sample Author. A copy of the paper is in [paper/](paper/). Its source, [paper.tex](paper/paper.tex) and [refs.bib](paper/refs.bib), is version 1 of the paper (24 December 2026), and [paper.pdf](paper/paper.pdf) is compiled from it. All paper references use this copy. Statement numbers and page numbers are those printed in [paper.pdf](paper/paper.pdf). Line numbers refer to [paper.tex](paper/paper.tex), where the comments `% lax begin <Lean name>` and `% lax end` enclose each passage that the Lean code formalizes. The [statement index](CORRESPONDENCE.md) quotes each statement from it.

This worked example uses elementary identities to illustrate a Lean formalization and its verification. Claude wrote the sample paper under the placeholder name “Sample Author”. The paper contains no new mathematics. The Visual view shows how the results depend on one another. The Lean view places each marked passage beside its Lean declaration. [SamplePaper/Cubes.lean](SamplePaper/Cubes.lean) contains the main results.

The Lean formalization is by Sample Author (a placeholder for this example). It uses [Mathlib]. The project includes files and passages adapted from another project, listed with their authors in [NOTICE.md](NOTICE.md).

## 2. Main results

| Declaration in `SamplePaper.Cubes` | Result | External premise |
| --- | --- | --- |
| [`nicomachus`](SamplePaper/Cubes.lean#L27) | Theorem 1.1. The sum of the cubes from zero through a nonnegative integer equals the square of the sum of those integers. | None |

The [definition of `triangular`](SamplePaper/Basic.lean#L15) gives the sum from zero through the upper index. Both sums in Theorem 1.1 run over the same set of indices.

## 3. External premises and their provenance

No premise appears as an argument in the Lean statements of the main results, and the paper takes no premise from published work.

## 4. Correspondence and scope

[CORRESPONDENCE.md](CORRESPONDENCE.md) maps all seven numbered statements to Lean. It also covers the recurrence inside the proof of Lemma 2.2, the proof of Theorem 1.1 and the illustration of that theorem in Table 1.

The [main theorem](SamplePaper/Cubes.lean#L27) uses natural numbers for the nonnegative integers. In [Corollary 3.2](SamplePaper/Cubes.lean#L34), the Lean statement specifies the interval of odd summands by its endpoints. Their count follows from [`triangular_succ`](SamplePaper/Sums.lean#L18). The table gives examples of the theorem. Lean proves the general identity without checking a transcription of each table entry.

## 5. Faithfulness and trust checks

The [generator](scripts/gen_correspondence.py) reads the numbered statements and the marks from [paper/paper.tex](paper/paper.tex) and the declarations from the Lean files. It stops if a mark names no declaration of the project, if a numbered statement has neither a mark nor a note, or if the quotation of a main result in [Challenge.lean](Challenge.lean) differs from the paper. The other comments of the challenge files are not checked. The numbers and labels must also agree with [an independent list](scripts/expected_paper_labels.tsv), which guards against silent removals. The page numbers come from this list. The index records representation choices for readers comparing the paper with Lean. Checking the numbers and quotations does not establish semantic equivalence.

[The audit](Meta/AxiomsAudit.lean) prints the dependencies of the main results and of all other declarations that the paper marks. Its list must agree with the marks. Each main result must use exactly `propext`, `Classical.choice` and `Quot.sound`. The other declarations may use any subset. An explicit premise is part of the type and does not appear in this list of axioms.

[Challenge.lean](Challenge.lean) states the main results without proofs, and the files in [Challenge/](Challenge/) repeat every definition of this project behind these statements. They import only [Mathlib], so the claims can be read there without the rest of the project. `lake comparator` checks that `SamplePaper.Cubes` proves the same statements, that the definitions on both sides agree, that the proofs use only the three axioms above, and that the Lean kernel accepts them. The [configuration](comparator.json) lists the theorems and the permitted axioms. Whether the definitions express the notions of the paper is again left to the reader.

The inventory check follows imports from the default targets, the two modules in [Meta/](Meta/) and `Challenge.lean`. It also checks the libraries of the [Lake configuration](lakefile.toml) and that the challenge and the project do not import each other. The source scan rejects `sorry`, `sorryAx`, `admit`, `axiom` declarations and `native_decide` outside comments and strings. The only exceptions are the placeholder proofs in `Challenge.lean`. The scan reads only the source text and can miss unusual forms, such as code inside an interpolated string (`s!"…{…}…"`). On the compiled default targets, `lake check` replays the public declarations and everything they use through the kernel and rejects every use of an axiom other than the three above.

## 6. Build instructions

The build needs Linux with Bash, Git, `nice` and `ionice`, [elan](https://github.com/leanprover/elan), Python 3.11 or later and network access for the first download. The scripts use only the Python standard library.

The [toolchain](lean-toolchain) selects Lean 4.37.0. The [manifest](lake-manifest.json) pins [Mathlib] at [`b19a33db3379b26e9dd8e640ee93c4f0548fca0a`](https://github.com/leanprover-community/mathlib4/tree/b19a33db3379b26e9dd8e640ee93c4f0548fca0a) and fixes its dependencies. The following commands run from the project root. Here `lake exe cache get` downloads the prebuilt [Mathlib] files. Without it, `lake build` compiles [Mathlib] from source, which is very slow.

```bash
set -eo pipefail
lake exe cache get
nice -n 19 ionice -c3 lake build
nice -n 19 ionice -c3 lake build Meta.AxiomsAudit 2>&1 | \
  python3 scripts/check_axioms.py
python3 scripts/check_inventory.py
python3 scripts/check_axioms.py --scan
python3 scripts/gen_correspondence.py --check
```

Two further checks require a working [Bubblewrap](https://github.com/containers/bubblewrap) sandbox. The first replays the default targets through the kernel, and the second compares `SamplePaper.Cubes` with `Challenge.lean`:

```bash
nice -n 19 ionice -c3 lake check
nice -n 19 ionice -c3 lake comparator --config comparator.json
```

To regenerate the index after a change of the marks, run `python3 scripts/gen_correspondence.py` without `--check`.

## 7. Layout

| Path | Contents |
| --- | --- |
| [paper/](paper/) | The paper: source and compiled PDF |
| [SamplePaper.lean](SamplePaper.lean), [SamplePaper/](SamplePaper/) | Triangular numbers, sums of odd numbers and sums of cubes |
| [Challenge.lean](Challenge.lean), [Challenge/](Challenge/) | The main results as statements without proofs, and the definitions behind them |
| [Meta/](Meta/), [scripts/](scripts/) | Axiom audit, inventory, source scan and correspondence checks, and the program that prints the data for a companion website |
| [site/](site/) | Website builder, browser checks and locked JavaScript dependencies |
| [CORRESPONDENCE.md](CORRESPONDENCE.md) | Statement index: each paper statement with its Lean declarations |
| [lakefile.toml](lakefile.toml), [lake-manifest.json](lake-manifest.json), [lean-toolchain](lean-toolchain), [comparator.json](comparator.json) | Build, dependency and comparator configuration |
| [LICENSE](LICENSE), [NOTICE.md](NOTICE.md), [licenses/](licenses/) | Licence, third-party components and their licence texts |
| [CITATION.cff](CITATION.cff), [formalization.yaml](formalization.yaml) | Citation and project metadata |

The default targets of the [Lake configuration](lakefile.toml) import every module except those in [Meta/](Meta/) and the challenge.

## 8. CI

[Verify](.github/workflows/verify.yml) runs only when someone starts it, for example from the Actions tab. It uses read-only repository permissions and the [Mathlib] cache. It first removes unused preinstalled software from the runner to free disk space, installs Bubblewrap and lifts the runner's restriction on unprivileged user namespaces, which Bubblewrap needs. It then runs `lake check`, `lake comparator` and the separate axiom audit, saves the statement and docstring of each marked declaration for a companion website, and runs the inventory and source checks and the correspondence check. The comparator, the audit and the saving run only if `lake check` succeeds, and the other three checks run even if it fails. The `verification` artifact contains `verification.json` and, when available, the printed axioms and the saved statements. `verification.json` records the commit, the workflow run and attempt, the outcome of each step from the checkout to the correspondence check, the status of `lake check`, and a SHA-256 digest of the files in the working directory at the end of the run, without `.git`, `.lake`, caches and logs. The digest is `null` if the checkout fails.

The **Build site** job uses the `verification` artifact from that run and checks out the same commit. It builds the Visual and Lean views with [the website builder](site/build_site.py) and tests the pages in Chrome. The home page links to the run that produced the results. A failed check can appear on the site if the data needed to build it are available. If the Lean statements or axiom report are missing, the build stops. After the browser checks pass, the website is available for download as the `site` artifact. Publication on GitHub Pages is a separate step.

## 9. AI-use disclosure

The Lean formalization was written mainly with Claude Code, using the model Claude Opus 5.5.

## 10. Citation

To cite the paper:

```bibtex
@misc{SampleAuthor2026,
  author        = {Author, Sample},
  title         = {{Sums of odd numbers and of cubes}},

  year          = {2026},
}
```

To cite the Lean formalization:

```bibtex
@misc{SampleAuthor2026Lean,
  author       = {Author, Sample},
  title        = {{Lean formalization of Sums of odd numbers and of cubes}},
  year         = {2026},
  howpublished = {\url{https://github.com/hoanganhduc/paper-companion-ci-trial}}
}
```

[CITATION.cff](CITATION.cff) gives the same citations in machine-readable form. [formalization.yaml](formalization.yaml) describes the project in the [formalization.yaml v0.4 format](https://github.com/mathlib-initiative/formalization.yaml).

## 11. Licence

The project uses the [Apache License 2.0](LICENSE). The copy of the paper in [paper/](paper/) uses [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). The Python programs in [site/](site/) use [GPL-3.0-or-later](site/COPYING). [NOTICE.md](NOTICE.md) lists the third-party components and their licence texts.

[Mathlib]: https://github.com/leanprover-community/mathlib4

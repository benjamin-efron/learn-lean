# learn-lean

A personal practice repo for learning Lean 4. The user reads the official book(s) on
lean-lang.org (e.g. *Functional Programming in Lean*, *Theorem Proving in Lean 4*) and does
exercises here.

## How to help

- This is a learning repo: the user wants to do the work themselves. When they're stuck,
  explain concepts and give hints first; only write full solutions or proofs when asked.
- Prefer pointing to the relevant book section / Lean concept over dumping code.
- When explaining errors, quote the actual Lean error message and explain what it means.
- Target Lean 4 only (no Lean 3 / mathlib3 syntax).

## Tooling

- Toolchain is managed by `elan` (installs `lean` and `lake`). Version is pinned in
  `lean-toolchain` once the Lake project exists.
- Check a single file: `lake env lean path/to/File.lean` (or `lean File.lean` outside a project).
  No output means it typechecks; `#eval`/`#check` output prints to stdout.
- Build everything: `lake build`.
- Editor: VS Code with the `lean4` extension (infoview shows goals/types interactively).

## Layout

- A single Lake package (`lakefile.toml`) with one `lean_lib` per book. Each library has a
  root file (`FPIL.lean`) and a folder (`FPIL/`), one file per chapter
  (`FPIL/Ch01_GettingToKnow.lean`). README.md explains the full structure.
- `globs = ["X.+"]` builds every file under a library's folder, so new chapter files don't
  need to be imported anywhere.
- `Scratch/` is for experiments. It isn't in `defaultTargets`, so it may contain broken code.
- To add a book: add a `[[lean_lib]]` entry, add it to `defaultTargets`, and create its
  root file and folder.
- Build artifacts live in `.lake/` (gitignored). Commit `lake-manifest.json`.
- elan's bin directory is on PATH only in login shells. If `lake` isn't found, use
  `~/.elan/bin/lake`.

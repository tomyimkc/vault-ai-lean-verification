# Toolchain

The rules in this repository are checked with **Lean 4.36.0** (`leanprover/lean4:v4.36.0`).
The sample needs nothing else: no Mathlib, no Lake project, no network.

## Install

With [elan](https://github.com/leanprover/elan):

```sh
elan toolchain install leanprover/lean4:v4.36.0
elan toolchain select leanprover/lean4:v4.36.0
lean --version
```

`lean --version` must print `Lean (version 4.36.0, ...)`. The file `sample/lean-toolchain` pins the
same version for elan.

## Run the check

```sh
sh sample/check.sh
```

or, with the compiler somewhere else:

```sh
LEAN=/path/to/lean sh sample/check.sh
```

The script runs `lean -DwarningAsError=true sample/HokmaSample.lean`. Exit code 0 means the Lean
kernel accepted every definition and theorem in the file and that nothing depends on `sorry`.
Any other exit code means the check did not pass.

## What the check does not do

It checks the two sample rules. It does not rebuild the shipped library, and it cannot confirm the
hashes in `SHA256SUMS`, because the artifacts themselves are not in this repository.

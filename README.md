# Vault AI Lean rule library — verification package

[繁體中文](README.zh-Hant.md) · [简体中文](README.zh-Hans.md)

This repository is the public verification package for the Lean rule library built into
**Vault AI** (Hokma 核碼, hokma.build). It exists so that a client's engineer can check the
claims made on the product page without receiving the library itself.

## What is here

| Path | What it is |
| --- | --- |
| `REPORT.md` | The verification report: scope, method, results, what was fixed, what is still open, what is not claimed. Also in 繁體中文 and 简体中文. |
| `SHA256SUMS` | SHA-256 of the eight artifacts shipped in the app, recorded on 23 December 2026. |
| `TOOLCHAIN.md` | The Lean version and how to install it. |
| `sample/HokmaSample.lean` | Two of the 24 law rules (minimum wage, data access request) with their definitions and boundary theorems. |
| `sample/check.sh` | One command that re-checks every theorem in the sample with the Lean kernel. |
| `LICENSE` | Evaluation-only licence. |

## What is not here

No rule catalog, no full source, no compiled library, no test vectors, no application code.
The 178 engineering rules and the other 22 law rules are not in this repository.

## Re-check the sample

```sh
sh sample/check.sh                 # needs Lean 4.36.0 on PATH
LEAN=/path/to/lean sh sample/check.sh
```

The expected output ends with:

```text
OK: every theorem in HokmaSample.lean was checked by the Lean kernel; no sorry.
```

## Licence

Evaluation only: you may read, clone and run this repository to evaluate Hokma 核碼 / Vault AI.
No other use is permitted. See `LICENSE`.

## Contact

HKMAC AI · enterprise@hokma.build · https://hokma.build/lean/

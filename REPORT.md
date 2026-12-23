# Verification report — the Lean rule library in Vault AI

Hokma 核碼 (HKMAC AI) · December 2026 · Lean 4.36.0
[繁體中文](REPORT.zh-Hant.md) · [简体中文](REPORT.zh-Hans.md)

## 1. Scope

This report covers the Lean rule library built into Vault AI:

- 202 compiled Lean 4.36.0 C-ABI rules: 178 engineering rules (the "AEC" pack) and 24 Hong Kong general law rules;
- 6 quick-check slot rules with 21 published examples each.

It does not cover the app's chat model, speech recognition or knowledge-base search. Those are tested separately.

## 2. Method

- An adversarial smoke test was written against the shipped artifacts. Every expected value was produced by running the shipped binaries on a Mac host (the macOS arm64 slices of both xcframeworks), not from memory.
- The 24 law rules were additionally checked on 251 cases against an independent transcription of the Lean source.
- The XCTest bundle for the library (54 tests) was executed in an iOS simulator: iPhone 17, iOS 27.2, Xcode 27.2.
- The language model was not in the loop for any check in this report. Whole-turn checks with the model are a separate round.

## 3. Results

| Check | Result |
| --- | --- |
| Witness rows of the 178 rules | 624 of 624 |
| Boundary rows of the 178 rules | 312 of 312 |
| Slot-rule examples, on each of the two Lean artifacts | 21 of 21 |
| Cross-artifact probes | 84 of 84 |
| Law cases against an independent transcription | 251 of 251 |
| Concurrent evaluations (8 threads × 50 passes × 961 cases) | 384,400, 0 mismatches |
| Theorems of the 24 law rules replayed through the shipped runtime | 15 theorems, 17 evaluations |
| 38 deterministic verifiers (medical, chemical, mathematics, coding) | checked row by row; deviations recorded as known |
| XCTest bundle in the simulator | 54 run, 53 pass; the one failure is a wrong parameter name in a test |

## 4. What the test found, and what was fixed

Safety-relevant defects, fixed and re-verified:

- the exit-width table now follows Table B2 of the Fire Safety Code;
- stamp duty has the bands above HK$100 million and rounds up at every band;
- the verifiers reject non-finite and negative inputs;
- parser gaps in the verifiers are closed;
- a shared validator guards the six slot rules;
- the statutory minimum wage is HK$43.10 from 1 May 2026.

Retrieval and matching defects, fixed and re-verified:

- the five Chinese engineering questions attach their rule;
- a question that names a foreign jurisdiction abstains;
- bare numerals, or a Cap number alone, no longer attach a rule;
- the access-request aliases are restored in the generator, so the regenerated catalog keeps them.

## 5. Known open items

- Multi-turn chat and model output: a follow-up question loses the supply voltage; strict mode appends a spurious abstention and truncates; the model invents a unit conversion on one medical turn.
- The formula strings of 15 of the 24 law rules are incomplete or differ from the Lean function; two of them change a verdict.
- One alias on the access-request rule is too broad.
- 16 of the 178 rules carry no witness rows; their expected values come from the catalog text.
- The catalog header claims 712 witness theorems; the file carries 624 rows.
- The Swift mirror of the stamp-duty function can overflow `Int64`.
- The slot recogniser needs a duct noun before it attaches the fire-damper rule.

A further round with the model in the loop (December 2026) has found more engine and answer defects; this list will be updated when that round closes and the fixes are verified.

## 6. What is not claimed

- No rule has been reviewed by a qualified professional.
- The 178 engineering rules carry branch-reachability proofs only, and 156 of them were auto-formalized by a model.
- The Lean sources of the 178 rules are not in the application repository.
- Rule output is an aid. It is not legal, engineering or medical advice.

## 7. Artifacts

Lean toolchain: `leanprover/lean4:v4.36.0`. The SHA-256 of the eight artifacts shipped in the app, recorded on 23 December 2026, is in `SHA256SUMS`.

## 8. Verify it yourself

`sample/HokmaSample.lean` holds two of the 24 law rules with their definitions and boundary theorems. `sh sample/check.sh` re-checks every theorem with the Lean kernel; see `TOOLCHAIN.md`.

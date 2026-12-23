# Sample

`HokmaSample.lean` contains two of the 24 Hong Kong general law rules from the Vault AI rule
library:

- `evalCap608MinimumWage` — Cap. 608 ss. 4 & 8, statutory minimum wage floor;
- `evalCap486DataAccess40Days` — Cap. 486 ss. 19 & 28, data access request, 40-day rule.

The `Verdict` type, `verdictOfBool`, both definitions and the theorem
`cap486_dar_41d_without_notice_non_compliant` are copied from the library's source file
without change; here they sit in the namespace `HokmaSample` instead of `HKLawGeneral`. The other nine theorems were added for this sample; each one is a decision on
concrete inputs, proved by `decide`.

Run `sh check.sh` (Lean 4.36.0) to re-check every theorem with the Lean kernel.

/-
  HokmaSample.lean
  Two rules from the Hong Kong general law pack of the Vault AI rule library, with their
  definitions and boundary theorems, so that anyone can re-check them with the Lean kernel.

  Source: HKLawGeneral.lean (24 rules), compiled with Lean 4.36.0 for Vault AI.
  The definitions below and the first theorem are copied from that file without change.
  The other theorems were added for this sample; each one is a decision on concrete inputs,
  proved by `decide`.

  Licence: evaluation only. See LICENSE in the repository root.
-/

namespace HokmaSample

inductive Verdict where
  | unknown      : Verdict
  | compliant    : Verdict
  | nonCompliant : Verdict
  | exempted     : Verdict
  deriving DecidableEq

def verdictOfBool (ok : Bool) : Verdict :=
  if ok then .compliant else .nonCompliant

/- 7. Cap. 608 ss. 4 & 8 — Statutory Minimum Wage Floor -/
def evalCap608MinimumWage
    (isExemptDomesticOrIntern : Option Bool)
    (hoursTenths rateHKCents wagesHKCents : Option Int) : Verdict :=
  match isExemptDomesticOrIntern with
  | some true => .exempted
  | none => .unknown
  | some false =>
    match hoursTenths, rateHKCents, wagesHKCents with
    | some hT, some rateC, some paidC =>
      if hT <= 0 then .exempted
      else verdictOfBool (paidC * 10 >= hT * rateC)
    | _, _, _ => .unknown

/- 17. Cap. 486 ss. 19 & 28 — Personal Data Access Request (DAR) 40-Day Rule -/
def evalCap486DataAccess40Days
    (isPart8Exempt interimNoticeWithin40d excessiveFee : Option Bool)
    (daysElapsed : Option Int) : Verdict :=
  match isPart8Exempt with
  | some true => .exempted
  | none => .unknown
  | some false =>
    match interimNoticeWithin40d, excessiveFee, daysElapsed with
    | some noticeSent, some badFee, some days =>
      verdictOfBool (!badFee && days >= 0 && (days <= 40 || noticeSent))
    | _, _, _ => .unknown

/- Boundary theorem from the library -/

theorem cap486_dar_41d_without_notice_non_compliant :
    evalCap486DataAccess40Days (some false) (some false) (some false) (some 41) = .nonCompliant := by
  decide

/- Boundary theorems added for this sample -/

theorem cap486_dar_40th_day_compliant :
    evalCap486DataAccess40Days (some false) (some false) (some false) (some 40) = .compliant := by
  decide

theorem cap486_dar_41d_with_interim_notice_compliant :
    evalCap486DataAccess40Days (some false) (some true) (some false) (some 41) = .compliant := by
  decide

theorem cap486_dar_excessive_fee_non_compliant :
    evalCap486DataAccess40Days (some false) (some false) (some true) (some 10) = .nonCompliant := by
  decide

theorem cap486_dar_part8_exemption :
    evalCap486DataAccess40Days (some true) (some false) (some false) (some 10) = .exempted := by
  decide

theorem cap486_dar_missing_day_count_unknown :
    evalCap486DataAccess40Days (some false) (some false) (some false) none = .unknown := by
  decide

theorem cap608_minwage_160h_at_4310_exact :
    evalCap608MinimumWage (some false) (some 1600) (some 4310) (some 689600) = .compliant := by
  decide

theorem cap608_minwage_ten_cents_short :
    evalCap608MinimumWage (some false) (some 1600) (some 4310) (some 689590) = .nonCompliant := by
  decide

theorem cap608_minwage_exempt_worker :
    evalCap608MinimumWage (some true) (some 1600) (some 4310) (some 0) = .exempted := by
  decide

theorem cap608_minwage_missing_rate_unknown :
    evalCap608MinimumWage (some false) (some 1600) none (some 689600) = .unknown := by
  decide

end HokmaSample

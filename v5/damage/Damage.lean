import Std


namespace Damage
abbrev T := Option Bool
def y : T := some true
def n : T := some false
def both : T → T → T
  | some false, _ | _, some false => n
  | some true, some true => y
  | _, _ => none
def alt : T → T → T
  | some true, _ | _, some true => y
  | some false, some false => n
  | _, _ => none
def every (xs : List T) := xs.foldr both y
def anyOf (xs : List T) := xs.foldr alt n
def neg (v : T) := v.map Bool.not
def atLeast (a : Option Nat) (k : Nat) := a.map fun x => decide (k ≤ x)

-- All amounts in cents. A missing amount is not a zero.
def above (a : Option Nat) (k : Nat) := atLeast a (k+1)
def money (p : Prop) [Decidable p] : T := some (decide p)
def consensus (flag yes no : T) : T :=
  if yes == no then yes else match flag with | some true => yes | some false => no | none => none
structure Posting where
  publicObject : T
  othersObject : T
  appliedByAnyMeans : T
  specifiedMessage : T
  requiredThereByLaw : T
  priorWrittenConsentOfficerInCharge : T
  priorWrittenConsentOwner : T
  priorWrittenConsentTenant : T
  properComplainant : T
  withinHighway : T
def violates126 (p : Posting) := every [alt p.publicObject p.othersObject,p.appliedByAnyMeans,
  p.specifiedMessage,neg p.requiredThereByLaw,neg (anyOf [p.priorWrittenConsentOfficerInCharge,
  p.priorWrittenConsentOwner,p.priorWrittenConsentTenant])]
def actionable126 (p : Posting) := both (violates126 p) p.properComplainant
def nuisance126 (p : Posting) := both (violates126 p) p.withinHighway
def fine126 (p : Posting) (fine : Nat) :=
  both (actionable126 p) (money (1000 ≤ fine ∧ fine ≤ 10000))
def tortRemoval126 (p : Posting) (ownerOrTenant : T) (cost : Option Nat) (requested : Nat) :=
  every [actionable126 p,ownerOrTenant,cost.map (· == requested)]

-- Commonwealth v. McDowell, 62 Mass. App. Ct. 15, 21–24 (2004).
structure Mind where
  intentionalAct : T
  intendedInjury : T
  malicious : T
  substantialDamageLikely : T
  indifferentToRisk : T
  aware : T
  shouldBeAware : T
def maliciousAct (m : Mind) := every [m.intentionalAct,m.intendedInjury,m.malicious]
def wanton (m : Mind) := every [m.intentionalAct,m.substantialDamageLikely,
  m.indifferentToRisk,alt m.aware m.shouldBeAware]
structure Mark where
  other : T
  real : T
  personal : T
  painting : T
  marking : T
  scratching : T
  etching : T
  injury : T
  marring : T
  defacing : T
  destruction : T
  memorialClause : T
def removableKind (f : Mark) := anyOf [f.painting,f.marking,f.scratching,f.etching]
def vandal126A (f : Mark) (m : Mind) := every [f.other,alt f.real f.personal,
  anyOf [removableKind f,f.injury,f.marring,f.defacing,f.destruction],
  alt (maliciousAct m) (wanton m)]
def removal126A (f : Mark) (convicted : T) :=
  both convicted (consensus (removableKind f) y none)
def service126A (f : Mark) (convicted : T) := both convicted f.memorialClause
def serviceMet (hours : Option Nat) (approved : T) := both approved (atLeast hours 500)
def fineA (value : Option Nat) (enhanced : T) (base actual : Nat) :=
  every [money (0 < base),alt (money (base ≤ 150000)) (value.map fun v => decide (base ≤ 3*v)),
    consensus enhanced (money (actual = 2*base)) (money (actual = base))]
def hearing126 (convicted valueBased costAssessed : T) :=
  both convicted (alt valueBased costAssessed)
def noWarrant126 (officer probableCauseOfThisOffense : T) := both officer probableCauseOfThisOffense
structure Tag where
  sprayOrApplyPaint : T
  sticker : T
  onWay : T
  adjoiningWay : T
  inPublicView : T
  privateProperty : T
  individual : T
  joinedGroup : T
  intentToDefaceMarDamageMarkOrDestroy : T
def tag126B (t : Tag) := every [alt t.sprayOrApplyPaint t.sticker,
  anyOf [t.onWay,t.adjoiningWay,t.inPublicView,t.privateProperty],
  consensus t.joinedGroup y (consensus t.individual none n),t.intentToDefaceMarDamageMarkOrDestroy]
-- Retain the incompatible directions of the two bounds, no inferred single cap.
def fineBClauses (damage : Option Nat) (fine : Nat) :=
  (money (150000 ≤ fine),damage.map fun d => decide (fine ≤ 3*d))
-- Historical plea review in Argueta, not a general rule of present-day complicity.
def arguetaIntentAgreement (sharedIntent agreementToAssist : T) :=
  both sharedIntent agreementToAssist
def cleanup (convicted paid personallyObliterated : T) := both convicted (neg (alt paid personallyObliterated))

structure Harm where
  ofAnother : T
  personal : T
  dwelling : T
  building : T
  electronicProcessedOrStored : T
  dataInTransit : T
  destroyed : T
  injured : T
  mannerParticularlyDescribedIn266 : T
def residual (f : Harm) := every [f.ofAnother,anyOf [f.personal,f.dwelling,f.building,
  f.electronicProcessedOrStored,f.dataInTransit],alt f.destroyed f.injured,
  neg f.mannerParticularlyDescribedIn266]
-- Only affirmative findings that the other section particularly describes
-- this manner count. A mere failure to find a match in this slice is insufficient.
def particularSearch (hits : List T) (searchComplete : T) :=
  alt (anyOf hits) (consensus searchComplete n none)
def damageAmount (repairable : T) (repair replacement : Option Nat) : Option Nat :=
  if repair == replacement then repair else match repairable with
  | some true => repair
  | some false => replacement
  | none => none
structure Grade where
  allegedAbove : T
  provedAbove : T
def high127 (g : Grade) := both g.allegedAbove g.provedAbove
def lowText127 (g : Grade) := neg g.allegedAbove
def lesserReview (g : Grade) := both g.allegedAbove (neg g.provedAbove)
def malicious127 (h : Harm) (m : Mind) (g : Grade) := every [residual h,maliciousAct m,high127 g]
def wanton127 (h : Harm) (m : Mind) (g : Grade) := every [residual h,wanton m,high127 g]
def minor127 (h : Harm) (m : Mind) (g : Grade) :=
  every [residual h,alt (maliciousAct m) (wanton m),lowText127 g]
def hearing127 (convicted damageBasedFine : T) := both convicted damageBasedFine

structure Protected where
  church : T
  synagogue : T
  burialOrMemorialSite : T
  school : T
  educationalFacility : T
  communityCenter : T
  otherWorshipOnly : T
def site (s : Protected) := anyOf [s.church,s.synagogue,s.burialOrMemorialSite,
  s.school,s.educationalFacility,s.communityCenter,consensus s.otherWorshipOnly none n]
structure Incident where
  anchorSite : Protected
  itself : T
  adjacentGrounds : T
  owned : T
  leased : T
  personalPropertyWithin : T
  destroyDefaceMarInjure : T
  willful : T
  intentional : T
  right : T
  wantonAct : T
  cause : T
def injury127A (f : Incident) := every [site f.anchorSite,
  anyOf [f.itself,both f.adjacentGrounds (alt f.owned f.leased),f.personalPropertyWithin],
  f.destroyDefaceMarInjure,alt (every [f.willful,f.intentional,neg f.right]) (both f.wantonAct (neg f.cause))]
def siteGrade (f : Incident) (damageOrLoss : Option Nat) (large : Bool) :=
  both (injury127A f) (if large then above damageOrLoss 500000 else neg (above damageOrLoss 500000))
def threat127A (church synagogue otherWorship threatToBurnDefaceMarInjureDestroy : T) :=
  both (anyOf [church,synagogue,otherWorship]) threatToBurnDefaceMarInjureDestroy
def civil127B (breach127A breach265s39 causation bodilyInjury damage loss : T) :=
  every [alt breach127A breach265s39,causation,anyOf [bodilyInjury,damage,loss]]
def guardian127B (judgmentUnder127B minor emancipated parent legalGuardian : T) :=
  every [judgmentUnder127B,minor,neg emancipated,alt parent legalGuardian]

inductive Relief | injunction | specialDamages | generalDamages | attorneyFees | costs | criminalSentence
def maySeek127B (standing : T) (requested : Relief) (feesReasonable : T) := match requested with
  | .criminalSentence => n
  | .attorneyFees => both standing feesReasonable
  | _ => standing
-- Prospectively proposed sanctions, in whole months. "unspecified" preserves
-- imprisonment without fixing the institution. A fine of zero means no fine.
inductive Place | absent | house | jail | state | unspecified deriving DecidableEq
def term (whereHeld selected : Place) (months limit : Nat) :=
  money (whereHeld = selected ∧ 0 < months ∧ months ≤ limit)
def optionalPair (p : Place) (months fine : Nat) (custody fineOK : T) :=
  if p = .absent then every [money (months = 0 ∧ 0 < fine),fineOK]
  else if fine = 0 then custody else both custody fineOK
def penaltyA (value : Option Nat) (enhanced : T) (p : Place) (months base actual : Nat) :=
  both (money (actual ≠ 0 ∨ base = 0)) (optionalPair p months actual
    (alt (term p .house months 24) (term p .state months 36)) (fineA value enhanced base actual))
def penaltyB (p : Place) (months fine : Nat) :=
  optionalPair p months fine (term p .house months 24) none
inductive Kind | malicious | wanton | minor deriving DecidableEq
def exactFine127 (k : Kind) (d : Nat) := match k with
  | .malicious => max 300000 (3*d)
  | .wanton => max 100000 (3*d)
  | .minor => 3*d
def sanction127 (k : Kind) (damage : Option Nat) (p : Place) (months fine : Nat) :=
  let amount := both (money (0 < fine)) (damage.map fun d => fine == exactFine127 k d)
  if k = .malicious then
    alt (both (term p .state months 120) (money (fine = 0)))
      (both (term p .jail months 30) amount)
  else alt (both (term p .unspecified months 30) (money (fine = 0)))
    (both (money (p = .absent ∧ months = 0)) amount)
def sitePenalty (large : Bool) (value : Option Nat) (p : Place) (months fine : Nat) :=
  optionalPair p months fine (if large then term p .state months 60 else term p .house months 30)
    (alt (money (large = false ∧ fine ≤ 200000)) (value.map fun v => decide (fine ≤ 3*v)))
def threatPenalty (p : Place) (months fine : Nat) :=
  optionalPair p months fine (alt (term p .jail months 12) (term p .house months 12))
    (money (fine ≤ 150000))

-- Shared inputs preserve the distinction between assessed harm and whole property.
structure Amounts where
  assessedDamage : Option Nat
  propertyValue : Option Nat
structure Proposal where
  place : Place
  months : Nat
  fine : Nat
def gradeFrom (alleged : T) (proved : Option Nat) := Grade.mk alleged (above proved 120000)
def proposed127 (k : Kind) (h : Harm) (m : Mind) (g : Grade) (a : Amounts) (p : Proposal) :=
  let elements := match k with
    | .malicious => malicious127 h m g
    | .wanton => wanton127 h m g
    | .minor => minor127 h m g
  both elements (sanction127 k a.assessedDamage p.place p.months p.fine)
def proposed127A (f : Incident) (a : Amounts) (p : Proposal) :=
  consensus (above a.assessedDamage 500000)
    (both (injury127A f) (sitePenalty true a.propertyValue p.place p.months p.fine))
    (both (injury127A f) (sitePenalty false a.propertyValue p.place p.months p.fine))
def proposed126A (f : Mark) (m : Mind) (a : Amounts) (p : Proposal) (base : Nat) :=
  both (vandal126A f m) (penaltyA a.propertyValue f.memorialClause p.place p.months base p.fine)
def notice : Posting := ⟨y,n,y,y,n,n,n,n,n,y⟩
def glass : Mark := ⟨y,y,n,n,n,n,n,y,n,n,n,n⟩
def reckless : Mind := ⟨y,n,n,y,y,n,y⟩
def hostile : Mind := ⟨y,y,y,n,n,n,n⟩
def sticker : Tag := ⟨n,y,n,n,n,y,n,y,y⟩
def packet : Harm := ⟨y,n,n,n,n,y,n,y,n⟩
def grounds : Incident := ⟨⟨n,n,n,y,n,n,n⟩,n,y,n,y,n,y,y,y,n,n,y⟩
def grade (alleged proved : Nat) : Grade :=
  ⟨above (some alleged) 120000,above (some proved) 120000⟩
def listHigh (amount : Nat) := above (some amount) 100000
def listMinorHalfMonths (h : Nat) := money (0 < h ∧ h ≤ 5)
theorem complaintSeparate : nuisance126 notice = y ∧ actionable126 notice = n ∧
    fine126 {notice with properComplainant := y} 10000 = y := by decide
theorem postedByLaw : violates126 {notice with requiredThereByLaw := y} = n ∧
    nuisance126 {notice with priorWrittenConsentTenant := y} = n ∧
    violates126 {notice with priorWrittenConsentOwner := none} = none := by decide
theorem civilCost : tortRemoval126 {notice with properComplainant := y} y (some 7500) 7500 = y ∧
    tortRemoval126 {notice with properComplainant := y} n (some 7500) 7500 = n := by decide
theorem generalNotSpecific : vandal126A glass reckless = y ∧ reckless.intendedInjury = n ∧
    vandal126A glass {reckless with intentionalAct := n} = n := by decide
theorem riskNeeded : vandal126A glass {reckless with substantialDamageLikely := n} = n ∧
    vandal126A glass {reckless with shouldBeAware := none} = none := by decide
theorem specialService : service126A {glass with memorialClause := y} y = y ∧
    serviceMet (some 499) y = n ∧ serviceMet (some 500) n = n ∧ serviceMet (some 500) y = y := by decide
theorem propertyNotLoss : fineA (some 100000) y 300000 600000 = y ∧
    fineA (some 10000) y 300000 600000 = n ∧ fineA none y 150000 300000 = y ∧
    fineA none none 150000 300000 = none := by decide
theorem processSeparate : hearing126 y n y = y ∧ hearing126 n y y = n ∧
    hearing127 y n = n ∧ noWarrant126 y none = none ∧ noWarrant126 y y = y := by decide
theorem cleanupScope : removal126A glass y = none ∧ removal126A {glass with etching := y} y = y ∧
    cleanup y n n = y ∧ cleanup y y n = n := by decide
theorem privateSticker : tag126B sticker = y ∧ tag126B {sticker with privateProperty := n} = n ∧
    tag126B {sticker with individual := y, joinedGroup := n} = none ∧
    tag126B {sticker with intentToDefaceMarDamageMarkOrDestroy := n} = n := by decide
theorem tagFineUnresolved : fineBClauses (some 10000) 150000 = (y,n) ∧
    penaltyB .absent 0 150000 = none ∧ penaltyB .house 25 150000 = n := by decide
theorem residualMatters : residual packet = y ∧
    residual {packet with mannerParticularlyDescribedIn266 := y} = n ∧
    residual {packet with mannerParticularlyDescribedIn266 := none} = none := by decide
theorem repairInsteadOfReplacement : damageAmount y (some 110000) (some 450000) = some 110000 ∧
    damageAmount n (some 110000) (some 450000) = some 450000 ∧
    damageAmount none (some 110000) (some 450000) = none := by decide
theorem chargeVsProof : high127 (grade 120001 120000) = n ∧
    lesserReview (grade 120001 120000) = y ∧ lowText127 (grade 120001 120000) = n ∧
    high127 ⟨y,none⟩ = none ∧ lowText127 ⟨n,none⟩ = y := by decide
theorem thresholdDiscrepancy (c : Nat) :
    (listHigh c = y ∧ high127 (grade c c) = n) ↔ (100000 < c ∧ c ≤ 120000) := by
  simp [listHigh,high127,grade,above,atLeast,y,n,both]
  split <;> simp_all <;> omega
theorem illustrativeCase : listHigh 110000 = y ∧ malicious127 packet hostile (grade 110000 110000) = n ∧
    minor127 packet hostile (grade 110000 110000) = y := by decide
theorem threeMonthWitness : listMinorHalfMonths 6 = n ∧
    sanction127 .minor (some 50000) .unspecified 3 0 = y := by decide
theorem monthsWindow (m : Nat) :
    (0 < m ∧ m ≤ 30 ∧ ¬ (0 < 2*m ∧ 2*m ≤ 5)) ↔ (3 ≤ m ∧ m ≤ 30) := by omega
theorem maliciousConjunction :
    sanction127 .malicious (some 130000) .jail 30 390000 = y ∧
    sanction127 .malicious (some 130000) .jail 30 0 = n ∧
    sanction127 .malicious (some 130000) .absent 0 390000 = n ∧
    sanction127 .malicious none .state 120 0 = y := by decide
theorem highFine (d : Nat) (h : 120000 < d) :
    exactFine127 .malicious d = 3*d ∧ exactFine127 .wanton d = 3*d := by
  simp [exactFine127]; omega
theorem wantonDisjunction :
    sanction127 .wanton (some 130000) .unspecified 30 390000 = n ∧
    sanction127 .wanton (some 130000) .absent 0 390000 = y ∧
    sanction127 .minor (some 50000) .absent 0 150000 = y := by decide
theorem groundsBoundary : siteGrade grounds (some 500000) false = y ∧
    siteGrade grounds (some 500001) true = y ∧
    siteGrade grounds none true = none ∧ injury127A {grounds with leased := n} = n := by decide
theorem distinctDefenses : injury127A {grounds with right := y} = n ∧
    injury127A {grounds with right := y,wantonAct := y,cause := n} = y ∧
    injury127A {grounds with right := y,wantonAct := y,cause := y} = n := by decide
theorem valueDifferentFromDamage : sitePenalty false (some 3000000) .house 30 9000000 = y ∧
    sitePenalty false (some 3000000) .state 1 0 = n ∧ sitePenalty true none .state 60 0 = y := by decide
theorem worshipNotSchool : threat127A n n n y = n ∧ threat127A n n y y = y ∧
    threatPenalty .house 12 150000 = y ∧ threatPenalty .house 13 150000 = n := by decide
theorem civilBoundaries : civil127B n y y n n y = y ∧ civil127B y n n y y y = n ∧
    guardian127B y y y y n = n ∧ guardian127B y y n n y = y ∧ guardian127B none y n y n = none := by decide
theorem jointPresenceAlone : arguetaIntentAgreement none none = none ∧
    arguetaIntentAgreement y n = n := by decide
theorem incompleteCrossReference : particularSearch [n,n] n = none ∧
    particularSearch [n,n] y = n ∧ particularSearch [none,y] n = y ∧
    residual {packet with mannerParticularlyDescribedIn266 := particularSearch [n,n] n} = none := by decide
theorem worshipQualification : site ⟨n,n,n,n,n,n,y⟩ = none ∧ threat127A n n y y = y := by decide
theorem remediesSeparate : maySeek127B y .attorneyFees n = n ∧
    maySeek127B y .attorneyFees none = none ∧ maySeek127B y .injunction n = y ∧
    maySeek127B y .criminalSentence y = n := by decide
theorem fineBoundsCannotBothApply (fine d : Nat) (h : d < 50000) :
    ¬ (fineBClauses (some d) fine = (y,y)) := by
  simp [fineBClauses,money,y]; omega
theorem upperTermDisjunction :
    penaltyA (some 100000) y .house 24 100000 200000 = y ∧
    penaltyA (some 100000) y .state 37 100000 200000 = n ∧
    penaltyA (some 100000) y .absent 0 100000 200000 = y ∧
    penaltyA (some 100000) y .absent 0 0 0 = n := by decide
theorem proposedOnSameRecord :
    proposed127 .malicious packet hostile (gradeFrom y (damageAmount y (some 110000) (some 450000)))
      ⟨some 110000,some 450000⟩ ⟨.state,120,0⟩ = n ∧
    proposed127 .minor packet hostile (gradeFrom n (some 110000))
      ⟨some 110000,some 450000⟩ ⟨.absent,0,330000⟩ = y ∧
    proposed127 .minor packet hostile (gradeFrom n (some 110000))
      ⟨some 110000,some 450000⟩ ⟨.absent,0,1350000⟩ = n := by decide
theorem unknownLossResolution :
    proposed127A grounds ⟨none,some 300000⟩ ⟨.absent,0,900000⟩ = y ∧
    proposed127A grounds ⟨none,some 300000⟩ ⟨.state,60,0⟩ = none ∧
    proposed127A grounds ⟨none,some 300000⟩ ⟨.state,61,0⟩ = n := by decide
theorem proposedMemorial :
    proposed126A {glass with memorialClause := y} reckless
      ⟨some 1000,some 100000⟩ ⟨.house,24,600000⟩ 300000 = y ∧
    proposed126A glass reckless ⟨some 1000,some 100000⟩ ⟨.house,24,600000⟩ 300000 = n := by decide
def rows : List (Nat × T × T) :=
  [(1787,vandal126A glass reckless,penaltyA none n .state 36 0 0),
   (1788,tag126B sticker,penaltyB .house 24 0),
   (1789,malicious127 packet hostile (grade 130000 130000),sanction127 .malicious none .state 120 0),
   (1790,wanton127 packet reckless (grade 130000 130000),sanction127 .wanton none .unspecified 30 0),
   (1791,minor127 packet reckless (grade 50000 50000),sanction127 .minor none .unspecified 30 0),
   (1792,siteGrade grounds (some 500000) false,sitePenalty false none .house 30 0),
   (1793,siteGrade grounds (some 500001) true,sitePenalty true none .state 60 0),
   (1794,threat127A n n y y,threatPenalty .jail 12 0)]
def check : IO Unit := do
  for (i,a,b) in rows do
    unless a == y && b == y do throw (IO.userError s!"row {i}")
    IO.println s!"ROW {i}"
  let mut count := 0
  for c in [99000:121001] do
    unless (listHigh c == y && high127 (grade c c) == n) == (c > 100000 && c ≤ 120000) do
      throw (IO.userError "misclassification boundary")
    count := count + 1
  IO.println s!"PASS {count} amounts"
#eval check
end Damage

#print axioms Damage.complaintSeparate
#print axioms Damage.postedByLaw
#print axioms Damage.civilCost
#print axioms Damage.generalNotSpecific
#print axioms Damage.riskNeeded
#print axioms Damage.specialService
#print axioms Damage.propertyNotLoss
#print axioms Damage.processSeparate
#print axioms Damage.cleanupScope
#print axioms Damage.privateSticker
#print axioms Damage.tagFineUnresolved
#print axioms Damage.residualMatters
#print axioms Damage.repairInsteadOfReplacement
#print axioms Damage.chargeVsProof
#print axioms Damage.thresholdDiscrepancy
#print axioms Damage.illustrativeCase
#print axioms Damage.threeMonthWitness
#print axioms Damage.monthsWindow
#print axioms Damage.maliciousConjunction
#print axioms Damage.highFine
#print axioms Damage.wantonDisjunction
#print axioms Damage.groundsBoundary
#print axioms Damage.distinctDefenses
#print axioms Damage.valueDifferentFromDamage
#print axioms Damage.worshipNotSchool
#print axioms Damage.civilBoundaries
#print axioms Damage.jointPresenceAlone
#print axioms Damage.incompleteCrossReference
#print axioms Damage.worshipQualification
#print axioms Damage.remediesSeparate
#print axioms Damage.fineBoundsCannotBothApply
#print axioms Damage.upperTermDisjunction
#print axioms Damage.proposedOnSameRecord
#print axioms Damage.unknownLossResolution
#print axioms Damage.proposedMemorial

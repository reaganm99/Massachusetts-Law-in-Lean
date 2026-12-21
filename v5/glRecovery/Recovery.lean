import Std


namespace Recovery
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

def interval (x a b : Nat) := money (a ≤ x ∧ x ≤ b)
def agree (x z : T) := if x == z then x else none




-- Metadata classification concerns present general-law text only. It does
-- not decide the effect of a special act or a saved pre-repeal claim.
inductive Label
  | noSuchSection | inoperative | specialAct | referendum | terminated
  | unresolved | substantive
  deriving DecidableEq, Repr
def bodyEligible (label : Label) (hasBody : Bool) : T :=
  match label,hasBody with
  | .substantive,true => y
  | .noSuchSection,false | .inoperative,false | .specialAct,false
  | .referendum,false | .terminated,false => n
  | _,_ => none
def externalEffect (label : Label) (separateAuthority : T) :=
  if label == .specialAct then separateAuthority else (none : T)

-- c.4 §6: each interpretive rule remains subject to the preamble.
def defaultRule (contraryManifestIntent repugnantContext result : T) :=
  consensus (alt contraryManifestIntent repugnantContext) none result
def nonrevival (repeal becameLaw popularVoteOnReferendumPetition : T) :=
  both repeal (neg (both becameLaw popularVoteOnReferendumPetition))
def preserved (effectiveRepeal earlierSanctionIncurred pendingAtRepeal coveredProceeding : T) :=
  both effectiveRepeal (alt earlierSanctionIncurred (both pendingAtRepeal coveredProceeding))
def preservationRule (manifest context effective earlier pending covered : T) :=
  defaultRule manifest context (preserved effective earlier pending covered)
def specializedUsage (technical particularLegalMeaning : T) := alt technical particularLegalMeaning
def expansiveReadingPossible (singularPlural gender : T) := alt singularPlural gender
def majority (total approvals : Nat) := money (3 ≤ total ∧ approvals ≤ total ∧ total < 2*approvals)
def sworn (justice notary writtenDeclaration : T) := anyOf [justice,notary,writtenDeclaration]
def acknowledged (justice notary : T) := alt justice notary
structure Ballot where
  presentVoting : Nat
  yes : Nat
def meetsRatio (numerator denominator : Nat) (b : Ballot) :=
  money (denominator > 0 ∧ numerator ≤ denominator ∧ 2*numerator > denominator ∧
    b.presentVoting > 0 ∧ b.yes ≤ b.presentVoting ∧ b.yes*denominator ≥ b.presentVoting*numerator)
def council (twoBranches : T) (num den : Nat) (a b : Ballot) :=
  both (meetsRatio num den a) (alt (neg twoBranches) (meetsRatio num den b))
def publishedByTitle (titleClaimsPublished circulationThere : T) :=
  both titleClaimsPublished circulationThere
def publication (localExists localPublication generalExists generalPublication countyPublication : T) :=
  anyOf [localPublication,both (neg localExists) generalPublication,
    every [neg localExists,neg generalExists,countyPublication]]
def perViolation (number sanction : Nat) := number*sanction
def quorumNotAuthorized (members : Nat) (delegated conflictsWithFifth specificAuthority : T) :=
  every [money (3 ≤ members),delegated,conflictsWithFifth,neg specificAuthority]
def severable (invalidityAdjudged otherPartValid : T) := both invalidityAdjudged otherPartValid

-- c.268 §1A / c.4 §6 Sixth. Dispensing with an oath is not dispensing
-- with an independent acknowledgment requirement.
structure Declaration where
  writingRequiredByLaw : T
  containsDeclaration : T
  verifiedByDeclaration : T
  signed : T
  issued : T
  wilfullyFalse : T
  material : T
def declaration (d : Declaration) :=
  both d.writingRequiredByLaw (alt d.containsDeclaration d.verifiedByDeclaration)
def perjury (d : Declaration) :=
  every [declaration d,d.signed,d.issued,d.wilfullyFalse,d.material]

-- c.4 §4A. Not a repeal of the entire special act outside the town.
structure Revocation where
  townAcceptedByVoters : T
  threeYearsExpired : T
  daysBeforeAnnualMeeting : Option Nat
  population : Option Nat
  registered : Nat
  validSignatures : Nat
  enablingOnly : T
  chapter31Or32 : T
  ownRevocationProvision : T
  capitalOrImprovement : T
  districtMembership : T
  filedWithSelectmen : T
def excluded4A (r : Revocation) :=
  anyOf [above r.population 15000,r.enablingOnly,r.chapter31Or32,r.ownRevocationProvision,
    r.capitalOrImprovement,r.districtMembership]
def sufficientSignatures (total valid : Nat) :=
  money (total > 0 ∧ valid ≤ total ∧ valid*10 ≥ total)
def ballotDuty (r : Revocation) :=
  every [r.townAcceptedByVoters,r.threeYearsExpired,atLeast r.daysBeforeAnnualMeeting 90,
    sufficientSignatures r.registered r.validSignatures,neg (excluded4A r),r.filedWithSelectmen]
def revocation (r : Revocation) (nextAnnualElection officialQuestion : T) (v : Ballot) :=
  every [ballotDuty r,nextAnnualElection,officialQuestion,
    money (v.yes ≤ v.presentVoting ∧ v.presentVoting < 2*v.yes)]
def firstNextMonth (year month : Nat) :=
  if month = 12 then (year+1,1,1) else (year,month+1,1)
def preservesRights (revoked contract civilService tenure pensionRetirement : T) :=
  both revoked (anyOf [contract,civilService,tenure,pensionRetirement])

-- c.6E §5: mandatory floor, not an exhaustive code of agency standards.
structure Topics where
  forceAndReporting : T
  conduct : T
  responses : T
  investigations : T
  juvenile : T
  internalAndComplaints : T
  transport : T
  evidence : T
def topicsMet (t : Topics) :=
  every [t.forceAndReporting,t.conduct,t.responses,t.investigations,t.juvenile,
    t.internalAndComplaints,t.transport,t.evidence]
def standardFloor (t : Topics) (division consultation commissionApproval established implemented : T) :=
  every [topicsMet t,division,consultation,commissionApproval,established,implemented]
def agencyDuties (isLawEnforcementAgency certified chapterCompliance ruleCompliance : T) :=
  both isLawEnforcementAgency (every [certified,chapterCompliance,ruleCompliance])

-- c.7B §2 governance. Public members are distinct people represented by
-- unique IDs. Expertise in both subject areas may be in the same person.
structure Member where
  id : Nat
  governorAppointment : T
  reappointed : T
  realEstate : T
  finance : T
  termYears : Nat
def authorizedTerm (initial : T) (years : Nat) :=
  consensus initial (money (1 ≤ years ∧ years ≤ 3)) (money (years = 3))
def appointed (initial : T) (m : Member) :=
  every [m.governorAppointment,neg m.reappointed,authorizedTerm initial m.termYears]
def composition (initial secretaryOrDesigneeChair inspectorOrDesignee : T) (members : List Member) :=
  let terms := members.map Member.termYears
  every [secretaryOrDesigneeChair,inspectorOrDesignee,money (members.length = 3),
    money ((members.map Member.id).eraseDups.length = 3),every (members.map (appointed initial)),
    anyOf (members.map Member.realEstate),anyOf (members.map Member.finance),
    consensus initial (money (terms.eraseDups.length = 3)) y]
def memberSupport (unpaid necessaryExpensesReimbursed secretaryStaff : T) :=
  every [unpaid,necessaryExpensesReimbursed,secretaryStaff]
def recusal (memberProjectApproval personalInterest immediateFamilyInterest financialBenefit : T) :=
  both memberProjectApproval (anyOf [personalInterest,immediateFamilyInterest,financialBenefit])

-- c.90 §7AA and §13A. Thresholds use completed years, hundredths of an
-- inch and whole pounds. A missing fact stays unknown.
structure Trip where
  age : Option Nat
  heightHundredths : Option Nat
  onWay : T
  motorVehicle : T
  passenger : T
  operator : T
  schoolBus : T
  preJuly1966 : T
  beltsInstalled : T
  cannotUseBothChildSystems : T
  writtenMedicalConditionAndReasons : T
  restraintMeetsInstructions : T
  beltMeetsInstructions : T
  licensedTaxiWithoutChildDevice : T
def below (x : Option Nat) (k : Nat) := neg (atLeast x k)
def exception7AA (t : Trip) :=
  anyOf [t.schoolBus,both t.preJuly1966 (neg t.beltsInstalled),
    both t.cannotUseBothChildSystems t.writtenMedicalConditionAndReasons]
def subject7AA (t : Trip) :=
  every [t.onWay,t.motorVehicle,t.passenger,below t.age 13,neg (exception7AA t)]
def restraint7AA (t : Trip) :=
  every [subject7AA t,below t.age 8,neg (above t.heightHundredths 5700)]
def belt7AA (t : Trip) := both (subject7AA t) (neg (restraint7AA t))
def violation7AA (t : Trip) :=
  alt (both (restraint7AA t) (neg t.restraintMeetsInstructions))
    (both (belt7AA t) (neg t.beltMeetsInstructions))
def operatorFine7AA (t : Trip) (operatorViolationEstablished : T) (cents : Nat) :=
  every [violation7AA t,operatorViolationEstablished,neg t.licensedTaxiWithoutChildDevice,
    money (0 < cents ∧ cents ≤ 2500)]
def physicianImmunity (coveredIssueOrNonissue civilCase : T) := both coveredIssueOrNonissue civilCase
def barredNegligenceEvidence (civilAction violation : T) := both civilAction violation
structure AdultRule where
  privatePassengerVehicle : T
  vanpool : T
  truck : T
  grossPounds : Option Nat
  unableToWear : T
  physicianCertifiedNatureAndReasons : T
  ruralPostalOnDuty : T
  listedOperations : T
  emergencyVehiclePassenger : T
  sideFacing : T
  noFactoryBelt : T
  antiqueCollection : T
  correctlyWearing : T
def exception13A (t : Trip) (a : AdultRule) :=
  anyOf [both (below t.age 12) (subject7AA t),t.preJuly1966,
    both a.unableToWear a.physicianCertifiedNatureAndReasons,
    a.ruralPostalOnDuty,a.listedOperations,a.emergencyVehiclePassenger,
    every [a.sideFacing,a.noFactoryBelt,a.antiqueCollection],
    both a.truck (atLeast a.grossPounds 18000)]
def vehicleScope (t : Trip) (a : AdultRule) :=
  let rider := anyOf [a.privatePassengerVehicle,a.vanpool,both a.truck (below a.grossPounds 18000)]
  let narrow := alt (both t.operator a.privatePassengerVehicle) (both t.passenger rider)
  agree narrow (both (alt t.operator t.passenger) rider)
def violation13A (t : Trip) (a : AdultRule) :=
  every [t.onWay,t.motorVehicle,vehicleScope t a,neg (exception13A t a),neg a.correctlyWearing]
def ownAssessment (t : Trip) (a : AdultRule) (cents : Nat) :=
  every [violation13A t a,alt t.operator (both t.passenger (atLeast t.age 16)),money (cents = 2500)]
def additionalText (t : Trip) (a : AdultRule) :=
  every [t.motorVehicle,t.passenger,atLeast t.age 12,below t.age 16,neg a.correctlyWearing]
def additional13A (t : Trip) (a : AdultRule) :=
  agree (additionalText t a) (both (additionalText t a) (violation13A t a))
def additionalCents (confirmedPassengers : Nat) := 2500 * confirmedPassengers
def enforce13A (violation operatorStoppedForSeparateOffense : T) :=
  both violation operatorStoppedForSeparateOffense
def overlap12 (t : Trip) (a : AdultRule) := both (violation7AA t) (additional13A t a)
-- Compare a literal model of the age language of public guidance.
-- This is a diagnostic, not an alternative source of binding law.
def guidancePassenger (t : Trip) (a : AdultRule) :=
  every [t.passenger,atLeast t.age 13,neg a.correctlyWearing]
def guidanceDifference (t : Trip) (a : AdultRule) :=
  let statutory := additional13A t a
  let guide := guidancePassenger t a
  alt (both statutory (neg guide)) (both (neg statutory) guide)
def movingSurchargeExclusion (under7AA under13A : T) := alt under7AA under13A

-- c.90C §3(A)(1)-(4): civil-only branch. General consequences of
-- payment are kept distinct from the special surcharge exclusion.
def civilOnly (civilInfraction associatedCrime : T) := both civilInfraction (neg associatedCrime)
def assessmentDuty (civilOnlyCase citationIssued : T) := both civilOnlyCase citationIssued
def timely20 (sinceCitation : Option Nat) := neg (above sinceCitation 20)
def validPayment (days : Option Nat) (fullAmount marked authorizedForm
    mailedToRegistrar personalDelivery agentAuthorizedInWriting normalOfficeHours : T) :=
  every [timely20 days,fullAmount,marked,authorizedForm,alt mailedToRegistrar
    (both normalOfficeHours (alt personalDelivery agentAuthorizedInWriting))]
def hearingRequest (days : Option Nat) (signed mailedCitation correctAddress : T) (feeCents : Nat) :=
  every [timely20 days,signed,mailedCitation,correctAddress,money (feeCents = 2500)]
def lateBar (days : Option Nat) (registrarFindsGoodCause outsideControl : T) :=
  both (above days 20) (neg (both registrarFindsGoodCause outsideControl))
def personnelRetention (dollars : Nat) := money (dollars ≤ 200000)
def finalDisposition (assessmentPaid : T) := assessmentPaid
def generalAdmission (paid registrarAction safeDriverPlan : T) :=
  both paid (alt registrarAction safeDriverPlan)
def specialConflict (paid coveredSpecial : T) := both (generalAdmission paid n y) coveredSpecial

def declarationExample : Declaration := ⟨y,y,n,y,y,y,y⟩
def town : Revocation := ⟨y,y,some 90,some 15000,101,11,n,n,n,n,n,y⟩
def standards : Topics := ⟨y,y,y,y,y,y,y,y⟩
def members : List Member := [⟨1,y,n,y,y,1⟩,⟨2,y,n,n,n,2⟩,⟨3,y,n,n,n,3⟩]
def trip (age : Nat) : Trip :=
  ⟨some age,some 5700,y,y,y,n,n,n,y,n,n,n,n,n⟩
def car : AdultRule := ⟨y,n,n,none,n,n,n,n,n,n,n,n,n⟩

def linked : List (Nat × T) :=
  [(18693,revocation town y y ⟨7,4⟩),
   (18696,preservationRule n n y y n n),
   (21518,standardFloor standards y y y y y),
   (21668,composition y y y members),
   (27854,additional13A (trip 12) car),
   (28100,restraint7AA (trip 7)),
   (28231,hearingRequest (some 20) y y y 2500),
   (44438,perjury declarationExample)]
def reviewed : List (Nat × Label) := [
  (18698,.specialAct),
  (18813,.noSuchSection),
  (19141,.noSuchSection),
  (19230,.noSuchSection),
  (19295,.inoperative),
  (19707,.noSuchSection),
  (19806,.noSuchSection),
  (19906,.noSuchSection),
  (20209,.noSuchSection),
  (20514,.noSuchSection),
  (21259,.inoperative),
  (21262,.inoperative),
  (21443,.noSuchSection),
  (21519,.noSuchSection),
  (21669,.noSuchSection),
  (23476,.noSuchSection),
  (24017,.noSuchSection),
  (24124,.noSuchSection),
  (24130,.noSuchSection),
  (24138,.noSuchSection),
  (24164,.noSuchSection),
  (24184,.noSuchSection),
  (24217,.noSuchSection),
  (24219,.noSuchSection),
  (24233,.noSuchSection),
  (28073,.inoperative),
  (28102,.referendum),
  (29024,.noSuchSection),
  (29166,.noSuchSection),
  (32011,.noSuchSection),
  (32300,.noSuchSection),
  (33065,.noSuchSection),
  (33149,.noSuchSection),
  (33523,.noSuchSection),
  (35347,.noSuchSection),
  (36342,.noSuchSection),
  (38279,.noSuchSection),
  (38746,.noSuchSection),
  (38931,.terminated),
  (39135,.noSuchSection),
  (39165,.noSuchSection),
  (41727,.noSuchSection)]

theorem textAtTwelve : guidanceDifference (trip 12) car = y := by decide
theorem guideShared : guidanceDifference (trip 13) car = n ∧ guidanceDifference (trip 15) car = n := by decide
theorem guideOver : guidanceDifference (trip 16) car = y ∧ ownAssessment (trip 16) car 2500 = y := by decide
theorem guideExact (age : Nat) :
  ((age ≥ 12 ∧ age < 16) ∧ ¬ age ≥ 13) ∨ (age ≥ 13 ∧ ¬(age ≥ 12 ∧ age < 16)) ↔
  age = 12 ∨ age ≥ 16 := by omega
theorem ratioNeedsEach : council y 2 3 ⟨9,6⟩ ⟨6,4⟩ = y ∧ council y 2 3 ⟨9,6⟩ ⟨6,3⟩ = n := by decide
theorem quorumException : quorumNotAuthorized 3 y y y = n := by decide
theorem unpaid : memberSupport n y y = n := by decide
theorem penaltyTwo : perViolation 2 25 = 50 := by decide
theorem nonRevive : nonrevival y y n = y ∧ nonrevival y y y = n := by decide
theorem specialUnresolved : externalEffect .specialAct none = none := by decide
theorem staleStatus : bodyEligible .unresolved false = none ∧ bodyEligible .substantive false = none := by decide
theorem conflict : bodyEligible .terminated true = none := by decide
theorem preexisting : preserved y y n n = y := by decide
theorem pending : preserved y n y y = y ∧ preserved y n y n = n := by decide
theorem context : preservationRule y n y y n n = none := by decide
theorem majorityThree : majority 3 2 = y ∧ majority 2 2 = n := by decide
theorem joint : quorumNotAuthorized 4 y y n = y := by decide
theorem branchThreshold : council y 2 3 ⟨9,9⟩ ⟨6,2⟩ = n ∧ meetsRatio 2 3 ⟨15,11⟩ = y := by decide
theorem fallback : publication n n n n y = y ∧ publication n n y n y = n := by decide
theorem otherParts : severable y y = y := by decide
theorem material : perjury {declarationExample with material := n} = n := by decide
theorem acknowledgment : sworn n n y = y ∧ acknowledged n n = n := by decide
theorem population : ballotDuty {town with population := some 15001} = n := by decide
theorem dayThreshold : ballotDuty {town with daysBeforeAnnualMeeting := some 89} = n := by decide
theorem invalidCount : sufficientSignatures 101 10 = n ∧ sufficientSignatures 101 11 = y := by decide
theorem tie : revocation town y y ⟨8,4⟩ = n := by decide
theorem excluded : ballotDuty {town with enablingOnly := y} = n := by decide
theorem yearRoll : firstNextMonth 2026 12 = (2027,1,1) := by decide
theorem preservedPension : preservesRights y n n n y = y := by decide
theorem incomplete : standardFloor {standards with evidence := none} y y y y y = none := by decide
theorem noConsultation : standardFloor standards y n y y y = n := by decide
theorem certifiedOnly : agencyDuties y y y n = n := by decide
theorem renewal : composition n y y members = n := by decide
theorem recuse : recusal y n y n = y := by decide
theorem height : restraint7AA {(trip 7) with heightHundredths := some 5701} = n := by decide
theorem heightBelt : belt7AA {(trip 7) with heightHundredths := some 5701} = y := by decide
theorem ageEight : belt7AA (trip 8) = y ∧ restraint7AA (trip 8) = n := by decide
theorem uncertain : restraint7AA {(trip 7) with heightHundredths := none} = none := by decide
theorem ageThirteen : subject7AA (trip 13) = n := by decide
theorem olderVehicle : subject7AA {(trip 7) with preJuly1966 := y} = y := by decide
theorem olderUnbelted : subject7AA {(trip 7) with preJuly1966 := y, beltsInstalled := n} = n := by decide
theorem childPenalty : operatorFine7AA {(trip 7) with licensedTaxiWithoutChildDevice := y} y 1000 = n := by decide
theorem smallFine : operatorFine7AA (trip 7) y 1000 = y := by decide
theorem ageTwelve : overlap12 (trip 12) car = y := by decide
theorem beforeTwelve : violation13A (trip 11) car = n := by decide
theorem operator : additional13A (trip 15) car = y ∧ ownAssessment (trip 15) car 2500 = n := by decide
theorem ownPassenger : additional13A (trip 16) car = n ∧ ownAssessment (trip 16) car 2500 = y := by decide
theorem fixed : ownAssessment (trip 16) car 2499 = n := by decide
theorem enforcement : enforce13A y n = n := by decide
theorem truck : violation13A (trip 16) {car with privatePassengerVehicle := n, truck := y, grossPounds := some 18000} = n := by decide
theorem tooLate : hearingRequest (some 21) y y y 2500 = n := by decide
theorem goodCause : lateBar (some 21) y y = n ∧ lateBar (some 21) y n = y := by decide
theorem form : validPayment (some 20) y y y n n y y = y := by decide
theorem fundCap : personnelRetention 200001 = n := by decide
theorem surcharge : specialConflict y (movingSurchargeExclusion y n) = y := by decide
theorem exclusion (l : Label) : bodyEligible l false ≠ y := by cases l <;> decide
theorem chargeIncrement (p : Nat) : additionalCents (p+1) = additionalCents p + 2500 := by
  unfold additionalCents
  omega
theorem signatures (r s : Nat) : s*10 ≥ r ↔ s ≥ (r+9)/10 := by omega
theorem onlyOverlap (age : Nat) : age < 13 ∧ (age ≥ 12 ∧ age < 16) ↔ age = 12 := by omega

def check : IO Unit := do
  for (i,l) in reviewed do
    unless bodyEligible l false == n do throw (IO.userError "status")
    IO.println s!"GAP {i} {repr l}"
  for (i,b) in linked do
    unless b == y do throw (IO.userError "link")
    IO.println s!"LAW {i}"
  let mut count := 0
  for age in [0:30] do
    for height in [5600:5801] do
      let t := {(trip age) with heightHundredths := some height}
      unless restraint7AA t == some (decide (age < 8 ∧ height ≤ 5700)) &&
        overlap12 t car == some (decide (age = 12)) &&
        ownAssessment t car 2500 == some (decide (age ≥ 16)) &&
        guidanceDifference t car == some (decide (age = 12 ∨ age ≥ 16)) do
        throw (IO.userError "ages")
      count := count + 1
  IO.println s!"PASS {count} pairs"
#eval check
end Recovery

#print axioms Recovery.textAtTwelve
#print axioms Recovery.guideShared
#print axioms Recovery.guideOver
#print axioms Recovery.guideExact
#print axioms Recovery.ratioNeedsEach
#print axioms Recovery.quorumException
#print axioms Recovery.unpaid
#print axioms Recovery.penaltyTwo
#print axioms Recovery.nonRevive
#print axioms Recovery.specialUnresolved
#print axioms Recovery.staleStatus
#print axioms Recovery.conflict
#print axioms Recovery.preexisting
#print axioms Recovery.pending
#print axioms Recovery.context
#print axioms Recovery.majorityThree
#print axioms Recovery.joint
#print axioms Recovery.branchThreshold
#print axioms Recovery.fallback
#print axioms Recovery.otherParts
#print axioms Recovery.material
#print axioms Recovery.acknowledgment
#print axioms Recovery.population
#print axioms Recovery.dayThreshold
#print axioms Recovery.invalidCount
#print axioms Recovery.tie
#print axioms Recovery.excluded
#print axioms Recovery.yearRoll
#print axioms Recovery.preservedPension
#print axioms Recovery.incomplete
#print axioms Recovery.noConsultation
#print axioms Recovery.certifiedOnly
#print axioms Recovery.renewal
#print axioms Recovery.recuse
#print axioms Recovery.height
#print axioms Recovery.heightBelt
#print axioms Recovery.ageEight
#print axioms Recovery.uncertain
#print axioms Recovery.ageThirteen
#print axioms Recovery.olderVehicle
#print axioms Recovery.olderUnbelted
#print axioms Recovery.childPenalty
#print axioms Recovery.smallFine
#print axioms Recovery.ageTwelve
#print axioms Recovery.beforeTwelve
#print axioms Recovery.operator
#print axioms Recovery.ownPassenger
#print axioms Recovery.fixed
#print axioms Recovery.enforcement
#print axioms Recovery.truck
#print axioms Recovery.tooLate
#print axioms Recovery.goodCause
#print axioms Recovery.form
#print axioms Recovery.fundCap
#print axioms Recovery.surcharge
#print axioms Recovery.exclusion
#print axioms Recovery.chargeIncrement
#print axioms Recovery.signatures
#print axioms Recovery.onlyOverlap

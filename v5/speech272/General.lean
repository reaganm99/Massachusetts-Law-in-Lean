import Std
namespace MASpeech
-- The inputs below are legal findings only. No media or representation is processed.
structure Finding where
  assessedAsWhole : Bool := true
  adultCountyTest : Bool := true
  patentOffensiveness : Bool := true
  seriousValue : Bool := false
  minorSubjectAndAppeal : Bool := false
  countySuitabilityViolation : Bool := false
  seriousValueForMinors : Bool := false
def obscene (x : Finding) := x.assessedAsWhole && x.adultCountyTest &&
  x.patentOffensiveness && !x.seriousValue
def harmful (x : Finding) := obscene x || (x.assessedAsWhole &&
  x.minorSubjectAndAppeal && x.countySuitabilityViolation && !x.seriousValueForMinors)
def onlyMinor : Finding := {adultCountyTest := false, minorSubjectAndAppeal := true, countySuitabilityViolation := true}
theorem implication (x : Finding) (h : obscene x = true) : harmful x = true := by simp [harmful,h]
theorem reverseFails : harmful onlyMinor = true ∧ obscene onlyMinor = false := by decide
theorem wholeRequired (x : Finding) : harmful {x with assessedAsWhole := false} = false := by
  simp [harmful,obscene]

structure Entity where
  bonaFideInstitution : Bool := false
  institutionEmployee : Bool := false
  educationalAffiliateEmployee : Bool := false
  withinEmployment : Bool := false
  licensedTheaterAndCode : Bool := false
  employedForShow : Bool := false
  manager : Bool := false
  licensedOperatorOrAssistant : Bool := false
  financialInterest : Bool := false
  programmingAuthority : Bool := false
def education (e : Entity) := e.bonaFideInstitution ||
  (e.withinEmployment && (e.institutionEmployee || e.educationalAffiliateEmployee))
def theater32 (e : Entity) := e.licensedTheaterAndCode && e.employedForShow &&
  !e.financialInterest && ((e.manager && !e.programmingAuthority) || e.licensedOperatorOrAssistant)
def mgr : Entity := {licensedTheaterAndCode := true, employedForShow := true,manager := true}
theorem authorityBreaks : theater32 mgr = true ∧
    theater32 {mgr with programmingAuthority := true} = false ∧
    theater32 {mgr with financialInterest := true} = false := by decide
theorem inScopeOnly : education {institutionEmployee := true} = false ∧
    education {institutionEmployee := true,withinEmployment := true} = true := by decide

structure General where
  findings : Finding := {}
  actor : Entity := {}
  parentalOrGuardian : Bool := false
  electronic : Bool := false
  purposeful : Bool := true
  directed : Bool := false
  knowsOrBelievesMinor : Bool := true
  distributed : Bool := true
  possession : Bool := false
  intentToDisseminate : Bool := false
  awareOfCharacter : Bool := true
  book : Bool := false
  procedures28I : Bool := false

def held (x : General) := x.possession && x.intentToDisseminate
def recipient (x : General) := x.knowsOrBelievesMinor && (!x.electronic || x.directed)
def defenses (x : General) := education x.actor || theater32 x.actor
def screen28 (x : General) : Option Bool :=
  if !harmful x.findings || !recipient x || x.parentalOrGuardian || defenses x then some false
  else if x.awareOfCharacter && ((x.distributed && x.purposeful) || held x) then some true
  else if held x then none else some false
def elements29 (x : General) := obscene x.findings && x.awareOfCharacter &&
  (x.distributed || held x) && !defenses x
def screen29 (x : General) : Option Bool :=
  if !elements29 x then some false
  else if !x.book || x.procedures28I then some true
  else if x.distributed then some false else none

theorem harmOnly : screen28 {findings := onlyMinor} = some true ∧
    screen29 {findings := onlyMinor} = some false := by decide
theorem parentalScope :
    screen28 {parentalOrGuardian := true} = some false ∧ screen29 {parentalOrGuardian := true} = some true := by decide
theorem electronicLimit : screen28 {electronic := true} = some false ∧
    screen28 {electronic := true,directed := true} = some true := by decide
theorem possessionKnowledge :
    screen28 {distributed := false,possession := true,intentToDisseminate := true,awareOfCharacter := false} = none := by decide
theorem zoneBook :
    elements29 {book := true} = true ∧ screen29 {book := true} = some false ∧
    screen29 {book := true,procedures28I := true} = some true := by decide

inductive Era where
  | zubiel | interim | revised
  deriving DecidableEq
def pureOnlineText28 (v : Era) (x : General) : Option Bool :=
  match v with
  | .zubiel => some false
  | .interim => none
  | .revised => screen28 {x with electronic := true}
theorem versioned : pureOnlineText28 .zubiel {directed := true} = some false ∧
    pureOnlineText28 .interim {directed := true} = none ∧
    pureOnlineText28 .revised {directed := true} = some true := by decide

structure Notice where
  namedBook : Bool := true
  summaryCause : Bool := true
  returnDays : Nat := 30
  bostonTwoSuccessiveWeeks : Bool := true
  suffolk : Bool := false
  countyTwoSuccessiveWeeks : Bool := true
  listedRecipients : Bool := true
  registeredToAll : Bool := true
  leadDays : Nat := 14
def noticeC (x : Notice) := x.namedBook && x.summaryCause && decide (x.returnDays ≤ 30) &&
  x.bostonTwoSuccessiveWeeks && (x.suffolk || x.countyTwoSuccessiveWeeks) &&
  (!x.listedRecipients || (x.registeredToAll && decide (14 ≤ x.leadDays)))
def defaultE (answered motion noContrary finding : Bool) := !answered && motion && noContrary && finding
def juryD (interested answersInTime claims : Bool) := interested && answersInTime && claims
inductive Presumption where
  | nothing | content | knows | lacks
  deriving DecidableEq
def text28H (filedBefore : Bool) (finalBefore : Option Bool) (obsceneFinding : Bool) : Presumption :=
  if !filedBefore then .nothing else
  match finalBefore with
  | none => .content
  | some false => .lacks
  | some true => if obsceneFinding then .knows else .nothing
theorem leadTime : noticeC {} = true ∧ noticeC {leadDays := 13} = false ∧
    noticeC {returnDays := 31} = false := by decide
theorem twoPapers : noticeC {countyTwoSuccessiveWeeks := false} = false ∧
    noticeC {countyTwoSuccessiveWeeks := false,suffolk := true} = true := by decide
theorem noAutomaticDefault : defaultE false true true false = false := by decide
theorem presumptionDifference : text28H true none true = .content ∧
    text28H true (some true) true = .knows ∧ text28H true (some false) true = .lacks := by decide

def preliminary30 (statutoryClaim book meets28I notice : Bool) :=
  statutoryClaim && (!book || meets28I) && notice
def deadlines30 (toTrial toDecision : Nat) := decide (toTrial ≤ 1 ∧ toDecision ≤ 2)
theorem noticeRequired (a b c : Bool) : preliminary30 a b c false = false := by simp [preliminary30]
theorem deadlines : deadlines30 1 2 = true ∧ deadlines30 2 1 = false := by decide
end MASpeech
#print axioms MASpeech.implication
#print axioms MASpeech.reverseFails
#print axioms MASpeech.wholeRequired
#print axioms MASpeech.authorityBreaks
#print axioms MASpeech.inScopeOnly
#print axioms MASpeech.harmOnly
#print axioms MASpeech.parentalScope
#print axioms MASpeech.electronicLimit
#print axioms MASpeech.possessionKnowledge
#print axioms MASpeech.zoneBook
#print axioms MASpeech.versioned
#print axioms MASpeech.leadTime
#print axioms MASpeech.twoPapers
#print axioms MASpeech.noAutomaticDefault
#print axioms MASpeech.presumptionDifference
#print axioms MASpeech.noticeRequired
#print axioms MASpeech.deadlines

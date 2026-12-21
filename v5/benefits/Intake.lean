import Std
namespace MA.Intake
def availableSupplement (stateOpted : Bool) := stateOpted
def better (x y : Option Nat) : Option Nat :=
 match x,y with
 | some a,some b => some (max a b)
 | none,r => r
 | l,none => l
def category (age senior : Nat) (disability blindness : Option Nat) :=
 better (if age ≥ 65 then some senior else none) (better disability blindness)
def arrangementA (notInEarlierGroups : Bool) (paid spouseExcluded expenses : Nat) :=
 notInEarlierGroups && decide (0 < expenses ∧ 2*expenses ≤ 3*(paid-spouseExcluded))
def bRoute (otherHousehold a e g : Bool) := !(otherHousehold || a || e || g)
theorem rank (a d b : Nat) : category 65 a (some d) (some b) = some (max a (max d b)) := rfl
theorem absence : availableSupplement true ∧ category 64 500 none none = none := by decide
theorem household : arrangementA true 200 0 300 ∧ ¬ arrangementA true 200 1 300 ∧ ¬ bRoute false true false false := by decide
def foodAuthority (part : Nat) := decide (270 ≤ part ∧ part ≤ 282)
def mayFile (name address member authorizedRep : Bool) :=
 name && address && (member || authorizedRep)
def interview (member authorizedRep : Bool) := member || authorizedRep
def enrolled (started normal graduated suspended expelled dropped returningNextNormal : Bool) :=
 started && normal && !(graduated || suspended || expelled || dropped) && returningNextNormal
theorem filing : mayFile true true false true ∧ ¬ interview false false := by decide
theorem term : enrolled true true false false false false true ∧
 ¬ enrolled true true false true false false true := by decide
theorem authority : foodAuthority 270 ∧ foodAuthority 282 ∧ ¬ foodAuthority 283 := by decide
def separate (age gross standard : Nat) (unable obvious physician verifiedIncome : Bool) :=
 decide (60 ≤ age ∧ 100*gross ≤ 165*standard) && unable && (obvious || physician) && verifiedIncome
def sua (approved currentPosted : Bool) (value : Nat) : Option Nat :=
 if approved && currentPosted then some value else none
theorem income : separate 60 165 100 true false true true ∧
 ¬ separate 60 166 100 true true false true ∧ ¬ separate 60 165 100 true false false true := by decide
theorem noDefault : sua false true 0 = none ∧ sua true true 0 = some 0 := by decide
def revised (size : Nat) (ssi : Bool) (sectionNo : Nat) :=
 decide (size = 1 ∧ (sectionNo = 910 ∨ sectionNo = 920)) && ssi
def cap (age : Nat) (atSSA ssi disqualified married separateFood status earnings : Bool) :=
 atSSA && ssi && !disqualified && !married && separateFood && decide (18 ≤ age) && status && !earnings
def regular (pureSSI meetsCap : Bool) (waitDays : Nat) :=
 pureSSI && (!meetsCap || decide (waitDays > 30))
theorem capAge : cap 18 true true false false true true false ∧
 ¬ cap 18 true true false false true true true := by decide
theorem waiver : revised 1 true 910 ∧ ¬ revised 2 true 910 ∧ ¬ revised 1 true 930 := by decide
theorem delay : regular true true 31 ∧ ¬ regular true true 30 := by decide

def establish (marriage commonLaw court binding ack support bothSigned dor : Bool) :=
 marriage || commonLaw || court || (binding && ack && support && bothSigned) || dor
def verified (birthNamesFather marriageOrCourt cseCopy : Bool) :=
 birthNamesFather || marriageOrCourt || cseCopy
def seek (absent delinquent : Bool) := (absent,delinquent)
def firstFifty (currentCollected : Nat) := min 5000 currentCollected
def eligibilityCount (monthly : Nat) := monthly - 5000
def grantCount (_monthly : Nat) := (0 : Nat)
def distribution (collected paid : Nat) := decide (collected ≤ paid ∧ paid ≤ collected+3)
def snapMonth (tafdc currentDOR : Bool) (receipt cents : Nat) : Option Nat :=
 if tafdc && currentDOR && decide (0 < cents ∧ cents ≤ 5000) then some (receipt+1) else none
theorem drivers : establish false false false true true true true false ∧
 ¬ establish false false false true true true false false ∧ ¬ verified false false false := by decide
theorem responsibility : seek true true = (true,true) := by decide
theorem partition (x : Nat) : firstFifty x + eligibilityCount x = x := by
 unfold firstFifty eligibilityCount; omega
theorem asymmetry (x : Nat) : eligibilityCount x ≠ grantCount x ↔ 5000 < x := by
 unfold eligibilityCount grantCount; omega
theorem lag (c r s : Nat) (h : distribution c r) (p : snapMonth true true r 5000 = some s) :
 c+1 ≤ s ∧ s ≤ c+4 := by
 simp [distribution] at h
 change some (r+1) = some s at p
 simp at p; omega
theorem lagExample : distribution 1 4 ∧ snapMonth true true 4 5000 = some 5 ∧ ¬ distribution 1 5 := by decide
def reverseMortgage (age : Nat) (securedHomeEquity : Bool) := decide (age ≥ 60) && securedHomeEquity
def escrow (hudFss legallyUsable : Bool) := hudFss && !legallyUsable
def disregard (recent adverseNoCause late seriousIllness fep outsideLiable : Bool) :=
 recent && !adverseNoCause && (!late || seriousIllness) && !fep && !outsideLiable
-- Output twice the monetary unit, preserving half-units
def afterCosts (gross work care : Nat) (eligible : Bool) :=
 (gross-work)*(if eligible then 1 else 2) - 2*care
def calculateGrant (monthly limit : Nat) := decide (monthly ≤ limit)
def paper (need payment requested : Bool) := (need || payment) && requested
theorem exclusions : reverseMortgage 60 true ∧ ¬ reverseMortgage 59 true ∧ escrow true false ∧ ¬ escrow true true := by decide
theorem illness : disregard true false true true false false ∧ ¬ disregard true false true true true false := by decide
theorem ordering : afterCosts 1001 200 100 true = 601 ∧ afterCosts 1001 200 100 false = 1402 := by decide
theorem equality : calculateGrant 800 800 ∧ ¬ calculateGrant 801 800 := by decide
theorem copies : paper true false true ∧ paper false true true ∧ ¬ paper true true false := by decide

#print axioms MA.Intake.rank
#print axioms MA.Intake.absence
#print axioms MA.Intake.household
#print axioms MA.Intake.filing
#print axioms MA.Intake.term
#print axioms MA.Intake.authority
#print axioms MA.Intake.income
#print axioms MA.Intake.noDefault
#print axioms MA.Intake.capAge
#print axioms MA.Intake.waiver
#print axioms MA.Intake.delay
#print axioms MA.Intake.drivers
#print axioms MA.Intake.responsibility
#print axioms MA.Intake.partition
#print axioms MA.Intake.asymmetry
#print axioms MA.Intake.lag
#print axioms MA.Intake.lagExample
#print axioms MA.Intake.exclusions
#print axioms MA.Intake.illness
#print axioms MA.Intake.ordering
#print axioms MA.Intake.equality
#print axioms MA.Intake.copies
end MA.Intake

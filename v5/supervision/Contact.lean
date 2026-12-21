import Std
namespace MA.Contact
-- Elements are supplied only as legal findings, not inferred from reports.
structure Conduct where
 intentionalContact : Bool
 objectivelyIndecent : Bool
 withoutJustification : Bool
 noValidConsentEstablished : Bool
 age : Nat
def core (x : Conduct) := x.intentionalContact && x.objectivelyIndecent && x.withoutJustification
def child (x : Conduct) := core x && decide (x.age < 14)
def ordinary (x : Conduct) := core x && decide (14 ≤ x.age) && x.noValidConsentEstablished
structure Disability where
 physicalOrMental : Bool
 permanentOrLongTerm : Bool
 restrictsCareOrProtection : Bool
def vulnerable (age : Nat) (d : Disability) :=
 decide (60 ≤ age) || (d.physicalOrMental && d.permanentOrLongTerm && d.restrictsCareOrProtection)
def enhancedH (x : Conduct) (d : Disability) :=
 core x && x.noValidConsentEstablished && vulnerable x.age d
inductive Venue where | state | house | jail deriving DecidableEq
inductive Term where | life | months (n : Nat) deriving DecidableEq
structure Band where
 place : Venue
 floor : Nat
 cap : Option Nat
 lifeAllowed : Bool
 deriving DecidableEq
def allows (b : Band) (v : Venue) (t : Term) :=
 v == b.place && match t with
 | .life => b.lifeAllowed
 | .months n => decide (0 < n ∧ b.floor ≤ n) && b.cap.all (fun m => decide (n ≤ m))
def offered (choices : List Band) (v : Venue) (t : Term) :=
 choices.any fun b => allows b v t
def fixed (v : Venue) (m : Nat) : Band := ⟨v,0,some m,false⟩
def childOptions := [fixed .state 120,fixed .house 30]
def regular := [fixed .state 60,fixed .jail 30,fixed .house 30]
def elderOptions (repeatSuch : Bool) :=
 if repeatSuch then [fixed .state 240] else childOptions
def noFileOrCWOF (chargedB chargedBHalf chargedBThreeQuarters chargedHSecond chargedOfficerE : Bool) :=
 chargedB || chargedBHalf || chargedBThreeQuarters || chargedHSecond || chargedOfficerE

-- §13B½. The witness must identify a qualifying predicate in the course of the act.
def contemporaneous : List String :=
 ["266/14","266/15","266/16","266/17","266/18","265/26","265/17","265/19",
  "265/15A","265/15B","265/18C","272/29A"]
def aggravated (x : Conduct) (mandatedReporterAtTime commissionOrAttemptDuring : Bool)
 (sectionKey : String) :=
 child x && (mandatedReporterAtTime ||
 (commissionOrAttemptDuring && contemporaneous.contains sectionKey))
-- §13B¾. A document is evidence, not itself a substantive predicate.
inductive Disposition where
 | conviction | delinquent | youthful | factsOnly | other deriving DecidableEq
inductive Jurisdiction where
 | local | otherState | federal | military | territorial | tribal | other deriving DecidableEq
def former : List String :=
 ["13B","13B½","13H","24B","22A","22B","23","23A","22"]
structure Prior where
 previously : Bool
 disposition : Disposition
 origin : Jurisdiction
 localKey : String
 likeViolation : Bool
def priorQualifies (p : Prior) := p.previously &&
 [Disposition.conviction,.delinquent,.youthful].contains p.disposition &&
 match p.origin with
 | .local => former.contains p.localKey
 | .other => false
 | _ => p.likeViolation
def recidivist (x : Conduct) (ps : List Prior) := child x && ps.any priorQualifies
def primaFacie (primaryEstablished certifiedAttested courtPapers authorizedBioRecord : Bool)
 (disposition : Disposition) :=
 primaryEstablished && certifiedAttested && (courtPapers || authorizedBioRecord) &&
 disposition != .other
inductive Enhancement where | duringOrReporter | prior deriving DecidableEq
def floor : Enhancement → Nat
 | .duringOrReporter => 120
 | .prior => 180
def specialBand (e : Enhancement) : Band := ⟨.state,floor e,none,true⟩
def benefitHold (e : Enhancement) (served : Nat) := decide (served < floor e)
def barredDisposition (e : Enhancement) (proposedMonths : Nat) (suspended : Bool) :=
 suspended || decide (proposedMonths < floor e)

def junior : Conduct := ⟨true,true,true,false,13⟩
def mature : Conduct := ⟨true,true,true,true,14⟩
def history : Prior := ⟨true,.youthful,.local,"13H",false⟩
theorem agePartition (x : Conduct) (h : core x = true)
 (k : x.noValidConsentEstablished = true) : child x = true ↔ ordinary x = false := by
 simp [child,ordinary,h,k]
theorem consentIncapable (x : Conduct) :
 child {x with noValidConsentEstablished:=false} =
 child {x with noValidConsentEstablished:=true} := rfl
theorem distinctTargets : child junior = true ∧ ordinary mature = true ∧
 ordinary {mature with noValidConsentEstablished:=false} = false := by decide
theorem elderLine : vulnerable 59 ⟨true,false,true⟩ = false ∧
 vulnerable 60 ⟨false,false,false⟩ = true ∧ vulnerable 59 ⟨true,true,true⟩ = true := by decide
theorem jailBound : offered regular .jail (.months 30) = true ∧
 offered childOptions .jail (.months 30) = false ∧
 offered (elderOptions true) .state (.months 240) = true ∧
 offered (elderOptions true) .house (.months 12) = false := by decide
theorem listedOnly : aggravated junior false true "265/18C" = true ∧
 aggravated junior false true "265/18" = false ∧
 aggravated junior true false "" = true := by decide
theorem timing : aggravated junior false false "266/14" = false ∧
 aggravated mature true true "266/14" = false := by decide
theorem juvenileCounts : recidivist junior [history] = true ∧
 recidivist junior [{history with disposition:=.delinquent}] = true := by decide
theorem documentNotPredicate :
 primaFacie true true true false .factsOnly = true ∧
 priorQualifies {history with disposition:=.factsOnly} = false ∧
 primaFacie false true true true .conviction = false := by decide
theorem foreign :
 priorQualifies {history with origin:=.tribal,likeViolation:=true} = true ∧
 priorQualifies {history with origin:=.federal} = false := by decide
theorem overlap : aggravated junior true false "" = true ∧ recidivist junior [history] = true := by decide
theorem difference (n : Nat) :
 allows (specialBand .duringOrReporter) .state (.months n) ≠
 allows (specialBand .prior) .state (.months n) ↔ 120 ≤ n ∧ n < 180 := by
 simp [allows,specialBand,floor]
 grind
theorem lifeBoth : allows (specialBand .prior) .state .life = true ∧
 allows (specialBand .duringOrReporter) .state .life = true := by decide
theorem service : benefitHold .prior 179 = true ∧ benefitHold .prior 180 = false ∧
 barredDisposition .prior 180 true = true ∧
 barredDisposition .duringOrReporter 119 false = true := by decide
theorem noFile : noFileOrCWOF false false false true false = true ∧
 noFileOrCWOF false false false false false = false := by decide

#print axioms MA.Contact.agePartition
#print axioms MA.Contact.consentIncapable
#print axioms MA.Contact.distinctTargets
#print axioms MA.Contact.elderLine
#print axioms MA.Contact.jailBound
#print axioms MA.Contact.listedOnly
#print axioms MA.Contact.timing
#print axioms MA.Contact.juvenileCounts
#print axioms MA.Contact.documentNotPredicate
#print axioms MA.Contact.foreign
#print axioms MA.Contact.overlap
#print axioms MA.Contact.difference
#print axioms MA.Contact.lifeBoth
#print axioms MA.Contact.service
#print axioms MA.Contact.noFile
end MA.Contact

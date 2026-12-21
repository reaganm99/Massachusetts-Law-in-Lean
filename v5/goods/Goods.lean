import Std
namespace MAGoods
inductive T where | y | n | u deriving DecidableEq, Repr
open T
def both : T → T → T
| y,b => b
| n,_ => n
| u,n => n
| u,_ => u
def either : T → T → T
| n,b => b
| y,_ => y
| u,y => y
| u,_ => u
def neg : T → T | y => n | n => y | u => u
infixr:60 " ⋏ " => both
infixr:58 " ⋎ " => either
def test (b : Bool) := if b then y else n
def agree (a b : T) := if a = b then a else u
def amount (a : Option Nat) (p : Nat → Bool) := a.elim u fun v => test (p v)

-- Findings apply to the same institution, transaction, property and actor unless
-- expressly attributed to another participant. All monetary inputs are in cents.
inductive F where
| treasuryEmployee | inTreasury | fraud | embezzles | fraudulentConversion
| fraudulentTaking | fraudulentSecreting | conversionPurpose
| countyOfficer | cityOfficer | townOfficer | publicOwner | publicPossession
| stateCharter168to172 | doingOrIncorporatedMA | commissionerSupervision
| bankOfficer | bankDirector | bankTrustee | bankAgent | bankEmployee
| listedMoneySecurity | bankOwner | bankPossession | personOwner | deposited
| personallyEntrusted | other52Established | knowingAid | knowingCounsel | knowingProcurement
| thirdPartyFraudulentTakingOrReceipt | unlawfulAgreementCauses | defraudBankPurpose
| particularItemIdentified | listedTrialCrime | eligibleActorTrial | eligibleOwnerTrial
| listedTrialProperty | matchingEvidence | afterChargedTime | withinSixCalendarMonths
| wilfulMisapplication | described52or53 | coveredIssuanceOrAcceptance | purportsForBank
| authorizedByDirectorsOrTrustees | assignsBankProperty
| qualifyingBankLoan | knowsNetDeficit | adequatelySecured | necessaryToProtectExistingLoans
| knowinglyAcceptsBadObligation | otherwiseSufficient | necessaryAvoidPriorLoss | priorGoodFaithDebt
| certifiesCheckOnBank | colorableAvoidance | knowinglyFalseEntry | knowinglyCausesFalseEntry
| other53AEstablished | knowingAbet
| receivedDeposit | permitsDeposit | bankInsolvent | knowsInsolvency
| appointedLiquidationAgent | employedUnder167s26 | receiverByCourtOfRecord
| otherOfficerByCourtOfRecord | possessedByPosition
| broker | corporateBrokerOfficer | corporateBrokerManager | corporateBrokerAgent
| soleEntrustment | jointEntrustment | coveredBrokerAsset | writtenDirection | violatesGoodFaith
| contraryToInstructions | relatedAssetPartOrProceeds
| trusteeUnderWrittenTrust | successorTrustee | writtenEscrowCreatingTrust
| guardian | conservator | executor | administrator | heldForAnotherInPart
| publicOrCharitablePurpose | diverted | ownBenefit | wrongBeneficiary | wrongPurpose
| consent | lawfulAuthority | fraudulentIntent | fraudulentDisposalOrDestruction
| trustPossessionOfAnotherProperty | unconsentedTakingHidingOrConversion | permanentDeprivationIntent
| voluntaryAssociation | society | associationOfficer | associationAgent | clerk | servant
| associationOwns | heldByVirtueOfOffice | careByVirtueOfEmployment
| volunteerMilitia | qualifyingPost | delivered | larcenable | secretes | member | membershipInterest
| generallyKnownName | describedAsVoluntary | firearm121
deriving DecidableEq, BEq, Repr
structure Case where
  facts : F → T := fun _ => u
  value : Option Nat := none
  assets : Option Nat := none
  liabilities : Option Nat := none
  subordinated : Option Nat := none
  checkAmount : Option Nat := none
  depositedCredit : Option Nat := none
  bookCredit : Option Nat := none
instance : CoeFun Case (fun _ => F → T) := ⟨Case.facts⟩

def conversion (x : Case) := x .embezzles ⋎ x .fraudulentConversion
def takingOrHiding (x : Case) := (x .fraudulentTaking ⋎ x .fraudulentSecreting) ⋏ x .conversionPurpose
def takingAndHiding (x : Case) := x .fraudulentTaking ⋏ x .fraudulentSecreting ⋏ x .conversionPurpose
def treasury (x : Case) := x .treasuryEmployee ⋏ x .inTreasury ⋏ (x .fraud ⋎ x .embezzles)
def localOffice (x : Case) := (x .countyOfficer ⋎ x .cityOfficer ⋎ x .townOfficer) ⋏
  (x .publicOwner ⋎ x .publicPossession) ⋏ (conversion x ⋎ takingOrHiding x)

-- c.167 §1. Narrower actor list in §§53/54 than §§52/53A.
def bank (x : Case) := x .stateCharter168to172 ⋎ (x .doingOrIncorporatedMA ⋏ x .commissionerSupervision)
def worker (x : Case) := x .bankOfficer ⋎ x .bankEmployee
def insider (x : Case) := worker x ⋎ x .bankDirector ⋎ x .bankTrustee ⋎ x .bankAgent
def asset52 (x : Case) := x .listedMoneySecurity ⋏
  ((x .bankOwner ⋏ x .bankPossession) ⋎ (x .personOwner ⋏ x .deposited))
def deem53 (x : Case) := bank x ⋏ worker x ⋏ x .listedMoneySecurity ⋏ x .bankOwner ⋏
  x .thirdPartyFraudulentTakingOrReceipt ⋏ x .unlawfulAgreementCauses ⋏ x .defraudBankPurpose
def waiveIdentification (x : Case) := deem53 x
def evidenceWindow (x : Case) := x .listedTrialCrime ⋏ x .eligibleActorTrial ⋏
  x .eligibleOwnerTrial ⋏ x .listedTrialProperty ⋏ x .matchingEvidence ⋏
  x .afterChargedTime ⋏ x .withinSixCalendarMonths
def direct52 (x : Case) := bank x ⋏ insider x ⋏ asset52 x ⋏
  (x .fraudulentConversion ⋎ ((x .fraudulentTaking ⋎ deem53 x) ⋏
    x .fraudulentSecreting ⋏ x .conversionPurpose))
def offense52 (x : Case) := direct52 x ⋎
  (x .other52Established ⋏ (x .knowingAid ⋎ x .knowingCounsel ⋎ x .knowingProcurement))

-- §53A. Invalid subordinated figures cannot be silently truncated by Nat.sub.
def deficit (x : Case) : T :=
  match x.assets, x.liabilities, x.subordinated with
  | some a,some l,some s => if s ≤ l then test (a + s < l) else u
  | _,_,_ => u
def misapply (x : Case) := x .wilfulMisapplication ⋏ x .bankOwner ⋏
  neg (x .described52or53 ⋎ direct52 x ⋎ deem53 x)
def issuance (x : Case) := x .coveredIssuanceOrAcceptance ⋏ x .purportsForBank ⋏
  neg (x .authorizedByDirectorsOrTrustees)
def assignment (x : Case) := x .assignsBankProperty ⋏ neg (x .authorizedByDirectorsOrTrustees)
def badLoan (x : Case) := x .qualifyingBankLoan ⋏ deficit x ⋏ x .knowsNetDeficit ⋏
  neg (x .adequatelySecured ⋎ x .necessaryToProtectExistingLoans)
def badObligation (x : Case) := x .knowinglyAcceptsBadObligation ⋏
  neg (x .otherwiseSufficient ⋎ (x .necessaryAvoidPriorLoss ⋏ x .priorGoodFaithDebt))
def adequateCredit (x : Case) : T :=
  match x.checkAmount with
  | none => u
  | some m => amount x.depositedCredit (fun d => d ≥ m) ⋏ amount x.bookCredit (fun b => b ≥ m)
def certification (x : Case) := x .certifiesCheckOnBank ⋏ neg (adequateCredit x)
def falseEntry (x : Case) := x .knowinglyFalseEntry ⋎ x .knowinglyCausesFalseEntry
def direct53A (x : Case) := bank x ⋏ insider x ⋏
  (misapply x ⋎ issuance x ⋎ assignment x ⋎ badLoan x ⋎ badObligation x ⋎
   certification x ⋎ x .colorableAvoidance ⋎ falseEntry x)
def offense53A (x : Case) := direct53A x ⋎
  (x .other53AEstablished ⋏ (x .knowingAid ⋎ x .knowingAbet))
def offense54 (x : Case) := bank x ⋏ worker x ⋏ (x .receivedDeposit ⋎ x .permitsDeposit) ⋏
  x .bankInsolvent ⋏ x .knowsInsolvency
def offense55 (x : Case) :=
  ((bank x ⋏ x .appointedLiquidationAgent) ⋎ x .employedUnder167s26 ⋎
   x .receiverByCourtOfRecord ⋎ x .otherOfficerByCourtOfRecord) ⋏
  x .possessedByPosition ⋏ (conversion x ⋎ takingAndHiding x ⋎ x .wilfulMisapplication)
def offense56 (x : Case) :=
  (x .broker ⋎ x .corporateBrokerOfficer ⋎ x .corporateBrokerManager ⋎ x .corporateBrokerAgent) ⋏
  (x .soleEntrustment ⋎ x .jointEntrustment) ⋏ x .coveredBrokerAsset ⋏ x .writtenDirection ⋏
  x .violatesGoodFaith ⋏ x .contraryToInstructions ⋏ x .relatedAssetPartOrProceeds ⋏ conversion x

def fiduciary (x : Case) := x .trusteeUnderWrittenTrust ⋎ x .successorTrustee ⋎
  x .writtenEscrowCreatingTrust ⋎ x .guardian ⋎ x .conservator ⋎ x .executor ⋎ x .administrator
def offense57 (x : Case) := fiduciary x ⋏ (x .heldForAnotherInPart ⋎ x .publicOrCharitablePurpose) ⋏
  x .fraudulentIntent ⋏ neg (x .consent ⋎ x .lawfulAuthority) ⋏
  ((x .diverted ⋏ (x .ownBenefit ⋎ x .wrongBeneficiary ⋎ x .wrongPurpose)) ⋎
   x .fraudulentDisposalOrDestruction)
-- Instruction 8.480 comparator: one form of §30 only.
def ordinaryEmbezzlement (x : Case) := x .trustPossessionOfAnotherProperty ⋏
  x .unconsentedTakingHidingOrConversion ⋏ x .permanentDeprivationIntent
def offense58 (x : Case) := (x .voluntaryAssociation ⋎ x .society) ⋏
  (x .associationOfficer ⋎ x .associationAgent ⋎ x .clerk ⋎ x .servant) ⋏
  (x .associationOwns ⋎ x .heldByVirtueOfOffice ⋎ x .careByVirtueOfEmployment) ⋏
  (conversion x ⋎ takingOrHiding x)
def offense59 (x : Case) := (x .volunteerMilitia ⋎ x .qualifyingPost ⋎ x .voluntaryAssociation) ⋏
  x .associationOwns ⋏ x .delivered ⋏ x .larcenable ⋏
  (conversion x ⋎ (x .secretes ⋏ x .conversionPurpose))
def sufficientDescription (x : Case) := x .generallyKnownName ⋏ x .describedAsVoluntary

end MAGoods

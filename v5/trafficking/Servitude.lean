import Std
namespace MA265T

-- §49 default definitions, absent a context clearly calling for another meaning.
structure Activity where
  sexualAct : Bool
  valueGiven : Bool
  valuePromised : Bool
  valueReceived : Bool
  unlawful : Bool
  liveOrPublic : Bool
  aimedAtPatronsSexualOrPrurientInterest : Bool
  producesUnlawfulPorn272 : Bool

def commercial (x : Activity) := x.sexualAct &&
  (x.valueGiven || x.valuePromised || x.valueReceived)
def performance (x : Activity) := x.unlawful && x.liveOrPublic &&
  x.aimedAtPatronsSexualOrPrurientInterest
def purpose50 (x : Activity) := commercial x || performance x || x.producesUnlawfulPorn272

structure Service where
  actsPerformed : Bool
  supervisedByOther : Bool
  benefitsOther : Bool
  obtainedOrMaintainedByOther : Bool
  seriousHarmOrThreat : Bool
  restraintOrThreat : Bool
  legalAbuseOrThreat : Bool
  knowsDocumentConduct : Bool
  destroysConcealsRemovesConfiscatesOrPossesses : Bool
  anotherPersonsActualOrPurportedIdentification : Bool
  extortion25 : Bool
  actualOrThreatenedWealthDetriment : Bool
  throughIllegalActOfAnother : Bool

def documentMeans (s : Service) := s.knowsDocumentConduct &&
  s.destroysConcealsRemovesConfiscatesOrPossesses && s.anotherPersonsActualOrPurportedIdentification
def financialMeans (s : Service) := s.actualOrThreatenedWealthDetriment && s.throughIllegalActOfAnother
def forced (s : Service) := s.actsPerformed && (s.supervisedByOther || s.benefitsOther) &&
  s.obtainedOrMaintainedByOther && (s.seriousHarmOrThreat || s.restraintOrThreat ||
    s.legalAbuseOrThreat || documentMeans s || s.extortion25 || financialMeans s)

-- The planned activity describes the object of the act, not proof it actually occurred.
inductive Step where
  | recruit | entice | harbor | transport | provide | obtain
  deriving DecidableEq
inductive Action where
  | subject | attemptSubject | doStep (v : Step) | tryStep (v : Step)
  deriving DecidableEq

structure Gain where
  money : Bool
  thingOfValue : Bool
  dueToClauseI : Bool
def benefit (g : Gain) := (g.money || g.thingOfValue) && g.dueToClauseI

-- Commonwealth v. Garafalo, SJC-13652. Narrow rejection of a proposed inference.
structure Buyer where
  answeredAdvertisement : Bool
  apparentAdultActingIndependently : Bool
  choseListedOffer : Bool
  acceptedSellerPrice : Bool
  visitedSellerLocation : Bool
def buyerPattern (b : Buyer) := b.answeredAdvertisement && b.apparentAdultActingIndependently &&
  b.choseListedOffer && b.acceptedSellerPrice && b.visitedSellerLocation

structure Sexual where
  knows : Bool
  intendedActivity : Activity
  independentActs : List Action
  causedEngagement : Bool
  gains : Gain
  soleBuyerTheory : Option Buyer

-- When the only extra theory goes beyond the holding, require further fact finding.
def direct50 (x : Sexual) := x.knows && purpose50 x.intendedActivity &&
  (!x.independentActs.isEmpty || x.causedEngagement)
def sec50 (x : Sexual) : Option Bool :=
  if direct50 x || (x.knows && benefit x.gains) then some true
  else if !x.knows || !purpose50 x.intendedActivity then some false
  else match x.soleBuyerTheory with
    | none => some false
    | some b => if buyerPattern b then some false else none

structure Labor where
  knows : Bool
  subjects : Bool
  existingServices : Service
  attemptsSubjectionToForcedServices : Bool
  completed : List Step
  attempted : List Step
  intendsFutureForcedServices : Bool
  knowsFutureForcedServices : Bool
  gains : Gain
def direct51 (x : Labor) := x.knows &&
  ((x.subjects && forced x.existingServices) || x.attemptsSubjectionToForcedServices ||
    ((!x.completed.isEmpty || !x.attempted.isEmpty) &&
      (x.intendsFutureForcedServices || x.knowsFutureForcedServices)))
def sec51 (x : Labor) := direct51 x || (x.knows && benefit x.gains)

inductive OrganAct where
  | recruit | entice | harbor | transport | deliver | obtain
structure Organ where
  completed : List OrganAct
  intendsOrKnowsRemovalForSaleAgainstWill : Bool
  knowinglyReceivesDirectlyOrIndirectly : Bool
  dueToClauseI : Bool
def sec53 (x : Organ) := (!x.completed.isEmpty && x.intendsOrKnowsRemovalForSaleAgainstWill) ||
  (x.knowinglyReceivesDirectlyOrIndirectly && x.dueToClauseI)

def paid : Activity := ⟨true,false,true,false,false,false,false,false⟩
def promise : Sexual := ⟨true,paid,[.tryStep .entice],false,⟨false,false,false⟩,none⟩
def purchase : Buyer := ⟨true,true,true,true,true⟩
def purchaser := {promise with independentActs := [], soleBuyerTheory := some purchase}
def worker : Service :=
  ⟨true,false,true,true,false,false,false,true,true,true,false,false,false⟩
def labor : Labor := ⟨true,true,worker,false,[],[],false,false,⟨false,false,false⟩⟩
def sale : Organ := ⟨[.deliver],true,false,false⟩

theorem promise_is_enough : commercial paid = true ∧ paid.producesUnlawfulPorn272 = false ∧
    sec50 promise = some true := by decide
theorem show_independently : purpose50 ⟨false,false,false,false,true,true,true,false⟩ = true := by decide
theorem garafalo : commercial paid = true ∧ sec50 purchaser = some false := by decide
theorem beyond_holding_unresolved :
    sec50 {purchaser with soleBuyerTheory := some {purchase with acceptedSellerPrice := false}} = none := by decide
theorem independent_conduct_survives :
    sec50 {purchaser with independentActs := [.doStep .transport]} = some true := by decide
theorem causal_benefit : sec50 {purchaser with gains := ⟨false,true,true⟩} = some true ∧
    sec50 {purchaser with gains := ⟨false,true,false⟩} = some false := by decide
theorem no_knowledge_no_50 (x : Sexual) (h : x.knows = false) : sec50 x = some false := by
  simp [sec50,direct50,h]
theorem document_knowledge : forced worker = true ∧
    forced {worker with knowsDocumentConduct := false} = false := by decide
theorem loss_alone :
    forced {worker with knowsDocumentConduct := false, actualOrThreatenedWealthDetriment := true}
    = false := by decide
theorem unlawful_loss :
    forced {worker with
      knowsDocumentConduct := false
      actualOrThreatenedWealthDetriment := true
      throughIllegalActOfAnother := true} = true := by decide
theorem attempted_recruitment :
    sec51 {labor with subjects := false, attempted := [.recruit], knowsFutureForcedServices := true}
    = true ∧ sec51 {labor with subjects := false, attempted := [.recruit]} = false := by decide
theorem gain_not_direct : sec51 {labor with subjects := false, gains := ⟨true,false,true⟩} = true := by decide
theorem no_knowledge_no_51 (x : Labor) (h : x.knows = false) : sec51 x = false := by
  simp [sec51,direct51,h]
theorem organ_routes : sec53 ⟨[],false,true,true⟩ = true ∧
    sec53 {sale with intendsOrKnowsRemovalForSaleAgainstWill := false} = false := by decide

end MA265T

#print axioms MA265T.promise_is_enough
#print axioms MA265T.show_independently
#print axioms MA265T.garafalo
#print axioms MA265T.beyond_holding_unresolved
#print axioms MA265T.independent_conduct_survives
#print axioms MA265T.causal_benefit
#print axioms MA265T.no_knowledge_no_50
#print axioms MA265T.document_knowledge
#print axioms MA265T.loss_alone
#print axioms MA265T.unlawful_loss
#print axioms MA265T.attempted_recruitment
#print axioms MA265T.gain_not_direct
#print axioms MA265T.no_knowledge_no_51
#print axioms MA265T.organ_routes

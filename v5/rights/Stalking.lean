import Civil
namespace MA.Stalking
open MA.Rights
-- An episode has already been legally segmented. A speaker's protected
-- words are not an additional episode merely because they are repeated.
inductive Act where | conduct | trueThreat | fightingWords | protectedSpeech deriving DecidableEq
def counted (xs : List Act) := (xs.filter fun a => a != .protectedSpeech).length
structure Facts where
 episodes : List Act
 timeSeparated : Bool
 knowingPattern : Bool
 specificPerson : Bool
 willful : Bool
 malicious : Bool
 objectivelySubstantialDistress : Bool
 seriousAlarm : Bool
 seriousAnnoyance : Bool
 qualifyingThreatInCourse : Bool
 intendedImminentFearDeathOrInjury : Bool
 reasonableFear : Bool
def shared (x : Facts) := (decide (3 ≤ counted x.episodes)) && x.timeSeparated &&
 x.knowingPattern && x.specificPerson && x.willful && x.malicious &&
 x.objectivelySubstantialDistress
def harass (x : Facts) := shared x && x.seriousAlarm
def directedThreat (x : Facts) := x.qualifyingThreatInCourse &&
 x.intendedImminentFearDeathOrInjury
def printed (x : Facts) :=
 shared x && (x.seriousAlarm || x.seriousAnnoyance) && directedThreat x
def instructed (x : Facts) := harass x && directedThreat x && x.reasonableFear
def tension (x : Facts) := printed x && !harass x
def alarmLink (x : Facts) :=
 (shared x = true ∧ x.seriousAnnoyance = true ∧ directedThreat x = true → x.seriousAlarm = true)
theorem exactMissingElement (x : Facts) : tension x = true ↔
 shared x = true ∧ x.seriousAnnoyance = true ∧ directedThreat x = true ∧ x.seriousAlarm = false := by
 simp [tension,printed,harass]
 grind
theorem weakestBridge (x : Facts) :
 (printed x = true → harass x = true) ↔ alarmLink x := by
 simp [printed,harass,alarmLink]
 grind
theorem juryImplication (x : Facts) (h : instructed x = true) :
 printed x = true ∧ harass x = true := by
 simp [instructed,printed,harass] at *
 grind
theorem exactDelta (x : Facts) : printed x ≠ instructed x ↔
 (tension x = true ∨ (harass x = true ∧ directedThreat x = true ∧ x.reasonableFear = false)) := by
 simp [tension,instructed,printed,harass]
 grind
def three : Facts := ⟨[.conduct,.conduct,.trueThreat],true,true,true,true,true,true,
 true,true,true,true,true⟩
def witness : Facts := {three with seriousAlarm:=false}
theorem witnessPreservesFear : printed witness = true ∧ harass witness = false ∧
 instructed witness = false ∧ witness.reasonableFear = true := by decide
theorem fearOnlyGap : printed {three with reasonableFear:=false} = true ∧
 instructed {three with reasonableFear:=false} = false ∧ tension {three with reasonableFear:=false} =
 false := by decide
theorem protectedFilter :
 printed {three with episodes:=[.protectedSpeech,.conduct,.trueThreat]} = false ∧
 printed {three with episodes:=[.conduct,.fightingWords,.trueThreat]} = true := by decide
theorem distinctness : printed {three with timeSeparated:=false} = false ∧
 harass {three with qualifyingThreatInCourse:=false} = true ∧
 printed {three with qualifyingThreatInCourse:=false} = false := by decide

-- No inference from an order's caption alone.
inductive Order where
 | domestic (normalizedKey : String) (properType : Bool)
 | protectionElsewhere | superiorTRO | superiorPrelimOrPermanentInjunction | unlisted
def enumerated : Order → Bool
 | .domestic key proper => proper &&
   ["208/18","208/34B","208/34C","209/32","209A/3","209A/4","209A/5","209C/15","209C/20"].contains key
 | .unlisted => false
 | _ => true
structure Breach where
 basis : Order
 inForce : Bool
 knewTerms : Bool
 violationByChargedActs : Bool
def breach (o : Breach) := enumerated o.basis && o.inForce && o.knewTerms && o.violationByChargedActs
inductive Track where | basic | order | repeatStalking deriving DecidableEq
def available (proven : Bool) (o : Breach) (priorBeforeNewCrime : Bool) : Track → Bool
 | .basic => proven
 | .order => proven && breach o
 | .repeatStalking => proven && priorBeforeNewCrime
def limits : Track → Limits
 | .basic => ⟨[(.state,0,60),(.house,0,30)],some (0,1000),true⟩
 | .order => ⟨[(.jail,12,60),(.state,12,60)],none,false⟩
 | .repeatStalking => ⟨[(.jail,24,120),(.state,24,120)],none,false⟩
-- G.L. c.279 §§19 and 23 override local execution length where applicable.
def execution (track : Track) (localRestrictionApplies : Bool) (v : Venue) (months : Nat) :=
 custodyOk (limits track) v months &&
 (!(localRestrictionApplies && (v == .jail || v == .house)) || decide (months ≤ 30))
def minimum : Track → Nat
 | .basic => 0 | .order => 12 | .repeatStalking => 24
def barFilingOrCWOF (t : Track) := t != .basic
def probation87Bar (t : Track) (age : Nat) := barFilingOrCWOF t && decide (18 ≤ age)
def restricted (t : Track) (served : Nat) := decide (served < minimum t)
def reductionBar (t : Track) (served proposed : Nat) :=
 restricted t served || decide (proposed < minimum t)
inductive Purpose where
 | funeralKinOrSpouse | criticallyIllCloseRelativeOrSpouse
 | emergencyCareUnavailable | other deriving DecidableEq
def escortException (t : Track) (served : Nat) (p : Purpose)
 (recommendation commissionerGrant officerCustody : Bool) :=
 restricted t served && p != .other && recommendation && commissionerGrant && officerCustody
def order : Breach := ⟨.domestic "209A/3" true,true,true,true⟩
theorem noNotice : available true {order with knewTerms:=false} false .order = false ∧
 available true order false .order = true := by decide
theorem omitted : enumerated (.domestic "258E/3" true) = false ∧
 enumerated .superiorPrelimOrPermanentInjunction = true := by decide
theorem overlap : available (instructed three) order true .order = true ∧
 available (instructed three) order true .repeatStalking = true := by decide
theorem notSameFloor : execution .order true .state 12 = true ∧
 execution .repeatStalking true .state 12 = false := by decide
theorem jailDelta (n : Nat) :
 execution .repeatStalking false .jail n ≠ execution .repeatStalking true .jail n ↔
 30 < n ∧ n ≤ 120 := by
 simp [execution,custodyOk,limits]
 grind
theorem prisonUnchanged (t : Track) (n : Nat) :
 execution t false .state n = execution t true .state n := by simp [execution]
theorem ageGate : probation87Bar .order 17 = false ∧ probation87Bar .order 18 = true ∧
 probation87Bar .basic 20 = false := by decide
theorem protection : reductionBar .repeatStalking 23 25 = true ∧
 reductionBar .repeatStalking 25 23 = true ∧ reductionBar .repeatStalking 24 24 = false := by decide
theorem specialLeave :
 escortException .order 11 .emergencyCareUnavailable true true true = true ∧
 escortException .order 11 .other true true true = false ∧
 escortException .order 11 .funeralKinOrSpouse true true false = false := by decide

#print axioms MA.Stalking.exactMissingElement
#print axioms MA.Stalking.weakestBridge
#print axioms MA.Stalking.juryImplication
#print axioms MA.Stalking.exactDelta
#print axioms MA.Stalking.witnessPreservesFear
#print axioms MA.Stalking.fearOnlyGap
#print axioms MA.Stalking.protectedFilter
#print axioms MA.Stalking.distinctness
#print axioms MA.Stalking.noNotice
#print axioms MA.Stalking.omitted
#print axioms MA.Stalking.overlap
#print axioms MA.Stalking.notSameFloor
#print axioms MA.Stalking.jailDelta
#print axioms MA.Stalking.prisonUnchanged
#print axioms MA.Stalking.ageGate
#print axioms MA.Stalking.protection
#print axioms MA.Stalking.specialLeave
end MA.Stalking

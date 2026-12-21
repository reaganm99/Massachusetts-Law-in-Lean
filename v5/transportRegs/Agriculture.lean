import Std
namespace MA.TransportRegs

-- 330 CMR. Calendar offsets are externally normalized; no conversion to fixed year lengths.
def notice3 (certificate immediate inspector division : Bool) :=
  !certificate && !(immediate && (inspector || division))
theorem dogReceipt : notice3 false true false true = false ∧
    notice3 false false true true = true ∧ notice3 true false false false = false := by decide
def livestock4 (valid carrying plate : Bool) := valid && (!carrying || plate)
def livestock11 (valid carrying plate : Bool) := valid && (!carrying || plate)
def appealDealer (denied : Bool) (days : Nat) := denied && decide (days ≤ 7)
theorem parallelDealers : livestock4 true true false = false ∧ livestock11 true true false = false ∧
    livestock4 true false false = true ∧ livestock11 true false false = true ∧
    appealDealer true 7 = true ∧ appealDealer true 8 = false := by decide
def check5 (broken cracked intact leaking : Bool) := (broken || cracked) && intact && !leaking
theorem shell : check5 false true true false = true ∧ check5 true true true true = false ∧
    check5 false true false false = false := by decide
def sale6 (inertBasisPoints : Nat) (specialCoating preplanted : Bool) :=
  decide (1500 < inertBasisPoints) && !(specialCoating || preplanted)
theorem inert : sale6 1500 false false = false ∧ sale6 1501 false false = true ∧
    sale6 1501 true false = false := by decide
def advance8 (businessDays : Nat) (writing designatedPhone : Bool) :=
  decide (2 ≤ businessDays) && (writing || designatedPhone)
theorem beeNotice : advance8 2 false true = true ∧ advance8 1 true true = false ∧
    advance8 2 false false = false := by decide
def exemption9 (fruit solelyProcessing redOrGoose seedPurpose : Bool) :=
  fruit && solelyProcessing && !(redOrGoose && seedPurpose)
theorem processingOnly : exemption9 true true true false = true ∧
    exemption9 true false true true = false ∧ exemption9 false true false false = false := by decide
def current10 (initial today firstAnniversary : Nat) (labelConforms : Bool) :=
  labelConforms && decide (initial + 28 ≤ today ∧ today < firstAnniversary)
theorem twoClocks (d ann : Nat) (h : d+28 < ann) :
    current10 d (d+27) ann true = false ∧ current10 d (d+28) ann true = true ∧
    current10 d ann ann true = false := by simp [current10,h]
def noise12 (normal : Bool) (minimumDb minutes : Nat) :=
  normal && decide (100 ≤ minimumDb ∧ 15 ≤ minutes)
theorem sustained : noise12 true 100 15 = true ∧ noise12 true 101 14 = false ∧
    noise12 true 99 60 = false := by decide
def display13 (quantity name otherLegible : Bool) := quantity && name && otherLegible
theorem principalPanel : display13 false true true = false ∧ display13 true true true = true := by decide
-- Guarantees in hundredths of a percentage point. Preserve the 5% ambiguity.
def disclosure14 (low high : Nat) : Option Bool :=
  if low = 500 then none
  else some (decide (low ≤ high ∧
    (if low < 250 then high ≤ low+50 else if low < 500 then high ≤ low+100
     else 5*high ≤ 6*low ∧ high ≤ low+500)))
theorem guarantee : disclosure14 249 300 = some false ∧ disclosure14 250 350 = some true ∧
    disclosure14 500 601 = none ∧ disclosure14 3000 3501 = some false ∧
    disclosure14 501 602 = some false := by decide
def packaging15 (readable bulk face topThird attachedTag printedAtDelivery : Bool) :=
  readable && (if bulk then printedAtDelivery else face || topThird || attachedTag)
theorem bulkRule : packaging15 true false false false true false = true ∧
    packaging15 true true true true true false = false := by decide
def riding16 (age supervised : Nat) (sixMonth licensedElsewhere exam : Bool) :=
  decide (18 ≤ age) && exam && (licensedElsewhere || (sixMonth && decide (60 ≤ supervised)))
theorem alternateLicense : riding16 18 59 true false true = false ∧
    riding16 18 0 false true true = true ∧ riding16 18 60 true true false = false := by decide
def gardens18 (years income needs poverty : Nat) (surplus reduced : Bool) :=
  decide ((65 ≤ years ∨ (62 ≤ years ∧ surplus = true ∧ reduced = true)) ∧
    income < needs ∧ 4*income ≤ 5*poverty)
theorem gardenAge : gardens18 62 125 126 100 true false = false ∧
    gardens18 62 125 126 100 true true = true ∧ gardens18 65 125 125 100 false false = false := by decide
def documents20 (ended : Option Nat) (today : Nat) :=
  match ended with
  | none => true
  | some anniversary => decide (today < anniversary)
def documents21 (created today : Nat) := decide (today < created+3)
theorem differentOrigins : documents20 none 5 = true ∧ documents20 (some 6) 5 = true ∧
    documents21 1 5 = false ∧ documents21 1 3 = true := by decide
def beginning22 (years : Nat) (aprOverride : Option Bool) :=
  aprOverride.getD (decide (years < 2))
theorem controls : beginning22 2 none = false ∧ beginning22 2 (some true) = true ∧
    beginning22 1 (some false) = false := by decide
def records25 (years : Nat) (accurate : Bool) := accurate && decide (3 ≤ years)
theorem accuracy : records25 3 false = false ∧ records25 2 true = false ∧ records25 3 true = true := by decide
def hearing27 (hours : Nat) (requested goodReason granted reasonable : Bool) :=
  decide (hours ≤ 72) || (requested && goodReason && granted && reasonable)
theorem discretionary : hearing27 72 false false false false = true ∧
    hearing27 73 true true false true = false ∧ hearing27 73 true true true true = true := by decide
def renewal28 (applied expires : Nat) (written form : Bool) :=
  written && form && decide (applied + 30 ≤ expires)
theorem permitDate (d : Nat) : renewal28 d (d+30) true true = true ∧
    renewal28 d (d+29) true true = false ∧ renewal28 d (d+30) false true = false := by simp [renewal28]
def credit29 (certificate : Bool) (price trigger existing additional : Nat) :=
  certificate && decide (price < trigger ∧ existing+additional ≤ 6000000)
theorem dairyLimit : credit29 true 100 100 0 1 = false ∧ credit29 true 99 100 5999999 1 = true ∧
    credit29 true 99 100 5999999 2 = false := by decide
def decision30 (confirmed decision : Nat) :=
  decide (confirmed ≤ decision ∧ decision ≤ confirmed+90)
theorem fromNotice : decision30 10 100 = true ∧ decision30 0 100 = false := by decide
def fine31 (prior : Nat) := if prior = 0 then 250 else if prior = 1 then 500 else 1000
def total31 (prior : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => fine31 prior + total31 (prior+1) n
theorem successive (n : Nat) : total31 0 (n+2) = 750 + total31 2 n := by
  simp [total31,fine31]; omega
theorem thirdDay : total31 0 3 = 1750 ∧ total31 1 3 = 2500 := by decide
def licenses32 (production research samePeriod : Bool) := production && research && samePeriod
theorem samePeriod : licenses32 true true true = true ∧ licenses32 true true false = false := by decide
def change34 (obligated changed writing : Bool) (days : Nat) :=
  obligated && changed && !(writing && decide (days ≤ 30))
theorem farmUpdate : change34 true true true 30 = false ∧ change34 true true false 1 = true ∧
    change34 true true true 31 = true := by decide
-- Usable area in half-square-feet.
def hens35 (free vertical : Bool) (area count : Nat) :=
  !free || decide (area < (if vertical then 2 else 3)*count)
theorem twoSystems (n : Nat) (h : 0 < n) : hens35 true true (2*n) n = false ∧
    hens35 true false (2*n) n = true := by simp [hens35]; omega
end MA.TransportRegs
#print axioms MA.TransportRegs.dogReceipt
#print axioms MA.TransportRegs.parallelDealers
#print axioms MA.TransportRegs.shell
#print axioms MA.TransportRegs.inert
#print axioms MA.TransportRegs.beeNotice
#print axioms MA.TransportRegs.processingOnly
#print axioms MA.TransportRegs.twoClocks
#print axioms MA.TransportRegs.sustained
#print axioms MA.TransportRegs.principalPanel
#print axioms MA.TransportRegs.guarantee
#print axioms MA.TransportRegs.bulkRule
#print axioms MA.TransportRegs.alternateLicense
#print axioms MA.TransportRegs.gardenAge
#print axioms MA.TransportRegs.differentOrigins
#print axioms MA.TransportRegs.controls
#print axioms MA.TransportRegs.accuracy
#print axioms MA.TransportRegs.discretionary
#print axioms MA.TransportRegs.permitDate
#print axioms MA.TransportRegs.dairyLimit
#print axioms MA.TransportRegs.fromNotice
#print axioms MA.TransportRegs.successive
#print axioms MA.TransportRegs.thirdDay
#print axioms MA.TransportRegs.samePeriod
#print axioms MA.TransportRegs.farmUpdate
#print axioms MA.TransportRegs.twoSystems

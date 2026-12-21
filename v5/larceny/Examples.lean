import Checks
open MALarceny MALarceny.Tests

def outcome (s : Source) (n : Nat) :=
 match s with
 | .falsePretence => route34 pretense (normal n)
 | .byCheck => route37 item independent (normal n)
 | .byTrick => route75 trick (normal n)
def main : IO Unit := do
 IO.println s!"§37 text={repr (asPrinted item dishonor)} after_Littles={repr (statutoryShortcut .littlesApplies item dishonor)} ordinary_if_admissible={repr (ordinaryEvidence dishonor yes yes)}"
 IO.println s!"§37 merits_disputed={repr (completed37 item disputed)} proven_independently={repr (completed37 item independent)}"
 IO.println s!"§40A face=30000 extra=10000 total_cents={repr (award40A item civil 30000 10000)}"
 let mut nChecked := 0
 for known in [none,no,yes] do
  for fraud in [none,no,yes] do
   for gain in [none,no,yes] do
    for notice in [none,no,yes] do
     for counter in [none,no,yes] do
      for day in [1,2,3,29,30,31] do
       let e := {dishonor with noticeOfDishonorReceived := notice,totalToHolderIncludingCostsAndProtest := .settled day}
       let m := {independent with knewOfInsufficiency := known,intentToDefraud := fraud,gotMoneyByAct := gain}
       let (done,attempted,status) := assess37 item m e counter
       unless decide (status = .unavailable) && !(done == yes && attempted == yes) do throw (IO.userError "status")
       let expected := known == yes && fraud == yes
       unless (done == yes) == (expected && gain == yes) && (attempted == yes) == (expected && gain == no) do throw (IO.userError "elements")
       nChecked := nChecked + 1
 IO.println s!"PASS {nChecked} knowledge/intent/gain/notice/rebuttal/date combinations"
 for s in [Source.falsePretence,.byCheck,.byTrick] do
  for n in [119999,120000,120001,999999,1000000,1000001,4999999,5000000,5000001] do
   let tier := outcome s n
   unless decide (tier = some (if n ≤ 120000 then Tier.lower else Tier.upper)) do throw (IO.userError "tier")
   IO.println s!"AUDIT {repr s} {n} {repr tier} {repr (matchedRows s n true)} {repr (matchedRows s n false)}"

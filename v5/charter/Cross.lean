import Local
import Fiscal
import Executive
namespace MACharter
-- @ 18349 18303|For a covered multi-town employment cost, local acceptance is necessary and sufficient absent funding or bicameral supermajority|Only effectiveness under CXV, assumes independent VIII validity
theorem localVeto (k : Nat) (hk : 2 ≤ k) (s h : Division) (vote : Bool)
    (weak : (twoThirds s && twoThirds h) = false) :
    employment115 k true vote false s h = vote := by
  simp [employment115,Nat.not_lt_of_ge hk,weak]
-- @ 18348 18326|A valid general recorded credit vote also clears the ordinary borrowing vote|Does not turn a pledge into a borrowing or approve an expenditure
theorem borrowingImplication (s h : Division) (i a p m : Bool)
    (credit : credit84 i a p m s h = true) :
    borrowing62 false false false s h = true := by
  simp only [credit84,Bool.and_eq_true] at credit
  simpa [borrowing62] using credit.1
-- @ 18349|The charter-petition test for positive electorate is equivalent to rounding fifteen percent upward|Legal voters at preceding state election
theorem signatureCeiling (v n : Nat) (pos : 0 < v) :
    petition v n = true ↔ (3*v + 19) / 20 ≤ n := by
  simp [petition,pos]
  omega
-- @ 18289 18316|Any concurrent recess meeting the earlier cap and endpoint passes the replacement duration rule|Applies only to cumulative duration
theorem monotoneRecess (c : Bool) (d n : Nat) (h : recess false c d n = true) :
    recess true c d n = true := by simp [recess] at *; exact h.1
-- @ 18360 18348|The contested-incapacity vote also satisfies the generic roll-call supermajority test used for public credit absent a private beneficiary|Same voting records reused only as hypothetical input
theorem recordedThreshold (s h : Division) (d k : Nat) (p : contested d k s h = true) :
    credit84 false false false false s h = true := by
  simp only [contested,Bool.and_eq_true] at p
  simpa [credit84] using p.2
-- @ 18383 18332|A preamble vote sufficient after a roll-call demand also clears the vote test with fewer requests|Constitutional preamble content external
theorem fewerRequests (senate separate : Bool) (a b : Nat) (v : Division) (le : a ≤ b)
    (h : emergencyVote senate b separate v = true) : emergencyVote senate a separate v = true := by
  simp only [emergencyVote,Bool.and_eq_true,Bool.or_eq_true,decide_eq_true_eq] at *
  exact ⟨h.1,h.2.imp_left (Nat.lt_of_le_of_lt le)⟩
end MACharter
#print axioms MACharter.localVeto
#print axioms MACharter.borrowingImplication
#print axioms MACharter.signatureCeiling
#print axioms MACharter.monotoneRecess
#print axioms MACharter.recordedThreshold
#print axioms MACharter.fewerRequests

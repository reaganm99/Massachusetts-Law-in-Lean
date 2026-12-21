import Cross
import Electors
import Protections
open MACharter
example : petition 1 0 = false := by decide
example : petition 1 1 = true := by decide
example : petition 1 2 = true := by decide
example : petition 1 3 = true := by decide
example : petition 7 0 = false := by decide
example : petition 7 1 = false := by decide
example : petition 7 2 = true := by decide
example : petition 7 3 = true := by decide
example : petition 7 4 = true := by decide
example : petition 19 0 = false := by decide
example : petition 19 1 = false := by decide
example : petition 19 2 = false := by decide
example : petition 19 3 = true := by decide
example : petition 19 4 = true := by decide
example : petition 19 5 = true := by decide
example : petition 20 1 = false := by decide
example : petition 20 2 = false := by decide
example : petition 20 3 = true := by decide
example : petition 20 4 = true := by decide
example : petition 20 5 = true := by decide
example : petition 20 6 = true := by decide
example : petition 21 1 = false := by decide
example : petition 21 2 = false := by decide
example : petition 21 3 = false := by decide
example : petition 21 4 = true := by decide
example : petition 21 5 = true := by decide
example : petition 21 6 = true := by decide
example : petition 1000 148 = false := by decide
example : petition 1000 149 = false := by decide
example : petition 1000 150 = true := by decide
example : petition 1000 151 = true := by decide
example : petition 1000 152 = true := by decide
example : petition 1000 153 = true := by decide
example : petition 1001 148 = false := by decide
example : petition 1001 149 = false := by decide
example : petition 1001 150 = false := by decide
example : petition 1001 151 = true := by decide
example : petition 1001 152 = true := by decide
example : petition 1001 153 = true := by decide
example : petition 11001 1648 = false := by decide
example : petition 11001 1649 = false := by decide
example : petition 11001 1650 = false := by decide
example : petition 11001 1651 = true := by decide
example : petition 11001 1652 = true := by decide
example : petition 11001 1653 = true := by decide
example : emergencyVote false 0 false ⟨1,3,false⟩ = false := by decide
example : emergencyVote false 0 false ⟨2,3,false⟩ = false := by decide
example : emergencyVote false 0 false ⟨3,3,false⟩ = false := by decide
example : emergencyVote false 0 true ⟨1,3,false⟩ = false := by decide
example : emergencyVote false 0 true ⟨2,3,false⟩ = true := by decide
example : emergencyVote false 0 true ⟨3,3,false⟩ = true := by decide
example : emergencyVote false 0 false ⟨1,3,true⟩ = false := by decide
example : emergencyVote false 0 false ⟨2,3,true⟩ = false := by decide
example : emergencyVote false 0 false ⟨3,3,true⟩ = false := by decide
example : emergencyVote false 0 true ⟨1,3,true⟩ = false := by decide
example : emergencyVote false 0 true ⟨2,3,true⟩ = true := by decide
example : emergencyVote false 0 true ⟨3,3,true⟩ = true := by decide
example : emergencyVote true 0 false ⟨1,3,false⟩ = false := by decide
example : emergencyVote true 0 false ⟨2,3,false⟩ = false := by decide
example : emergencyVote true 0 false ⟨3,3,false⟩ = false := by decide
example : emergencyVote true 0 true ⟨1,3,false⟩ = false := by decide
example : emergencyVote true 0 true ⟨2,3,false⟩ = true := by decide
example : emergencyVote true 0 true ⟨3,3,false⟩ = true := by decide
example : emergencyVote true 0 false ⟨1,3,true⟩ = false := by decide
example : emergencyVote true 0 false ⟨2,3,true⟩ = false := by decide
example : emergencyVote true 0 false ⟨3,3,true⟩ = false := by decide
example : emergencyVote true 0 true ⟨1,3,true⟩ = false := by decide
example : emergencyVote true 0 true ⟨2,3,true⟩ = true := by decide
example : emergencyVote true 0 true ⟨3,3,true⟩ = true := by decide
example : emergencyVote false 1 false ⟨1,3,false⟩ = false := by decide
example : emergencyVote false 1 false ⟨2,3,false⟩ = false := by decide
example : emergencyVote false 1 false ⟨3,3,false⟩ = false := by decide
example : emergencyVote false 1 true ⟨1,3,false⟩ = false := by decide
example : emergencyVote false 1 true ⟨2,3,false⟩ = true := by decide
example : emergencyVote false 1 true ⟨3,3,false⟩ = true := by decide
example : emergencyVote false 1 false ⟨1,3,true⟩ = false := by decide
example : emergencyVote false 1 false ⟨2,3,true⟩ = false := by decide
example : emergencyVote false 1 false ⟨3,3,true⟩ = false := by decide
example : emergencyVote false 1 true ⟨1,3,true⟩ = false := by decide
example : emergencyVote false 1 true ⟨2,3,true⟩ = true := by decide
example : emergencyVote false 1 true ⟨3,3,true⟩ = true := by decide
example : emergencyVote true 1 false ⟨1,3,false⟩ = false := by decide
example : emergencyVote true 1 false ⟨2,3,false⟩ = false := by decide
example : emergencyVote true 1 false ⟨3,3,false⟩ = false := by decide
example : emergencyVote true 1 true ⟨1,3,false⟩ = false := by decide
example : emergencyVote true 1 true ⟨2,3,false⟩ = true := by decide
example : emergencyVote true 1 true ⟨3,3,false⟩ = true := by decide
example : emergencyVote true 1 false ⟨1,3,true⟩ = false := by decide
example : emergencyVote true 1 false ⟨2,3,true⟩ = false := by decide
example : emergencyVote true 1 false ⟨3,3,true⟩ = false := by decide
example : emergencyVote true 1 true ⟨1,3,true⟩ = false := by decide
example : emergencyVote true 1 true ⟨2,3,true⟩ = true := by decide
example : emergencyVote true 1 true ⟨3,3,true⟩ = true := by decide
example : emergencyVote false 2 false ⟨1,3,false⟩ = false := by decide
example : emergencyVote false 2 false ⟨2,3,false⟩ = false := by decide
example : emergencyVote false 2 false ⟨3,3,false⟩ = false := by decide
example : emergencyVote false 2 true ⟨1,3,false⟩ = false := by decide
example : emergencyVote false 2 true ⟨2,3,false⟩ = true := by decide
example : emergencyVote false 2 true ⟨3,3,false⟩ = true := by decide
example : emergencyVote false 2 false ⟨1,3,true⟩ = false := by decide
example : emergencyVote false 2 false ⟨2,3,true⟩ = false := by decide
example : emergencyVote false 2 false ⟨3,3,true⟩ = false := by decide
example : emergencyVote false 2 true ⟨1,3,true⟩ = false := by decide
example : emergencyVote false 2 true ⟨2,3,true⟩ = true := by decide
example : emergencyVote false 2 true ⟨3,3,true⟩ = true := by decide
example : emergencyVote true 2 false ⟨1,3,false⟩ = false := by decide
example : emergencyVote true 2 false ⟨2,3,false⟩ = false := by decide
example : emergencyVote true 2 false ⟨3,3,false⟩ = false := by decide
example : emergencyVote true 2 true ⟨1,3,false⟩ = false := by decide
example : emergencyVote true 2 true ⟨2,3,false⟩ = false := by decide
example : emergencyVote true 2 true ⟨3,3,false⟩ = false := by decide
example : emergencyVote true 2 false ⟨1,3,true⟩ = false := by decide
example : emergencyVote true 2 false ⟨2,3,true⟩ = false := by decide
example : emergencyVote true 2 false ⟨3,3,true⟩ = false := by decide
example : emergencyVote true 2 true ⟨1,3,true⟩ = false := by decide
example : emergencyVote true 2 true ⟨2,3,true⟩ = true := by decide
example : emergencyVote true 2 true ⟨3,3,true⟩ = true := by decide
example : emergencyVote false 3 false ⟨1,3,false⟩ = false := by decide
example : emergencyVote false 3 false ⟨2,3,false⟩ = false := by decide
example : emergencyVote false 3 false ⟨3,3,false⟩ = false := by decide
example : emergencyVote false 3 true ⟨1,3,false⟩ = false := by decide
example : emergencyVote false 3 true ⟨2,3,false⟩ = true := by decide
example : emergencyVote false 3 true ⟨3,3,false⟩ = true := by decide
example : emergencyVote false 3 false ⟨1,3,true⟩ = false := by decide
example : emergencyVote false 3 false ⟨2,3,true⟩ = false := by decide
example : emergencyVote false 3 false ⟨3,3,true⟩ = false := by decide
example : emergencyVote false 3 true ⟨1,3,true⟩ = false := by decide
example : emergencyVote false 3 true ⟨2,3,true⟩ = true := by decide
example : emergencyVote false 3 true ⟨3,3,true⟩ = true := by decide
example : emergencyVote true 3 false ⟨1,3,false⟩ = false := by decide
example : emergencyVote true 3 false ⟨2,3,false⟩ = false := by decide
example : emergencyVote true 3 false ⟨3,3,false⟩ = false := by decide
example : emergencyVote true 3 true ⟨1,3,false⟩ = false := by decide
example : emergencyVote true 3 true ⟨2,3,false⟩ = false := by decide
example : emergencyVote true 3 true ⟨3,3,false⟩ = false := by decide
example : emergencyVote true 3 false ⟨1,3,true⟩ = false := by decide
example : emergencyVote true 3 false ⟨2,3,true⟩ = false := by decide
example : emergencyVote true 3 false ⟨3,3,true⟩ = false := by decide
example : emergencyVote true 3 true ⟨1,3,true⟩ = false := by decide
example : emergencyVote true 3 true ⟨2,3,true⟩ = true := by decide
example : emergencyVote true 3 true ⟨3,3,true⟩ = true := by decide
example : emergencyVote false 4 false ⟨1,3,false⟩ = false := by decide
example : emergencyVote false 4 false ⟨2,3,false⟩ = false := by decide
example : emergencyVote false 4 false ⟨3,3,false⟩ = false := by decide
example : emergencyVote false 4 true ⟨1,3,false⟩ = false := by decide
example : emergencyVote false 4 true ⟨2,3,false⟩ = true := by decide
example : emergencyVote false 4 true ⟨3,3,false⟩ = true := by decide
example : emergencyVote false 4 false ⟨1,3,true⟩ = false := by decide
example : emergencyVote false 4 false ⟨2,3,true⟩ = false := by decide
example : emergencyVote false 4 false ⟨3,3,true⟩ = false := by decide
example : emergencyVote false 4 true ⟨1,3,true⟩ = false := by decide
example : emergencyVote false 4 true ⟨2,3,true⟩ = true := by decide
example : emergencyVote false 4 true ⟨3,3,true⟩ = true := by decide
example : emergencyVote true 4 false ⟨1,3,false⟩ = false := by decide
example : emergencyVote true 4 false ⟨2,3,false⟩ = false := by decide
example : emergencyVote true 4 false ⟨3,3,false⟩ = false := by decide
example : emergencyVote true 4 true ⟨1,3,false⟩ = false := by decide
example : emergencyVote true 4 true ⟨2,3,false⟩ = false := by decide
example : emergencyVote true 4 true ⟨3,3,false⟩ = false := by decide
example : emergencyVote true 4 false ⟨1,3,true⟩ = false := by decide
example : emergencyVote true 4 false ⟨2,3,true⟩ = false := by decide
example : emergencyVote true 4 false ⟨3,3,true⟩ = false := by decide
example : emergencyVote true 4 true ⟨1,3,true⟩ = false := by decide
example : emergencyVote true 4 true ⟨2,3,true⟩ = true := by decide
example : emergencyVote true 4 true ⟨3,3,true⟩ = true := by decide
example : emergencyVote false 5 false ⟨1,3,false⟩ = false := by decide
example : emergencyVote false 5 false ⟨2,3,false⟩ = false := by decide
example : emergencyVote false 5 false ⟨3,3,false⟩ = false := by decide
example : emergencyVote false 5 true ⟨1,3,false⟩ = false := by decide
example : emergencyVote false 5 true ⟨2,3,false⟩ = false := by decide
example : emergencyVote false 5 true ⟨3,3,false⟩ = false := by decide
example : emergencyVote false 5 false ⟨1,3,true⟩ = false := by decide
example : emergencyVote false 5 false ⟨2,3,true⟩ = false := by decide
example : emergencyVote false 5 false ⟨3,3,true⟩ = false := by decide
example : emergencyVote false 5 true ⟨1,3,true⟩ = false := by decide
example : emergencyVote false 5 true ⟨2,3,true⟩ = true := by decide
example : emergencyVote false 5 true ⟨3,3,true⟩ = true := by decide
example : emergencyVote true 5 false ⟨1,3,false⟩ = false := by decide
example : emergencyVote true 5 false ⟨2,3,false⟩ = false := by decide
example : emergencyVote true 5 false ⟨3,3,false⟩ = false := by decide
example : emergencyVote true 5 true ⟨1,3,false⟩ = false := by decide
example : emergencyVote true 5 true ⟨2,3,false⟩ = false := by decide
example : emergencyVote true 5 true ⟨3,3,false⟩ = false := by decide
example : emergencyVote true 5 false ⟨1,3,true⟩ = false := by decide
example : emergencyVote true 5 false ⟨2,3,true⟩ = false := by decide
example : emergencyVote true 5 false ⟨3,3,true⟩ = false := by decide
example : emergencyVote true 5 true ⟨1,3,true⟩ = false := by decide
example : emergencyVote true 5 true ⟨2,3,true⟩ = true := by decide
example : emergencyVote true 5 true ⟨3,3,true⟩ = true := by decide
example : emergencyVote false 6 false ⟨1,3,false⟩ = false := by decide
example : emergencyVote false 6 false ⟨2,3,false⟩ = false := by decide
example : emergencyVote false 6 false ⟨3,3,false⟩ = false := by decide
example : emergencyVote false 6 true ⟨1,3,false⟩ = false := by decide
example : emergencyVote false 6 true ⟨2,3,false⟩ = false := by decide
example : emergencyVote false 6 true ⟨3,3,false⟩ = false := by decide
example : emergencyVote false 6 false ⟨1,3,true⟩ = false := by decide
example : emergencyVote false 6 false ⟨2,3,true⟩ = false := by decide
example : emergencyVote false 6 false ⟨3,3,true⟩ = false := by decide
example : emergencyVote false 6 true ⟨1,3,true⟩ = false := by decide
example : emergencyVote false 6 true ⟨2,3,true⟩ = true := by decide
example : emergencyVote false 6 true ⟨3,3,true⟩ = true := by decide
example : emergencyVote true 6 false ⟨1,3,false⟩ = false := by decide
example : emergencyVote true 6 false ⟨2,3,false⟩ = false := by decide
example : emergencyVote true 6 false ⟨3,3,false⟩ = false := by decide
example : emergencyVote true 6 true ⟨1,3,false⟩ = false := by decide
example : emergencyVote true 6 true ⟨2,3,false⟩ = false := by decide
example : emergencyVote true 6 true ⟨3,3,false⟩ = false := by decide
example : emergencyVote true 6 false ⟨1,3,true⟩ = false := by decide
example : emergencyVote true 6 false ⟨2,3,true⟩ = false := by decide
example : emergencyVote true 6 false ⟨3,3,true⟩ = false := by decide
example : emergencyVote true 6 true ⟨1,3,true⟩ = false := by decide
example : emergencyVote true 6 true ⟨2,3,true⟩ = true := by decide
example : emergencyVote true 6 true ⟨3,3,true⟩ = true := by decide
example : employment115 1 false false false ⟨1,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 1 false false false ⟨1,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 1 false false false ⟨1,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 1 false false false ⟨2,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 1 false false false ⟨2,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 1 false false false ⟨2,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 1 false false false ⟨3,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 1 false false false ⟨3,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 1 false false false ⟨3,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 1 true false false ⟨1,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 1 true false false ⟨1,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 1 true false false ⟨1,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 1 true false false ⟨2,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 1 true false false ⟨2,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 1 true false false ⟨2,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 1 true false false ⟨3,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 1 true false false ⟨3,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 1 true false false ⟨3,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 1 false false true ⟨1,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 1 false false true ⟨1,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 1 false false true ⟨1,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 1 false false true ⟨2,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 1 false false true ⟨2,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 1 false false true ⟨2,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 1 false false true ⟨3,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 1 false false true ⟨3,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 1 false false true ⟨3,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 1 true false true ⟨1,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 1 true false true ⟨1,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 1 true false true ⟨1,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 1 true false true ⟨2,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 1 true false true ⟨2,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 1 true false true ⟨2,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 1 true false true ⟨3,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 1 true false true ⟨3,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 1 true false true ⟨3,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 1 false true false ⟨1,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 1 false true false ⟨1,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 1 false true false ⟨1,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 1 false true false ⟨2,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 1 false true false ⟨2,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 1 false true false ⟨2,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 1 false true false ⟨3,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 1 false true false ⟨3,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 1 false true false ⟨3,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 1 true true false ⟨1,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 1 true true false ⟨1,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 1 true true false ⟨1,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 1 true true false ⟨2,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 1 true true false ⟨2,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 1 true true false ⟨2,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 1 true true false ⟨3,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 1 true true false ⟨3,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 1 true true false ⟨3,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 1 false true true ⟨1,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 1 false true true ⟨1,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 1 false true true ⟨1,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 1 false true true ⟨2,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 1 false true true ⟨2,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 1 false true true ⟨2,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 1 false true true ⟨3,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 1 false true true ⟨3,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 1 false true true ⟨3,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 1 true true true ⟨1,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 1 true true true ⟨1,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 1 true true true ⟨1,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 1 true true true ⟨2,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 1 true true true ⟨2,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 1 true true true ⟨2,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 1 true true true ⟨3,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 1 true true true ⟨3,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 1 true true true ⟨3,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 2 false false false ⟨1,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 2 false false false ⟨1,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 2 false false false ⟨1,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 2 false false false ⟨2,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 2 false false false ⟨2,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 2 false false false ⟨2,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 2 false false false ⟨3,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 2 false false false ⟨3,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 2 false false false ⟨3,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 2 true false false ⟨1,3,false⟩ ⟨1,3,false⟩ = false := by decide
example : employment115 2 true false false ⟨1,3,false⟩ ⟨2,3,false⟩ = false := by decide
example : employment115 2 true false false ⟨1,3,false⟩ ⟨3,3,false⟩ = false := by decide
example : employment115 2 true false false ⟨2,3,false⟩ ⟨1,3,false⟩ = false := by decide
example : employment115 2 true false false ⟨2,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 2 true false false ⟨2,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 2 true false false ⟨3,3,false⟩ ⟨1,3,false⟩ = false := by decide
example : employment115 2 true false false ⟨3,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 2 true false false ⟨3,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 2 false false true ⟨1,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 2 false false true ⟨1,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 2 false false true ⟨1,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 2 false false true ⟨2,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 2 false false true ⟨2,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 2 false false true ⟨2,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 2 false false true ⟨3,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 2 false false true ⟨3,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 2 false false true ⟨3,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 2 true false true ⟨1,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 2 true false true ⟨1,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 2 true false true ⟨1,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 2 true false true ⟨2,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 2 true false true ⟨2,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 2 true false true ⟨2,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 2 true false true ⟨3,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 2 true false true ⟨3,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 2 true false true ⟨3,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 2 false true false ⟨1,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 2 false true false ⟨1,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 2 false true false ⟨1,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 2 false true false ⟨2,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 2 false true false ⟨2,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 2 false true false ⟨2,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 2 false true false ⟨3,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 2 false true false ⟨3,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 2 false true false ⟨3,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 2 true true false ⟨1,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 2 true true false ⟨1,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 2 true true false ⟨1,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 2 true true false ⟨2,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 2 true true false ⟨2,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 2 true true false ⟨2,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 2 true true false ⟨3,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 2 true true false ⟨3,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 2 true true false ⟨3,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 2 false true true ⟨1,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 2 false true true ⟨1,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 2 false true true ⟨1,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 2 false true true ⟨2,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 2 false true true ⟨2,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 2 false true true ⟨2,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 2 false true true ⟨3,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 2 false true true ⟨3,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 2 false true true ⟨3,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 2 true true true ⟨1,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 2 true true true ⟨1,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 2 true true true ⟨1,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 2 true true true ⟨2,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 2 true true true ⟨2,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 2 true true true ⟨2,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 2 true true true ⟨3,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 2 true true true ⟨3,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 2 true true true ⟨3,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 3 false false false ⟨1,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 3 false false false ⟨1,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 3 false false false ⟨1,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 3 false false false ⟨2,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 3 false false false ⟨2,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 3 false false false ⟨2,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 3 false false false ⟨3,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 3 false false false ⟨3,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 3 false false false ⟨3,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 3 true false false ⟨1,3,false⟩ ⟨1,3,false⟩ = false := by decide
example : employment115 3 true false false ⟨1,3,false⟩ ⟨2,3,false⟩ = false := by decide
example : employment115 3 true false false ⟨1,3,false⟩ ⟨3,3,false⟩ = false := by decide
example : employment115 3 true false false ⟨2,3,false⟩ ⟨1,3,false⟩ = false := by decide
example : employment115 3 true false false ⟨2,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 3 true false false ⟨2,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 3 true false false ⟨3,3,false⟩ ⟨1,3,false⟩ = false := by decide
example : employment115 3 true false false ⟨3,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 3 true false false ⟨3,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 3 false false true ⟨1,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 3 false false true ⟨1,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 3 false false true ⟨1,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 3 false false true ⟨2,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 3 false false true ⟨2,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 3 false false true ⟨2,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 3 false false true ⟨3,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 3 false false true ⟨3,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 3 false false true ⟨3,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 3 true false true ⟨1,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 3 true false true ⟨1,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 3 true false true ⟨1,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 3 true false true ⟨2,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 3 true false true ⟨2,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 3 true false true ⟨2,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 3 true false true ⟨3,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 3 true false true ⟨3,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 3 true false true ⟨3,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 3 false true false ⟨1,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 3 false true false ⟨1,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 3 false true false ⟨1,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 3 false true false ⟨2,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 3 false true false ⟨2,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 3 false true false ⟨2,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 3 false true false ⟨3,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 3 false true false ⟨3,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 3 false true false ⟨3,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 3 true true false ⟨1,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 3 true true false ⟨1,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 3 true true false ⟨1,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 3 true true false ⟨2,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 3 true true false ⟨2,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 3 true true false ⟨2,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 3 true true false ⟨3,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 3 true true false ⟨3,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 3 true true false ⟨3,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 3 false true true ⟨1,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 3 false true true ⟨1,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 3 false true true ⟨1,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 3 false true true ⟨2,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 3 false true true ⟨2,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 3 false true true ⟨2,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 3 false true true ⟨3,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 3 false true true ⟨3,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 3 false true true ⟨3,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 3 true true true ⟨1,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 3 true true true ⟨1,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 3 true true true ⟨1,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 3 true true true ⟨2,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 3 true true true ⟨2,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 3 true true true ⟨2,3,false⟩ ⟨3,3,false⟩ = true := by decide
example : employment115 3 true true true ⟨3,3,false⟩ ⟨1,3,false⟩ = true := by decide
example : employment115 3 true true true ⟨3,3,false⟩ ⟨2,3,false⟩ = true := by decide
example : employment115 3 true true true ⟨3,3,false⟩ ⟨3,3,false⟩ = true := by decide

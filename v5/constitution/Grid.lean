import Frame
import Amendments
open MAConst
example : county57 true 0 = true := by decide
example : district57 true 0 = true := by decide
example : county57 true 1 = true := by decide
example : district57 true 1 = true := by decide
example : county57 true 499 = true := by decide
example : district57 true 499 = true := by decide
example : county57 true 500 = true := by decide
example : district57 true 500 = true := by decide
example : county57 true 501 = true := by decide
example : district57 true 501 = false := by decide
example : county57 true 999 = true := by decide
example : district57 true 999 = false := by decide
example : county57 true 1000 = true := by decide
example : district57 true 1000 = false := by decide
example : county57 true 1001 = false := by decide
example : district57 true 1001 = false := by decide
example : conflict28 ⟨false,false,false,false,false,false,some false⟩ = some false := by decide
example : conflict28 ⟨false,false,false,false,false,false,some true⟩ = some false := by decide
example : conflict28 ⟨false,false,false,false,false,true,some false⟩ = some false := by decide
example : conflict28 ⟨false,false,false,false,false,true,some true⟩ = some false := by decide
example : conflict28 ⟨false,false,false,false,true,false,some false⟩ = some false := by decide
example : conflict28 ⟨false,false,false,false,true,false,some true⟩ = some false := by decide
example : conflict28 ⟨false,false,false,false,true,true,some false⟩ = some false := by decide
example : conflict28 ⟨false,false,false,false,true,true,some true⟩ = some false := by decide
example : conflict28 ⟨false,false,false,true,false,false,some false⟩ = some false := by decide
example : conflict28 ⟨false,false,false,true,false,false,some true⟩ = some false := by decide
example : conflict28 ⟨false,false,false,true,false,true,some false⟩ = some false := by decide
example : conflict28 ⟨false,false,false,true,false,true,some true⟩ = some false := by decide
example : conflict28 ⟨false,false,false,true,true,false,some false⟩ = some false := by decide
example : conflict28 ⟨false,false,false,true,true,false,some true⟩ = some false := by decide
example : conflict28 ⟨false,false,false,true,true,true,some false⟩ = some false := by decide
example : conflict28 ⟨false,false,false,true,true,true,some true⟩ = some false := by decide
example : conflict28 ⟨false,false,true,false,false,false,some false⟩ = some false := by decide
example : conflict28 ⟨false,false,true,false,false,false,some true⟩ = some false := by decide
example : conflict28 ⟨false,false,true,false,false,true,some false⟩ = some false := by decide
example : conflict28 ⟨false,false,true,false,false,true,some true⟩ = some false := by decide
example : conflict28 ⟨false,false,true,false,true,false,some false⟩ = some false := by decide
example : conflict28 ⟨false,false,true,false,true,false,some true⟩ = some false := by decide
example : conflict28 ⟨false,false,true,false,true,true,some false⟩ = some false := by decide
example : conflict28 ⟨false,false,true,false,true,true,some true⟩ = some false := by decide
example : conflict28 ⟨false,false,true,true,false,false,some false⟩ = some false := by decide
example : conflict28 ⟨false,false,true,true,false,false,some true⟩ = some false := by decide
example : conflict28 ⟨false,false,true,true,false,true,some false⟩ = some false := by decide
example : conflict28 ⟨false,false,true,true,false,true,some true⟩ = some false := by decide
example : conflict28 ⟨false,false,true,true,true,false,some false⟩ = some false := by decide
example : conflict28 ⟨false,false,true,true,true,false,some true⟩ = some false := by decide
example : conflict28 ⟨false,false,true,true,true,true,some false⟩ = some false := by decide
example : conflict28 ⟨false,false,true,true,true,true,some true⟩ = some false := by decide
example : conflict28 ⟨true,false,false,false,false,false,some false⟩ = some true := by decide
example : conflict28 ⟨true,false,false,false,false,false,some true⟩ = some false := by decide
example : conflict28 ⟨true,false,false,false,false,true,some false⟩ = some true := by decide
example : conflict28 ⟨true,false,false,false,false,true,some true⟩ = some false := by decide
example : conflict28 ⟨true,false,false,false,true,false,some false⟩ = some true := by decide
example : conflict28 ⟨true,false,false,false,true,false,some true⟩ = some false := by decide
example : conflict28 ⟨true,false,false,false,true,true,some false⟩ = some false := by decide
example : conflict28 ⟨true,false,false,false,true,true,some true⟩ = some false := by decide
example : conflict28 ⟨true,false,false,true,false,false,some false⟩ = some false := by decide
example : conflict28 ⟨true,false,false,true,false,false,some true⟩ = some false := by decide
example : conflict28 ⟨true,false,false,true,false,true,some false⟩ = some false := by decide
example : conflict28 ⟨true,false,false,true,false,true,some true⟩ = some false := by decide
example : conflict28 ⟨true,false,false,true,true,false,some false⟩ = some false := by decide
example : conflict28 ⟨true,false,false,true,true,false,some true⟩ = some false := by decide
example : conflict28 ⟨true,false,false,true,true,true,some false⟩ = some false := by decide
example : conflict28 ⟨true,false,false,true,true,true,some true⟩ = some false := by decide
example : conflict28 ⟨true,false,true,false,false,false,some false⟩ = some false := by decide
example : conflict28 ⟨true,false,true,false,false,false,some true⟩ = some false := by decide
example : conflict28 ⟨true,false,true,false,false,true,some false⟩ = some false := by decide
example : conflict28 ⟨true,false,true,false,false,true,some true⟩ = some false := by decide
example : conflict28 ⟨true,false,true,false,true,false,some false⟩ = some false := by decide
example : conflict28 ⟨true,false,true,false,true,false,some true⟩ = some false := by decide
example : conflict28 ⟨true,false,true,false,true,true,some false⟩ = some false := by decide
example : conflict28 ⟨true,false,true,false,true,true,some true⟩ = some false := by decide
example : conflict28 ⟨true,false,true,true,false,false,some false⟩ = some false := by decide
example : conflict28 ⟨true,false,true,true,false,false,some true⟩ = some false := by decide
example : conflict28 ⟨true,false,true,true,false,true,some false⟩ = some false := by decide
example : conflict28 ⟨true,false,true,true,false,true,some true⟩ = some false := by decide
example : conflict28 ⟨true,false,true,true,true,false,some false⟩ = some false := by decide
example : conflict28 ⟨true,false,true,true,true,false,some true⟩ = some false := by decide
example : conflict28 ⟨true,false,true,true,true,true,some false⟩ = some false := by decide
example : conflict28 ⟨true,false,true,true,true,true,some true⟩ = some false := by decide
example : electorate .popular 0 50 100 = false := by decide
example : electorate .popular 1 50 100 = false := by decide
example : electorate .popular 2 50 100 = false := by decide
example : electorate .popular 3 50 100 = false := by decide
example : electorate .popular 4 50 100 = false := by decide
example : electorate .popular 5 50 100 = false := by decide
example : electorate .popular 6 50 100 = false := by decide
example : electorate .popular 7 50 100 = false := by decide
example : electorate .popular 8 50 100 = false := by decide
example : electorate .popular 9 50 100 = false := by decide
example : electorate .popular 10 50 100 = false := by decide
example : electorate .popular 11 50 100 = false := by decide
example : electorate .popular 12 50 100 = false := by decide
example : electorate .popular 13 50 100 = false := by decide
example : electorate .popular 14 50 100 = false := by decide
example : electorate .popular 15 50 100 = false := by decide
example : electorate .popular 16 50 100 = false := by decide
example : electorate .popular 17 50 100 = false := by decide
example : electorate .popular 18 50 100 = false := by decide
example : electorate .popular 19 50 100 = false := by decide
example : electorate .popular 20 50 100 = false := by decide
example : electorate .popular 21 50 100 = false := by decide
example : electorate .popular 22 50 100 = false := by decide
example : electorate .popular 23 50 100 = false := by decide
example : electorate .popular 24 50 100 = false := by decide
example : electorate .popular 25 50 100 = false := by decide
example : electorate .popular 26 50 100 = false := by decide
example : electorate .popular 27 50 100 = false := by decide
example : electorate .popular 28 50 100 = false := by decide
example : electorate .popular 29 50 100 = false := by decide
example : electorate .popular 30 50 100 = true := by decide
example : electorate .popular 31 50 100 = true := by decide
example : electorate .popular 32 50 100 = true := by decide
example : electorate .popular 33 50 100 = true := by decide
example : electorate .popular 34 50 100 = true := by decide
example : electorate .popular 35 50 100 = true := by decide
example : electorate .popular 36 50 100 = true := by decide
example : electorate .popular 37 50 100 = true := by decide
example : electorate .popular 38 50 100 = true := by decide
example : electorate .popular 39 50 100 = true := by decide
example : electorate .popular 40 50 100 = true := by decide
example : electorate .popular 41 50 100 = true := by decide
example : electorate .popular 42 50 100 = true := by decide
example : electorate .popular 43 50 100 = true := by decide
example : electorate .popular 44 50 100 = true := by decide
example : electorate .popular 45 50 100 = true := by decide
example : electorate .popular 46 50 100 = true := by decide
example : electorate .popular 47 50 100 = true := by decide
example : electorate .popular 48 50 100 = true := by decide
example : electorate .popular 49 50 100 = true := by decide
example : electorate .popular 50 50 100 = true := by decide
example : electorate .popular 0 100 100 = false := by decide
example : electorate .popular 1 100 100 = false := by decide
example : electorate .popular 2 100 100 = false := by decide
example : electorate .popular 3 100 100 = false := by decide
example : electorate .popular 4 100 100 = false := by decide
example : electorate .popular 5 100 100 = false := by decide
example : electorate .popular 6 100 100 = false := by decide
example : electorate .popular 7 100 100 = false := by decide
example : electorate .popular 8 100 100 = false := by decide
example : electorate .popular 9 100 100 = false := by decide
example : electorate .popular 10 100 100 = false := by decide
example : electorate .popular 11 100 100 = false := by decide
example : electorate .popular 12 100 100 = false := by decide
example : electorate .popular 13 100 100 = false := by decide
example : electorate .popular 14 100 100 = false := by decide
example : electorate .popular 15 100 100 = false := by decide
example : electorate .popular 16 100 100 = false := by decide
example : electorate .popular 17 100 100 = false := by decide
example : electorate .popular 18 100 100 = false := by decide
example : electorate .popular 19 100 100 = false := by decide
example : electorate .popular 20 100 100 = false := by decide
example : electorate .popular 21 100 100 = false := by decide
example : electorate .popular 22 100 100 = false := by decide
example : electorate .popular 23 100 100 = false := by decide
example : electorate .popular 24 100 100 = false := by decide
example : electorate .popular 25 100 100 = false := by decide
example : electorate .popular 26 100 100 = false := by decide
example : electorate .popular 27 100 100 = false := by decide
example : electorate .popular 28 100 100 = false := by decide
example : electorate .popular 29 100 100 = false := by decide
example : electorate .popular 30 100 100 = false := by decide
example : electorate .popular 31 100 100 = false := by decide
example : electorate .popular 32 100 100 = false := by decide
example : electorate .popular 33 100 100 = false := by decide
example : electorate .popular 34 100 100 = false := by decide
example : electorate .popular 35 100 100 = false := by decide
example : electorate .popular 36 100 100 = false := by decide
example : electorate .popular 37 100 100 = false := by decide
example : electorate .popular 38 100 100 = false := by decide
example : electorate .popular 39 100 100 = false := by decide
example : electorate .popular 40 100 100 = false := by decide
example : electorate .popular 41 100 100 = false := by decide
example : electorate .popular 42 100 100 = false := by decide
example : electorate .popular 43 100 100 = false := by decide
example : electorate .popular 44 100 100 = false := by decide
example : electorate .popular 45 100 100 = false := by decide
example : electorate .popular 46 100 100 = false := by decide
example : electorate .popular 47 100 100 = false := by decide
example : electorate .popular 48 100 100 = false := by decide
example : electorate .popular 49 100 100 = false := by decide
example : electorate .popular 50 100 100 = false := by decide
example : electorate .popular 51 100 100 = true := by decide
example : electorate .popular 52 100 100 = true := by decide
example : electorate .popular 53 100 100 = true := by decide
example : electorate .popular 54 100 100 = true := by decide
example : electorate .popular 55 100 100 = true := by decide
example : electorate .popular 56 100 100 = true := by decide
example : electorate .popular 57 100 100 = true := by decide
example : electorate .popular 58 100 100 = true := by decide
example : electorate .popular 59 100 100 = true := by decide
example : electorate .popular 60 100 100 = true := by decide
example : electorate .popular 61 100 100 = true := by decide
example : electorate .popular 62 100 100 = true := by decide
example : electorate .popular 63 100 100 = true := by decide
example : electorate .popular 64 100 100 = true := by decide
example : electorate .popular 65 100 100 = true := by decide
example : electorate .popular 66 100 100 = true := by decide
example : electorate .popular 67 100 100 = true := by decide
example : electorate .popular 68 100 100 = true := by decide
example : electorate .popular 69 100 100 = true := by decide
example : electorate .popular 70 100 100 = true := by decide
example : electorate .popular 71 100 100 = true := by decide
example : electorate .popular 72 100 100 = true := by decide
example : electorate .popular 73 100 100 = true := by decide
example : electorate .popular 74 100 100 = true := by decide
example : electorate .popular 75 100 100 = true := by decide
example : electorate .popular 76 100 100 = true := by decide
example : electorate .popular 77 100 100 = true := by decide
example : electorate .popular 78 100 100 = true := by decide
example : electorate .popular 79 100 100 = true := by decide
example : electorate .popular 80 100 100 = true := by decide
example : electorate .popular 81 100 100 = true := by decide
example : electorate .popular 82 100 100 = true := by decide
example : electorate .popular 83 100 100 = true := by decide
example : electorate .popular 84 100 100 = true := by decide
example : electorate .popular 85 100 100 = true := by decide
example : electorate .popular 86 100 100 = true := by decide
example : electorate .popular 87 100 100 = true := by decide
example : electorate .popular 88 100 100 = true := by decide
example : electorate .popular 89 100 100 = true := by decide
example : electorate .popular 90 100 100 = true := by decide
example : electorate .popular 91 100 100 = true := by decide
example : electorate .popular 92 100 100 = true := by decide
example : electorate .popular 93 100 100 = true := by decide
example : electorate .popular 94 100 100 = true := by decide
example : electorate .popular 95 100 100 = true := by decide
example : electorate .popular 96 100 100 = true := by decide
example : electorate .popular 97 100 100 = true := by decide
example : electorate .popular 98 100 100 = true := by decide
example : electorate .popular 99 100 100 = true := by decide
example : electorate .popular 100 100 100 = true := by decide
example : electorate .popular 0 31 101 = false := by decide
example : electorate .popular 1 31 101 = false := by decide
example : electorate .popular 2 31 101 = false := by decide
example : electorate .popular 3 31 101 = false := by decide
example : electorate .popular 4 31 101 = false := by decide
example : electorate .popular 5 31 101 = false := by decide
example : electorate .popular 6 31 101 = false := by decide
example : electorate .popular 7 31 101 = false := by decide
example : electorate .popular 8 31 101 = false := by decide
example : electorate .popular 9 31 101 = false := by decide
example : electorate .popular 10 31 101 = false := by decide
example : electorate .popular 11 31 101 = false := by decide
example : electorate .popular 12 31 101 = false := by decide
example : electorate .popular 13 31 101 = false := by decide
example : electorate .popular 14 31 101 = false := by decide
example : electorate .popular 15 31 101 = false := by decide
example : electorate .popular 16 31 101 = false := by decide
example : electorate .popular 17 31 101 = false := by decide
example : electorate .popular 18 31 101 = false := by decide
example : electorate .popular 19 31 101 = false := by decide
example : electorate .popular 20 31 101 = false := by decide
example : electorate .popular 21 31 101 = false := by decide
example : electorate .popular 22 31 101 = false := by decide
example : electorate .popular 23 31 101 = false := by decide
example : electorate .popular 24 31 101 = false := by decide
example : electorate .popular 25 31 101 = false := by decide
example : electorate .popular 26 31 101 = false := by decide
example : electorate .popular 27 31 101 = false := by decide
example : electorate .popular 28 31 101 = false := by decide
example : electorate .popular 29 31 101 = false := by decide
example : electorate .popular 30 31 101 = false := by decide
example : electorate .popular 31 31 101 = true := by decide

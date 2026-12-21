import Comparison
open MA15
set_option maxHeartbeats 5000000
example : orderSources = [41255,41281,41282,41340,41362,41367,41368,41395,41402] := by decide
example : Choice.term .state 36 ∈ kSanctions .aHalf ∧ Choice.term .correction 30 ∈ kSanctions .aHalf := by decide
example : Choice.term .state 60 ∈ kSanctions .b ∧ Choice.term .correction 30 ∈ kSanctions .b := by decide
example : Choice.term .state 120 ∈ kSanctions .c ∧ Choice.term .correction 30 ∈ kSanctions .c := by decide
example : Choice.term .state 60 ∈ kSanctions .d ∧ Choice.term .correction 30 ∈ kSanctions .d := by decide
example : Choice.term .state 36 ∈ kSanctions .dHalf ∧ Choice.term .correction 30 ∈ kSanctions .dHalf := by decide
example : Choice.term .state 120 ∈ kSanctions .e ∧ Choice.term .correction 30 ∈ kSanctions .e := by decide
example : level .aRepeat .noMinor = 4 := by decide
example : sanctions .aRepeat = [.prisonFloor 24] ∧ repeatGuide .state 120 = true ∧ repeatGuide .state 121 = false := by decide
example : level .aRepeat .moderate = 5 := by decide
example : sanctions .aRepeat = [.prisonFloor 24] ∧ repeatGuide .state 120 = true ∧ repeatGuide .state 121 = false := by decide
example : level .aRepeat .significant = 7 := by decide
example : sanctions .aRepeat = [.prisonFloor 24] ∧ repeatGuide .state 120 = true ∧ repeatGuide .state 121 = false := by decide
example : level .aRepeat .permanent = 8 := by decide
example : sanctions .aRepeat = [.prisonFloor 24] ∧ repeatGuide .state 120 = true ∧ repeatGuide .state 121 = false := by decide
example : level .a .noMinor = 3 := by decide
example : Choice.term .state 120 ∈ sanctions .a ∧ Choice.term .jail 30 ∈ sanctions .a := by decide
example : level .a .moderate = 4 := by decide
example : Choice.term .state 120 ∈ sanctions .a ∧ Choice.term .jail 30 ∈ sanctions .a := by decide
example : level .a .significant = 6 := by decide
example : Choice.term .state 120 ∈ sanctions .a ∧ Choice.term .jail 30 ∈ sanctions .a := by decide
example : level .a .permanent = 7 := by decide
example : Choice.term .state 120 ∈ sanctions .a ∧ Choice.term .jail 30 ∈ sanctions .a := by decide
example : level .b .noMinor = 3 := by decide
example : Choice.term .state 120 ∈ sanctions .b ∧ Choice.term .correction 30 ∈ sanctions .b := by decide
example : level .b .moderate = 4 := by decide
example : Choice.term .state 120 ∈ sanctions .b ∧ Choice.term .correction 30 ∈ sanctions .b := by decide
example : level .b .significant = 6 := by decide
example : Choice.term .state 120 ∈ sanctions .b ∧ Choice.term .correction 30 ∈ sanctions .b := by decide
example : level .b .permanent = 7 := by decide
example : Choice.term .state 120 ∈ sanctions .b ∧ Choice.term .correction 30 ∈ sanctions .b := by decide
example : level .ci .noMinor = 6 := by decide
example : Choice.term .state 180 ∈ sanctions .ci ∧ Choice.term .correction 30 ∈ sanctions .ci := by decide
example : level .cii .noMinor = 5 := by decide
example : Choice.term .state 180 ∈ sanctions .cii ∧ Choice.term .correction 30 ∈ sanctions .cii := by decide
example : level .ciii .noMinor = 5 := by decide
example : Choice.term .state 180 ∈ sanctions .ciii ∧ Choice.term .correction 30 ∈ sanctions .ciii := by decide
example : level .civ .noMinor = 5 := by decide
example : Choice.term .state 180 ∈ sanctions .civ ∧ Choice.term .correction 30 ∈ sanctions .civ := by decide

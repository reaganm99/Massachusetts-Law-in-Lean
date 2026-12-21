import TransferTerms
namespace MATransfer
open T
set_option maxRecDepth 4096
def ex (xs : List F) (q a b : Option Nat := none) : Case :=
  ⟨fun f => test (xs.contains f),y,q,a,b⟩
def po (xs : List P) : Post := fun f => test (xs.contains f)
def blank : Case := {}
def st (m : Nat) (f : Nat := 0) : Sentence := ⟨.state,m,f⟩
def hc (m : Nat) (f : Nat := 0) : Sentence := ⟨.house,m,f⟩
def un (m : Nat) : Sentence := ⟨.unspecified,m,0⟩
def fee (f : Nat) : Sentence := ⟨.none,0,f⟩
def lifetime (f : Nat) : Sentence := ⟨.life,0,f⟩
def l1956 : List F := [.additionalClass2024,.useOrPossess]
def c1956 := ex l1956 
theorem row1956 : candidate c1956 (st 60) 1956 = y ∧
    applies (ex l1956.tail ) 1956 = n ∧ sanction c1956 (st 61) 1956 = n ∧
    applies blank 1956 = u := by decide
def l1957 : List F := [.crimePurpose,.uses,.statutory10C]
def c1957 := ex l1957 
theorem row1957 : candidate c1957 (st 84) 1957 = y ∧
    applies (ex l1957.tail ) 1957 = n ∧ sanction c1957 (hc 12) 1957 = n ∧
    applies blank 1957 = u := by decide
def l1958 : List F := [.attemptedFelony,.protectedCategory,.wears]
def c1958 := ex l1958 
theorem row1958 : candidate c1958 (hc 12) 1958 = y ∧
    applies (ex l1958.tail ) 1958 = n ∧ sanction c1958 (hc 11) 1958 = n ∧
    applies blank 1958 = u := by decide
def l1959 : List F := [.statutoryTransfer,.firearm121,.knowing,.single]
def c1959 := ex l1959 (some 2)
theorem row1959 : candidate c1959 (fee 50000) 1959 = y ∧
    applies (ex l1959.tail (some 2)) 1959 = n ∧ sanction c1959 (fee 50001) 1959 = n ∧
    applies blank 1959 = u := by decide
def l1960 : List F := [.withinTwelveCalendarMonths,.series,.firearm121,.intentional,.statutoryTransfer]
def c1960 := ex l1960 (some 3)
theorem row1960 : candidate c1960 (st 60 100000) 1960 = y ∧
    applies (ex l1960.tail (some 3)) 1960 = n ∧ sanction c1960 (fee 100000) 1960 = n ∧
    applies blank 1960 = u := by decide
def l1961 : List F := [.knowing,.firearm121,.statutoryTransfer,.single]
def c1961 := ex l1961 (some 10)
theorem row1961 : candidate c1961 (lifetime 150000) 1961 = y ∧
    applies (ex l1961.tail (some 10)) 1961 = n ∧ sanction c1961 (st 119) 1961 = n ∧
    applies blank 1961 = u := by decide
def l1962 : List F := [.saleOfferOrStock,.highCapacityDevice]
def c1962 := ex l1962 none (some 18)
theorem row1962 : candidate c1962 (st 30) 1962 = y ∧
    applies (ex l1962.tail none (some 18)) 1962 = n ∧ sanction c1962 (st 29) 1962 = n ∧
    applies blank 1962 = u := by decide
def l1963 : List F := [.priorLikeOffense,.completedTransfer,.highCapacityFirearm]
def c1963 := ex l1963 none (some 24)
theorem row1963 : candidate c1963 (st 60) 1963 = y ∧
    applies (ex l1963.tail none (some 24)) 1963 = n ∧ sanction c1963 (st 59) 1963 = n ∧
    applies blank 1963 = u := by decide
def l1964 : List F := [.loan,.highCapacityDevice]
def c1964 := ex l1964 none (some 17)
theorem row1964 : candidate c1964 (st 180) 1964 = y ∧
    applies (ex l1964.tail none (some 17)) 1964 = n ∧ sanction c1964 (st 181) 1964 = n ∧
    applies blank 1964 = u := by decide
def l1965 : List F := [.knowsLoaded,.firearm121,.loaded,.vehicleControl,.license131F]
def c1965 := ex l1965 none none (some 80)
theorem row1965 : candidate c1965 (hc 30 5000) 1965 = y ∧
    applies (ex l1965.tail none none (some 80)) 1965 = n ∧ sanction c1965 (hc 31) 1965 = n ∧
    applies blank 1965 = u := by decide
def l1966 : List F := [.criminalUsePurpose,.firearm121,.intoState]
def c1966 := ex l1966 
theorem row1966 : candidate c1966 (un 60) 1966 = y ∧
    applies (ex l1966.tail ) 1966 = n ∧ sanction c1966 (un 59) 1966 = n ∧
    applies blank 1966 = u := by decide
def l1967 : List F := [.prohibited121F,.intoState,.firearm121,.unlawfulDistributionPurpose]
def c1967 := ex l1967 
theorem row1967 : candidate c1967 (st 120) 1967 = y ∧
    applies (ex l1967.tail ) 1967 = n ∧ sanction c1967 (st 119) 1967 = n ∧
    applies blank 1967 = u := by decide
def l1968 : List F := [.causalLaterDeath,.intoState,.firearm121,.unlawfulDistributionPurpose,.prohibited121F]
def c1968 := ex l1968 
theorem row1968 : candidate c1968 (st 240) 1968 = y ∧
    applies (ex l1968.tail ) 1968 = n ∧ sanction c1968 (st 239) 1968 = n ∧
    applies blank 1968 = u := by decide
def l1969 : List F := [.theftPurpose,.breaks,.enters,.shipVesselVehicle,.firearm121]
def c1969 := ex l1969 
theorem row1969 : candidate c1969 (st 60 10000) 1969 = y ∧
    applies (ex l1969.tail ) 1969 = n ∧ sanction c1969 (st 61) 1969 = n ∧
    applies blank 1969 = u := by decide
def l1970 : List F := [.theftPurpose,.breaks,.enters,.building,.firearm121,.dwelling]
def c1970 := ex l1970 
theorem row1970 : candidate c1970 (hc 30) 1970 = y ∧
    applies (ex l1970.tail ) 1970 = n ∧ sanction c1970 (hc 31) 1970 = n ∧
    applies blank 1970 = u := by decide
def l1971 : List F := [.distributionPurpose,.breaks,.enters,.building,.firearm121,.theftPurpose,.prohibited121F,.section131LinkAccepted]
def c1971 := ex l1971 
theorem row1971 : candidate c1971 (st 120) 1971 = y ∧
    applies (ex l1971.tail ) 1971 = n ∧ sanction c1971 (fee 10001) 1971 = n ∧
    applies blank 1971 = u := by decide
def l1972 : List F := [.prohibited121F,.breaks,.enters,.building,.firearm121,.theftPurpose,.distributionPurpose,.section131LinkAccepted,.dwelling]
def c1972 := ex l1972 
theorem row1972 : candidate c1972 (fee 10000) 1972 = y ∧
    applies (ex l1972.tail ) 1972 = n ∧ sanction c1972 (st 121) 1972 = n ∧
    applies blank 1972 = u := by decide
def l1973 : List F := [.injuryInProcess,.breaks,.enters,.building,.firearm121,.theftPurpose]
def c1973 := ex l1973 
theorem row1973 : candidate c1973 (hc 30 10000) 1973 = y ∧
    applies (ex l1973.tail ) 1973 = n ∧ sanction c1973 (hc 31) 1973 = n ∧
    applies blank 1973 = u := by decide
def l1974 : List F := [.injuryInProcess,.breaks,.enters,.building,.firearm121,.theftPurpose,.dwelling]
def c1974 := ex l1974 
theorem row1974 : candidate c1974 (st 120) 1974 = y ∧
    applies (ex l1974.tail ) 1974 = n ∧ sanction c1974 (st 121) 1974 = n ∧
    applies blank 1974 = u := by decide
def l1975 : List F := [.manufacturer,.breaks,.enters,.building]
def c1975 := ex l1975 
theorem row1975 : candidate c1975 (hc 30) 1975 = y ∧
    applies (ex l1975.tail ) 1975 = n ∧ sanction c1975 (hc 31) 1975 = n ∧
    applies blank 1975 = u := by decide
def l1976 : List F := [.unlawfulAcquisitionIntent,.breaks,.enters,.building,.wholesaler,.ammunition121]
def c1976 := ex l1976 
theorem row1976 : candidate c1976 (st 120) 1976 = y ∧
    applies (ex l1976.tail ) 1976 = n ∧ sanction c1976 (st 121) 1976 = n ∧
    applies blank 1976 = u := by decide
def l1977 : List F := [.distributedSameUnlawfully,.breaks,.enters,.building,.retailer,.firearm121,.unlawfullyObtainedByEntry]
def c1977 := ex l1977 
theorem row1977 : candidate c1977 (st 240) 1977 = y ∧
    applies (ex l1977.tail ) 1977 = n ∧ sanction c1977 (st 241) 1977 = n ∧
    applies blank 1977 = u := by decide
def l1978 : List F := [.attemptedFelony,.possession,.firearm121,.unserialized,.knowsStatus]
def c1978 := ex l1978 
theorem row1978 : candidate c1978 (un 30) 1978 = y ∧
    applies (ex l1978.tail ) 1978 = n ∧ sanction c1978 (un 29) 1978 = n ∧
    applies blank 1978 = u := by decide
def l1979 : List F := [.knowsStatus,.firearm121,.identifierImpaired,.knowingReceipt]
def c1979 := ex l1979 
theorem row1979 : candidate c1979 (un 12) 1979 = y ∧
    applies (ex l1979.tail ) 1979 = n ∧ sanction c1979 (un 11) 1979 = n ∧
    applies blank 1979 = u := by decide
theorem countPartition (q : Nat) :
    ((small q || middle q || large q) = true ↔ 0 < q) ∧
    ¬ (small q = true ∧ middle q = true) ∧ ¬ (small q = true ∧ large q = true) ∧
    ¬ (middle q = true ∧ large q = true) := by
  simp [small,middle,large]
  omega
theorem twoVersions : atDate c1956 (st 12) 1956 20241001 = n ∧
    atDate c1956 (st 12) 1956 20241002 = y := by decide
theorem role : sectionA (ex (.licensedMaker :: l1956)) = n ∧
    sectionA (ex (.swornAuthorized :: .dutyScope :: l1956)) = y ∧
    sectionA (ex (.directApproval :: .swornAuthorized :: .dutyScope :: l1956)) = n := by decide
theorem submission : sectionA (ex [.covered10A,.disposal,.agencySubmission]) = n ∧
    sectionA (ex [.covered10A,.disposal,.agencySubmission,.listedDealing]) = y := by decide
theorem countFacts : applies (ex (.authorizedByLaw :: l1959) (some 2)) 1959 = n ∧
    applies (ex l1959) 1959 = u ∧ applies (ex l1959 (some 0)) 1959 = n ∧
    applies (ex l1960 (some 9)) 1960 = y ∧ applies (ex l1960 (some 10)) 1960 = n := by decide
theorem mandatory : sanction blank (st 60 100001) 1960 = n ∧
    sanction blank (fee 100) 1961 = n ∧ sanction blank (lifetime 150001) 1961 = n ∧
    sanction blank (st 120 150000) 1961 = y := by decide
theorem ageThreshold : applies (ex l1962 none (some 17)) 1964 = n ∧
    applies (ex l1962 none (some 17)) 1962 = n ∧
    applies (ex (.permit10F :: l1964) none (some 17)) 1964 = y ∧
    applies (ex (.permit140 :: l1964) none (some 17)) 1964 = n := by decide
theorem ageActor : barred87 1964 (some 17) n y = y ∧ barred87 1963 (some 17) n y = n ∧
    barred87 1961 (some 14) y y = y ∧ barred87 1961 (some 14) n y = n ∧
    barred87 1961 (some 13) y y = n := by decide
def medical := po [.conviction,.commissioner,.officerCustody,.psychiatricEmergency,.unavailable,.recommendation]
theorem temporaryRelease : exceptionRelease 1960 59 medical = y ∧ exceptionRelease 1963 59 medical = n ∧
    releaseBar 1960 59 medical = y ∧ releaseBar 1960 60 medical = n := by decide
theorem barScope : barredFilingOrCWOF 1959 y = y ∧ releaseBar 1959 0 medical = n ∧
    reductionBar 1960 60 59 medical = y ∧ reductionBar 1960 59 60 medical = y ∧
    suspensionBar 1963 60 medical = y := by decide
def trialH := ex (.impaired :: .historicalH :: l1965.tail)
theorem jackson : instruction2022 trialH = y ∧ applies trialH 1965 = n ∧
    applies {trialH with modern := n} 1965 = n := by decide
theorem limitH : applies {c1965 with bacThousandthsPercent := some 79} 1965 = n ∧
    applies (ex (.historicalH :: l1965) none none (some 80)) 1965 = y ∧
    applies {(ex (.historicalH :: l1965) none none (some 80)) with modern := n} 1965 = n := by decide
def disputedH := ex [.license131] none none (some 80)
theorem syntaxH : disputedPlacementH disputedH = y ∧ applies disputedH 1965 = n := by decide
theorem newReferral : atDate (ex (.historicalI :: l1967)) (st 120) 1967 20241001 = n ∧
    atDate (ex (.historicalI :: l1967)) (st 120) 1967 20241002 = y := by decide
theorem subsequentCause (x : Case) (h : applies x 1968 = y) : applies x 1967 = y := by
  change unlawfulI x ⋏ x .causalLaterDeath = y at h
  change unlawfulI x = y
  cases hx : unlawfulI x <;> cases hd : x .causalLaterDeath <;> simp [hx,hd,con] at h ⊢
theorem noInventedCap : sanction blank (st 300) 1968 = y ∧ sanction blank (lifetime 0) 1968 = u ∧
    sanction blank (st 60) 1966 = u := by decide
theorem factorNeutral (x : Case) (s : Sentence) :
    applies x 1969 = applies x 1970 ∧ applies x 1971 = applies x 1972 ∧
    applies x 1973 = applies x 1974 ∧ sanction x s 1969 = sanction x s 1970 ∧
    sanction x s 1971 = sanction x s 1972 ∧ sanction x s 1973 = sanction x s 1974 := by
  exact ⟨rfl,rfl,rfl,rfl,rfl,rfl⟩
theorem guideSplit : applies c1970 1969 = y ∧ catalog c1970 1969 = n ∧
    catalog c1970 1970 = y ∧ applies (ex (l1971.erase .section131LinkAccepted)) 1971 = u := by decide
theorem forfeiture : forfeitureJ 1972 (po [.conviction,.lawfulOperator]) = y ∧
    proceedsTrainingFund 1972 (po [.conviction,.lawfulOperator,.auction]) = n ∧
    forfeitureJ 1975 (po [.conviction,.lawfulOwner]) = n := by decide
theorem intentAndResult : applies c1976 1975 = y ∧ applies c1976 1977 = n ∧
    applies c1977 1976 = n := by decide
def priorB := ex [.historical11,.identifierImpaired,.possession,.felony,.knowsStatus,.firearm121]
def priorC := ex [.historical11,.identifierImpaired,.legacyActOrParticipation,.firearm121]
theorem amendmentB : atDate priorB (hc 6) 1978 20241001 = y ∧ atDate priorB (hc 6) 1978 20241002 = n ∧
    sanction c1978 (un 61) 1978 = y ∧ sanction c1978 (lifetime 0) 1978 = u := by decide
theorem amendmentC : atDate priorC (fee 200) 1979 20241001 = y ∧
    atDate priorC (fee 200) 1979 20241002 = n ∧ applies priorC 1979 = n ∧
    sanction {priorC with modern := n} (un 1) 1979 = y ∧ sanction c1979 (un 1) 1979 = n := by decide
theorem distinctKnowledge : text11B (ex (l1978.erase .knowsStatus)) = y ∧
    instruction11B (ex (l1978.erase .knowsStatus)) = n := by decide
theorem rebuttal : proofTrigger c1978 = y ∧ applies c1978 1979 = n ∧
    contestedInference (ex (.evidenceNoKnowledge :: l1978)) = y ∧
    contestedInference (ex (.evidenceNoGuiltyKnowledge :: l1978)) = y := by decide
theorem instructionPaths : instruction11C c1979 true = n ∧ instruction11C c1979 false = y ∧
    proofTrigger c1979 = n ∧ applies (ex [.knowsStatus,.firearm121,.unserialized,.listedParticipation,.knowing]) 1979 = y := by decide
theorem order : confiscationA medical = y ∧ dispositionOrder 1956 medical = n ∧
    dispositionOrder 1979 (po [.conviction,.writtenOrder]) = y := by decide
end MATransfer
#print axioms MATransfer.row1956
#print axioms MATransfer.row1957
#print axioms MATransfer.row1958
#print axioms MATransfer.row1959
#print axioms MATransfer.row1960
#print axioms MATransfer.row1961
#print axioms MATransfer.row1962
#print axioms MATransfer.row1963
#print axioms MATransfer.row1964
#print axioms MATransfer.row1965
#print axioms MATransfer.row1966
#print axioms MATransfer.row1967
#print axioms MATransfer.row1968
#print axioms MATransfer.row1969
#print axioms MATransfer.row1970
#print axioms MATransfer.row1971
#print axioms MATransfer.row1972
#print axioms MATransfer.row1973
#print axioms MATransfer.row1974
#print axioms MATransfer.row1975
#print axioms MATransfer.row1976
#print axioms MATransfer.row1977
#print axioms MATransfer.row1978
#print axioms MATransfer.row1979
#print axioms MATransfer.countPartition
#print axioms MATransfer.twoVersions
#print axioms MATransfer.role
#print axioms MATransfer.submission
#print axioms MATransfer.countFacts
#print axioms MATransfer.mandatory
#print axioms MATransfer.ageThreshold
#print axioms MATransfer.ageActor
#print axioms MATransfer.temporaryRelease
#print axioms MATransfer.barScope
#print axioms MATransfer.jackson
#print axioms MATransfer.limitH
#print axioms MATransfer.syntaxH
#print axioms MATransfer.newReferral
#print axioms MATransfer.subsequentCause
#print axioms MATransfer.noInventedCap
#print axioms MATransfer.factorNeutral
#print axioms MATransfer.guideSplit
#print axioms MATransfer.forfeiture
#print axioms MATransfer.intentAndResult
#print axioms MATransfer.amendmentB
#print axioms MATransfer.amendmentC
#print axioms MATransfer.distinctKnowledge
#print axioms MATransfer.rebuttal
#print axioms MATransfer.instructionPaths
#print axioms MATransfer.order

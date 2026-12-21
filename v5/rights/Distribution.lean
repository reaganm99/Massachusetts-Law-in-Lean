import Stalking
namespace MA.Distribution
open MA.Rights MA.Stalking

-- Criminal harassment §43A(b) and (c). Only abstract facts, no media.
structure Publication where
 disseminates : Bool
 intendedAvailable : Bool
 intendedResale : Bool
 makesPublic : Bool
 intendedPublicAccess : Bool
def published (p : Publication) := p.makesPublic ||
 (p.disseminates && (p.intendedAvailable || p.intendedResale || p.intendedPublicAccess))
structure Material where
 coveredFormatOrPart : Bool
 createdOrAltered : Bool
 appearsAuthenticButFalseToReasonablePerson : Bool
 identifiableFromRecord : Bool
 identifiableFromAccompanyingInfo : Bool
 expresslyIdentifiedByDistributor : Bool
 otherPerson : Bool
 coveredDepiction : Bool
def digitized (m : Material) := m.createdOrAltered && m.appearsAuthenticButFalseToReasonablePerson
def identified (m : Material) := m.identifiableFromRecord ||
 m.identifiableFromAccompanyingInfo || m.expresslyIdentifiedByDistributor
structure Event where
 content : Material
 publication : Publication
 transmissionOtherwise : Bool
 knowingDistribution : Bool
 causedPhysicalInjury : Bool
 causedEconomicInjury : Bool
 causedSubstantialDistress : Bool
 targetedStatutoryPurpose : Bool
 disregardHarm : Bool
 disregardLackOfDistributionConsent : Bool
 disregardExpectedPrivacy : Bool
 consentToCreation : Bool
def reckless (x : Event) := x.disregardHarm && x.disregardLackOfDistributionConsent &&
 x.disregardExpectedPrivacy
def threshold (x : Event) :=
 x.content.coveredFormatOrPart && x.content.otherPerson && x.content.coveredDepiction &&
 identified x.content && (published x.publication || x.transmissionOtherwise) &&
 x.knowingDistribution && (x.causedPhysicalInjury || x.causedEconomicInjury || x.causedSubstantialDistress)
def elements (x : Event) :=
 threshold x && (x.targetedStatutoryPurpose || reckless x)
inductive Provider where
 | interactiveComputer | information | telecommunications | other deriving DecidableEq
structure Defenses where
 activityVoluntaryOrConsensual : Bool
 commercialSetting : Bool
 placeLacksReasonablePrivacy : Bool
 distributedInPublicInterest : Bool
 listedProfessionalContext : Bool
 lawfulAndCommonPractice : Bool
 publicConcernMaterial : Bool
 provider : Provider
 solelyFromAnother : Bool
def excluded (r : Defenses) :=
 (r.activityVoluntaryOrConsensual && (r.commercialSetting || r.placeLacksReasonablePrivacy)) ||
 r.distributedInPublicInterest || (r.listedProfessionalContext && r.lawfulAndCommonPractice) ||
 r.publicConcernMaterial || (r.provider != .other && r.solelyFromAnother)
def violates (x : Event) (r : Defenses) := elements x && !excluded r
def graded (pattern43A visual43A prior43A prior43 : Bool) : Option Limits :=
 if !pattern43A && !visual43A then none
 else if prior43A || prior43 then
   some ⟨[(.house,0,30),(.state,0,120)],some (0,15000),true⟩
 else if pattern43A && visual43A then none
 else some ⟨[(.house,0,30)],some (0,if visual43A then 10000 else 5000),true⟩
-- §43A(b)(5). A grant to inspect is not general publication.
inductive Requester where | prosecutor | defenseLawyer | defendant | victim | other
 deriving DecidableEq
inductive Access where | staffArranged | special | barred deriving DecidableEq
def inspection (r : Requester) (connected writtenAuthorization
 relatedUseAuthorizedUnderRulesOrOrder : Bool) :=
 if writtenAuthorization || relatedUseAuthorizedUnderRulesOrOrder then Access.special
 else if connected && r != .other then .staffArranged else .barred

def material : Material := ⟨true,true,true,false,true,false,true,true⟩
def sent : Event := ⟨material,⟨false,false,false,true,false⟩,false,true,
 false,true,false,false,true,true,true,false⟩
def normal : Defenses := ⟨false,false,false,false,false,false,false,.other,false⟩
theorem noConsentInferred (x : Event) (r : Defenses) :
 violates {x with consentToCreation:=true} r = violates {x with consentToCreation:=false} r := rfl
theorem allThree (x : Event) (h : x.targetedStatutoryPurpose = false) :
 elements x = true ↔ threshold x = true ∧ x.disregardHarm = true ∧
 x.disregardLackOfDistributionConsent = true ∧ x.disregardExpectedPrivacy = true := by
 simp [elements,reckless,h,and_assoc]
theorem purposeRoute (x : Event) (h : x.targetedStatutoryPurpose = true) :
 elements x = threshold x := by simp [elements,h]
theorem noHarm (x : Event) (r : Defenses) :
 violates {x with causedPhysicalInjury:=false,causedEconomicInjury:=false,causedSubstantialDistress:=false}
 r = false := by simp [violates,elements,threshold]
theorem notExtraElement :
 digitized material = true ∧ violates sent normal = true ∧
 violates {sent with content:={material with createdOrAltered:=false}} normal = true := by decide
theorem identification :
 identified {material with identifiableFromAccompanyingInfo:=false} = false ∧
 identified {material with identifiableFromAccompanyingInfo:=false, expresslyIdentifiedByDistributor:=true}
 = true := by decide
theorem locationRequiresConsent :
 violates sent {normal with commercialSetting:=true} = true ∧
 violates sent {normal with commercialSetting:=true,activityVoluntaryOrConsensual:=true} = false ∧
 violates sent {normal with placeLacksReasonablePrivacy:=true,activityVoluntaryOrConsensual:=true} =
 false := by decide
theorem providerGate (p : Provider) (s : Bool) :
 excluded {normal with provider:=p,solelyFromAnother:=s} = true ↔
 p ≠ .other ∧ s = true := by cases p <;> cases s <;> decide
theorem practice :
 excluded {normal with listedProfessionalContext:=true} = false ∧
 excluded {normal with listedProfessionalContext:=true,lawfulAndCommonPractice:=true} = true ∧
 excluded {normal with publicConcernMaterial:=true} = true ∧
 excluded {normal with distributedInPublicInterest:=true} = true := by decide
theorem singleEvent : harass {three with episodes:=[.conduct]} = false ∧
 violates sent normal = true := by decide
theorem exceptionLocal : harass three = true ∧
 violates sent {normal with distributedInPublicInterest:=true} = false := by decide
theorem mixedPrior : (graded false true false true).any (fun l => check l (.both .state 120 15000)) =
 true ∧ (graded true false false false).any (fun l => check l (.fine 5001)) = false ∧
 (graded false true false false).any (fun l => check l (.fine 5001)) = true := by decide
theorem noInvention : graded false false true true = none ∧
 graded true true false false = none := by decide
theorem access : inspection .victim true false false = .staffArranged ∧
 inspection .victim false false false = .barred ∧ inspection .other true false false = .barred ∧
 inspection .other false false true = .special := by decide

#print axioms MA.Distribution.noConsentInferred
#print axioms MA.Distribution.allThree
#print axioms MA.Distribution.purposeRoute
#print axioms MA.Distribution.noHarm
#print axioms MA.Distribution.notExtraElement
#print axioms MA.Distribution.identification
#print axioms MA.Distribution.locationRequiresConsent
#print axioms MA.Distribution.providerGate
#print axioms MA.Distribution.practice
#print axioms MA.Distribution.singleEvent
#print axioms MA.Distribution.exceptionLocal
#print axioms MA.Distribution.mixedPrior
#print axioms MA.Distribution.noInvention
#print axioms MA.Distribution.access
end MA.Distribution

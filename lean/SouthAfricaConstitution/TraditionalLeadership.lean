import Lean

/-!
# Chapter 12: Traditional Leaders

The module records constitutional recognition of traditional leadership and
customary law, and the permissive legislative powers concerning local roles
and houses/councils of traditional leaders.
-/

namespace SouthAfricaConstitution.TraditionalLeadership

structure TraditionalLeadershipRecognition where
  institutionStatusAndRoleRecognisedAccordingToCustomaryLaw : Prop
  recognitionSubjectToConstitution : Prop
  traditionalAuthoritySubjectToApplicableLegislationAndCustoms : Prop

def TraditionalLeadershipRecognition.compliant
    (r : TraditionalLeadershipRecognition) : Prop :=
  r.institutionStatusAndRoleRecognisedAccordingToCustomaryLaw ∧
  r.recognitionSubjectToConstitution ∧
  r.traditionalAuthoritySubjectToApplicableLegislationAndCustoms

/-- Section 211(3): courts apply customary law when applicable, subject to
the Constitution and legislation specifically dealing with customary law. -/
structure CustomaryLawApplication where
  customaryLawApplicable : Prop
  courtAppliesCustomaryLaw : Prop
  consistentWithConstitution : Prop
  compliesWithLegislationSpecificallyDealingWithCustomaryLaw : Prop

def CustomaryLawApplication.compliant
    (a : CustomaryLawApplication) : Prop :=
  a.customaryLawApplicable →
    a.courtAppliesCustomaryLaw ∧
    a.consistentWithConstitution ∧
    a.compliesWithLegislationSpecificallyDealingWithCustomaryLaw

structure TraditionalLeadershipLocalRole where
  nationalLegislationProvidesLocalInstitutionalRole : Prop
  concernsMattersAffectingLocalCommunities : Prop

def TraditionalLeadershipLocalRole.authorised
    (r : TraditionalLeadershipLocalRole) : Prop :=
  r.nationalLegislationProvidesLocalInstitutionalRole ∧
  r.concernsMattersAffectingLocalCommunities

structure TraditionalLeadershipRepresentativeBodies where
  nationalOrProvincialLegislationMayEstablishHouses : Prop
  nationalLegislationMayEstablishCouncil : Prop


inductive TraditionalLeadershipBodyKind where
  | houseOfTraditionalLeaders
  | councilOfTraditionalLeaders
  deriving DecidableEq, Repr

inductive TraditionalLeadershipLegislativeAuthority where
  | nationalOrProvincialLegislation
  | nationalLegislationOnly
  deriving DecidableEq, Repr

structure TraditionalLeadershipBodyEstablishment where
  body : TraditionalLeadershipBodyKind
  authority : TraditionalLeadershipLegislativeAuthority
  dealsWithTraditionalLeadershipOrCustomaryLawOrCommunityCustoms : Prop

def TraditionalLeadershipBodyEstablishment.valid
    (b : TraditionalLeadershipBodyEstablishment) : Prop :=
  (b.body = .houseOfTraditionalLeaders →
    b.authority = .nationalOrProvincialLegislation) ∧
  (b.body = .councilOfTraditionalLeaders →
    b.authority = .nationalLegislationOnly) ∧
  b.dealsWithTraditionalLeadershipOrCustomaryLawOrCommunityCustoms

end SouthAfricaConstitution.TraditionalLeadership

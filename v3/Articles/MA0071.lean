import Bench
open MADepth
namespace MADepth.Library
set_option maxRecDepth 8000
set_option maxHeartbeats 5000000

-- 130 CMR 424.404 https://www.mass.gov/regulations/130-CMR-424000-podiatrist-services
def art7058p0 : Array Rule := #[
  -- Payment for services described in 130 CMR 424.000 is made only to providers who are participating in MassHealth on the date the service was provided or who are otherwise eligible for such payment pursuant to 130 CMR 450.000 and meet the following requirements.
  ⟨.statement, "", .yes, .no, "Payment for services described in 130 CMR 424.000 is made only to providers who are participating in MassHealth on the date the service was provided or who are otherwise eligible for such payment pursuant to 130 CMR 450.000 and meet the following requirements.", [], (.fact "Payment for services described in 130 CMR 424.000 is made only to providers who are participating in MassHealth on the date the service was provided or who are otherwise eligible for such payment pursuant to 130 CMR 450.000 and meet the following requirements."), .nonoperative, 99066⟩,
  -- (A) In State. A podiatrist practicing in Massachusetts must be licensed by the Massachusetts Board of Registration in Podiatry.
  ⟨.duty, "In State. A podiatrist practicing in Massachusetts", .yes, .no, "be licensed by the Massachusetts Board of Registration in Podiatry", [], (.fact "be licensed by the Massachusetts Board of Registration in Podiatry"), .review, 99067⟩,
  -- (B) Out of State. An out-of-state podiatrist must be licensed by that state's board of registration for podiatrists.
  ⟨.duty, "Out of State. An out-of-state podiatrist", .yes, .no, "be licensed by that state's board of registration for podiatrists", [], (.fact "be licensed by that state's board of registration for podiatrists"), .review, 99068⟩,
  -- The MassHealth agency pays an out-of-state podiatrist only when services are provided to an eligible Massachusetts member under the following circumstances:
  ⟨.statement, "", .yes, .no, "The MassHealth agency pays an out-of-state podiatrist only when services are provided to an eligible Massachusetts member under the following circumstances:", [], (.fact "The MassHealth agency pays an out-of-state podiatrist only when services are provided to an eligible Massachusetts member under the following circumstances:"), .nonoperative, 99069⟩,
  -- (1) the podiatrist practices outside the border of Massachusetts and provides emergency services to a member;
  ⟨.statement, "", .yes, .no, "(1) the podiatrist practices outside the border of Massachusetts and provides emergency services to a member;", [], (.fact "(1) the podiatrist practices outside the border of Massachusetts and provides emergency services to a member;"), .nonoperative, 99070⟩,
  -- (2) the podiatrist practices in a community of Connecticut, Maine, New Hampshire, New York, Rhode Island, or Vermont that is within 50 miles of the Massachusetts border and provides services to a member who resides in a Massachusetts community near the border of that state;
  ⟨.statement, "", .yes, .no, "(2) the podiatrist practices in a community of Connecticut, Maine, New Hampshire, New York, Rhode Island, or Vermont that is within 50 miles of the Massachusetts border and provides services to a member who resides in a Massachusetts community near the border of that state;", [], (.fact "(2) the podiatrist practices in a community of Connecticut, Maine, New Hampshire, New York, Rhode Island, or Vermont that is within 50 miles of the Massachusetts border and provides services to a member who resides in a Massachusetts community near the border of that state;"), .nonoperative, 99071⟩,
  -- or (3) the podiatrist provides services to a member who is authorized to reside out of state by the Massachusetts Department of Social Services.
  ⟨.permission, "or (3) the podiatrist provides services to a member", (.fact "who"), .no, "reside out of state by the Massachusetts Department of Social Services", [], (.fact "reside out of state by the Massachusetts Department of Social Services"), .review, 99072⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99073⟩,
  -- Program Regulations 4-4 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-74 08/12/16
  ⟨.statement, "", .yes, .no, "Program Regulations 4-4 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-74 08/12/16", [], (.fact "Program Regulations 4-4 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-74 08/12/16"), .nonoperative, 99074⟩
]
def art7058 : Article := ⟨7058,"130 CMR 424.404",art7058p0⟩

-- 130 CMR 424.405 https://www.mass.gov/regulations/130-CMR-424000-podiatrist-services
def art7059p0 : Array Rule := #[
  -- The MassHealth agency does not pay for the following:
  ⟨.exclusion, "The MassHealth agency", .yes, .no, "for the following", [], (.fact "for the following"), .review, 99075⟩,
  -- (1) hygienic foot care as a separate procedure, except when the member's medical record documents that the member cannot perform the care or risks harming himself or herself by performing it.
  ⟨.ban, "hygienic foot care as a separate procedure", .yes, (.fact "except when the member's medical record documents that the member"), "perform the care or risks harming himself or herself by performing it", [], (.fact "perform the care or risks harming himself or herself by performing it"), .review, 99076⟩,
  -- The preceding sentence notwithstanding, payment for hygienic foot care performed on a resident of a nursing facility is included in the nursing facility's per diem rate and is not reimbursable in any case as a separate procedure;
  ⟨.exclusion, "The preceding sentence payment for hygienic foot care performed on a resident of a nursing facility is included in the nursing facility's per diem rate and", (.fact "notwithstanding"), .no, "in any case as a separate procedure", [], (.fact "in any case as a separate procedure"), .review, 99077⟩,
  -- (2) canceled or missed appointments;
  ⟨.statement, "", .yes, .no, "(2) canceled or missed appointments;", [], (.fact "(2) canceled or missed appointments;"), .nonoperative, 99078⟩,
  -- (3) services provided by a podiatrist whose contractual arrangements with a state institution, acute, chronic, or rehabilitation hospital, medical school, or other medical institution involve a salary, compensation in kind, teaching, research, or payment from any other sources, if such payment would result in dual compensation for professional, supervisory, or administrative services related to member care;
  ⟨.statement, "", .yes, .no, "(3) services provided by a podiatrist whose contractual arrangements with a state institution, acute, chronic, or rehabilitation hospital, medical school, or other medical institution involve a salary, compensation in kind, teaching, research, or payment from any other sources, if such payment would result in dual compensation for professional, supervisory, or administrative services related to member care;", [], (.fact "(3) services provided by a podiatrist whose contractual arrangements with a state institution, acute, chronic, or rehabilitation hospital, medical school, or other medical institution involve a salary, compensation in kind, teaching, research, or payment from any other sources, if such payment would result in dual compensation for professional, supervisory, or administrative services related to member care;"), .nonoperative, 99079⟩,
  -- (4) telephone consultations; (5) in-service education;
  ⟨.statement, "", .yes, .no, "(4) telephone consultations; (5) in-service education;", [], (.fact "(4) telephone consultations; (5) in-service education;"), .nonoperative, 99080⟩,
  -- (6) research or experimental treatment;
  ⟨.statement, "", .yes, .no, "(6) research or experimental treatment;", [], (.fact "(6) research or experimental treatment;"), .nonoperative, 99081⟩,
  -- (7) cosmetic services or devices;
  ⟨.statement, "", .yes, .no, "(7) cosmetic services or devices;", [], (.fact "(7) cosmetic services or devices;"), .nonoperative, 99082⟩,
  -- (8) sneakers or athletic shoes; (9) an additional charge for nonstandard size (width or length) in custom-molded shoes;
  ⟨.statement, "", .yes, .no, "(8) sneakers or athletic shoes; (9) an additional charge for nonstandard size (width or length) in custom-molded shoes;", [], (.fact "(8) sneakers or athletic shoes; (9) an additional charge for nonstandard size (width or length) in custom-molded shoes;"), .nonoperative, 99083⟩,
  -- or (10) shoes when there is no diagnosis of associated foot deformities.
  ⟨.statement, "", .yes, .no, "or (10) shoes when there is no diagnosis of associated foot deformities.", [], (.fact "or (10) shoes when there is no diagnosis of associated foot deformities."), .nonoperative, 99084⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99085⟩,
  -- Program Regulations 4-5 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-60 11/15/08
  ⟨.statement, "", .yes, .no, "Program Regulations 4-5 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-60 11/15/08", [], (.fact "Program Regulations 4-5 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-60 11/15/08"), .nonoperative, 99086⟩
]
def art7059 : Article := ⟨7059,"130 CMR 424.405",art7059p0⟩

-- 130 CMR 424.406 https://www.mass.gov/regulations/130-CMR-424000-podiatrist-services
def art7060p0 : Array Rule := #[
  -- The Massachusetts Division of Health Care Finance and Policy (DHCFP) determines the maximum allowable fees for podiatry services.
  ⟨.statement, "", .yes, .no, "The Massachusetts Division of Health Care Finance and Policy (DHCFP) determines the maximum allowable fees for podiatry services.", [], (.fact "The Massachusetts Division of Health Care Finance and Policy (DHCFP) determines the maximum allowable fees for podiatry services."), .nonoperative, 99087⟩,
  -- Payment is always subject to the conditions, exclusions, and limitations set forth in 130 CMR 424.000, 442.000, and 450.000.
  ⟨.statement, "", .yes, .no, "Payment is always subject to the conditions, exclusions, and limitations set forth in 130 CMR 424.000, 442.000, and 450.000.", [], (.fact "Payment is always subject to the conditions, exclusions, and limitations set forth in 130 CMR 424.000, 442.000, and 450.000."), .nonoperative, 99088⟩,
  -- Payment for a service is the lowest of the following:
  ⟨.statement, "", .yes, .no, "Payment for a service is the lowest of the following:", [], (.fact "Payment for a service is the lowest of the following:"), .nonoperative, 99089⟩,
  -- (A) the provider's usual and customary fee;
  ⟨.statement, "", .yes, .no, "(A) the provider's usual and customary fee;", [], (.fact "(A) the provider's usual and customary fee;"), .nonoperative, 99090⟩,
  -- (B) the provider's actual charge; or
  ⟨.statement, "", .yes, .no, "(B) the provider's actual charge; or", [], (.fact "(B) the provider's actual charge; or"), .nonoperative, 99091⟩,
  -- (C) the maximum allowable fee listed in the applicable DHCFP fee schedule.
  ⟨.statement, "", .yes, .no, "(C) the maximum allowable fee listed in the applicable DHCFP fee schedule.", [], (.fact "(C) the maximum allowable fee listed in the applicable DHCFP fee schedule."), .nonoperative, 99092⟩
]
def art7060 : Article := ⟨7060,"130 CMR 424.406",art7060p0⟩

-- 130 CMR 424.407 https://www.mass.gov/regulations/130-CMR-424000-podiatrist-services
def art7061p0 : Array Rule := #[
  -- (A) Some services listed in Subchapter 6 of the Podiatrist Manual are designated "I.C.," an abbreviation for individual consideration.
  ⟨.statement, "", .yes, .no, "(A) Some services listed in Subchapter 6 of the Podiatrist Manual are designated \"I.C.,\" an abbreviation for individual consideration.", [], (.fact "(A) Some services listed in Subchapter 6 of the Podiatrist Manual are designated \"I.C.,\" an abbreviation for individual consideration."), .nonoperative, 99093⟩,
  -- Individual consideration means that a fee could not be established.
  ⟨.definition, "Individual consideration", .yes, .no, "that a fee could not be established", [], (.fact "that a fee could not be established"), .draft, 99094⟩,
  -- Payment for an individual-consideration service is determined by the MassHealth agency's professional advisors based on the podiatrist's descriptive report of the service furnished.
  ⟨.procedure, "Payment for an individual-consideration service", .yes, .no, "the MassHealth agency's professional advisors based on the podiatrist's descriptive report of the service furnished", [], (.fact "the MassHealth agency's professional advisors based on the podiatrist's descriptive report of the service furnished"), .review, 99095⟩,
  -- (B) To receive payment for an individual-consideration service, the podiatrist must submit with the claim a report that contains the diagnosis, a description of the condition of the foot, and the length of time spent with the member.
  ⟨.duty, "To receive payment for an individual-consideration service, the podiatrist", .yes, .no, "submit with the claim a report that contains the diagnosis, a description of the condition of the foot, and the length of time spent with the member", [], (.fact "submit with the claim a report that contains the diagnosis, a description of the condition of the foot, and the length of time spent with the member"), .review, 99096⟩,
  -- (C) Determination of the appropriate payment for an individual consideration service is in accordance with the following criteria:
  ⟨.statement, "", .yes, .no, "(C) Determination of the appropriate payment for an individual consideration service is in accordance with the following criteria:", [], (.fact "(C) Determination of the appropriate payment for an individual consideration service is in accordance with the following criteria:"), .nonoperative, 99097⟩,
  -- (1) the amount of time required to perform the service;
  ⟨.statement, "", .yes, .no, "(1) the amount of time required to perform the service;", [], (.fact "(1) the amount of time required to perform the service;"), .nonoperative, 99098⟩,
  -- (2) the degree of skill required to perform the service;
  ⟨.statement, "", .yes, .no, "(2) the degree of skill required to perform the service;", [], (.fact "(2) the degree of skill required to perform the service;"), .nonoperative, 99099⟩,
  -- (3) the severity and complexity of the member's disease, disorder, or disability;
  ⟨.statement, "", .yes, .no, "(3) the severity and complexity of the member's disease, disorder, or disability;", [], (.fact "(3) the severity and complexity of the member's disease, disorder, or disability;"), .nonoperative, 99100⟩,
  -- (4) the policies, procedures, and practices of other third-party insurers, both governmental and private;
  ⟨.statement, "", .yes, .no, "(4) the policies, procedures, and practices of other third-party insurers, both governmental and private;", [], (.fact "(4) the policies, procedures, and practices of other third-party insurers, both governmental and private;"), .nonoperative, 99101⟩,
  -- (5) prevailing professional ethics and accepted customs of the podiatric community;
  ⟨.statement, "", .yes, .no, "(5) prevailing professional ethics and accepted customs of the podiatric community;", [], (.fact "(5) prevailing professional ethics and accepted customs of the podiatric community;"), .nonoperative, 99102⟩,
  -- and (6) such other standards and criteria as may be adopted from time to time by DHCFP or the Division.
  ⟨.permission, "and (6) such other standards and criteria as", .yes, .no, "be adopted from time to time by DHCFP or the Division", [], (.fact "be adopted from time to time by DHCFP or the Division"), .review, 99103⟩,
  -- (D) For shoes and corrective devices see 130 CMR 442.421 and 442.422.
  ⟨.statement, "", .yes, .no, "(D) For shoes and corrective devices see 130 CMR 442.421 and 442.422.", [], (.fact "(D) For shoes and corrective devices see 130 CMR 442.421 and 442.422."), .nonoperative, 99104⟩
]
def art7061 : Article := ⟨7061,"130 CMR 424.407",art7061p0⟩

-- 130 CMR 424.408 https://www.mass.gov/regulations/130-CMR-424000-podiatrist-services
def art7062p0 : Array Rule := #[
  -- When, during an examination or as a result of laboratory tests, a podiatrist discovers a debilitating or systemic disease (such as diabetes mellitus or ischemia caused by circulatory deficiency), the podiatrist must inform the member that a physician evaluation is necessary and must document this referral in the member's medical record.
  ⟨.duty, "during an examination or as a result of laboratory tests, a podiatrist discovers a debilitating or systemic disease (such as diabetes mellitus or ischemia caused by circulatory deficiency), the podiatrist", (.fact "When"), .no, "inform the member that a physician evaluation is necessary and must document this referral in the member's medical record", [], (.both (.fact "inform the member that a physician evaluation is necessary") (.fact "document this referral in the member's medical record")), .review, 99105⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99106⟩,
  -- Program Regulations 4-6 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-60 11/15/08
  ⟨.statement, "", .yes, .no, "Program Regulations 4-6 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-60 11/15/08", [], (.fact "Program Regulations 4-6 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-60 11/15/08"), .nonoperative, 99107⟩
]
def art7062 : Article := ⟨7062,"130 CMR 424.408",art7062p0⟩

-- 130 CMR 424.409 https://www.mass.gov/regulations/130-CMR-424000-podiatrist-services
def art7063p0 : Array Rule := #[
  -- Payment for any service listed in 130 CMR 424.000 is conditioned upon its full and complete documentation in the member's medical record.
  ⟨.statement, "", .yes, .no, "Payment for any service listed in 130 CMR 424.000 is conditioned upon its full and complete documentation in the member's medical record.", [], (.fact "Payment for any service listed in 130 CMR 424.000 is conditioned upon its full and complete documentation in the member's medical record."), .nonoperative, 99108⟩,
  -- (A) The medical record must contain sufficient data to fully document the nature, extent, and necessity of the care furnished to a member for each date of service claimed for payment, as well as any data that will update the member's medical course.
  ⟨.duty, "The medical record", .yes, .no, "contain sufficient data to fully document the nature, extent, and necessity of the care furnished to a member for each date of service claimed for payment, as well as any data that will update the member's medical course", [], (.fact "contain sufficient data to fully document the nature, extent, and necessity of the care furnished to a member for each date of service claimed for payment, as well as any data that will update the member's medical course"), .review, 99109⟩,
  -- The data maintained in the medical record must also be sufficient to justify any further diagnostic procedures, treatments, and recommendations for return visits or referrals.
  ⟨.duty, "The data maintained in the medical record", .yes, .no, "also be sufficient to justify any further diagnostic procedures, treatments, and recommendations for return visits or referrals", [], (.fact "also be sufficient to justify any further diagnostic procedures, treatments, and recommendations for return visits or referrals"), .review, 99110⟩,
  -- (B) Although basic data collected during previous visits (for example, identifying data, chief complaint, or history) need not be repeated in the member's medical record for subsequent visits, the medical records of each service provided by a podiatrist at any location must include, but not be limited to, the following:
  ⟨.duty, "Although basic data collected during previous visits (for example, identifying data, chief complaint, or history) need not be repeated in the member's medical record for subsequent visits, the medical records of each service provided by a podiatrist at any location", .yes, .no, "include, but not be limited to, the following", [], (.fact "include, but not be limited to, the following"), .review, 99111⟩,
  -- (1) the member's name and date of birth;
  ⟨.statement, "", .yes, .no, "(1) the member's name and date of birth;", [], (.fact "(1) the member's name and date of birth;"), .nonoperative, 99112⟩,
  -- (2) the date of each service; (3) the reason for the visit;
  ⟨.statement, "", .yes, .no, "(2) the date of each service; (3) the reason for the visit;", [], (.fact "(2) the date of each service; (3) the reason for the visit;"), .nonoperative, 99113⟩,
  -- (4) the name and title of the person performing the service;
  ⟨.statement, "", .yes, .no, "(4) the name and title of the person performing the service;", [], (.fact "(4) the name and title of the person performing the service;"), .nonoperative, 99114⟩,
  -- (5) the member's medical history;
  ⟨.statement, "", .yes, .no, "(5) the member's medical history;", [], (.fact "(5) the member's medical history;"), .nonoperative, 99115⟩,
  -- (6) the diagnosis or chief complaint;
  ⟨.statement, "", .yes, .no, "(6) the diagnosis or chief complaint;", [], (.fact "(6) the diagnosis or chief complaint;"), .nonoperative, 99116⟩,
  -- (7) a clear indication of all findings, whether positive or negative, on examination;
  ⟨.statement, "", .yes, .no, "(7) a clear indication of all findings, whether positive or negative, on examination;", [], (.fact "(7) a clear indication of all findings, whether positive or negative, on examination;"), .nonoperative, 99117⟩,
  -- (8) any medications administered or prescribed, including strength, dosage, route, regimen, and duration of use;
  ⟨.statement, "", .yes, .no, "(8) any medications administered or prescribed, including strength, dosage, route, regimen, and duration of use;", [], (.fact "(8) any medications administered or prescribed, including strength, dosage, route, regimen, and duration of use;"), .nonoperative, 99118⟩,
  -- (9) a description of any treatment given;
  ⟨.statement, "", .yes, .no, "(9) a description of any treatment given;", [], (.fact "(9) a description of any treatment given;"), .nonoperative, 99119⟩,
  -- (10) recommendations for additional treatments or consultations, when applicable;
  ⟨.statement, "", .yes, .no, "(10) recommendations for additional treatments or consultations, when applicable;", [], (.fact "(10) recommendations for additional treatments or consultations, when applicable;"), .nonoperative, 99120⟩,
  -- (11) any medical goods or supplies dispensed or prescribed;
  ⟨.statement, "", .yes, .no, "(11) any medical goods or supplies dispensed or prescribed;", [], (.fact "(11) any medical goods or supplies dispensed or prescribed;"), .nonoperative, 99121⟩,
  -- (12) any tests administered and their results;
  ⟨.statement, "", .yes, .no, "(12) any tests administered and their results;", [], (.fact "(12) any tests administered and their results;"), .nonoperative, 99122⟩,
  -- (13) documentation of a treatment plan if subsequent visits are expected;
  ⟨.statement, "", .yes, .no, "(13) documentation of a treatment plan if subsequent visits are expected;", [], (.fact "(13) documentation of a treatment plan if subsequent visits are expected;"), .nonoperative, 99123⟩,
  -- (14) documentation, when applicable, that the member was informed of the necessity of a physician evaluation;
  ⟨.statement, "", .yes, .no, "(14) documentation, when applicable, that the member was informed of the necessity of a physician evaluation;", [], (.fact "(14) documentation, when applicable, that the member was informed of the necessity of a physician evaluation;"), .nonoperative, 99124⟩,
  -- and (15) MassHealth Shoe Medical Necessity Form (if applicable).
  ⟨.statement, "", .yes, .no, "and (15) MassHealth Shoe Medical Necessity Form (if applicable).", [], (.fact "and (15) MassHealth Shoe Medical Necessity Form (if applicable)."), .nonoperative, 99125⟩
]
def art7063 : Article := ⟨7063,"130 CMR 424.409",art7063p0⟩

-- 130 CMR 424.410 https://www.mass.gov/regulations/130-CMR-424000-podiatrist-services
def art7064p0 : Array Rule := #[
  -- (A) General Report. A general written report or a discharge summary must accompany the podiatrist's claim for payment when the service is designated "I.C." in Subchapter 6 of the Podiatrist Manual or when a service code for an unlisted procedure is used.
  ⟨.duty, "General Report. A general written report or a discharge summary", (.either (.fact "when the service is designated \"I.C.\" in Subchapter 6 of the Podiatrist Manual") (.fact "when a service code for an unlisted procedure is used")), .no, "accompany the podiatrist's claim for payment", [], (.fact "accompany the podiatrist's claim for payment"), .review, 99126⟩,
  -- This report must be sufficiently detailed to enable professional advisors to assess the extent and nature of the services.
  ⟨.duty, "This report", .yes, .no, "be sufficiently detailed to enable professional advisors to assess the extent and nature of the services", [], (.fact "be sufficiently detailed to enable professional advisors to assess the extent and nature of the services"), .review, 99127⟩,
  -- (B) Operative Report. For surgery procedures designated "I.C." in Subchapter 6 of the Podiatrist Manual, operative notes must accompany the podiatrist's claim.
  ⟨.duty, "Operative Report. For surgery procedures designated \"I.C.\" in Subchapter 6 of the Podiatrist Manual, operative notes", .yes, .no, "accompany the podiatrist's claim", [], (.fact "accompany the podiatrist's claim"), .review, 99128⟩,
  -- An operative report must state the operation performed, the name of the member, the date of the operation, the preoperative diagnosis, the postoperative diagnosis, the names of the podiatrist and his or her assistants, and the technical procedures performed.
  ⟨.duty, "An operative report", .yes, .no, "state the operation performed, the name of the member, the date of the operation, the preoperative diagnosis, the postoperative diagnosis, the names of the podiatrist and his or her assistants, and the technical procedures performed", [], (.fact "state the operation performed, the name of the member, the date of the operation, the preoperative diagnosis, the postoperative diagnosis, the names of the podiatrist and his or her assistants, and the technical procedures performed"), .review, 99129⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-7 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-71 01/02/15
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-7 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-71 01/02/15", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-7 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-71 01/02/15"), .nonoperative, 99130⟩
]
def art7064 : Article := ⟨7064,"130 CMR 424.410",art7064p0⟩

-- 130 CMR 424.411 https://www.mass.gov/regulations/130-CMR-424000-podiatrist-services
def art7065p0 : Array Rule := #[
  -- The MassHealth agency pays for four types of office visits: initial, limited, extended, and follow-up.
  ⟨.right, "The MassHealth agency", .yes, .no, "for four types of office visits: initial, limited, extended, and follow-up", [], (.fact "for four types of office visits: initial, limited, extended, and follow-up"), .review, 99131⟩,
  -- The fees vary depending on the type of visit.
  ⟨.statement, "", .yes, .no, "The fees vary depending on the type of visit.", [], (.fact "The fees vary depending on the type of visit."), .nonoperative, 99132⟩,
  -- (A) The MassHealth agency pays for one initial visit (the member's first visit to a podiatrist) per member.
  ⟨.right, "The MassHealth agency", .yes, .no, "for one initial visit (the member's first visit to a podiatrist) per member", [], (.fact "for one initial visit (the member's first visit to a podiatrist) per member"), .review, 99133⟩,
  -- This visit must include an initial comprehensive history, results of laboratory tests or other findings, whether positive or negative, and identification of both podiatric and general medical problems through vascular, orthopedic, neurological, dermatological, and musculoskeletal examination.
  ⟨.duty, "This visit", .yes, .no, "include an initial comprehensive history, results of laboratory tests or other findings, whether positive or negative, and identification of both podiatric and general medical problems through vascular, orthopedic, neurological, dermatological, and musculoskeletal examination", [], (.fact "include an initial comprehensive history, results of laboratory tests or other findings, whether positive or negative, and identification of both podiatric and general medical problems through vascular, orthopedic, neurological, dermatological, and musculoskeletal examination"), .review, 99134⟩,
  -- The fee for an initial visit includes necessary treatment for relief of symptoms.
  ⟨.inclusion, "The fee for an initial visit", .yes, .no, "necessary treatment for relief of symptoms", [], (.fact "necessary treatment for relief of symptoms"), .review, 99135⟩,
  -- (B) The MassHealth agency pays for one limited visit per member within a 30-day period.
  ⟨.right, "The MassHealth agency", .yes, .no, "for one limited visit per member within a 30-day period", [], (.fact "for one limited visit per member within a 30-day period"), .review, 99136⟩,
  -- A limited visit must include an interval history and examination and treatment of the foot, which may include removal of excrescences;
  ⟨.duty, "A limited visit", .yes, .no, "include an interval history and examination and treatment of the foot, which may include removal of excrescences", [], (.fact "include an interval history and examination and treatment of the foot, which may include removal of excrescences"), .review, 99137⟩,
  -- palliative and prophylactic onychial care;
  ⟨.statement, "", .yes, .no, "palliative and prophylactic onychial care;", [], (.fact "palliative and prophylactic onychial care;"), .nonoperative, 99138⟩,
  -- treatment of hypertrophied toenails;
  ⟨.statement, "", .yes, .no, "treatment of hypertrophied toenails;", [], (.fact "treatment of hypertrophied toenails;"), .nonoperative, 99139⟩,
  -- and electroburring when the record documents that the member has a localized illness, injury, or symptoms involving the foot, including diabetes or peripheral vascular disease.
  ⟨.statement, "", .yes, .no, "and electroburring when the record documents that the member has a localized illness, injury, or symptoms involving the foot, including diabetes or peripheral vascular disease.", [], (.fact "and electroburring when the record documents that the member has a localized illness, injury, or symptoms involving the foot, including diabetes or peripheral vascular disease."), .nonoperative, 99140⟩,
  -- (C) The MassHealth agency pays for one extended visit per member within a 30-day period.
  ⟨.right, "The MassHealth agency", .yes, .no, "for one extended visit per member within a 30-day period", [], (.fact "for one extended visit per member within a 30-day period"), .review, 99141⟩,
  -- An extended visit must include the application of flexible adhesive casting, minor modification to shoes, or electric modality physiotherapy.
  ⟨.duty, "An extended visit", .yes, .no, "include the application of flexible adhesive casting, minor modification to shoes, or electric modality physiotherapy", [], (.fact "include the application of flexible adhesive casting, minor modification to shoes, or electric modality physiotherapy"), .review, 99142⟩,
  -- An extended visit may also include the removal of excrescences, palliative and prophylactic onychial care, treatment of hypertrophied or ingrown nails (or both), and other comparable procedures.
  ⟨.permission, "An extended visit", .yes, .no, "also include the removal of excrescences, palliative and prophylactic onychial care, treatment of hypertrophied or ingrown nails (or both), and other comparable procedures", [], (.fact "also include the removal of excrescences, palliative and prophylactic onychial care, treatment of hypertrophied or ingrown nails (or both), and other comparable procedures"), .review, 99143⟩,
  -- (D) The MassHealth agency pays for one follow-up visit per member per week.
  ⟨.right, "The MassHealth agency", .yes, .no, "for one follow-up visit per member per week", [], (.fact "for one follow-up visit per member per week"), .review, 99144⟩,
  -- A follow-up visit is a return visit for a specific diagnosis (such as warts or an ulcer) in which a brief procedure, such as a dressing change, debridement, or removal of sutures, is performed.
  ⟨.statement, "", .yes, .no, "A follow-up visit is a return visit for a specific diagnosis (such as warts or an ulcer) in which a brief procedure, such as a dressing change, debridement, or removal of sutures, is performed.", [], (.fact "A follow-up visit is a return visit for a specific diagnosis (such as warts or an ulcer) in which a brief procedure, such as a dressing change, debridement, or removal of sutures, is performed."), .nonoperative, 99145⟩,
  -- (E) Payment for the removal of an ulcerated keratosis is included in the fees for any type of visit and must not be billed for separately.
  ⟨.ban, "Payment for the removal of an ulcerated keratosis is included in the fees for any type of visit and", .yes, .no, "be billed for separately", [], (.fact "be billed for separately"), .review, 99146⟩,
  -- (F) The MassHealth agency pays for either an office visit or a treatment or surgical procedure for the same member on the same date of service but not both.
  ⟨.right, "The MassHealth agency", .yes, .no, "for either an office visit or a treatment or surgical procedure for the same member on the same date of service but not both", [], (.fact "for either an office visit or a treatment or surgical procedure for the same member on the same date of service but not both"), .review, 99147⟩
]
def art7065 : Article := ⟨7065,"130 CMR 424.411",art7065p0⟩

-- 130 CMR 424.412 https://www.mass.gov/regulations/130-CMR-424000-podiatrist-services
def art7066p0 : Array Rule := #[
  -- The MassHealth agency pays for podiatric care provided in a hospital, a member's home, or a long-term-care facility only when the following conditions are met.
  ⟨.right, "The MassHealth agency", (.fact "when the following conditions are met"), .no, "for podiatric care provided in a hospital, a member's home, or a long-term-care facility only", [], (.fact "for podiatric care provided in a hospital, a member's home, or a long-term-care facility only"), .review, 99148⟩,
  -- (A) Podiatric care provided in any of the above settings is designed to treat a diagnosed condition, to minimize bed confinement, and to increase the member's activity.
  ⟨.purpose, "Podiatric care provided in any of the above settings is", .yes, .no, "treat a diagnosed condition, to minimize bed confinement, and to increase the member's activity", [], (.fact "treat a diagnosed condition, to minimize bed confinement, and to increase the member's activity"), .review, 99149⟩,
  -- (B) The podiatrist performs and documents a complete evaluation and all necessary treatment for relief of the member's symptoms or for the diagnosed condition.
  ⟨.statement, "", .yes, .no, "(B) The podiatrist performs and documents a complete evaluation and all necessary treatment for relief of the member's symptoms or for the diagnosed condition.", [], (.fact "(B) The podiatrist performs and documents a complete evaluation and all necessary treatment for relief of the member's symptoms or for the diagnosed condition."), .nonoperative, 99150⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-8 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-71 01/02/15
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-8 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-71 01/02/15", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-8 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-71 01/02/15"), .nonoperative, 99151⟩,
  -- (C) If further treatment is required, the podiatrist formulates a treatment plan and includes it in the member's medical record.
  ⟨.inclusion, "the podiatrist formulates a treatment plan and", (.fact "If further treatment is required"), .no, "it in the member's medical record", [], (.fact "it in the member's medical record"), .review, 99152⟩,
  -- This plan must justify any further diagnostic procedures, additional treatment, return visits, or referrals and must include the following information:
  ⟨.duty, "This plan", .yes, .no, "justify any further diagnostic procedures, additional treatment, return visits, or referrals and must include the following information", [], (.both (.fact "justify any further diagnostic procedures, additional treatment, return visits, or referrals") (.fact "include the following information")), .review, 99153⟩,
  -- (1) a diagnosis of the member's podiatric condition;
  ⟨.statement, "", .yes, .no, "(1) a diagnosis of the member's podiatric condition;", [], (.fact "(1) a diagnosis of the member's podiatric condition;"), .nonoperative, 99154⟩,
  -- (2) results of X rays and other diagnostic tests, if performed;
  ⟨.statement, "", .yes, .no, "(2) results of X rays and other diagnostic tests, if performed;", [], (.fact "(2) results of X rays and other diagnostic tests, if performed;"), .nonoperative, 99155⟩,
  -- and (3) a description of treatment provided and recommendations for additional treatment.
  ⟨.statement, "", .yes, .no, "and (3) a description of treatment provided and recommendations for additional treatment.", [], (.fact "and (3) a description of treatment provided and recommendations for additional treatment."), .nonoperative, 99156⟩,
  -- (D) The treatment plan is updated after each visit and details the member's progress.
  ⟨.statement, "", .yes, .no, "(D) The treatment plan is updated after each visit and details the member's progress.", [], (.fact "(D) The treatment plan is updated after each visit and details the member's progress."), .nonoperative, 99157⟩,
  -- (E) Documentation of all out-of-office visits, including the member's evaluation, progress, and treatment plan, must be kept either in the podiatrist's office or at the appropriate facility where the service is provided.
  ⟨.duty, "Documentation of all out-of-office visits, including the member's evaluation, progress, and treatment plan", (.fact "where the service is provided"), .no, "be kept either in the podiatrist's office or at the appropriate facility", [], (.fact "be kept either in the podiatrist's office or at the appropriate facility"), .review, 99158⟩,
  -- (F) Payment is limited to one out-of-office visit per member in a 30-day period in a long-term-care facility or the member's home and two visits in a 30-day period for a member in a hospital setting.
  ⟨.statement, "", .yes, .no, "(F) Payment is limited to one out-of-office visit per member in a 30-day period in a long-term-care facility or the member's home and two visits in a 30-day period for a member in a hospital setting.", [], (.fact "(F) Payment is limited to one out-of-office visit per member in a 30-day period in a long-term-care facility or the member's home and two visits in a 30-day period for a member in a hospital setting."), .nonoperative, 99159⟩,
  -- (G) The MassHealth agency pays for either a visit or a treatment procedure.
  ⟨.right, "The MassHealth agency", .yes, .no, "for either a visit or a treatment procedure", [], (.fact "for either a visit or a treatment procedure"), .review, 99160⟩,
  -- The MassHealth agency does not pay for both a visit and a treatment or surgical procedure provided to a member on the same day in the same location.
  ⟨.exclusion, "The MassHealth agency", .yes, .no, "for both a visit and a treatment or surgical procedure provided to a member on the same day in the same location", [], (.fact "for both a visit and a treatment or surgical procedure provided to a member on the same day in the same location"), .review, 99161⟩
]
def art7066 : Article := ⟨7066,"130 CMR 424.412",art7066p0⟩

-- 130 CMR 424.413 https://www.mass.gov/regulations/130-CMR-424000-podiatrist-services
def art7067p0 : Array Rule := #[
  -- Surgical procedures must be performed in a podiatrist's office, in a hospital, or in a freestanding ambulatory surgical center.
  ⟨.duty, "Surgical procedures", .yes, .no, "be performed in a podiatrist's office, in a hospital, or in a freestanding ambulatory surgical center", [], (.fact "be performed in a podiatrist's office, in a hospital, or in a freestanding ambulatory surgical center"), .review, 99162⟩,
  -- (A) Provider Eligibility. The MassHealth agency pays a podiatrist for surgery only if the podiatrist is scrubbed and present in the operating room during the major portion of the operation.
  ⟨.statement, "", .yes, .no, "(A) Provider Eligibility. The MassHealth agency pays a podiatrist for surgery only if the podiatrist is scrubbed and present in the operating room during the major portion of the operation.", [], (.fact "(A) Provider Eligibility. The MassHealth agency pays a podiatrist for surgery only if the podiatrist is scrubbed and present in the operating room during the major portion of the operation."), .nonoperative, 99163⟩,
  -- (B) Nonpayable Services. The MassHealth agency does not pay for
  ⟨.exclusion, "Nonpayable Services. The MassHealth agency", .yes, .no, "for", [], (.fact "for"), .review, 99164⟩,
  -- (1) any experimental, unproven, cosmetic, or otherwise medically unnecessary procedure or treatment;
  ⟨.statement, "", .yes, .no, "(1) any experimental, unproven, cosmetic, or otherwise medically unnecessary procedure or treatment;", [], (.fact "(1) any experimental, unproven, cosmetic, or otherwise medically unnecessary procedure or treatment;"), .nonoperative, 99165⟩,
  -- (2) reconstructive surgery, unless the MassHealth agency determines, pursuant to a request for prior authorization, the service is medically necessary to correct, repair, or ameliorate the physical effects of disease or physical defect, or traumatic injury;
  ⟨.statement, "", .yes, .no, "(2) reconstructive surgery, unless the MassHealth agency determines, pursuant to a request for prior authorization, the service is medically necessary to correct, repair, or ameliorate the physical effects of disease or physical defect, or traumatic injury;", [], (.fact "(2) reconstructive surgery, unless the MassHealth agency determines, pursuant to a request for prior authorization, the service is medically necessary to correct, repair, or ameliorate the physical effects of disease or physical defect, or traumatic injury;"), .nonoperative, 99166⟩,
  -- (3) services billed under codes listed in Subchapter 6 of the Podiatrist Manual as not payable;
  ⟨.statement, "", .yes, .no, "(3) services billed under codes listed in Subchapter 6 of the Podiatrist Manual as not payable;", [], (.fact "(3) services billed under codes listed in Subchapter 6 of the Podiatrist Manual as not payable;"), .nonoperative, 99167⟩,
  -- (4) services otherwise identified in MassHealth regulations at 130 CMR 424.000 or 450.000: Administrative and Billing Regulations as not payable;
  ⟨.statement, "", .yes, .no, "(4) services otherwise identified in MassHealth regulations at 130 CMR 424.000 or 450.000: Administrative and Billing Regulations as not payable;", [], (.fact "(4) services otherwise identified in MassHealth regulations at 130 CMR 424.000 or 450.000: Administrative and Billing Regulations as not payable;"), .nonoperative, 99168⟩,
  -- and (5) services billed with otherwise-covered service codes when such codes are used to bill for nonpayable services as described in 130 CMR 424.405.
  ⟨.statement, "", .yes, .no, "and (5) services billed with otherwise-covered service codes when such codes are used to bill for nonpayable services as described in 130 CMR 424.405.", [], (.fact "and (5) services billed with otherwise-covered service codes when such codes are used to bill for nonpayable services as described in 130 CMR 424.405."), .nonoperative, 99169⟩,
  -- (C) Definitions. The following terms have the meanings given for purposes of 130 CMR 424.413 and 424.414, unless otherwise indicated.
  ⟨.statement, "", .yes, .no, "(C) Definitions. The following terms have the meanings given for purposes of 130 CMR 424.413 and 424.414, unless otherwise indicated.", [], (.fact "(C) Definitions. The following terms have the meanings given for purposes of 130 CMR 424.413 and 424.414, unless otherwise indicated."), .nonoperative, 99170⟩,
  -- (1) Complications Following Surgery – all additional medical or surgical services required of the surgeon during the postoperative period of the surgery because of complications that do not require additional trips to the operating room.
  ⟨.statement, "", .yes, .no, "(1) Complications Following Surgery – all additional medical or surgical services required of the surgeon during the postoperative period of the surgery because of complications that do not require additional trips to the operating room.", [], (.fact "(1) Complications Following Surgery – all additional medical or surgical services required of the surgeon during the postoperative period of the surgery because of complications that do not require additional trips to the operating room."), .nonoperative, 99171⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-9 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-65 04/01/11
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-9 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-65 04/01/11", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-9 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-65 04/01/11"), .nonoperative, 99172⟩,
  -- (2) Evaluation and Management (E/M) Services – visits and consultations furnished by physicians in various settings and of various complexities as defined in the Evaluation and Management section of the American Medical Association’s Current Procedural Terminology
  ⟨.definition, "Evaluation and Management (E/M) Services – visits and consultations furnished by physicians in various settings and of various complexities", .yes, .no, "the Evaluation and Management section of the American Medical Association’s Current Procedural Terminology", [], (.fact "the Evaluation and Management section of the American Medical Association’s Current Procedural Terminology"), .review, 99173⟩,
  -- (CPT) code book. (3) Intraoperative Services – intraoperative services that are normally a usual and necessary part of a surgical procedure.
  ⟨.statement, "", .yes, .no, "(CPT) code book. (3) Intraoperative Services – intraoperative services that are normally a usual and necessary part of a surgical procedure.", [], (.fact "(CPT) code book. (3) Intraoperative Services – intraoperative services that are normally a usual and necessary part of a surgical procedure."), .nonoperative, 99174⟩,
  -- (4) Major Surgery – a surgery for which the Centers for Medicare & Medicaid Services (CMS) determines that the preoperative period is one day and the postoperative period is 90 days.
  ⟨.statement, "", .yes, .no, "(4) Major Surgery – a surgery for which the Centers for Medicare & Medicaid Services (CMS) determines that the preoperative period is one day and the postoperative period is 90 days.", [], (.fact "(4) Major Surgery – a surgery for which the Centers for Medicare & Medicaid Services (CMS) determines that the preoperative period is one day and the postoperative period is 90 days."), .nonoperative, 99175⟩,
  -- (5) Minor Surgery – a surgery for which CMS determines the preoperative period is zero days and the postoperative period is zero or 10 days.
  ⟨.statement, "", .yes, .no, "(5) Minor Surgery – a surgery for which CMS determines the preoperative period is zero days and the postoperative period is zero or 10 days.", [], (.fact "(5) Minor Surgery – a surgery for which CMS determines the preoperative period is zero days and the postoperative period is zero or 10 days."), .nonoperative, 99176⟩,
  -- (6) Postoperative Period – (a) The postoperative period for major surgery is 90 days.
  ⟨.statement, "", .yes, .no, "(6) Postoperative Period – (a) The postoperative period for major surgery is 90 days.", [], (.fact "(6) Postoperative Period – (a) The postoperative period for major surgery is 90 days."), .nonoperative, 99177⟩,
  -- (b) The postoperative period for minor surgery and endoscopies is zero or 10 days.
  ⟨.statement, "", .yes, .no, "(b) The postoperative period for minor surgery and endoscopies is zero or 10 days.", [], (.fact "(b) The postoperative period for minor surgery and endoscopies is zero or 10 days."), .nonoperative, 99178⟩,
  -- (7) Postoperative Visits – follow-up visits during the postoperative period of the surgery that are related to recovery from the surgery.
  ⟨.statement, "", .yes, .no, "(7) Postoperative Visits – follow-up visits during the postoperative period of the surgery that are related to recovery from the surgery.", [], (.fact "(7) Postoperative Visits – follow-up visits during the postoperative period of the surgery that are related to recovery from the surgery."), .nonoperative, 99179⟩,
  -- (8) Postsurgical Pain Management – postsurgical pain management by the surgeon, including supplies.
  ⟨.statement, "", .yes, .no, "(8) Postsurgical Pain Management – postsurgical pain management by the surgeon, including supplies.", [], (.fact "(8) Postsurgical Pain Management – postsurgical pain management by the surgeon, including supplies."), .nonoperative, 99180⟩,
  -- (9) Preoperative Period – (a) The preoperative period for major surgery is one day.
  ⟨.statement, "", .yes, .no, "(9) Preoperative Period – (a) The preoperative period for major surgery is one day.", [], (.fact "(9) Preoperative Period – (a) The preoperative period for major surgery is one day."), .nonoperative, 99181⟩,
  -- (b) The preoperative period for minor surgery is zero days.
  ⟨.statement, "", .yes, .no, "(b) The preoperative period for minor surgery is zero days.", [], (.fact "(b) The preoperative period for minor surgery is zero days."), .nonoperative, 99182⟩,
  -- (10) Preoperative Visits – preoperative visits after the decision is made to operate, beginning with the day before the day of surgery for major procedures and the day of surgery for minor procedures.
  ⟨.statement, "", .yes, .no, "(10) Preoperative Visits – preoperative visits after the decision is made to operate, beginning with the day before the day of surgery for major procedures and the day of surgery for minor procedures.", [], (.fact "(10) Preoperative Visits – preoperative visits after the decision is made to operate, beginning with the day before the day of surgery for major procedures and the day of surgery for minor procedures."), .nonoperative, 99183⟩
]
def art7067 : Article := ⟨7067,"130 CMR 424.413",art7067p0⟩

-- 130 CMR 424.414 https://www.mass.gov/regulations/130-CMR-424000-podiatrist-services
def art7068p0 : Array Rule := #[
  -- Surgical services and other invasive procedures are listed in the surgery and medicine section of the American Medical Association’s Current Procedural Terminology (CPT) code book.
  ⟨.statement, "", .yes, .no, "Surgical services and other invasive procedures are listed in the surgery and medicine section of the American Medical Association’s Current Procedural Terminology (CPT) code book.", [], (.fact "Surgical services and other invasive procedures are listed in the surgery and medicine section of the American Medical Association’s Current Procedural Terminology (CPT) code book."), .nonoperative, 99184⟩,
  -- The MassHealth agency pays for all medicine and surgery CPT codes in effect at the time of service, except for those codes listed in Section 602 of Subchapter 6 of the Podiatrist Manual, subject to all conditions and limitations described in MassHealth regulations at 130 CMR 424.000 and 450.000.
  ⟨.right, "The MassHealth agency", .yes, (.fact "except for those codes listed in Section 602 of Subchapter 6 of the Podiatrist Manual, subject to all conditions and limitations described in MassHealth regulations at 130 CMR 424.000 and 450.000"), "for all medicine and surgery CPT codes in effect at the time of service", [], (.fact "for all medicine and surgery CPT codes in effect at the time of service"), .review, 99185⟩,
  -- (A) Visit and Treatment/Procedure on Same Day in Same Location.
  ⟨.statement, "", .yes, .no, "(A) Visit and Treatment/Procedure on Same Day in Same Location.", [], (.fact "(A) Visit and Treatment/Procedure on Same Day in Same Location."), .nonoperative, 99186⟩,
  -- The MassHealth agency pays a podiatrist for either a visit or a treatment/procedure, whichever fee is greater.
  ⟨.statement, "", .yes, .no, "The MassHealth agency pays a podiatrist for either a visit or a treatment/procedure, whichever fee is greater.", [], (.fact "The MassHealth agency pays a podiatrist for either a visit or a treatment/procedure, whichever fee is greater."), .nonoperative, 99187⟩,
  -- The MassHealth agency does not pay for both a preoperative evaluation and management visit, and a treatment/procedure provided to a member on the same day when they are performed in the same location.
  ⟨.exclusion, "The MassHealth agency", (.fact "when they are performed in the same location"), .no, "for both a preoperative evaluation and management visit, and a treatment/procedure provided to a member on the same day", [], (.fact "for both a preoperative evaluation and management visit, and a treatment/procedure provided to a member on the same day"), .review, 99188⟩,
  -- For minor surgeries and endoscopies, the MassHealth agency does not pay separately for an evaluation and management service on the same day as the surgery or endoscopy.
  ⟨.exclusion, "For minor surgeries and endoscopies, the MassHealth agency", .yes, .no, "separately for an evaluation and management service on the same day as the surgery or endoscopy", [], (.fact "separately for an evaluation and management service on the same day as the surgery or endoscopy"), .review, 99189⟩,
  -- (B) Payment for Global Surgical Package.
  ⟨.statement, "", .yes, .no, "(B) Payment for Global Surgical Package.", [], (.fact "(B) Payment for Global Surgical Package."), .nonoperative, 99190⟩,
  -- The payment for a surgical procedure includes a standard package of preoperative, intraoperative, and postoperative services.
  ⟨.inclusion, "The payment for a surgical procedure", .yes, .no, "a standard package of preoperative, intraoperative, and postoperative services", [], (.fact "a standard package of preoperative, intraoperative, and postoperative services"), .review, 99191⟩,
  -- The services are included in the global surgical package regardless of setting, including but not limited to hospitals, ambulatory surgical centers, and podiatrists’ offices.
  ⟨.statement, "", .yes, .no, "The services are included in the global surgical package regardless of setting, including but not limited to hospitals, ambulatory surgical centers, and podiatrists’ offices.", [], (.fact "The services are included in the global surgical package regardless of setting, including but not limited to hospitals, ambulatory surgical centers, and podiatrists’ offices."), .nonoperative, 99192⟩,
  -- (1) The following services are included in the payment for a global surgery when furnished by the podiatrist who performs the surgery:
  ⟨.statement, "", .yes, .no, "(1) The following services are included in the payment for a global surgery when furnished by the podiatrist who performs the surgery:", [], (.fact "(1) The following services are included in the payment for a global surgery when furnished by the podiatrist who performs the surgery:"), .nonoperative, 99193⟩,
  -- (a) preoperative visits; (b) intraoperative visits;
  ⟨.statement, "", .yes, .no, "(a) preoperative visits; (b) intraoperative visits;", [], (.fact "(a) preoperative visits; (b) intraoperative visits;"), .nonoperative, 99194⟩,
  -- (c) complications following surgery;
  ⟨.statement, "", .yes, .no, "(c) complications following surgery;", [], (.fact "(c) complications following surgery;"), .nonoperative, 99195⟩,
  -- (d) postoperative visits; Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-10 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-65 04/01/11
  ⟨.statement, "", .yes, .no, "(d) postoperative visits; Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-10 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-65 04/01/11", [], (.fact "(d) postoperative visits; Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-10 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-65 04/01/11"), .nonoperative, 99196⟩,
  -- (e) postsurgical pain management; (f) miscellaneous services related to surgery, including but not limited to dressing changes;
  ⟨.statement, "", .yes, .no, "(e) postsurgical pain management; (f) miscellaneous services related to surgery, including but not limited to dressing changes;", [], (.fact "(e) postsurgical pain management; (f) miscellaneous services related to surgery, including but not limited to dressing changes;"), .nonoperative, 99197⟩,
  -- local incisional care; removal of operative pack, cutaneous sutures and staples, lines, wires, tubes, drains, casts, and splints;
  ⟨.statement, "", .yes, .no, "local incisional care; removal of operative pack, cutaneous sutures and staples, lines, wires, tubes, drains, casts, and splints;", [], (.fact "local incisional care; removal of operative pack, cutaneous sutures and staples, lines, wires, tubes, drains, casts, and splints;"), .nonoperative, 99198⟩,
  -- insertion, irrigation, and removal of urinary catheters, routine peripheral intravenous lines, nasogastric tubes, and rectal tubes;
  ⟨.statement, "", .yes, .no, "insertion, irrigation, and removal of urinary catheters, routine peripheral intravenous lines, nasogastric tubes, and rectal tubes;", [], (.fact "insertion, irrigation, and removal of urinary catheters, routine peripheral intravenous lines, nasogastric tubes, and rectal tubes;"), .nonoperative, 99199⟩,
  -- and changes and removal of tracheostomy tubes;
  ⟨.statement, "", .yes, .no, "and changes and removal of tracheostomy tubes;", [], (.fact "and changes and removal of tracheostomy tubes;"), .nonoperative, 99200⟩,
  -- and (g) visits related to the surgery to a patient in an intensive care or critical care unit, if made by the podiatrist.
  ⟨.statement, "", .yes, .no, "and (g) visits related to the surgery to a patient in an intensive care or critical care unit, if made by the podiatrist.", [], (.fact "and (g) visits related to the surgery to a patient in an intensive care or critical care unit, if made by the podiatrist."), .nonoperative, 99201⟩,
  -- Intensive or critical care visits unrelated to surgery are not included in the global surgical package.
  ⟨.statement, "", .yes, .no, "Intensive or critical care visits unrelated to surgery are not included in the global surgical package.", [], (.fact "Intensive or critical care visits unrelated to surgery are not included in the global surgical package."), .nonoperative, 99202⟩,
  -- (2) The following services are not included in the payment for a global surgery:
  ⟨.statement, "", .yes, .no, "(2) The following services are not included in the payment for a global surgery:", [], (.fact "(2) The following services are not included in the payment for a global surgery:"), .nonoperative, 99203⟩,
  -- (a) the initial consultation or evaluation of the problem by the podiatrist to determine the need for surgery;
  ⟨.statement, "", .yes, .no, "(a) the initial consultation or evaluation of the problem by the podiatrist to determine the need for surgery;", [], (.fact "(a) the initial consultation or evaluation of the problem by the podiatrist to determine the need for surgery;"), .nonoperative, 99204⟩,
  -- (b) services of other podiatrists except where the surgeon and the other podiatrist or podiatrists agree on the transfer of care during the global period.
  ⟨.statement, "", .yes, .no, "(b) services of other podiatrists except where the surgeon and the other podiatrist or podiatrists agree on the transfer of care during the global period.", [], (.fact "(b) services of other podiatrists except where the surgeon and the other podiatrist or podiatrists agree on the transfer of care during the global period."), .nonoperative, 99205⟩,
  -- Such transfer agreement must be in writing and a copy of the written transfer agreement must be kept in the member’s medical record;
  ⟨.duty, "Such transfer agreement", .yes, .no, "be in writing and a copy of the written transfer agreement must be kept in the member’s medical record", [], (.fact "be in writing and a copy of the written transfer agreement must be kept in the member’s medical record"), .review, 99206⟩,
  -- (c) visits unrelated to the diagnosis for which the surgical procedure is performed;
  ⟨.statement, "", .yes, .no, "(c) visits unrelated to the diagnosis for which the surgical procedure is performed;", [], (.fact "(c) visits unrelated to the diagnosis for which the surgical procedure is performed;"), .nonoperative, 99207⟩
]
def art7068p1 : Array Rule := #[
  -- (d) treatment for the underlying condition or an added course of treatment that is not part of the normal recovery from the surgery;
  ⟨.statement, "", .yes, .no, "(d) treatment for the underlying condition or an added course of treatment that is not part of the normal recovery from the surgery;", [], (.fact "(d) treatment for the underlying condition or an added course of treatment that is not part of the normal recovery from the surgery;"), .nonoperative, 99208⟩,
  -- (e) diagnostic tests and procedures, including diagnostic radiological procedures;
  ⟨.statement, "", .yes, .no, "(e) diagnostic tests and procedures, including diagnostic radiological procedures;", [], (.fact "(e) diagnostic tests and procedures, including diagnostic radiological procedures;"), .nonoperative, 99209⟩,
  -- (f) clearly distinct surgical procedures during the postoperative period that are not reoperations or treatment for complications resulting from the surgery.
  ⟨.statement, "", .yes, .no, "(f) clearly distinct surgical procedures during the postoperative period that are not reoperations or treatment for complications resulting from the surgery.", [], (.fact "(f) clearly distinct surgical procedures during the postoperative period that are not reoperations or treatment for complications resulting from the surgery."), .nonoperative, 99210⟩,
  -- A new postoperative period begins with the subsequent surgical procedure.
  ⟨.statement, "", .yes, .no, "A new postoperative period begins with the subsequent surgical procedure.", [], (.fact "A new postoperative period begins with the subsequent surgical procedure."), .nonoperative, 99211⟩,
  -- This exception includes procedures done in two or more parts for which the decision to stage the procedure is made prospectively or a the time of the first procedure;
  ⟨.inclusion, "This exception", .yes, .no, "procedures done in two or more parts for which the decision to stage the procedure is made prospectively or a the time of the first procedure", [], (.fact "procedures done in two or more parts for which the decision to stage the procedure is made prospectively or a the time of the first procedure"), .review, 99212⟩,
  -- (g) treatment for postoperative complications that require a return trip to the operating room (OR).
  ⟨.statement, "", .yes, .no, "(g) treatment for postoperative complications that require a return trip to the operating room (OR).", [], (.fact "(g) treatment for postoperative complications that require a return trip to the operating room (OR)."), .nonoperative, 99213⟩,
  -- An OR for this purpose is defined as a place of service specifically equipped and staffed for the sole purpose of performing procedures.
  ⟨.definition, "An OR for this purpose", .yes, .no, "a place of service specifically equipped and staffed for the sole purpose of performing procedures", [], (.fact "a place of service specifically equipped and staffed for the sole purpose of performing procedures"), .review, 99214⟩,
  -- The term includes a cardiac catheterization suite, a laser suite, and an endoscopy suite.
  ⟨.inclusion, "The term", .yes, .no, "a cardiac catheterization suite, a laser suite, and an endoscopy suite", [], (.fact "a cardiac catheterization suite, a laser suite, and an endoscopy suite"), .review, 99215⟩,
  -- It does not include a patient’s room, a minor treatment room, a recovery room, or an intensive care unit (unless the patient’s condition was so critical that there would be insufficient time for transportation to an OR);
  ⟨.exclusion, "It", .yes, (.fact "unless the patient’s condition was so critical that there would be insufficient time for transportation to an OR)"), "a patient’s room, a minor treatment room, a recovery room, or an intensive care unit (", [], (.fact "a patient’s room, a minor treatment room, a recovery room, or an intensive care unit ("), .review, 99216⟩,
  -- and (h) a second, more extensive procedure required because the initial, less extensive procedure did not produce the desired outcome.
  ⟨.statement, "", .yes, .no, "and (h) a second, more extensive procedure required because the initial, less extensive procedure did not produce the desired outcome.", [], (.fact "and (h) a second, more extensive procedure required because the initial, less extensive procedure did not produce the desired outcome."), .nonoperative, 99217⟩,
  -- (C) Payment for Multiple Surgeries.
  ⟨.statement, "", .yes, .no, "(C) Payment for Multiple Surgeries.", [], (.fact "(C) Payment for Multiple Surgeries."), .nonoperative, 99218⟩,
  -- Multiple surgeries are separate procedures performed by a podiatrist on the same patient at the same operative session or on the same day.
  ⟨.statement, "", .yes, .no, "Multiple surgeries are separate procedures performed by a podiatrist on the same patient at the same operative session or on the same day.", [], (.fact "Multiple surgeries are separate procedures performed by a podiatrist on the same patient at the same operative session or on the same day."), .nonoperative, 99219⟩,
  -- Multiple surgeries are distinguished from intraoperative services and surgeries that are incidental to or components of a primary surgery (that is, bundled services).
  ⟨.statement, "", .yes, .no, "Multiple surgeries are distinguished from intraoperative services and surgeries that are incidental to or components of a primary surgery (that is, bundled services).", [], (.fact "Multiple surgeries are distinguished from intraoperative services and surgeries that are incidental to or components of a primary surgery (that is, bundled services)."), .nonoperative, 99220⟩,
  -- Bundled services are not paid separately.
  ⟨.statement, "", .yes, .no, "Bundled services are not paid separately.", [], (.fact "Bundled services are not paid separately."), .nonoperative, 99221⟩,
  -- When two or more related procedures are performed on a patient during a single session or visit, the MassHealth agency pays the provider for the comprehensive code and denies or adjusts the component, incidental, or mutually exclusive procedure performed during the same session.
  ⟨.statement, "", .yes, .no, "When two or more related procedures are performed on a patient during a single session or visit, the MassHealth agency pays the provider for the comprehensive code and denies or adjusts the component, incidental, or mutually exclusive procedure performed during the same session.", [], (.fact "When two or more related procedures are performed on a patient during a single session or visit, the MassHealth agency pays the provider for the comprehensive code and denies or adjusts the component, incidental, or mutually exclusive procedure performed during the same session."), .nonoperative, 99222⟩,
  -- The bundling guidelines that MassHealth applies are based upon generally accepted industry guidelines including, but not limited to the Correct Coding Initiative administered through the Centers for Medicare & Medicaid Services (CMS) and the American Medical Association’s Current Procedural Terminology (CPT) code book.
  ⟨.statement, "", .yes, .no, "The bundling guidelines that MassHealth applies are based upon generally accepted industry guidelines including, but not limited to the Correct Coding Initiative administered through the Centers for Medicare & Medicaid Services (CMS) and the American Medical Association’s Current Procedural Terminology (CPT) code book.", [], (.fact "The bundling guidelines that MassHealth applies are based upon generally accepted industry guidelines including, but not limited to the Correct Coding Initiative administered through the Centers for Medicare & Medicaid Services (CMS) and the American Medical Association’s Current Procedural Terminology (CPT) code book."), .nonoperative, 99223⟩,
  -- To receive payment for multiple surgeries, the surgeon must bill with the multiple surgery modifier.
  ⟨.duty, "To receive payment for multiple surgeries, the surgeon", .yes, .no, "bill with the multiple surgery modifier", [], (.fact "bill with the multiple surgery modifier"), .draft, 99224⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-11 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-65 04/01/11
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-11 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-65 04/01/11", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-11 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-65 04/01/11"), .nonoperative, 99225⟩,
  -- (D) Payment for Multiple Endoscopy Procedures.
  ⟨.statement, "", .yes, .no, "(D) Payment for Multiple Endoscopy Procedures.", [], (.fact "(D) Payment for Multiple Endoscopy Procedures."), .nonoperative, 99226⟩,
  -- When multiple procedures are performed through the same endoscope, payment is made for the highest valued endoscopy procedure plus the difference between the next highest valued endoscopy procedure and the base endoscopy procedure.
  ⟨.statement, "", .yes, .no, "When multiple procedures are performed through the same endoscope, payment is made for the highest valued endoscopy procedure plus the difference between the next highest valued endoscopy procedure and the base endoscopy procedure.", [], (.fact "When multiple procedures are performed through the same endoscope, payment is made for the highest valued endoscopy procedure plus the difference between the next highest valued endoscopy procedure and the base endoscopy procedure."), .nonoperative, 99227⟩,
  -- The base endoscopy procedure is included in the code for each of the multiple procedures.
  ⟨.statement, "", .yes, .no, "The base endoscopy procedure is included in the code for each of the multiple procedures.", [], (.fact "The base endoscopy procedure is included in the code for each of the multiple procedures."), .nonoperative, 99228⟩,
  -- When two related endoscopies and an unrelated endoscopy are performed, the endoscopic payment rule stated above applies to the related endoscopies.
  ⟨.scope, "the endoscopic payment rule stated above", (.fact "When two related endoscopies and an unrelated endoscopy are performed"), .no, "the related endoscopies", [], (.fact "the related endoscopies"), .review, 99229⟩,
  -- Unrelated endoscopic procedures are treated as separate surgeries and paid as multiple surgeries pursuant to 130 CMR 424.414(C).
  ⟨.statement, "", .yes, .no, "Unrelated endoscopic procedures are treated as separate surgeries and paid as multiple surgeries pursuant to 130 CMR 424.414(C).", [], (.fact "Unrelated endoscopic procedures are treated as separate surgeries and paid as multiple surgeries pursuant to 130 CMR 424.414(C)."), .nonoperative, 99230⟩,
  -- (E) Payment for Add-on Surgical Procedures.
  ⟨.statement, "", .yes, .no, "(E) Payment for Add-on Surgical Procedures.", [], (.fact "(E) Payment for Add-on Surgical Procedures."), .nonoperative, 99231⟩
]
def art7068p2 : Array Rule := #[
  -- The Centers for Medicare & Medicaid Services
  ⟨.statement, "", .yes, .no, "The Centers for Medicare & Medicaid Services", [], (.fact "The Centers for Medicare & Medicaid Services"), .nonoperative, 99232⟩,
  -- (CMS) has identified certain procedures as add-on procedures that are always billed with another procedure.
  ⟨.statement, "", .yes, .no, "(CMS) has identified certain procedures as add-on procedures that are always billed with another procedure.", [], (.fact "(CMS) has identified certain procedures as add-on procedures that are always billed with another procedure."), .nonoperative, 99233⟩,
  -- Add-on codes are identified in the CPT code book.
  ⟨.statement, "", .yes, .no, "Add-on codes are identified in the CPT code book.", [], (.fact "Add-on codes are identified in the CPT code book."), .nonoperative, 99234⟩,
  -- By definition, these services do not stand alone and must be provided in conjunction with a primary surgical procedure or qualifying service.
  ⟨.duty, "By definition, these services do not stand alone and", .yes, .no, "be provided in conjunction with a primary surgical procedure or qualifying service", [], (.fact "be provided in conjunction with a primary surgical procedure or qualifying service"), .review, 99235⟩,
  -- Both the service code for the primary procedure and add-on code are paid separately.
  ⟨.statement, "", .yes, .no, "Both the service code for the primary procedure and add-on code are paid separately.", [], (.fact "Both the service code for the primary procedure and add-on code are paid separately."), .nonoperative, 99236⟩,
  -- The global surgery package provisions at 130 CMR 424.413 and 424.414 apply to the service code for the primary procedure.
  ⟨.scope, "The global surgery package provisions at 130 CMR 424.413 and 424.414", .yes, .no, "the service code for the primary procedure", [], (.fact "the service code for the primary procedure"), .review, 99237⟩,
  -- (F) Payment for Bilateral Procedures.
  ⟨.statement, "", .yes, .no, "(F) Payment for Bilateral Procedures.", [], (.fact "(F) Payment for Bilateral Procedures."), .nonoperative, 99238⟩,
  -- Bilateral surgeries are defined as procedures performed on both sides of the body during the same operative session or on the same day.
  ⟨.definition, "Bilateral surgeries", .yes, .no, "procedures performed on both sides of the body during the same operative session or on the same day", [], (.fact "procedures performed on both sides of the body during the same operative session or on the same day"), .review, 99239⟩,
  -- To receive payment, the podiatrist must use the bilateral surgery modifier with the appropriate service code.
  ⟨.duty, "To receive payment, the podiatrist", .yes, .no, "use the bilateral surgery modifier with the appropriate service code", [], (.fact "use the bilateral surgery modifier with the appropriate service code"), .draft, 99240⟩,
  -- The provider must not use the bilateral surgery modifier with service codes containing the terms “bilateral” or “unilateral or bilateral” in their definitions, since the terminology of the code identifies the service as one whose payment accounts for any additional work required for bilateral surgery.
  ⟨.ban, "The provider", .yes, .no, "use the bilateral surgery modifier with service codes containing the terms “bilateral” or “unilateral or bilateral” in their definitions, since the terminology of the code identifies the service as one whose payment accounts for any additional work required for bilateral surgery", [], (.fact "use the bilateral surgery modifier with service codes containing the terms “bilateral” or “unilateral or bilateral” in their definitions, since the terminology of the code identifies the service as one whose payment accounts for any additional work required for bilateral surgery"), .review, 99241⟩,
  -- (G) Surgical Assistants. Some surgical procedures require a primary surgeon and an assistant surgeon.
  ⟨.statement, "", .yes, .no, "(G) Surgical Assistants. Some surgical procedures require a primary surgeon and an assistant surgeon.", [], (.fact "(G) Surgical Assistants. Some surgical procedures require a primary surgeon and an assistant surgeon."), .nonoperative, 99242⟩,
  -- A surgical assistant must meet the requirements for provider eligibility specified in 130 CMR 424.404.
  ⟨.duty, "A surgical assistant", .yes, .no, "meet the requirements for provider eligibility specified in 130 CMR 424.404", [], (.fact "meet the requirements for provider eligibility specified in 130 CMR 424.404"), .review, 99243⟩,
  -- To receive payment, the assistant surgeon must use the appropriate modifier.
  ⟨.duty, "To receive payment, the assistant surgeon", .yes, .no, "use the appropriate modifier", [], (.fact "use the appropriate modifier"), .draft, 99244⟩,
  -- Surgical codes that accept the surgical assistant modifiers are indicated in the Correct Coding Initiative Guide.
  ⟨.statement, "", .yes, .no, "Surgical codes that accept the surgical assistant modifiers are indicated in the Correct Coding Initiative Guide.", [], (.fact "Surgical codes that accept the surgical assistant modifiers are indicated in the Correct Coding Initiative Guide."), .nonoperative, 99245⟩,
  -- In addition, the MassHealth agency does not pay for a surgical assistant if
  ⟨.exclusion, "In addition, the MassHealth agency", (.fact "if"), .no, "for a surgical assistant", [], (.fact "for a surgical assistant"), .review, 99246⟩,
  -- (1) any component of the surgery is billed using a team surgery modifier pursuant to 130 CMR 424.414(H) or a two-surgeon modifier pursuant to 130 CMR 424.414(I);
  ⟨.statement, "", .yes, .no, "(1) any component of the surgery is billed using a team surgery modifier pursuant to 130 CMR 424.414(H) or a two-surgeon modifier pursuant to 130 CMR 424.414(I);", [], (.fact "(1) any component of the surgery is billed using a team surgery modifier pursuant to 130 CMR 424.414(H) or a two-surgeon modifier pursuant to 130 CMR 424.414(I);"), .nonoperative, 99247⟩,
  -- (2) the surgery services were provided in a teaching hospital that has an approved training program related to the medical specialty required for the surgical procedure and a qualified resident available to perform the services.
  ⟨.statement, "", .yes, .no, "(2) the surgery services were provided in a teaching hospital that has an approved training program related to the medical specialty required for the surgical procedure and a qualified resident available to perform the services.", [], (.fact "(2) the surgery services were provided in a teaching hospital that has an approved training program related to the medical specialty required for the surgical procedure and a qualified resident available to perform the services."), .nonoperative, 99248⟩,
  -- If no qualified resident is available to perform the services, the MassHealth agency pays for a surgical assistant if the member’s medical record documents that a qualified resident was unavailable at the time of the surgery;
  ⟨.right, "the MassHealth agency", (.both (.fact "If no qualified resident is available to perform the services") (.fact "if the member’s medical record documents that a qualified resident was unavailable at the time of the surgery")), .no, "for a surgical assistant", [], (.fact "for a surgical assistant"), .review, 99249⟩,
  -- or (3) the surgical procedure does not require the services of more than one surgeon.
  ⟨.statement, "", .yes, .no, "or (3) the surgical procedure does not require the services of more than one surgeon.", [], (.fact "or (3) the surgical procedure does not require the services of more than one surgeon."), .nonoperative, 99250⟩,
  -- (H) Team Surgery. Under some circumstances, the MassHealth agency pays for highly complex surgical procedures requiring the concomitant services of more than two surgeons as “team surgery.” The MassHealth agency pays a single consolidated payment for team surgery to the director of the surgical team.
  ⟨.right, "Team Surgery. Under some circumstances, the MassHealth agency", .yes, .no, "for highly complex surgical procedures requiring the concomitant services of more than two surgeons as “team surgery.” The MassHealth agency pays a single consolidated payment for team surgery to the director of the surgical team", [], (.fact "for highly complex surgical procedures requiring the concomitant services of more than two surgeons as “team surgery.” The MassHealth agency pays a single consolidated payment for team surgery to the director of the surgical team"), .review, 99251⟩,
  -- To receive payment, the director of the team must use the team surgery modifier.
  ⟨.duty, "To receive payment, the director of the team", .yes, .no, "use the team surgery modifier", [], (.fact "use the team surgery modifier"), .draft, 99252⟩,
  -- Payment includes all surgical assistant fees.
  ⟨.inclusion, "Payment", .yes, .no, "all surgical assistant fees", [], (.fact "all surgical assistant fees"), .review, 99253⟩,
  -- The director of the surgical team is expected to distribute the MassHealth payment to the other members of the surgical team.
  ⟨.statement, "", .yes, .no, "The director of the surgical team is expected to distribute the MassHealth payment to the other members of the surgical team.", [], (.fact "The director of the surgical team is expected to distribute the MassHealth payment to the other members of the surgical team."), .nonoperative, 99254⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-12 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-65 04/01/11
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-12 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-65 04/01/11", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-12 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-65 04/01/11"), .nonoperative, 99255⟩
]
def art7068p3 : Array Rule := #[
  -- (I) Two Surgeons (Co-Surgery). The MassHealth agency pays for co-surgery when two surgeons work together as primary surgeons performing distinct parts of a reportable procedure.
  ⟨.right, "Two Surgeons (Co-Surgery). The MassHealth agency", (.fact "when two surgeons work together as primary surgeons performing distinct parts of a reportable procedure"), .no, "for co-surgery", [], (.fact "for co-surgery"), .review, 99256⟩,
  -- To receive payment, each surgeon must use the two surgeons modifier.
  ⟨.duty, "To receive payment, each surgeon", .yes, .no, "use the two surgeons modifier", [], (.fact "use the two surgeons modifier"), .draft, 99257⟩,
  -- Payment includes all surgical assistant fees.
  ⟨.inclusion, "Payment", .yes, .no, "all surgical assistant fees", [], (.fact "all surgical assistant fees"), .review, 99258⟩
]
def art7068 : Article := ⟨7068,"130 CMR 424.414",((art7068p0 ++ art7068p1) ++ (art7068p2 ++ art7068p3))⟩

-- 130 CMR 424.415 https://www.mass.gov/regulations/130-CMR-424000-podiatrist-services
def art7069p0 : Array Rule := #[
  -- (A) The MassHealth agency pays for radiology services when the services are needed to confirm the diagnosis of a bony or calcific disorder, to detect soft-tissue disorders, or to detect foreign bodies.
  ⟨.right, "The MassHealth agency", (.fact "when the services are needed to confirm the diagnosis of a bony or calcific disorder, to detect soft-tissue disorders, or to detect foreign bodies"), .no, "for radiology services", [], (.fact "for radiology services"), .review, 99259⟩,
  -- (B) Payment for radiology services is not included in the fees for visits and should be claimed separately.
  ⟨.procedure, "Payment for radiology services is not included in the fees for visits and", .yes, .no, "be claimed separately", [], (.fact "be claimed separately"), .review, 99260⟩,
  -- (C) All radiology equipment used in providing these services must be inspected and approved by the Massachusetts Department of Public Health.
  ⟨.duty, "All radiology equipment used in providing these services", .yes, .no, "be inspected and approved by the Massachusetts Department of Public Health", [], (.fact "be inspected and approved by the Massachusetts Department of Public Health"), .review, 99261⟩,
  -- (D) The MassHealth agency pays a podiatrist for radiology services only when the service is provided in the podiatrist's office and only when the films are developed and read in the podiatrist's office.
  ⟨.statement, "", .yes, .no, "(D) The MassHealth agency pays a podiatrist for radiology services only when the service is provided in the podiatrist's office and only when the films are developed and read in the podiatrist's office.", [], (.fact "(D) The MassHealth agency pays a podiatrist for radiology services only when the service is provided in the podiatrist's office and only when the films are developed and read in the podiatrist's office."), .nonoperative, 99262⟩,
  -- (E) All X rays must be labeled with the member's name, the date of examination, and the nature of the examination in addition to the information required in 130 CMR 424.409.
  ⟨.duty, "All X rays", .yes, .no, "be labeled with the member's name, the date of examination, and the nature of the examination in addition to the information required in 130 CMR 424.409", [], (.fact "be labeled with the member's name, the date of examination, and the nature of the examination in addition to the information required in 130 CMR 424.409"), .review, 99263⟩,
  -- (F) The MassHealth agency pays one maximum allowable fee for a routine study of a particular section of an extremity regardless of the number of X-ray views.
  ⟨.statement, "", .yes, .no, "(F) The MassHealth agency pays one maximum allowable fee for a routine study of a particular section of an extremity regardless of the number of X-ray views.", [], (.fact "(F) The MassHealth agency pays one maximum allowable fee for a routine study of a particular section of an extremity regardless of the number of X-ray views."), .nonoperative, 99264⟩,
  -- An additional fee may be claimed only when a comparison study is necessary.
  ⟨.permission, "An additional fee", (.fact "when a comparison study is necessary"), .no, "be claimed only", [], (.fact "be claimed only"), .review, 99265⟩
]
def art7069 : Article := ⟨7069,"130 CMR 424.415",art7069p0⟩

-- 130 CMR 424.416 https://www.mass.gov/regulations/130-CMR-424000-podiatrist-services
def art7070p0 : Array Rule := #[
  -- (A) The MassHealth agency pays the podiatrist only for laboratory tests listed in the Podiatrist Manual and only when the tests are administered and analyzed in the podiatrist's office.
  ⟨.statement, "", .yes, .no, "(A) The MassHealth agency pays the podiatrist only for laboratory tests listed in the Podiatrist Manual and only when the tests are administered and analyzed in the podiatrist's office.", [], (.fact "(A) The MassHealth agency pays the podiatrist only for laboratory tests listed in the Podiatrist Manual and only when the tests are administered and analyzed in the podiatrist's office."), .nonoperative, 99266⟩,
  -- The MassHealth agency pays a certified independent clinical laboratory or hospital-licensed clinical laboratory if the laboratory tests are performed at the clinical laboratory.
  ⟨.statement, "", .yes, .no, "The MassHealth agency pays a certified independent clinical laboratory or hospital-licensed clinical laboratory if the laboratory tests are performed at the clinical laboratory.", [], (.fact "The MassHealth agency pays a certified independent clinical laboratory or hospital-licensed clinical laboratory if the laboratory tests are performed at the clinical laboratory."), .nonoperative, 99267⟩,
  -- (B) The MassHealth agency pays for clinical laboratory tests that are necessary for the diagnosis or treatment of conditions of the foot only.
  ⟨.right, "The MassHealth agency", .yes, .no, "for clinical laboratory tests that are necessary for the diagnosis or treatment of conditions of the foot only", [], (.fact "for clinical laboratory tests that are necessary for the diagnosis or treatment of conditions of the foot only"), .review, 99268⟩,
  -- (C) Only the following laboratory tests may be administered without prior authorization:
  ⟨.permission, "Only the following laboratory tests", .yes, .no, "be administered without prior authorization", [], (.fact "be administered without prior authorization"), .review, 99269⟩,
  -- (1) complete blood count or any of the separate components of such an analysis, including red cell count, white cell count, or hemoglobin;
  ⟨.statement, "", .yes, .no, "(1) complete blood count or any of the separate components of such an analysis, including red cell count, white cell count, or hemoglobin;", [], (.fact "(1) complete blood count or any of the separate components of such an analysis, including red cell count, white cell count, or hemoglobin;"), .nonoperative, 99270⟩,
  -- (2) hematocrit; (3) fungus culture;
  ⟨.statement, "", .yes, .no, "(2) hematocrit; (3) fungus culture;", [], (.fact "(2) hematocrit; (3) fungus culture;"), .nonoperative, 99271⟩,
  -- (4) sensitivity, culture, and colony count;
  ⟨.statement, "", .yes, .no, "(4) sensitivity, culture, and colony count;", [], (.fact "(4) sensitivity, culture, and colony count;"), .nonoperative, 99272⟩,
  -- (5) fasting blood sugar; (6) platelet count;
  ⟨.statement, "", .yes, .no, "(5) fasting blood sugar; (6) platelet count;", [], (.fact "(5) fasting blood sugar; (6) platelet count;"), .nonoperative, 99273⟩,
  -- (7) uric acid; (8) complete urinalysis;
  ⟨.statement, "", .yes, .no, "(7) uric acid; (8) complete urinalysis;", [], (.fact "(7) uric acid; (8) complete urinalysis;"), .nonoperative, 99274⟩,
  -- and (9) combination urinary dip stick (pH, blood, ketones, glucose, nitrites).
  ⟨.statement, "", .yes, .no, "and (9) combination urinary dip stick (pH, blood, ketones, glucose, nitrites).", [], (.fact "and (9) combination urinary dip stick (pH, blood, ketones, glucose, nitrites)."), .nonoperative, 99275⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-13 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-74 08/12/16
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-13 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-74 08/12/16", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-13 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-74 08/12/16"), .nonoperative, 99276⟩,
  -- (D) The podiatrist must include the following information with any specimen submitted to a certified independent clinical laboratory or hospital-licensed clinical laboratory:
  ⟨.duty, "The podiatrist", .yes, .no, "include the following information with any specimen submitted to a certified independent clinical laboratory or hospital-licensed clinical laboratory", [], (.fact "include the following information with any specimen submitted to a certified independent clinical laboratory or hospital-licensed clinical laboratory"), .review, 99277⟩,
  -- (1) a signed request for the laboratory services to be performed;
  ⟨.statement, "", .yes, .no, "(1) a signed request for the laboratory services to be performed;", [], (.fact "(1) a signed request for the laboratory services to be performed;"), .nonoperative, 99278⟩,
  -- (2) the member's identification number, which appears on the member's MassHealth card;
  ⟨.statement, "", .yes, .no, "(2) the member's identification number, which appears on the member's MassHealth card;", [], (.fact "(2) the member's identification number, which appears on the member's MassHealth card;"), .nonoperative, 99279⟩,
  -- and (3) the podiatrist's name, address, and provider number.
  ⟨.statement, "", .yes, .no, "and (3) the podiatrist's name, address, and provider number.", [], (.fact "and (3) the podiatrist's name, address, and provider number."), .nonoperative, 99280⟩
]
def art7070 : Article := ⟨7070,"130 CMR 424.416",art7070p0⟩

-- 130 CMR 424.417 https://www.mass.gov/regulations/130-CMR-424000-podiatrist-services
def art7071p0 : Array Rule := #[
  -- Coverage of drugs and medical supplies dispensed to MassHealth members by MassHealth pharmacy providers and related prescription requirements for prescribing clinicians, are governed by 130 CMR 406.000: Pharmacy Services.
  ⟨.statement, "", .yes, .no, "Coverage of drugs and medical supplies dispensed to MassHealth members by MassHealth pharmacy providers and related prescription requirements for prescribing clinicians, are governed by 130 CMR 406.000: Pharmacy Services.", [], (.fact "Coverage of drugs and medical supplies dispensed to MassHealth members by MassHealth pharmacy providers and related prescription requirements for prescribing clinicians, are governed by 130 CMR 406.000: Pharmacy Services."), .nonoperative, 99281⟩,
  -- (130 CMR 424.418 through 422 Reserved.) Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-14 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-74 08/12/16 This page is reserved.
  ⟨.statement, "", .yes, .no, "(130 CMR 424.418 through 422 Reserved.) Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-14 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-74 08/12/16 This page is reserved.", [], (.fact "(130 CMR 424.418 through 422 Reserved.) Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-14 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-74 08/12/16 This page is reserved."), .nonoperative, 99282⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-15 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-74 08/12/16 This page is reserved.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-15 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-74 08/12/16 This page is reserved.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-15 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-74 08/12/16 This page is reserved."), .nonoperative, 99283⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-16 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-74 08/12/16 This page is reserved.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-16 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-74 08/12/16 This page is reserved.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-16 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-74 08/12/16 This page is reserved."), .nonoperative, 99284⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-17 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-74 08/12/16
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-17 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-74 08/12/16", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-17 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-74 08/12/16"), .nonoperative, 99285⟩
]
def art7071 : Article := ⟨7071,"130 CMR 424.417",art7071p0⟩

-- 130 CMR 424.423 https://www.mass.gov/regulations/130-CMR-424000-podiatrist-services
def art7072p0 : Array Rule := #[
  -- (A) Payment (1) Drugs and biologicals administered in the office are payable, subject to the exclusions and service limitations at 130 CMR 424.405, 424.407, and 130 CMR 406.413(B) and (C).
  ⟨.right, "Payment (1) Drugs and biologicals administered in the office", (.fact "subject to the exclusions and service limitations at 130 CMR 424.405"), .no, "424.407, and 130 CMR 406.413(B) and (C)", [], (.fact "424.407, and 130 CMR 406.413(B) and (C)"), .review, 99286⟩,
  -- (2) The MassHealth agency does not pay a podiatrist separately for drugs that are considered routine and integral to the delivery of a podiatrist’s professional services in the course of diagnosis or treatment.
  ⟨.exclusion, "The MassHealth agency", .yes, .no, "a podiatrist separately for drugs that are considered routine and integral to the delivery of a podiatrist’s professional services in the course of diagnosis or treatment", [], (.fact "a podiatrist separately for drugs that are considered routine and integral to the delivery of a podiatrist’s professional services in the course of diagnosis or treatment"), .review, 99287⟩,
  -- Such drugs are commonly provided without charge or are included in the podiatrist fee for the service.
  ⟨.statement, "", .yes, .no, "Such drugs are commonly provided without charge or are included in the podiatrist fee for the service.", [], (.fact "Such drugs are commonly provided without charge or are included in the podiatrist fee for the service."), .nonoperative, 99288⟩,
  -- (3) The MassHealth agency does not pay separately for any oral drugs administered in the office for which the podiatrist has not requested and received prior authorization from the MassHealth agency, with the exception of oral vaccines and oral radiopharmaceuticals, which do not require prior authorization.
  ⟨.exclusion, "The MassHealth agency", .yes, .no, "separately for any oral drugs administered in the office for which the podiatrist has not requested and received prior authorization from the MassHealth agency, with the exception of oral vaccines and oral radiopharmaceuticals, which do not require prior authorization", [], (.fact "separately for any oral drugs administered in the office for which the podiatrist has not requested and received prior authorization from the MassHealth agency, with the exception of oral vaccines and oral radiopharmaceuticals, which do not require prior authorization"), .review, 99289⟩,
  -- (4) Claims for drugs and biologicals that are listed in Subchapter 6 of the Podiatrist Manual must include the name of the drug or biological, strength, dosage, and number of HCPCS units dispensed, NDC code, NDC units and NDC unit of measurement..
  ⟨.duty, "Claims for drugs and biologicals", (.fact "that are listed in Subchapter 6 of the Podiatrist Manual"), .no, "include the name of the drug or biological, strength, dosage, and number of HCPCS units dispensed, NDC code, NDC units and NDC unit of measurement", [], (.fact "include the name of the drug or biological, strength, dosage, and number of HCPCS units dispensed, NDC code, NDC units and NDC unit of measurement"), .review, 99290⟩,
  -- In addition, for drugs and/or biologicals that are listed as requiring individual consideration in Subchapter 6 of the Podiatrist Manual a copy of the invoice showing the actual acquisition cost must be attached to the claim form, Claims without this information are denied.
  ⟨.duty, "In addition, for drugs and/or biologicals", (.fact "that are listed as requiring individual consideration in Subchapter 6 of the Podiatrist Manual a copy of the invoice showing the actual acquisition cost"), .no, "be attached to the claim form, Claims without this information are denied", [], (.fact "be attached to the claim form, Claims without this information are denied"), .review, 99291⟩,
  -- (5) The MassHealth agency pays only for prescription drugs that are approved by the U.S.
  ⟨.statement, "", .yes, .no, "(5) The MassHealth agency pays only for prescription drugs that are approved by the U.S.", [], (.fact "(5) The MassHealth agency pays only for prescription drugs that are approved by the U.S."), .nonoperative, 99292⟩,
  -- Food and Drug Administration and manufactured by companies that have signed rebate agreements with the U.S.
  ⟨.statement, "", .yes, .no, "Food and Drug Administration and manufactured by companies that have signed rebate agreements with the U.S.", [], (.fact "Food and Drug Administration and manufactured by companies that have signed rebate agreements with the U.S."), .nonoperative, 99293⟩,
  -- Secretary of Health and Human Services pursuant to 42 U.S.C. 1396r-8.
  ⟨.statement, "", .yes, .no, "Secretary of Health and Human Services pursuant to 42 U.S.C. 1396r-8.", [], (.fact "Secretary of Health and Human Services pursuant to 42 U.S.C. 1396r-8."), .nonoperative, 99294⟩,
  -- Payment is calculated in accordance with EOHHS regulations at 101 CMR 331.00: Medicine.
  ⟨.procedure, "Payment", .yes, .no, "accordance with EOHHS regulations at 101 CMR 331.00: Medicine", [], (.fact "accordance with EOHHS regulations at 101 CMR 331.00: Medicine"), .review, 99295⟩,
  -- (6) Payment for drugs may be claimed in addition to an office visit.
  ⟨.permission, "Payment for drugs", .yes, .no, "be claimed in addition to an office visit", [], (.fact "be claimed in addition to an office visit"), .review, 99296⟩,
  -- (B) Prior Authorization Prior authorization requirements for drugs are included in the MassHealth Drug List and the Subchapter 6 of the Podiatrist Manual.
  ⟨.statement, "", .yes, .no, "(B) Prior Authorization Prior authorization requirements for drugs are included in the MassHealth Drug List and the Subchapter 6 of the Podiatrist Manual.", [], (.fact "(B) Prior Authorization Prior authorization requirements for drugs are included in the MassHealth Drug List and the Subchapter 6 of the Podiatrist Manual."), .nonoperative, 99297⟩,
  -- All prior authorization requests must be submitted in accordance with the instructions in Subchapter 5 of the Podiatrist Manual.
  ⟨.duty, "All prior authorization requests", .yes, .no, "be submitted in accordance with the instructions in Subchapter 5 of the Podiatrist Manual", [], (.fact "be submitted in accordance with the instructions in Subchapter 5 of the Podiatrist Manual"), .review, 99298⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-18 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-74 08/12/16
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-18 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-74 08/12/16", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-18 Provider Manual Series (130 CMR 424.000) Transmittal Letter Date Podiatrist Manual POD-74 08/12/16"), .nonoperative, 99299⟩
]
def art7072 : Article := ⟨7072,"130 CMR 424.423",art7072p0⟩

-- 130 CMR 424.424 https://www.mass.gov/regulations/130-CMR-424000-podiatrist-services
def art7073p0 : Array Rule := #[
  -- (A) The MassHealth agency pays for only those shoes listed in Subchapter 6 of the Podiatrist Manual.
  ⟨.right, "The MassHealth agency", .yes, .no, "for only those shoes listed in Subchapter 6 of the Podiatrist Manual", [], (.fact "for only those shoes listed in Subchapter 6 of the Podiatrist Manual"), .review, 99300⟩,
  -- (B) For shoes, providers must submit with their claim a copy of the applicable completed MassHealth Orthotic and Prosthetic Prescription and Medical Necessity Review Form.
  ⟨.duty, "For shoes, providers", .yes, .no, "submit with their claim a copy of the applicable completed MassHealth Orthotic and Prosthetic Prescription and Medical Necessity Review Form", [], (.fact "submit with their claim a copy of the applicable completed MassHealth Orthotic and Prosthetic Prescription and Medical Necessity Review Form"), .review, 99301⟩,
  -- (C) The MassHealth agency does not pay for casting materials used in the molding of orthotic shoes or corrective devices.
  ⟨.exclusion, "The MassHealth agency", .yes, .no, "for casting materials used in the molding of orthotic shoes or corrective devices", [], (.fact "for casting materials used in the molding of orthotic shoes or corrective devices"), .review, 99302⟩,
  -- The cost of these materials is included in the fee for prescribing and providing the shoe or corrective device.
  ⟨.statement, "", .yes, .no, "The cost of these materials is included in the fee for prescribing and providing the shoe or corrective device.", [], (.fact "The cost of these materials is included in the fee for prescribing and providing the shoe or corrective device."), .nonoperative, 99303⟩
]
def art7073 : Article := ⟨7073,"130 CMR 424.424",art7073p0⟩

-- 130 CMR 424.425 https://www.mass.gov/regulations/130-CMR-424000-podiatrist-services
def art7074p0 : Array Rule := #[
  -- The MassHealth agency pays for all medically necessary podiatry services for EPSDT-eligible members in accordance with 130 CMR 450.140 et seq., without regard to service limitations described in 130 CMR 424.000, and with prior authorization.
  ⟨.right, "The MassHealth agency", .yes, .no, "for all medically necessary podiatry services for EPSDT-eligible members in accordance with 130 CMR 450.140 et seq., without regard to service limitations described in 130 CMR 424.000, and with prior authorization", [], (.fact "for all medically necessary podiatry services for EPSDT-eligible members in accordance with 130 CMR 450.140 et seq., without regard to service limitations described in 130 CMR 424.000, and with prior authorization"), .review, 99304⟩,
  -- REGULATORY AUTHORITY 130 CMR 424.000: M.G.L. c. 118E, §§7 and 12.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 130 CMR 424.000: M.G.L. c. 118E, §§7 and 12.", [], (.fact "REGULATORY AUTHORITY 130 CMR 424.000: M.G.L. c. 118E, §§7 and 12."), .nonoperative, 99305⟩
]
def art7074 : Article := ⟨7074,"130 CMR 424.425",art7074p0⟩

-- 130 CMR 425.401 https://www.mass.gov/regulations/130-CMR-425000-psychiatric-inpatient-hospital-services
def art7075p0 : Array Rule := #[
  -- 130 CMR 425.000 contains regulations governing psychiatric inpatient hospital services under MassHealth.
  ⟨.statement, "", .yes, .no, "130 CMR 425.000 contains regulations governing psychiatric inpatient hospital services under MassHealth.", [], (.fact "130 CMR 425.000 contains regulations governing psychiatric inpatient hospital services under MassHealth."), .nonoperative, 99306⟩,
  -- All psychiatric inpatient hospitals participating in MassHealth must comply with the MassHealth regulations, including, but not limited to, MassHealth regulations at 130 CMR 425.000 and 130 CMR 450.000: Administrative and Billing Regulations.
  ⟨.duty, "All psychiatric inpatient hospitals participating in MassHealth", .yes, .no, "comply with the MassHealth regulations, including, but not limited to, MassHealth regulations at 130 CMR 425.000 and 130 CMR 450.000: Administrative and Billing Regulations", [], (.fact "comply with the MassHealth regulations, including, but not limited to, MassHealth regulations at 130 CMR 425.000 and 130 CMR 450.000: Administrative and Billing Regulations"), .review, 99307⟩
]
def art7075 : Article := ⟨7075,"130 CMR 425.401",art7075p0⟩

-- 130 CMR 425.402 https://www.mass.gov/regulations/130-CMR-425000-psychiatric-inpatient-hospital-services
def art7076p0 : Array Rule := #[
  -- The following terms used in 130 CMR 425.000 will have the meanings given in 130 CMR 425.402 unless the context clearly requires a different meaning.
  ⟨.procedure, "The following terms used in 130 CMR 425.000", .yes, (.fact "unless the context clearly requires a different meaning"), "have the meanings given in 130 CMR 425.402", [], (.fact "have the meanings given in 130 CMR 425.402"), .review, 99308⟩,
  -- Administrative Day — a day of inpatient hospitalization on which a member's care needs can be met in a less intensive setting than a psychiatric inpatient hospital, as defined in 130 CMR 425.402, and on which a member is clinically ready for discharge, but an appropriate institutional or noninstitutional setting is not readily available.
  ⟨.definition, "Administrative Day — a day of inpatient hospitalization on", (.fact "which a member's care needs can be met in a less intensive setting than a psychiatric inpatient hospital"), .no, "130 CMR 425.402, and on which a member is clinically ready for discharge, but an appropriate institutional or noninstitutional setting is not readily available", [], (.fact "130 CMR 425.402, and on which a member is clinically ready for discharge, but an appropriate institutional or noninstitutional setting is not readily available"), .review, 99309⟩,
  -- Case Manager  an area-based coordinator of services employed by the Department of Mental Health (DMH) or, where appropriate, the Department of Children and Families (DCF), the Department of Youth Services (DYS), or the Department of Developmental Services (DDS).
  ⟨.statement, "", .yes, .no, "Case Manager  an area-based coordinator of services employed by the Department of Mental Health (DMH) or, where appropriate, the Department of Children and Families (DCF), the Department of Youth Services (DYS), or the Department of Developmental Services (DDS).", [], (.fact "Case Manager  an area-based coordinator of services employed by the Department of Mental Health (DMH) or, where appropriate, the Department of Children and Families (DCF), the Department of Youth Services (DYS), or the Department of Developmental Services (DDS)."), .nonoperative, 99310⟩,
  -- Child and Adolescent Needs and Strengths (CANS) — a tool that provides a standardized way to organize information gathered during behavioral-health clinical assessments.
  ⟨.statement, "", .yes, .no, "Child and Adolescent Needs and Strengths (CANS) — a tool that provides a standardized way to organize information gathered during behavioral-health clinical assessments.", [], (.fact "Child and Adolescent Needs and Strengths (CANS) — a tool that provides a standardized way to organize information gathered during behavioral-health clinical assessments."), .nonoperative, 99311⟩,
  -- A Massachusetts version of the tool has been developed and is intended to be used as a treatment decision support tool for behavioral-health providers serving MassHealth members younger than 21 years of age.
  ⟨.statement, "", .yes, .no, "A Massachusetts version of the tool has been developed and is intended to be used as a treatment decision support tool for behavioral-health providers serving MassHealth members younger than 21 years of age.", [], (.fact "A Massachusetts version of the tool has been developed and is intended to be used as a treatment decision support tool for behavioral-health providers serving MassHealth members younger than 21 years of age."), .nonoperative, 99312⟩,
  -- Day of Discharge – the day on which a member leaves the hospital regardless of the hour.
  ⟨.statement, "", .yes, .no, "Day of Discharge – the day on which a member leaves the hospital regardless of the hour.", [], (.fact "Day of Discharge – the day on which a member leaves the hospital regardless of the hour."), .nonoperative, 99313⟩,
  -- The day of death is also considered the day of discharge.
  ⟨.statement, "", .yes, .no, "The day of death is also considered the day of discharge.", [], (.fact "The day of death is also considered the day of discharge."), .nonoperative, 99314⟩,
  -- A leave of absence is not considered a discharge.
  ⟨.statement, "", .yes, .no, "A leave of absence is not considered a discharge.", [], (.fact "A leave of absence is not considered a discharge."), .nonoperative, 99315⟩,
  -- Inpatient Psychiatric Treatment — treatment that encompasses multidisciplinary assessments and multimodal interventions.
  ⟨.statement, "", .yes, .no, "Inpatient Psychiatric Treatment — treatment that encompasses multidisciplinary assessments and multimodal interventions.", [], (.fact "Inpatient Psychiatric Treatment — treatment that encompasses multidisciplinary assessments and multimodal interventions."), .nonoperative, 99316⟩,
  -- Twenty-four-hour skilled nursing care, daily medical care, provided by either a board certified psychiatrist, Psychiatric-Mental Health Clinical Nurse Specialist, or Psychiatric-Mental Health Nurse Practitioner, under supervision of a board certified psychiatrist, and a structured treatment milieu are required.
  ⟨.statement, "", .yes, .no, "Twenty-four-hour skilled nursing care, daily medical care, provided by either a board certified psychiatrist, Psychiatric-Mental Health Clinical Nurse Specialist, or Psychiatric-Mental Health Nurse Practitioner, under supervision of a board certified psychiatrist, and a structured treatment milieu are required.", [], (.fact "Twenty-four-hour skilled nursing care, daily medical care, provided by either a board certified psychiatrist, Psychiatric-Mental Health Clinical Nurse Specialist, or Psychiatric-Mental Health Nurse Practitioner, under supervision of a board certified psychiatrist, and a structured treatment milieu are required."), .nonoperative, 99317⟩,
  -- Mental Illness — mental and emotional disorders as defined in the current International Classification of Diseases, Clinical Modification (ICD-CM) or the American Psychiatric Association's Diagnostic and Statistical Manual (DSM), and manifested by impaired functioning in behavior, feeling, thinking, or judgment to the extent that the affected person, or someone else, can observe that the person affected is unable to fulfill reasonable personal and social expectations.
  ⟨.definition, "Mental Illness — mental and emotional disorders", .yes, .no, "the current International Classification of Diseases, Clinical Modification (ICD-CM) or the American Psychiatric Association's Diagnostic and Statistical Manual (DSM), and manifested by impaired functioning in behavior, feeling, thinking, or judgment to the extent that the affected person, or someone else, can observe that the person affected is unable to fulfill reasonable personal and social expectations", [], (.fact "the current International Classification of Diseases, Clinical Modification (ICD-CM) or the American Psychiatric Association's Diagnostic and Statistical Manual (DSM), and manifested by impaired functioning in behavior, feeling, thinking, or judgment to the extent that the affected person, or someone else, can observe that the person affected is unable to fulfill reasonable personal and social expectations"), .review, 99318⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99319⟩,
  -- Program Regulations 4-2 Provider Manual Series (130 CMR 425.000) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-23 06/16/17 Multidisciplinary Treatment Team  a team of mental-health professionals employed by or under contract with a psychiatric inpatient hospital that provides services to members in the facility.
  ⟨.statement, "", .yes, .no, "Program Regulations 4-2 Provider Manual Series (130 CMR 425.000) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-23 06/16/17 Multidisciplinary Treatment Team  a team of mental-health professionals employed by or under contract with a psychiatric inpatient hospital that provides services to members in the facility.", [], (.fact "Program Regulations 4-2 Provider Manual Series (130 CMR 425.000) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-23 06/16/17 Multidisciplinary Treatment Team  a team of mental-health professionals employed by or under contract with a psychiatric inpatient hospital that provides services to members in the facility."), .nonoperative, 99320⟩,
  -- The team must include, at a minimum, a board-eligible or board-certified psychiatrist and one of the following:
  ⟨.duty, "The team", .yes, .no, "include, at a minimum, a board-eligible or board-certified psychiatrist and one of the following", [], (.fact "include, at a minimum, a board-eligible or board-certified psychiatrist and one of the following"), .review, 99321⟩,
  -- (1) an independent licensed clinical social worker;
  ⟨.statement, "", .yes, .no, "(1) an independent licensed clinical social worker;", [], (.fact "(1) an independent licensed clinical social worker;"), .nonoperative, 99322⟩,
  -- (2) a licensed registered nurse with specialized psychiatric training or at least one year's experience treating mentally ill individuals;
  ⟨.statement, "", .yes, .no, "(2) a licensed registered nurse with specialized psychiatric training or at least one year's experience treating mentally ill individuals;", [⟨"at least one year",.ge,1,1,"year"⟩], (.fact "(2) a licensed registered nurse with specialized psychiatric training or at least one year's experience treating mentally ill individuals;"), .nonoperative, 99323⟩,
  -- (3) an occupational therapist who is licensed and who has specialized psychiatric training or at least one year's experience treating mentally ill individuals;
  ⟨.statement, "", .yes, .no, "(3) an occupational therapist who is licensed and who has specialized psychiatric training or at least one year's experience treating mentally ill individuals;", [⟨"at least one year",.ge,1,1,"year"⟩], (.fact "(3) an occupational therapist who is licensed and who has specialized psychiatric training or at least one year's experience treating mentally ill individuals;"), .nonoperative, 99324⟩,
  -- or (4) a psychologist who has a master's degree in clinical psychology, or a closely related field such as counseling psychology, or who has been certified either by the state in which the psychiatric inpatient hospital is located or by that state's psychological association.
  ⟨.statement, "", .yes, .no, "or (4) a psychologist who has a master's degree in clinical psychology, or a closely related field such as counseling psychology, or who has been certified either by the state in which the psychiatric inpatient hospital is located or by that state's psychological association.", [], (.fact "or (4) a psychologist who has a master's degree in clinical psychology, or a closely related field such as counseling psychology, or who has been certified either by the state in which the psychiatric inpatient hospital is located or by that state's psychological association."), .nonoperative, 99325⟩,
  -- Private Psychiatric Inpatient Hospital — any private psychiatric facility that is
  ⟨.statement, "", .yes, .no, "Private Psychiatric Inpatient Hospital — any private psychiatric facility that is", [], (.fact "Private Psychiatric Inpatient Hospital — any private psychiatric facility that is"), .nonoperative, 99326⟩,
  -- (1) licensed by the Massachusetts Department of Mental Health (if in-state), or by the governing or licensing agency in its state (if out-of-state);
  ⟨.statement, "", .yes, .no, "(1) licensed by the Massachusetts Department of Mental Health (if in-state), or by the governing or licensing agency in its state (if out-of-state);", [], (.fact "(1) licensed by the Massachusetts Department of Mental Health (if in-state), or by the governing or licensing agency in its state (if out-of-state);"), .nonoperative, 99327⟩,
  -- (2) accredited by the Joint Commission;
  ⟨.statement, "", .yes, .no, "(2) accredited by the Joint Commission;", [], (.fact "(2) accredited by the Joint Commission;"), .nonoperative, 99328⟩,
  -- and (3) is primarily engaged in treating persons, whose principal diagnosis is based on the current ICD-CM or the current DSM. "Primarily engaged in treating" means that over a six-month period inpatient care has been provided to a patient population of which over 50% consistently have a principal diagnosis that is psychiatric.
  ⟨.definition, "and (3) is primarily engaged in treating persons", (.fact "whose principal diagnosis is based on the current ICD-CM or the current DSM. \"Primarily engaged in treating\""), .no, "that over a six-month period inpatient care has been provided to a patient population of which over 50% consistently have a principal diagnosis that is psychiatric", [], (.fact "that over a six-month period inpatient care has been provided to a patient population of which over 50% consistently have a principal diagnosis that is psychiatric"), .review, 99329⟩,
  -- Psychiatric Inpatient Hospital — a private psychiatric inpatient hospital or a state-operated psychiatric inpatient hospital.
  ⟨.statement, "", .yes, .no, "Psychiatric Inpatient Hospital — a private psychiatric inpatient hospital or a state-operated psychiatric inpatient hospital.", [], (.fact "Psychiatric Inpatient Hospital — a private psychiatric inpatient hospital or a state-operated psychiatric inpatient hospital."), .nonoperative, 99330⟩,
  -- Screening Team — an independent team that certifies the need for services for members younger than 21 years of age.
  ⟨.statement, "", .yes, .no, "Screening Team — an independent team that certifies the need for services for members younger than 21 years of age.", [], (.fact "Screening Team — an independent team that certifies the need for services for members younger than 21 years of age."), .nonoperative, 99331⟩
]
def art7076p1 : Array Rule := #[
  -- The team includes, but may not be limited to, a physician, and must
  ⟨.ban, "The team includes, but", .yes, .no, "be limited to, a physician, and must", [], (.fact "be limited to, a physician, and must"), .review, 99332⟩,
  -- (1) be competent in diagnosing and treating mental illness in children;
  ⟨.statement, "", .yes, .no, "(1) be competent in diagnosing and treating mental illness in children;", [], (.fact "(1) be competent in diagnosing and treating mental illness in children;"), .nonoperative, 99333⟩,
  -- and (2) have knowledge of the member’s condition.
  ⟨.statement, "", .yes, .no, "and (2) have knowledge of the member’s condition.", [], (.fact "and (2) have knowledge of the member’s condition."), .nonoperative, 99334⟩,
  -- State-operated Psychiatric Hospital – a hospital that is accredited by a recognized accreditation body such as the Joint Commission and is operated by the Department of Mental Health pursuant to M.G.L. c. 19 and c. 123.
  ⟨.statement, "", .yes, .no, "State-operated Psychiatric Hospital – a hospital that is accredited by a recognized accreditation body such as the Joint Commission and is operated by the Department of Mental Health pursuant to M.G.L. c. 19 and c. 123.", [], (.fact "State-operated Psychiatric Hospital – a hospital that is accredited by a recognized accreditation body such as the Joint Commission and is operated by the Department of Mental Health pursuant to M.G.L. c. 19 and c. 123."), .nonoperative, 99335⟩,
  -- Treatment Plan — a documented written plan developed for each member by the hospital multidisciplinary treatment team with the goal of improving the member's condition to the extent that inpatient care is no longer necessary.
  ⟨.statement, "", .yes, .no, "Treatment Plan — a documented written plan developed for each member by the hospital multidisciplinary treatment team with the goal of improving the member's condition to the extent that inpatient care is no longer necessary.", [], (.fact "Treatment Plan — a documented written plan developed for each member by the hospital multidisciplinary treatment team with the goal of improving the member's condition to the extent that inpatient care is no longer necessary."), .nonoperative, 99336⟩,
  -- Working Days — Monday through Friday, except for holidays.
  ⟨.statement, "", .yes, .no, "Working Days — Monday through Friday, except for holidays.", [], (.fact "Working Days — Monday through Friday, except for holidays."), .nonoperative, 99337⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99338⟩,
  -- Program Regulations 4-3 Provider Manual Series (130 CMR 425.000) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-23 06/16/17
  ⟨.statement, "", .yes, .no, "Program Regulations 4-3 Provider Manual Series (130 CMR 425.000) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-23 06/16/17", [], (.fact "Program Regulations 4-3 Provider Manual Series (130 CMR 425.000) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-23 06/16/17"), .nonoperative, 99339⟩
]
def art7076 : Article := ⟨7076,"130 CMR 425.402",(art7076p0 ++ art7076p1)⟩

-- 130 CMR 425.403 https://www.mass.gov/regulations/130-CMR-425000-psychiatric-inpatient-hospital-services
def art7077p0 : Array Rule := #[
  -- (A) (1) MassHealth Members. MassHealth covers psychiatric inpatient hospital services only when provided to eligible MassHealth members, subject to the restrictions and limitations described in the MassHealth regulations.
  ⟨.scope, "MassHealth Members. MassHealth", (.fact "when provided to eligible MassHealth members, subject to the restrictions and limitations described in the MassHealth regulations"), .no, "psychiatric inpatient hospital services only", [], (.fact "psychiatric inpatient hospital services only"), .review, 99340⟩,
  -- 130 CMR 450.105: Coverage Types specifically states, for each MassHealth coverage type, which services are covered and which members are eligible to receive those services.
  ⟨.right, "130 CMR 450.105: Coverage Types specifically states, for each MassHealth coverage type", (.fact "which services"), .no, "and which members are eligible to receive those services", [], (.fact "and which members are eligible to receive those services"), .review, 99341⟩,
  -- (2) Recipients of the Emergency Aid to the Elderly, Disabled and Children Program.
  ⟨.statement, "", .yes, .no, "(2) Recipients of the Emergency Aid to the Elderly, Disabled and Children Program.", [], (.fact "(2) Recipients of the Emergency Aid to the Elderly, Disabled and Children Program."), .nonoperative, 99342⟩,
  -- For information on covered services for recipients of the Emergency Aid to the Elderly, Disabled and Children Program, see 130 CMR 450.106: Emergency Aid to the Elderly, Disabled and Children Program.
  ⟨.statement, "", .yes, .no, "For information on covered services for recipients of the Emergency Aid to the Elderly, Disabled and Children Program, see 130 CMR 450.106: Emergency Aid to the Elderly, Disabled and Children Program.", [], (.fact "For information on covered services for recipients of the Emergency Aid to the Elderly, Disabled and Children Program, see 130 CMR 450.106: Emergency Aid to the Elderly, Disabled and Children Program."), .nonoperative, 99343⟩,
  -- (B) For information on verifying member eligibility and coverage type, see 130 CMR 450.107: Eligible Members and the MassHealth Card.
  ⟨.statement, "", .yes, .no, "(B) For information on verifying member eligibility and coverage type, see 130 CMR 450.107: Eligible Members and the MassHealth Card.", [], (.fact "(B) For information on verifying member eligibility and coverage type, see 130 CMR 450.107: Eligible Members and the MassHealth Card."), .nonoperative, 99344⟩
]
def art7077 : Article := ⟨7077,"130 CMR 425.403",art7077p0⟩

-- 130 CMR 425.404 https://www.mass.gov/regulations/130-CMR-425000-psychiatric-inpatient-hospital-services
def art7078p0 : Array Rule := #[
  -- 130 CMR 425.000 does not apply to members participating in a MassHealth managed care plan.
  ⟨.exceptionRule, "130 CMR 425.000", .yes, .no, "members participating in a MassHealth managed care plan", [], (.fact "members participating in a MassHealth managed care plan"), .review, 99345⟩,
  -- Participation in a MassHealth managed care plan is subject to change.
  ⟨.scope, "Participation in a MassHealth managed care plan", .yes, .no, "change", [], (.fact "change"), .review, 99346⟩,
  -- Providers are responsible to verify member status on a daily basis.
  ⟨.statement, "", .yes, .no, "Providers are responsible to verify member status on a daily basis.", [], (.fact "Providers are responsible to verify member status on a daily basis."), .nonoperative, 99347⟩,
  -- For more information, see 130 CMR 450.117: Managed Care Participation.
  ⟨.statement, "", .yes, .no, "For more information, see 130 CMR 450.117: Managed Care Participation.", [], (.fact "For more information, see 130 CMR 450.117: Managed Care Participation."), .nonoperative, 99348⟩
]
def art7078 : Article := ⟨7078,"130 CMR 425.404",art7078p0⟩

-- 130 CMR 425.405 https://www.mass.gov/regulations/130-CMR-425000-psychiatric-inpatient-hospital-services
def art7079p0 : Array Rule := #[
  -- Payment for the services described in 130 CMR 425.000 will be made only to psychiatric inpatient hospitals participating in MassHealth on the date of service.
  ⟨.procedure, "Payment for the services described in 130 CMR 425.000", .yes, .no, "be made only to psychiatric inpatient hospitals participating in MassHealth on the date of service", [], (.fact "be made only to psychiatric inpatient hospitals participating in MassHealth on the date of service"), .review, 99349⟩,
  -- (A) In State. To participate in MassHealth, an in-state psychiatric inpatient hospital must
  ⟨.duty, "In State. To participate in MassHealth, an in-state psychiatric inpatient hospital", .yes, .no, "(A) In State. To participate in MassHealth, an in-state psychiatric inpatient hospital must", [], (.fact "(A) In State. To participate in MassHealth, an in-state psychiatric inpatient hospital must"), .review, 99350⟩,
  -- (1) be a state-operated psychiatric inpatient hospital;
  ⟨.statement, "", .yes, .no, "(1) be a state-operated psychiatric inpatient hospital;", [], (.fact "(1) be a state-operated psychiatric inpatient hospital;"), .nonoperative, 99351⟩,
  -- or (2) be a private psychiatric inpatient hospital meeting all of the following criteria:
  ⟨.statement, "", .yes, .no, "or (2) be a private psychiatric inpatient hospital meeting all of the following criteria:", [], (.fact "or (2) be a private psychiatric inpatient hospital meeting all of the following criteria:"), .nonoperative, 99352⟩,
  -- (a) has a signed provider agreement that specifies a payment methodology with the MassHealth agency;
  ⟨.statement, "", .yes, .no, "(a) has a signed provider agreement that specifies a payment methodology with the MassHealth agency;", [], (.fact "(a) has a signed provider agreement that specifies a payment methodology with the MassHealth agency;"), .nonoperative, 99353⟩,
  -- and (b) is licensed as a hospital by the Massachusetts Department of Mental Health
  ⟨.statement, "", .yes, .no, "and (b) is licensed as a hospital by the Massachusetts Department of Mental Health", [], (.fact "and (b) is licensed as a hospital by the Massachusetts Department of Mental Health"), .nonoperative, 99354⟩,
  -- (DMH); (c) is accredited by the Joint Commission;
  ⟨.statement, "", .yes, .no, "(DMH); (c) is accredited by the Joint Commission;", [], (.fact "(DMH); (c) is accredited by the Joint Commission;"), .nonoperative, 99355⟩,
  -- (d) participates in the Medicare program.
  ⟨.statement, "", .yes, .no, "(d) participates in the Medicare program.", [], (.fact "(d) participates in the Medicare program."), .nonoperative, 99356⟩,
  -- (B) Out of State. To participate in MassHealth, an out-of-state private psychiatric inpatient hospital must
  ⟨.duty, "Out of State. To participate in MassHealth, an out-of-state private psychiatric inpatient hospital", .yes, .no, "(B) Out of State. To participate in MassHealth, an out-of-state private psychiatric inpatient hospital must", [], (.fact "(B) Out of State. To participate in MassHealth, an out-of-state private psychiatric inpatient hospital must"), .review, 99357⟩,
  -- (1) obtain a MassHealth provider number;
  ⟨.statement, "", .yes, .no, "(1) obtain a MassHealth provider number;", [], (.fact "(1) obtain a MassHealth provider number;"), .nonoperative, 99358⟩,
  -- (2) be licensed by the governing or licensing agency in its state;
  ⟨.statement, "", .yes, .no, "(2) be licensed by the governing or licensing agency in its state;", [], (.fact "(2) be licensed by the governing or licensing agency in its state;"), .nonoperative, 99359⟩,
  -- (3) be accredited by the Joint Commission;
  ⟨.statement, "", .yes, .no, "(3) be accredited by the Joint Commission;", [], (.fact "(3) be accredited by the Joint Commission;"), .nonoperative, 99360⟩,
  -- (4) participate in that state's Medicaid program;
  ⟨.statement, "", .yes, .no, "(4) participate in that state's Medicaid program;", [], (.fact "(4) participate in that state's Medicaid program;"), .nonoperative, 99361⟩,
  -- and (5) participate in the Medicare program.
  ⟨.statement, "", .yes, .no, "and (5) participate in the Medicare program.", [], (.fact "and (5) participate in the Medicare program."), .nonoperative, 99362⟩,
  -- See 130 CMR 425.410: Service Limitations for limitations on services covered when provided in an out-of-state psychiatric hospital.
  ⟨.statement, "", .yes, .no, "See 130 CMR 425.410: Service Limitations for limitations on services covered when provided in an out-of-state psychiatric hospital.", [], (.fact "See 130 CMR 425.410: Service Limitations for limitations on services covered when provided in an out-of-state psychiatric hospital."), .nonoperative, 99363⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99364⟩,
  -- Program Regulations 4-4 Provider Manual Series (130 CMR 425.000) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-23 06/16/17
  ⟨.statement, "", .yes, .no, "Program Regulations 4-4 Provider Manual Series (130 CMR 425.000) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-23 06/16/17", [], (.fact "Program Regulations 4-4 Provider Manual Series (130 CMR 425.000) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-23 06/16/17"), .nonoperative, 99365⟩,
  -- (B) Out of State. To participate in MassHealth, an out-of-state private psychiatric inpatient hospital must
  ⟨.duty, "Out of State. To participate in MassHealth, an out-of-state private psychiatric inpatient hospital", .yes, .no, "(B) Out of State. To participate in MassHealth, an out-of-state private psychiatric inpatient hospital must", [], (.fact "(B) Out of State. To participate in MassHealth, an out-of-state private psychiatric inpatient hospital must"), .review, 99366⟩,
  -- (1) obtain a MassHealth provider number;
  ⟨.statement, "", .yes, .no, "(1) obtain a MassHealth provider number;", [], (.fact "(1) obtain a MassHealth provider number;"), .nonoperative, 99367⟩,
  -- (2) be licensed by the governing or licensing agency in its state;
  ⟨.statement, "", .yes, .no, "(2) be licensed by the governing or licensing agency in its state;", [], (.fact "(2) be licensed by the governing or licensing agency in its state;"), .nonoperative, 99368⟩,
  -- (3) be accredited by the Joint Commission;
  ⟨.statement, "", .yes, .no, "(3) be accredited by the Joint Commission;", [], (.fact "(3) be accredited by the Joint Commission;"), .nonoperative, 99369⟩,
  -- (4) participate in that state's Medicaid program;
  ⟨.statement, "", .yes, .no, "(4) participate in that state's Medicaid program;", [], (.fact "(4) participate in that state's Medicaid program;"), .nonoperative, 99370⟩,
  -- and (5) participate in the Medicare program.
  ⟨.statement, "", .yes, .no, "and (5) participate in the Medicare program.", [], (.fact "and (5) participate in the Medicare program."), .nonoperative, 99371⟩,
  -- See 130 CMR 425.410: Service Limitations for limitations on services covered when provided in an out-of-state psychiatric hospital.
  ⟨.statement, "", .yes, .no, "See 130 CMR 425.410: Service Limitations for limitations on services covered when provided in an out-of-state psychiatric hospital.", [], (.fact "See 130 CMR 425.410: Service Limitations for limitations on services covered when provided in an out-of-state psychiatric hospital."), .nonoperative, 99372⟩
]
def art7079 : Article := ⟨7079,"130 CMR 425.405",art7079p0⟩

-- 130 CMR 425.406 https://www.mass.gov/regulations/130-CMR-425000-psychiatric-inpatient-hospital-services
def art7080p0 : Array Rule := #[
  -- (A) A screening team must screen a member younger than 21 years of age prior to admission to a psychiatric inpatient hospital or prior to conversion to MassHealth, as defined in 130 CMR 425.402.
  ⟨.duty, "A screening team", .yes, .no, "screen a member younger than 21 years of age prior to admission to a psychiatric inpatient hospital or prior to conversion to MassHealth, as defined in 130 CMR 425.402", [], (.fact "screen a member younger than 21 years of age prior to admission to a psychiatric inpatient hospital or prior to conversion to MassHealth, as defined in 130 CMR 425.402"), .review, 99373⟩,
  -- The screening team will determine and certify whether the admission is medically necessary.
  ⟨.procedure, "The screening team", .yes, .no, "determine and certify whether the admission is medically necessary", [], (.fact "determine and certify whether the admission is medically necessary"), .review, 99374⟩,
  -- (B) To demonstrate the necessity of a psychiatric inpatient hospital admission for a member younger than 21 years of age, the following conditions must be met:
  ⟨.duty, "To demonstrate the necessity of a psychiatric inpatient hospital admission for a member younger than 21 years of age, the following conditions", .yes, .no, "be met", [], (.fact "be met"), .review, 99375⟩,
  -- (1) the member must have mental illness;
  ⟨.duty, "the member", .yes, .no, "have mental illness", [], (.fact "have mental illness"), .review, 99376⟩,
  -- (2) the member must meet one or more of the following criteria:
  ⟨.duty, "the member", .yes, .no, "meet one or more of the following criteria", [], (.fact "meet one or more of the following criteria"), .review, 99377⟩,
  -- (a) be dangerous to himself or herself;
  ⟨.statement, "", .yes, .no, "(a) be dangerous to himself or herself;", [], (.fact "(a) be dangerous to himself or herself;"), .nonoperative, 99378⟩,
  -- (b) be dangerous to others; or (c) be unable to care for himself or herself;
  ⟨.statement, "", .yes, .no, "(b) be dangerous to others; or (c) be unable to care for himself or herself;", [], (.fact "(b) be dangerous to others; or (c) be unable to care for himself or herself;"), .nonoperative, 99379⟩,
  -- and (3) the moment-to-moment medical observation or clinical management required cannot be provided in a less restrictive setting.
  ⟨.ban, "and (3) the moment-to-moment medical observation or clinical management required", .yes, .no, "be provided in a less restrictive setting", [], (.fact "be provided in a less restrictive setting"), .review, 99380⟩,
  -- (C) Court-ordered admissions are exempt from the admission criteria stated in 130 CMR 425.406(A) and (B).
  ⟨.exceptionRule, "Court-ordered admissions", .yes, .no, "the admission criteria stated in 130 CMR 425.406(A) and (B)", [], (.fact "the admission criteria stated in 130 CMR 425.406(A) and (B)"), .review, 99381⟩
]
def art7080 : Article := ⟨7080,"130 CMR 425.406",art7080p0⟩

-- 130 CMR 425.407 https://www.mass.gov/regulations/130-CMR-425000-psychiatric-inpatient-hospital-services
def art7081p0 : Array Rule := #[
  -- A member 21 years of age or older must meet all of the following conditions of medical necessity:
  ⟨.duty, "A member 21 years of age or older", .yes, .no, "meet all of the following conditions of medical necessity", [], (.fact "meet all of the following conditions of medical necessity"), .review, 99382⟩,
  -- (A) demonstrate symptomatology consistent with a diagnosis listed in the current edition of the DSM, and that such symptomatology requires and will respond to therapeutic intervention;
  ⟨.procedure, "demonstrate symptomatology consistent with a diagnosis listed in the current edition of the DSM, and", (.fact "that such symptomatology requires and"), .no, "respond to therapeutic intervention", [], (.fact "respond to therapeutic intervention"), .review, 99383⟩,
  -- (B) be cleared for treatment in a nonmedical, nonsurgical treatment environment;
  ⟨.statement, "", .yes, .no, "(B) be cleared for treatment in a nonmedical, nonsurgical treatment environment;", [], (.fact "(B) be cleared for treatment in a nonmedical, nonsurgical treatment environment;"), .nonoperative, 99384⟩,
  -- (C) require 24-hour medical, psychiatric, and nursing services that can appropriately be provided only at an acute level-l of hospital care;
  ⟨.statement, "", .yes, .no, "(C) require 24-hour medical, psychiatric, and nursing services that can appropriately be provided only at an acute level-l of hospital care;", [], (.fact "(C) require 24-hour medical, psychiatric, and nursing services that can appropriately be provided only at an acute level-l of hospital care;"), .nonoperative, 99385⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99386⟩,
  -- Program Regulations 4-5 Provider Manual Series (130 CMR 425.000) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-23 06/16/17
  ⟨.statement, "", .yes, .no, "Program Regulations 4-5 Provider Manual Series (130 CMR 425.000) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-23 06/16/17", [], (.fact "Program Regulations 4-5 Provider Manual Series (130 CMR 425.000) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-23 06/16/17"), .nonoperative, 99387⟩,
  -- (D) have a psychiatric condition that results in serious dysfunction, such as increased suicidal gestures, assaultiveness, or sudden inability to provide self-care, that endangers the member or others;
  ⟨.statement, "", .yes, .no, "(D) have a psychiatric condition that results in serious dysfunction, such as increased suicidal gestures, assaultiveness, or sudden inability to provide self-care, that endangers the member or others;", [], (.fact "(D) have a psychiatric condition that results in serious dysfunction, such as increased suicidal gestures, assaultiveness, or sudden inability to provide self-care, that endangers the member or others;"), .nonoperative, 99388⟩,
  -- and (E) present conditions that can reasonably be expected to improve to the extent that psychiatric inpatient hospital services will no longer be needed or further regression of the member’s condition will be prevented.
  ⟨.procedure, "and (E) present conditions", (.fact "that can reasonably be expected to improve to the extent that psychiatric inpatient hospital services"), .no, "no longer be needed or further regression of the member’s condition will be prevented", [], (.fact "no longer be needed or further regression of the member’s condition will be prevented"), .review, 99389⟩
]
def art7081 : Article := ⟨7081,"130 CMR 425.407",art7081p0⟩

-- 130 CMR 425.408 https://www.mass.gov/regulations/130-CMR-425000-psychiatric-inpatient-hospital-services
def art7082p0 : Array Rule := #[
  -- (A) In State. Payments to in-state private psychiatric inpatient hospitals for services furnished to MassHealth members will equal the rate established in the signed provider contract with the MassHealth agency.
  ⟨.procedure, "In State. Payments to in-state private psychiatric inpatient hospitals for services furnished to MassHealth members", .yes, .no, "equal the rate established in the signed provider contract with the MassHealth agency", [], (.fact "equal the rate established in the signed provider contract with the MassHealth agency"), .review, 99390⟩,
  -- (B) Out of State. Payment to out-of-state private psychiatric inpatient hospitals will be the Massachusetts state-wide average per diem rate or administrative day rate established by the MassHealth agency for in-state private psychiatric inpatient hospitals.
  ⟨.procedure, "Out of State. Payment to out-of-state private psychiatric inpatient hospitals", .yes, .no, "be the Massachusetts state-wide average per diem rate or administrative day rate established by the MassHealth agency for in-state private psychiatric inpatient hospitals", [], (.fact "be the Massachusetts state-wide average per diem rate or administrative day rate established by the MassHealth agency for in-state private psychiatric inpatient hospitals"), .review, 99391⟩
]
def art7082 : Article := ⟨7082,"130 CMR 425.408",art7082p0⟩

-- 130 CMR 425.409 https://www.mass.gov/regulations/130-CMR-425000-psychiatric-inpatient-hospital-services
def art7083p0 : Array Rule := #[
  -- The following services are not reimbursable:
  ⟨.exclusion, "The following services", .yes, .no, "The following services are not reimbursable:", [], (.fact "The following services are not reimbursable:"), .review, 99392⟩,
  -- (A) drugs and durable medical equipment prescribed for take-home use that are readily available from pharmacies or medical providers;
  ⟨.statement, "", .yes, .no, "(A) drugs and durable medical equipment prescribed for take-home use that are readily available from pharmacies or medical providers;", [], (.fact "(A) drugs and durable medical equipment prescribed for take-home use that are readily available from pharmacies or medical providers;"), .nonoperative, 99393⟩,
  -- (B) the cost of any treatment or testing of a member or of a specimen from a member who is not an inpatient in the psychiatric inpatient hospital;
  ⟨.statement, "", .yes, .no, "(B) the cost of any treatment or testing of a member or of a specimen from a member who is not an inpatient in the psychiatric inpatient hospital;", [], (.fact "(B) the cost of any treatment or testing of a member or of a specimen from a member who is not an inpatient in the psychiatric inpatient hospital;"), .nonoperative, 99394⟩,
  -- (C) room-and-board services on the day of discharge (unless the day of discharge is also the day of admission);
  ⟨.statement, "", .yes, .no, "(C) room-and-board services on the day of discharge (unless the day of discharge is also the day of admission);", [], (.fact "(C) room-and-board services on the day of discharge (unless the day of discharge is also the day of admission);"), .nonoperative, 99395⟩,
  -- (D) leave-of-absence days; (E) research or the provision of experimental or unproven procedures;
  ⟨.statement, "", .yes, .no, "(D) leave-of-absence days; (E) research or the provision of experimental or unproven procedures;", [], (.fact "(D) leave-of-absence days; (E) research or the provision of experimental or unproven procedures;"), .nonoperative, 99396⟩,
  -- (F) private hospital rooms, except when medically necessary;
  ⟨.statement, "", .yes, .no, "(F) private hospital rooms, except when medically necessary;", [], (.fact "(F) private hospital rooms, except when medically necessary;"), .nonoperative, 99397⟩,
  -- and (G) services furnished by the emergency room or outpatient department on the day of admission, during the inpatient stay, or on the day of discharge.
  ⟨.statement, "", .yes, .no, "and (G) services furnished by the emergency room or outpatient department on the day of admission, during the inpatient stay, or on the day of discharge.", [], (.fact "and (G) services furnished by the emergency room or outpatient department on the day of admission, during the inpatient stay, or on the day of discharge."), .nonoperative, 99398⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99399⟩,
  -- Program Regulations 4-6 Provider Manual Series (130 CMR 425.000) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-23 06/16/17
  ⟨.statement, "", .yes, .no, "Program Regulations 4-6 Provider Manual Series (130 CMR 425.000) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-23 06/16/17", [], (.fact "Program Regulations 4-6 Provider Manual Series (130 CMR 425.000) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-23 06/16/17"), .nonoperative, 99400⟩
]
def art7083 : Article := ⟨7083,"130 CMR 425.409",art7083p0⟩

-- 130 CMR 425.410 https://www.mass.gov/regulations/130-CMR-425000-psychiatric-inpatient-hospital-services
def art7084p0 : Array Rule := #[
  -- (A) Members younger than 21 years of age must be prescreened by a screening team or be admitted under court order, pursuant to M.G.L. c. 123, §§ 7, 8, 12(a), and 12(b).
  ⟨.duty, "Members younger than 21 years of age", .yes, .no, "be prescreened by a screening team or be admitted under court order, pursuant to M.G.L. c. 123, §§ 7, 8, 12(a), and 12(b)", [], (.fact "be prescreened by a screening team or be admitted under court order, pursuant to M.G.L. c. 123, §§ 7, 8, 12(a), and 12(b)"), .review, 99401⟩,
  -- (B) Out-of-state psychiatric inpatient hospital services are covered only as provided in 130 CMR 450.109: Out-of-state Services.
  ⟨.right, "Out-of-state psychiatric inpatient hospital services", .yes, .no, "only as provided in 130 CMR 450.109: Out-of-state Services", [], (.fact "only as provided in 130 CMR 450.109: Out-of-state Services"), .review, 99402⟩
]
def art7084 : Article := ⟨7084,"130 CMR 425.410",art7084p0⟩

-- 130 CMR 425.411 https://www.mass.gov/regulations/130-CMR-425000-psychiatric-inpatient-hospital-services
def art7085p0 : Array Rule := #[
  -- The MassHealth agency pays for all medically necessary psychiatric inpatient hospital services for EPSDT-eligible members in accordance with 130 CMR 450.140: Early and Periodic Screening, Diagnosis and Treatment (EPSDT) Services: Introduction et seq.
  ⟨.right, "The MassHealth agency", .yes, .no, "for all medically necessary psychiatric inpatient hospital services for EPSDT-eligible members in accordance with 130 CMR 450.140: Early and Periodic Screening, Diagnosis and Treatment (EPSDT) Services: Introduction et seq", [], (.fact "for all medically necessary psychiatric inpatient hospital services for EPSDT-eligible members in accordance with 130 CMR 450.140: Early and Periodic Screening, Diagnosis and Treatment (EPSDT) Services: Introduction et seq"), .review, 99403⟩
]
def art7085 : Article := ⟨7085,"130 CMR 425.411",art7085p0⟩

-- 130 CMR 425.412 https://www.mass.gov/regulations/130-CMR-425000-psychiatric-inpatient-hospital-services
def art7086p0 : Array Rule := #[
  -- The following clinicians are eligible to administer the Child and Adolescent Needs and Strengths (CANS) in psychiatric inpatient hospitals and must be certified every two years, according to the process established by the Executive Office of Health and Human Services
  ⟨.duty, "The following clinicians are eligible to administer the Child and Adolescent Needs and Strengths (CANS) in psychiatric inpatient hospitals and", .yes, .no, "be certified every two years, according to the process established by the Executive Office of Health and Human Services", [], (.fact "be certified every two years, according to the process established by the Executive Office of Health and Human Services"), .review, 99404⟩,
  -- (EOHHS): (A) psychiatrists and psychiatric residents;
  ⟨.statement, "", .yes, .no, "(EOHHS): (A) psychiatrists and psychiatric residents;", [], (.fact "(EOHHS): (A) psychiatrists and psychiatric residents;"), .nonoperative, 99405⟩,
  -- (B) Child/Adolescent or Adult Psychiatric-Mental Health Clinical Nurse Specialist–Board Certified (PMHCNS-BC) or Psychiatric Mental Health Nurse Practitioner-Board Certified (PMHNP-BC);
  ⟨.statement, "", .yes, .no, "(B) Child/Adolescent or Adult Psychiatric-Mental Health Clinical Nurse Specialist–Board Certified (PMHCNS-BC) or Psychiatric Mental Health Nurse Practitioner-Board Certified (PMHNP-BC);", [], (.fact "(B) Child/Adolescent or Adult Psychiatric-Mental Health Clinical Nurse Specialist–Board Certified (PMHCNS-BC) or Psychiatric Mental Health Nurse Practitioner-Board Certified (PMHNP-BC);"), .nonoperative, 99406⟩,
  -- (C) psychologists who have a specialization in clinical or counseling psychology;
  ⟨.statement, "", .yes, .no, "(C) psychologists who have a specialization in clinical or counseling psychology;", [], (.fact "(C) psychologists who have a specialization in clinical or counseling psychology;"), .nonoperative, 99407⟩,
  -- (D) social workers who have a master’s degree in social work from an accredited educational institution;
  ⟨.statement, "", .yes, .no, "(D) social workers who have a master’s degree in social work from an accredited educational institution;", [], (.fact "(D) social workers who have a master’s degree in social work from an accredited educational institution;"), .nonoperative, 99408⟩,
  -- and (E) counselors who have a master’s degree in counseling education, counseling psychology, or rehabilitation psychology from an accredited educational institution.
  ⟨.statement, "", .yes, .no, "and (E) counselors who have a master’s degree in counseling education, counseling psychology, or rehabilitation psychology from an accredited educational institution.", [], (.fact "and (E) counselors who have a master’s degree in counseling education, counseling psychology, or rehabilitation psychology from an accredited educational institution."), .nonoperative, 99409⟩
]
def art7086 : Article := ⟨7086,"130 CMR 425.412",art7086p0⟩

-- 130 CMR 425.413 https://www.mass.gov/regulations/130-CMR-425000-psychiatric-inpatient-hospital-services
def art7087p0 : Array Rule := #[
  -- For each Child and Adolescent Needs and Strengths (CANS) conducted, the hospital must report data collected during the assessment to the MassHealth agency, in the manner and format specified by the MassHealth agency.
  ⟨.duty, "For each Child and Adolescent Needs and Strengths (CANS) conducted, the hospital", .yes, .no, "report data collected during the assessment to the MassHealth agency, in the manner and format specified by the MassHealth agency", [], (.fact "report data collected during the assessment to the MassHealth agency, in the manner and format specified by the MassHealth agency"), .review, 99410⟩,
  -- (130 CMR 425.414 Reserved) Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "(130 CMR 425.414 Reserved) Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "(130 CMR 425.414 Reserved) Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99411⟩,
  -- Program Regulations 4-7 Provider Manual Series (130 CMR 425.000) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-23 06/16/17
  ⟨.statement, "", .yes, .no, "Program Regulations 4-7 Provider Manual Series (130 CMR 425.000) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-23 06/16/17", [], (.fact "Program Regulations 4-7 Provider Manual Series (130 CMR 425.000) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-23 06/16/17"), .nonoperative, 99412⟩
]
def art7087 : Article := ⟨7087,"130 CMR 425.413",art7087p0⟩

-- 130 CMR 425.415 https://www.mass.gov/regulations/130-CMR-425000-psychiatric-inpatient-hospital-services
def art7088p0 : Array Rule := #[
  -- (A) The MassHealth agency or its agent will send a written notification of approval or denial to the member and to the medical practitioner or facility who submitted the request for psychiatric inpatient hospital services.
  ⟨.procedure, "The MassHealth agency or its agent", .yes, .no, "send a written notification of approval or denial to the member and to the medical practitioner or facility who submitted the request for psychiatric inpatient hospital services", [], (.fact "send a written notification of approval or denial to the member and to the medical practitioner or facility who submitted the request for psychiatric inpatient hospital services"), .review, 99413⟩,
  -- If authorization for psychiatric inpatient hospital services is denied, the notification will inform the member and the medical practitioner or facility of the reason for the denial, the member's right to appeal, and the appeal process.
  ⟨.procedure, "the notification", (.fact "If authorization for psychiatric inpatient hospital services is denied"), .no, "inform the member and the medical practitioner or facility of the reason for the denial, the member's right to appeal, and the appeal process", [], (.fact "inform the member and the medical practitioner or facility of the reason for the denial, the member's right to appeal, and the appeal process"), .review, 99414⟩,
  -- (B) Following the decision of the MassHealth agency or its agent to deny services in a psychiatric inpatient hospital, a member may appeal by requesting a fair hearing from the MassHealth agency.
  ⟨.permission, "Following the decision of the MassHealth agency or its agent to deny services in a psychiatric inpatient hospital, a member", .yes, .no, "appeal by requesting a fair hearing from the MassHealth agency", [], (.fact "appeal by requesting a fair hearing from the MassHealth agency"), .draft, 99415⟩,
  -- The request for a fair hearing must be made, in writing, within 30 days after receipt of the notice of the denial.
  ⟨.duty, "The request for a fair hearing", .yes, .no, "be made, in writing, within 30 days after receipt of the notice of the denial", [⟨"within 30 days",.le,30,1,"day"⟩], (.both (.fact "be made, in writing") (.quantity "elapsed | within 30 days after receipt of the notice of the denial" ⟨"within 30 days",.le,30,1,"day"⟩)), .review, 99416⟩,
  -- The appeal procedure and fair hearing will be administered and conducted by the Board of Hearings in accordance with the regulations set forth in 130 CMR 610.000: MassHealth: Fair Hearing Rules.
  ⟨.procedure, "The appeal procedure and fair hearing", .yes, .no, "be administered and conducted by the Board of Hearings in accordance with the regulations set forth in 130 CMR 610.000: MassHealth: Fair Hearing Rules", [], (.fact "be administered and conducted by the Board of Hearings in accordance with the regulations set forth in 130 CMR 610.000: MassHealth: Fair Hearing Rules"), .review, 99417⟩
]
def art7088 : Article := ⟨7088,"130 CMR 425.415",art7088p0⟩

-- 130 CMR 425.416 https://www.mass.gov/regulations/130-CMR-425000-psychiatric-inpatient-hospital-services
def art7089p0 : Array Rule := #[
  -- (A) The hospital multidisciplinary treatment team must develop and implement a written treatment plan for each member.
  ⟨.duty, "The hospital multidisciplinary treatment team", .yes, .no, "develop and implement a written treatment plan for each member", [], (.fact "develop and implement a written treatment plan for each member"), .review, 99418⟩,
  -- For members younger than 21 years of age, the treatment plan must be developed in conjunction with any case managers the member may have from DMH, DCF, DYS, or DDS.
  ⟨.duty, "For members younger than 21 years of age, the treatment plan", .yes, .no, "be developed in conjunction with any case managers the member may have from DMH, DCF, DYS, or DDS", [], (.fact "be developed in conjunction with any case managers the member may have from DMH, DCF, DYS, or DDS"), .review, 99419⟩,
  -- The treatment plan must (1) be developed and reviewed with the fullest possible participation of the member, his or her designated representative or guardian, if any, and individuals in whose care the member will be released after discharge;
  ⟨.duty, "The treatment plan", (.fact "if any, and individuals in whose care the member will be released after discharge"), .no, "(1) be developed and reviewed with the fullest possible participation of the member, his or her designated representative or guardian", [], (.fact "(1) be developed and reviewed with the fullest possible participation of the member, his or her designated representative or guardian"), .review, 99420⟩,
  -- (2) be based on the findings of an initial assessment;
  ⟨.statement, "", .yes, .no, "(2) be based on the findings of an initial assessment;", [], (.fact "(2) be based on the findings of an initial assessment;"), .nonoperative, 99421⟩,
  -- (3) be based on a diagnostic evaluation that includes examination of the medical, psychological, social, behavioral, and developmental aspects of the member's situation and that reflects the need for psychiatric inpatient hospital care;
  ⟨.inclusion, "be based on a diagnostic evaluation", (.fact "that"), .no, "examination of the medical, psychological, social, behavioral, and developmental aspects of the member's situation and that reflects the need for psychiatric inpatient hospital care", [], (.fact "examination of the medical, psychological, social, behavioral, and developmental aspects of the member's situation and that reflects the need for psychiatric inpatient hospital care"), .review, 99422⟩,
  -- (4) state long- and short-range goals;
  ⟨.statement, "", .yes, .no, "(4) state long- and short-range goals;", [], (.fact "(4) state long- and short-range goals;"), .nonoperative, 99423⟩,
  -- (5) state, with specific and measurable terms and time frames, treatment objectives that include changes that must occur in order to discharge the patient;
  ⟨.duty, "state, with specific and measurable terms and time frames, treatment objectives", (.fact "that include changes that"), .no, "occur in order to discharge the patient", [], (.fact "occur in order to discharge the patient"), .review, 99424⟩,
  -- (6) prescribe an integrated program of therapies, activities, and experiences designed to meet the treatment objectives;
  ⟨.purpose, "prescribe an integrated program of therapies, activities, and experiences", .yes, .no, "meet the treatment objectives", [], (.fact "meet the treatment objectives"), .review, 99425⟩,
  -- (7) specifically identify the psychiatric symptoms that require psychiatric inpatient hospital care rather than treatment in a less-restrictive setting;
  ⟨.statement, "", .yes, .no, "(7) specifically identify the psychiatric symptoms that require psychiatric inpatient hospital care rather than treatment in a less-restrictive setting;", [], (.fact "(7) specifically identify the psychiatric symptoms that require psychiatric inpatient hospital care rather than treatment in a less-restrictive setting;"), .nonoperative, 99426⟩,
  -- (8) be developed and implemented within three calendar days of admission;
  ⟨.statement, "", .yes, .no, "(8) be developed and implemented within three calendar days of admission;", [], (.fact "(8) be developed and implemented within three calendar days of admission;"), .nonoperative, 99427⟩,
  -- (9) include an initial determination of the member's expected length of stay in the facility and the anticipated discharge plan, that is coordinated with outpatient and community providers.
  ⟨.inclusion, "", .yes, .no, "an initial determination of the member's expected length of stay in the facility and the anticipated discharge plan, that is coordinated with outpatient and community providers", [], (.fact "an initial determination of the member's expected length of stay in the facility and the anticipated discharge plan, that is coordinated with outpatient and community providers"), .review, 99428⟩,
  -- (10) include written documentation in the member’s record that the member, his or her legal guardian, and family members are given the opportunity to participate in the development and modification of the treatment plan and the psychiatric treatment itself, through participation in family therapy as clinically indicated, and to attend treatment plan meetings as clinically appropriate and according to the bounds of consent;
  ⟨.inclusion, "", .yes, .no, "written documentation in the member’s record that the member, his or her legal guardian, and family members are given the opportunity to participate in the development and modification of the treatment plan and the psychiatric treatment itself, through participation in family therapy as clinically indicated, and to attend treatment plan meetings as clinically appropriate and according to the bounds of consent", [], (.fact "written documentation in the member’s record that the member, his or her legal guardian, and family members are given the opportunity to participate in the development and modification of the treatment plan and the psychiatric treatment itself, through participation in family therapy as clinically indicated, and to attend treatment plan meetings as clinically appropriate and according to the bounds of consent"), .review, 99429⟩,
  -- and (11) when appropriate, include indications of the need for DMH Continuing Care Services or for services from other state agencies, or both.
  ⟨.inclusion, "and (11)", (.fact "when appropriate"), .no, "indications of the need for DMH Continuing Care Services or for services from other state agencies, or both", [], (.fact "indications of the need for DMH Continuing Care Services or for services from other state agencies, or both"), .review, 99430⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99431⟩,
  -- Program Regulations 4-8 Provider Manual Series (130 CMR 425.000) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-23 06/16/17
  ⟨.statement, "", .yes, .no, "Program Regulations 4-8 Provider Manual Series (130 CMR 425.000) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-23 06/16/17", [], (.fact "Program Regulations 4-8 Provider Manual Series (130 CMR 425.000) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-23 06/16/17"), .nonoperative, 99432⟩,
  -- (B) The treatment plan for each member must be reviewed, and revised if necessary, by the hospital interdisciplinary review team every seven days from the date of admission to determine that psychiatric services being provided are required on an inpatient basis.
  ⟨.duty, "The treatment plan for each member", (.fact "if necessary, by the hospital interdisciplinary review team every seven days from the date of admission to determine that psychiatric services being provided are required on an inpatient basis"), .no, "be reviewed, and revised", [], (.fact "be reviewed, and revised"), .review, 99433⟩,
  -- If the member's length of stay is less than seven days, the review must be performed at the time of discharge.
  ⟨.duty, "the review", (.fact "If the member's length of stay is less than seven days"), .no, "be performed at the time of discharge", [⟨"less than seven days",.lt,7,1,"day"⟩], (.fact "be performed at the time of discharge"), .review, 99434⟩,
  -- (C) The treatment plan must be documented in the member's medical record, as set forth in 130 CMR 425.423.
  ⟨.duty, "The treatment plan", .yes, .no, "be documented in the member's medical record, as set forth in 130 CMR 425.423", [], (.fact "be documented in the member's medical record, as set forth in 130 CMR 425.423"), .review, 99435⟩
]
def art7089 : Article := ⟨7089,"130 CMR 425.416",art7089p0⟩

-- 130 CMR 425.417 https://www.mass.gov/regulations/130-CMR-425000-psychiatric-inpatient-hospital-services
def art7090p0 : Array Rule := #[
  -- (A) To continue to qualify for psychiatric inpatient hospital services, members must continue to meet the admission criteria described in 130 CMR 425.406 or 425.407, whichever is applicable, or meet one of the conditions in 130 CMR 425.417(B).
  ⟨.duty, "To continue to qualify for psychiatric inpatient hospital services, members", .yes, .no, "continue to meet the admission criteria described in 130 CMR 425.406 or 425.407, whichever is applicable, or meet one of the conditions in 130 CMR 425.417(B)", [], (.fact "continue to meet the admission criteria described in 130 CMR 425.406 or 425.407, whichever is applicable, or meet one of the conditions in 130 CMR 425.417(B)"), .review, 99436⟩,
  -- Members who are younger than 21 years of age must also be reviewed by a screening team prior to the 30th day after admission and every 30 days thereafter.
  ⟨.duty, "Members", (.fact "who are younger than 21 years of age"), .no, "also be reviewed by a screening team prior to the 30th day after admission and every 30 days thereafter", [], (.fact "also be reviewed by a screening team prior to the 30th day after admission and every 30 days thereafter"), .review, 99437⟩,
  -- (B) Additional Conditions. The following additional conditions qualify a member 21 years of age or older to continue to receive psychiatric inpatient hospital services, even if the member does not qualify under 130 CMR 425.417(A):
  ⟨.exclusion, "Additional Conditions. The following additional conditions qualify a member 21 years of age or older to continue to receive psychiatric inpatient hospital services, even", (.fact "if the member"), .no, "under 130 CMR 425.417(A)", [], (.fact "under 130 CMR 425.417(A)"), .review, 99438⟩,
  -- (1) the persistence of conditions that necessitated admission, despite therapeutic efforts, or the emergence of additional problems consistent with the admissions criteria in 130 CMR 425.406 or 425.407;
  ⟨.statement, "", .yes, .no, "(1) the persistence of conditions that necessitated admission, despite therapeutic efforts, or the emergence of additional problems consistent with the admissions criteria in 130 CMR 425.406 or 425.407;", [], (.fact "(1) the persistence of conditions that necessitated admission, despite therapeutic efforts, or the emergence of additional problems consistent with the admissions criteria in 130 CMR 425.406 or 425.407;"), .nonoperative, 99439⟩,
  -- (2) a severe reaction to medication;
  ⟨.statement, "", .yes, .no, "(2) a severe reaction to medication;", [], (.fact "(2) a severe reaction to medication;"), .nonoperative, 99440⟩,
  -- or (3) a need for stabilization of psychiatric conditions, integration of gains, or preparation for transition to outpatient care or a residential setting.
  ⟨.statement, "", .yes, .no, "or (3) a need for stabilization of psychiatric conditions, integration of gains, or preparation for transition to outpatient care or a residential setting.", [], (.fact "or (3) a need for stabilization of psychiatric conditions, integration of gains, or preparation for transition to outpatient care or a residential setting."), .nonoperative, 99441⟩
]
def art7090 : Article := ⟨7090,"130 CMR 425.417",art7090p0⟩

-- 130 CMR 425.418 https://www.mass.gov/regulations/130-CMR-425000-psychiatric-inpatient-hospital-services
def art7091p0 : Array Rule := #[
  -- (A) The psychiatric inpatient hospital must assign, in writing, the responsibility for all member discharge planning to one department (such as social services or continuing care).
  ⟨.duty, "The psychiatric inpatient hospital", .yes, .no, "assign, in writing, the responsibility for all member discharge planning to one department (such as social services or continuing care)", [], (.fact "assign, in writing, the responsibility for all member discharge planning to one department (such as social services or continuing care)"), .review, 99442⟩,
  -- (B) Admission data, including but not limited to age and diagnosis, must be screened by discharge-planning staff within 24 hours of admission in accordance with written criteria that identify pertinent patient characteristics and any high-risk diagnoses.
  ⟨.duty, "Admission data, including but not limited to age and diagnosis", .yes, .no, "be screened by discharge-planning staff within 24 hours of admission in accordance with written criteria that identify pertinent patient characteristics and any high-risk diagnoses", [⟨"within 24 hours",.le,24,1,"hour"⟩], (.fact "be screened by discharge-planning staff within 24 hours of admission in accordance with written criteria that identify pertinent patient characteristics and any high-risk diagnoses"), .review, 99443⟩,
  -- Discharge-planning activities must then commence within three working days of admission for every member expected to require post-hospital care or services.
  ⟨.duty, "Discharge-planning activities", .yes, .no, "then commence within three working days of admission for every member expected to require post-hospital care or services", [⟨"within three working days",.le,3,1,"working day"⟩], (.fact "then commence within three working days of admission for every member expected to require post-hospital care or services"), .review, 99444⟩,
  -- Admission data must be noted in the member's record by the discharge-planning department.
  ⟨.duty, "Admission data", .yes, .no, "be noted in the member's record by the discharge-planning department", [], (.fact "be noted in the member's record by the discharge-planning department"), .review, 99445⟩,
  -- The written criteria used to screen members must be available to the MassHealth agency.
  ⟨.duty, "The written criteria used to screen members", .yes, .no, "be available to the MassHealth agency", [], (.fact "be available to the MassHealth agency"), .review, 99446⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99447⟩,
  -- Program Regulations 4-9 Provider Manual Series (130 CMR 425.000) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-23 06/16/17
  ⟨.statement, "", .yes, .no, "Program Regulations 4-9 Provider Manual Series (130 CMR 425.000) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-23 06/16/17", [], (.fact "Program Regulations 4-9 Provider Manual Series (130 CMR 425.000) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-23 06/16/17"), .nonoperative, 99448⟩,
  -- (C) The hospital's discharge-planning staff and interdisciplinary review team must coordinate and document, in writing, a plan for each member who requires post-hospital care.
  ⟨.duty, "The hospital's discharge-planning staff and interdisciplinary review team", .yes, .no, "coordinate and document, in writing, a plan for each member who requires post-hospital care", [], (.fact "coordinate and document, in writing, a plan for each member who requires post-hospital care"), .review, 99449⟩,
  -- Such plan must be prepared by the hospital's interdisciplinary review team, in conjunction with any primary care provider, DMH, DCF, DYS, or DDS case managers, and must ensure continuity of care with the member's family, school, and community upon discharge.
  ⟨.duty, "Such plan", (.fact "upon discharge"), .no, "be prepared by the hospital's interdisciplinary review team, in conjunction with any primary care provider, DMH, DCF, DYS, or DDS case managers, and must ensure continuity of care with the member's family, school, and community", [], (.both (.fact "be prepared by the hospital's interdisciplinary review team, in conjunction with any primary care provider, DMH, DCF, DYS, or DDS case managers,") (.fact "ensure continuity of care with the member's family, school, and community")), .review, 99450⟩,
  -- The plan must also specify the services and care required by the member and the frequency, intensity, and duration of such services, including available family and community support.
  ⟨.duty, "The plan", .yes, .no, "also specify the services and care required by the member and the frequency, intensity, and duration of such services, including available family and community support", [], (.fact "also specify the services and care required by the member and the frequency, intensity, and duration of such services, including available family and community support"), .review, 99451⟩,
  -- The plan must be updated if the member's condition changes significantly.
  ⟨.duty, "The plan", (.fact "if the member's condition changes significantly"), .no, "be updated", [], (.fact "be updated"), .review, 99452⟩,
  -- The hospital must ensure that a clinician certified in accordance with 130 CMR 425.412 completes a CANS during the discharge planning process for members younger than 21 years of age.
  ⟨.duty, "The hospital", .yes, .no, "ensure that a clinician certified in accordance with 130 CMR 425.412 completes a CANS during the discharge planning process for members younger than 21 years of age", [], (.fact "ensure that a clinician certified in accordance with 130 CMR 425.412 completes a CANS during the discharge planning process for members younger than 21 years of age"), .review, 99453⟩,
  -- (D) The hospital must have a written policy that allows discharge-planning staff access to all members and their medical records.
  ⟨.duty, "The hospital", .yes, .no, "have a written policy that allows discharge-planning staff access to all members and their medical records", [], (.fact "have a written policy that allows discharge-planning staff access to all members and their medical records"), .review, 99454⟩,
  -- If such access is clinically contraindicated, the member's psychiatrist must sign a statement specifying the reason for the contraindication and the hospital must maintain the statement in the member's medical and discharge-planning records.
  ⟨.duty, "the member's psychiatrist", (.fact "If such access is clinically contraindicated"), .no, "sign a statement specifying the reason for the contraindication and the hospital must maintain the statement in the member's medical and discharge-planning records", [], (.fact "sign a statement specifying the reason for the contraindication and the hospital must maintain the statement in the member's medical and discharge-planning records"), .review, 99455⟩,
  -- (E) Unless clinically contraindicated, the hospital's discharge-planning staff or interdisciplinary review team must contact the member’s family to involve them in planning the member's discharge.
  ⟨.duty, "the hospital's discharge-planning staff or interdisciplinary review team", .yes, (.fact "Unless clinically contraindicated"), "contact the member’s family to involve them in planning the member's discharge", [], (.fact "contact the member’s family to involve them in planning the member's discharge"), .draft, 99456⟩,
  -- To this end, family members must be informed of the discharge options and community resources available to the member and provided with lists of community resources in the area.
  ⟨.duty, "To this end, family members", .yes, .no, "be informed of the discharge options and community resources available to the member and provided with lists of community resources in the area", [], (.fact "be informed of the discharge options and community resources available to the member and provided with lists of community resources in the area"), .review, 99457⟩,
  -- (F) Each visit to a member or meeting with the family by a member of the discharge-planning staff must be noted in the member's discharge-planning record.
  ⟨.duty, "Each visit to a member or meeting with the family by a member of the discharge-planning staff", .yes, .no, "be noted in the member's discharge-planning record", [], (.fact "be noted in the member's discharge-planning record"), .review, 99458⟩,
  -- The notation must include the date of the meeting, all discharge options discussed, any problems raised and plans for addressing them, all agreements reached with the member, and additional steps required for the discharge-planning staff to prepare the member for discharge.
  ⟨.duty, "The notation", .yes, .no, "include the date of the meeting, all discharge options discussed, any problems raised and plans for addressing them, all agreements reached with the member, and additional steps required for the discharge-planning staff to prepare the member for discharge", [], (.fact "include the date of the meeting, all discharge options discussed, any problems raised and plans for addressing them, all agreements reached with the member, and additional steps required for the discharge-planning staff to prepare the member for discharge"), .review, 99459⟩,
  -- (130 CMR 425.419 Reserved) Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "(130 CMR 425.419 Reserved) Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "(130 CMR 425.419 Reserved) Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99460⟩,
  -- Program Regulations 4-10 Provider Manual Series (130 CMR 425.000) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-23 06/16/17
  ⟨.statement, "", .yes, .no, "Program Regulations 4-10 Provider Manual Series (130 CMR 425.000) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-23 06/16/17", [], (.fact "Program Regulations 4-10 Provider Manual Series (130 CMR 425.000) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-23 06/16/17"), .nonoperative, 99461⟩
]
def art7091 : Article := ⟨7091,"130 CMR 425.418",art7091p0⟩

-- 130 CMR 425.420 https://www.mass.gov/regulations/130-CMR-425000-psychiatric-inpatient-hospital-services
def art7092p0 : Array Rule := #[
  -- (A) The MassHealth agency pays a private psychiatric inpatient hospital for a continued length of stay of up to 30 administrative days, as defined in 130 CMR 425.402.
  ⟨.definition, "The MassHealth agency pays a private psychiatric inpatient hospital for a continued length of stay of up to 30 administrative days", .yes, .no, "130 CMR 425.402", [], (.fact "130 CMR 425.402"), .review, 99462⟩,
  -- For members younger than 21 years of age and members 65 years of age and older, the MassHealth agency may pay a private psychiatric inpatient hospital for administrative days exceeding the 30-day limit where the hospital can demonstrate, to the satisfaction of the MassHealth agency or its agent, that the hospital has
  ⟨.permission, "For members younger than 21 years of age and members 65 years of age and older, the MassHealth agency", (.fact "where the hospital can demonstrate, to the satisfaction of the MassHealth agency or its agent, that the hospital has"), .no, "pay a private psychiatric inpatient hospital for administrative days exceeding the 30-day limit", [], (.fact "pay a private psychiatric inpatient hospital for administrative days exceeding the 30-day limit"), .review, 99463⟩,
  -- (1) experienced extraordinary difficulty in placing the member, including the specific reasons for such extraordinary difficulty;
  ⟨.statement, "", .yes, .no, "(1) experienced extraordinary difficulty in placing the member, including the specific reasons for such extraordinary difficulty;", [], (.fact "(1) experienced extraordinary difficulty in placing the member, including the specific reasons for such extraordinary difficulty;"), .nonoperative, 99464⟩,
  -- and (2) exhaustively explored all potential appropriate placements.
  ⟨.statement, "", .yes, .no, "and (2) exhaustively explored all potential appropriate placements.", [], (.fact "and (2) exhaustively explored all potential appropriate placements."), .nonoperative, 99465⟩,
  -- (B) An administrative day, as defined in 130 CMR 425.402, is reimbursable only if a hospital is making regular efforts to move the member to a less intensive level of care.
  ⟨.definition, "An administrative day", (.fact "only if a hospital is making regular efforts to move the member to a less intensive level of care"), .no, "130 CMR 425.402, is reimbursable", [], (.fact "130 CMR 425.402, is reimbursable"), .review, 99466⟩,
  -- These efforts must be documented according to the procedures described in 130 CMR 450.205: Recordkeeping and Disclosure.
  ⟨.duty, "These efforts", .yes, .no, "be documented according to the procedures described in 130 CMR 450.205: Recordkeeping and Disclosure", [], (.fact "be documented according to the procedures described in 130 CMR 450.205: Recordkeeping and Disclosure"), .review, 99467⟩,
  -- The regulations covering discharge-planning standards described in 130 CMR 425.418 must be followed, but they do not preclude additional, effective discharge-planning activities.
  ⟨.duty, "The regulations covering discharge-planning standards described in 130 CMR 425.418", .yes, .no, "be followed, but they do not preclude additional, effective discharge-planning activities", [], (.fact "be followed, but they do not preclude additional, effective discharge-planning activities"), .review, 99468⟩,
  -- (C) Examples of situations that may require hospital stays at an administrative-day level include, but are not limited to, the following.
  ⟨.permission, "Examples of situations", (.fact "that"), .no, "require hospital stays at an administrative-day level include, but are not limited to, the following", [], (.fact "require hospital stays at an administrative-day level include, but are not limited to, the following"), .review, 99469⟩,
  -- (1) A member is awaiting transfer to a nursing facility or any other institutional placement, and no appropriate nursing-facility bed is available.
  ⟨.statement, "", .yes, .no, "(1) A member is awaiting transfer to a nursing facility or any other institutional placement, and no appropriate nursing-facility bed is available.", [], (.fact "(1) A member is awaiting transfer to a nursing facility or any other institutional placement, and no appropriate nursing-facility bed is available."), .nonoperative, 99470⟩,
  -- (2) A member is awaiting arrangement of residential, social, psychiatric, or medical services by a public or private agency.
  ⟨.statement, "", .yes, .no, "(2) A member is awaiting arrangement of residential, social, psychiatric, or medical services by a public or private agency.", [], (.fact "(2) A member is awaiting arrangement of residential, social, psychiatric, or medical services by a public or private agency."), .nonoperative, 99471⟩,
  -- (3) A member is awaiting results of a report of abuse or neglect made to any public agency charged with the investigation of such reports.
  ⟨.statement, "", .yes, .no, "(3) A member is awaiting results of a report of abuse or neglect made to any public agency charged with the investigation of such reports.", [], (.fact "(3) A member is awaiting results of a report of abuse or neglect made to any public agency charged with the investigation of such reports."), .nonoperative, 99472⟩,
  -- (4) A member in the custody of the Department of Children and Families is awaiting foster care when other temporary living arrangements are unavailable or inappropriate.
  ⟨.statement, "", .yes, .no, "(4) A member in the custody of the Department of Children and Families is awaiting foster care when other temporary living arrangements are unavailable or inappropriate.", [], (.fact "(4) A member in the custody of the Department of Children and Families is awaiting foster care when other temporary living arrangements are unavailable or inappropriate."), .nonoperative, 99473⟩,
  -- (5) A member cannot be treated or maintained at home because the primary caregiver is absent due to a medical or psychiatric crisis, and a substitute caregiver is not available.
  ⟨.ban, "A member", .yes, .no, "be treated or maintained at home because the primary caregiver is absent due to a medical or psychiatric crisis, and a substitute caregiver is not available", [], (.fact "be treated or maintained at home because the primary caregiver is absent due to a medical or psychiatric crisis, and a substitute caregiver is not available"), .review, 99474⟩
]
def art7092 : Article := ⟨7092,"130 CMR 425.420",art7092p0⟩

-- 130 CMR 425.421 https://www.mass.gov/regulations/130-CMR-425000-psychiatric-inpatient-hospital-services
def art7093p0 : Array Rule := #[
  -- Administrative days are not reimbursable when
  ⟨.exclusion, "Administrative days", .yes, .no, "when", [], (.fact "when"), .review, 99475⟩,
  -- (A) an appropriate placement is currently available, but the hospital has not transferred or discharged the member because of the hospital's administrative or operational delays;
  ⟨.statement, "", .yes, .no, "(A) an appropriate placement is currently available, but the hospital has not transferred or discharged the member because of the hospital's administrative or operational delays;", [], (.fact "(A) an appropriate placement is currently available, but the hospital has not transferred or discharged the member because of the hospital's administrative or operational delays;"), .nonoperative, 99476⟩,
  -- (B) the MassHealth agency or its agent determines that appropriate noninstitutional or institutional placement or services are available within a reasonable distance of the member's noninstitutional (customary) residence and the member, the member's family, or any person legally responsible for the member refuses the placement or services;
  ⟨.statement, "", .yes, .no, "(B) the MassHealth agency or its agent determines that appropriate noninstitutional or institutional placement or services are available within a reasonable distance of the member's noninstitutional (customary) residence and the member, the member's family, or any person legally responsible for the member refuses the placement or services;", [], (.fact "(B) the MassHealth agency or its agent determines that appropriate noninstitutional or institutional placement or services are available within a reasonable distance of the member's noninstitutional (customary) residence and the member, the member's family, or any person legally responsible for the member refuses the placement or services;"), .nonoperative, 99477⟩,
  -- or Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "or Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "or Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99478⟩,
  -- Program Regulations 4-11 Provider Manual Series (130 CMR 425.000) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-23 06/16/17
  ⟨.statement, "", .yes, .no, "Program Regulations 4-11 Provider Manual Series (130 CMR 425.000) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-23 06/16/17", [], (.fact "Program Regulations 4-11 Provider Manual Series (130 CMR 425.000) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-23 06/16/17"), .nonoperative, 99479⟩,
  -- (C) the MassHealth agency or its agent determines that appropriate noninstitutional or institutional placement or services are available within a reasonable distance of the member's noninstitutional (customary) residence and advises the hospital of the determination, and the hospital or the physician refuses or neglects to discharge the member.
  ⟨.statement, "", .yes, .no, "(C) the MassHealth agency or its agent determines that appropriate noninstitutional or institutional placement or services are available within a reasonable distance of the member's noninstitutional (customary) residence and advises the hospital of the determination, and the hospital or the physician refuses or neglects to discharge the member.", [], (.fact "(C) the MassHealth agency or its agent determines that appropriate noninstitutional or institutional placement or services are available within a reasonable distance of the member's noninstitutional (customary) residence and advises the hospital of the determination, and the hospital or the physician refuses or neglects to discharge the member."), .nonoperative, 99480⟩,
  -- (130 CMR 425.422 Reserved) Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "(130 CMR 425.422 Reserved) Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "(130 CMR 425.422 Reserved) Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99481⟩,
  -- Program Regulations 4-12 Provider Manual Series (130 CMR 425.000) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-23 06/16/17
  ⟨.statement, "", .yes, .no, "Program Regulations 4-12 Provider Manual Series (130 CMR 425.000) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-23 06/16/17", [], (.fact "Program Regulations 4-12 Provider Manual Series (130 CMR 425.000) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-23 06/16/17"), .nonoperative, 99482⟩
]
def art7093 : Article := ⟨7093,"130 CMR 425.421",art7093p0⟩

-- 130 CMR 425.423 https://www.mass.gov/regulations/130-CMR-425000-psychiatric-inpatient-hospital-services
def art7094p0 : Array Rule := #[
  -- (A) A record must be established and maintained for each member that is consistent with current professional standards.
  ⟨.duty, "A record", .yes, .no, "be established and maintained for each member that is consistent with current professional standards", [], (.fact "be established and maintained for each member that is consistent with current professional standards"), .review, 99483⟩,
  -- The record must include the following documents, if applicable:
  ⟨.duty, "The record", (.fact "if applicable"), .no, "include the following documents", [], (.fact "include the following documents"), .review, 99484⟩,
  -- (1) the screening certification from a screening team, as described in 130 CMR 425.406, or appropriate court documentation for court-ordered admissions, pursuant to M.G.L. c. 123, §§ 7, 8, 12a, and 12b;
  ⟨.statement, "", .yes, .no, "(1) the screening certification from a screening team, as described in 130 CMR 425.406, or appropriate court documentation for court-ordered admissions, pursuant to M.G.L. c. 123, §§ 7, 8, 12a, and 12b;", [], (.fact "(1) the screening certification from a screening team, as described in 130 CMR 425.406, or appropriate court documentation for court-ordered admissions, pursuant to M.G.L. c. 123, §§ 7, 8, 12a, and 12b;"), .nonoperative, 99485⟩,
  -- (2) the treatment plan, as described in 130 CMR 425.416;
  ⟨.statement, "", .yes, .no, "(2) the treatment plan, as described in 130 CMR 425.416;", [], (.fact "(2) the treatment plan, as described in 130 CMR 425.416;"), .nonoperative, 99486⟩,
  -- (3) documentation from the hospital interdisciplinary review team supporting the need for continuing care, as described in 130 CMR 425.417;
  ⟨.statement, "", .yes, .no, "(3) documentation from the hospital interdisciplinary review team supporting the need for continuing care, as described in 130 CMR 425.417;", [], (.fact "(3) documentation from the hospital interdisciplinary review team supporting the need for continuing care, as described in 130 CMR 425.417;"), .nonoperative, 99487⟩,
  -- (4) the discharge plan, as described in 130 CMR 425.418;
  ⟨.statement, "", .yes, .no, "(4) the discharge plan, as described in 130 CMR 425.418;", [], (.fact "(4) the discharge plan, as described in 130 CMR 425.418;"), .nonoperative, 99488⟩,
  -- and (5) for members younger than 21 years of age, a copy of the CANS completed during the discharge planning process.
  ⟨.statement, "", .yes, .no, "and (5) for members younger than 21 years of age, a copy of the CANS completed during the discharge planning process.", [], (.fact "and (5) for members younger than 21 years of age, a copy of the CANS completed during the discharge planning process."), .nonoperative, 99489⟩,
  -- (B) No information from the medical record may be released to other providers without a signed authorization form from the member, or his or her legal guardian.
  ⟨.ban, "information from the medical record", .yes, .no, "be released to other providers without a signed authorization form from the member, or his or her legal guardian", [], (.fact "be released to other providers without a signed authorization form from the member, or his or her legal guardian"), .review, 99490⟩,
  -- (C) Psychiatric inpatient hospitals must adhere to all laws and regulations relating to recordkeeping requirements, including but not limited to the confidentiality regulations in 130 CMR 425.424 and the recordkeeping and disclosure requirements of 130 CMR 450.205: Recordkeeping and Disclosure.
  ⟨.duty, "Psychiatric inpatient hospitals", .yes, .no, "adhere to all laws and regulations relating to recordkeeping requirements, including but not limited to the confidentiality regulations in 130 CMR 425.424 and the recordkeeping and disclosure requirements of 130 CMR 450.205: Recordkeeping and Disclosure", [], (.fact "adhere to all laws and regulations relating to recordkeeping requirements, including but not limited to the confidentiality regulations in 130 CMR 425.424 and the recordkeeping and disclosure requirements of 130 CMR 450.205: Recordkeeping and Disclosure"), .review, 99491⟩,
  -- (D) A member's records must be maintained by the psychiatric inpatient hospital for a period of six years following the date of discharge.
  ⟨.duty, "A member's records", .yes, .no, "be maintained by the psychiatric inpatient hospital for a period of six years following the date of discharge", [], (.fact "be maintained by the psychiatric inpatient hospital for a period of six years following the date of discharge"), .review, 99492⟩,
  -- (E) If any litigation, claim, negotiation, audit, or other action involving the records is commenced prior to the expiration of the applicable retention period, all records must be retained until completion of the action and resolution of all issues resulting therefrom, or until the end of the applicable retention period, whichever is later.
  ⟨.duty, "claim, negotiation, audit, or other action involving the records is commenced prior to the expiration of the applicable retention period, all records", (.fact "If any litigation"), .no, "be retained until completion of the action and resolution of all issues resulting therefrom, or until the end of the applicable retention period, whichever is later", [], (.fact "be retained until completion of the action and resolution of all issues resulting therefrom, or until the end of the applicable retention period, whichever is later"), .review, 99493⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99494⟩,
  -- Program Regulations 4-13 Provider Manual Series (130 CMR 425.000) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-23 06/16/17
  ⟨.statement, "", .yes, .no, "Program Regulations 4-13 Provider Manual Series (130 CMR 425.000) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-23 06/16/17", [], (.fact "Program Regulations 4-13 Provider Manual Series (130 CMR 425.000) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-23 06/16/17"), .nonoperative, 99495⟩
]
def art7094 : Article := ⟨7094,"130 CMR 425.423",art7094p0⟩

-- 130 CMR 425.424 https://www.mass.gov/regulations/130-CMR-425000-psychiatric-inpatient-hospital-services
def art7095p0 : Array Rule := #[
  -- (A) Psychiatric inpatient hospitals must comply with all state and federal laws and regulations relating to confidentiality and privacy.
  ⟨.duty, "Psychiatric inpatient hospitals", .yes, .no, "comply with all state and federal laws and regulations relating to confidentiality and privacy", [], (.fact "comply with all state and federal laws and regulations relating to confidentiality and privacy"), .review, 99496⟩,
  -- (B) At all times, psychiatric inpatient hospitals must recognize the MassHealth agency's ownership of personal data (as defined in M.G.L. c. 66A, § 1) and other information deemed confidential by the Commonwealth.
  ⟨.duty, "At all times, psychiatric inpatient hospitals", .yes, .no, "recognize the MassHealth agency's ownership of personal data (as defined in M.G.L. c. 66A, § 1) and other information deemed confidential by the Commonwealth", [], (.fact "recognize the MassHealth agency's ownership of personal data (as defined in M.G.L. c. 66A, § 1) and other information deemed confidential by the Commonwealth"), .review, 99497⟩,
  -- (C) If any employee or subcontractor of a psychiatric inpatient hospital is involved with a member's personal data or other confidential information, the psychiatric inpatient hospital must inform the employee or subcontractor of the laws and regulations relating to confidentiality.
  ⟨.duty, "the psychiatric inpatient hospital", (.fact "If any employee or subcontractor of a psychiatric inpatient hospital is involved with a member's personal data or other confidential information"), .no, "inform the employee or subcontractor of the laws and regulations relating to confidentiality", [], (.fact "inform the employee or subcontractor of the laws and regulations relating to confidentiality"), .review, 99498⟩,
  -- REGULATORY AUTHORITY 130 CMR 425.000: M.G.L. c. 118E, §§ 7 and 12 Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 130 CMR 425.000: M.G.L. c. 118E, §§ 7 and 12 Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "REGULATORY AUTHORITY 130 CMR 425.000: M.G.L. c. 118E, §§ 7 and 12 Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99499⟩,
  -- Program Regulations 4-14 Provider Manual Series (130 CMR 425.000) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-23 06/16/17 This page is reserved.
  ⟨.statement, "", .yes, .no, "Program Regulations 4-14 Provider Manual Series (130 CMR 425.000) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-23 06/16/17 This page is reserved.", [], (.fact "Program Regulations 4-14 Provider Manual Series (130 CMR 425.000) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-23 06/16/17 This page is reserved."), .nonoperative, 99500⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99501⟩,
  -- Program Regulations 4-15 Provider Manual Series (130 CMR 456.600) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-9 12/11/98 456.601: Personal Needs Allowance Account MassHealth members have the right to manage their own financial affairs and the nursing facility must not require residents to deposit their personal funds with the facility.
  ⟨.ban, "Program Regulations 4-15 Provider Manual Series (130 CMR 456.600) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-9 12/11/98 456.601: Personal Needs Allowance Account MassHealth members have the right to manage their own financial affairs and the nursing facility", .yes, .no, "require residents to deposit their personal funds with the facility", [], (.fact "require residents to deposit their personal funds with the facility"), .review, 99502⟩,
  -- However, upon written request by a member, the facility must hold, safeguard, manage, and account for the member’s personal funds deposited with the facility as specified in 130 CMR 456.601 through 456.615.
  ⟨.duty, "However, the facility", (.fact "upon written request by a member"), .no, "hold, safeguard, manage, and account for the member’s personal funds deposited with the facility as specified in 130 CMR 456.601 through 456.615", [], (.fact "hold, safeguard, manage, and account for the member’s personal funds deposited with the facility as specified in 130 CMR 456.601 through 456.615"), .review, 99503⟩,
  -- 456.602: Management of the PNA Account If requested by the member, a facility must assume responsibility for the PNA funds of a member.
  ⟨.duty, "456.602: Management of the PNA Account a facility", (.fact "If requested by the member"), .no, "assume responsibility for the PNA funds of a member", [], (.fact "assume responsibility for the PNA funds of a member"), .review, 99504⟩,
  -- To do so, the facility must obtain and maintain on file a statement of authorization signed by the member or the member’s authorized representative, such as a guardian, conservator, relative, or other responsible person acting on the member’s behalf.
  ⟨.duty, "To do so, the facility", .yes, .no, "obtain and maintain on file a statement of authorization signed by the member or the member’s authorized representative, such as a guardian, conservator, relative, or other responsible person acting on the member’s behalf", [], (.fact "obtain and maintain on file a statement of authorization signed by the member or the member’s authorized representative, such as a guardian, conservator, relative, or other responsible person acting on the member’s behalf"), .review, 99505⟩,
  -- The “other responsible person” must not be an employee of the facility or related to an employee of the facility in any way.
  ⟨.construction, "The “other responsible person”", .yes, .no, "be an employee of the facility or related to an employee of the facility in any way", [], (.fact "be an employee of the facility or related to an employee of the facility in any way"), .review, 99506⟩,
  -- Once a facility is trustee of a member’s PNA account, it is responsible for the safekeeping of this money and must repay the member for any lost or stolen funds or for any money that cannot be accurately accounted for.
  ⟨.duty, "Once a facility is trustee of a member’s PNA account, it is responsible for the safekeeping of this money and", .yes, .no, "repay the member for any lost or stolen funds or for any money that cannot be accurately accounted for", [], (.fact "repay the member for any lost or stolen funds or for any money that cannot be accurately accounted for"), .review, 99507⟩,
  -- 456.603: Autonomy of PNA Accounts
  ⟨.statement, "", .yes, .no, "456.603: Autonomy of PNA Accounts", [], (.fact "456.603: Autonomy of PNA Accounts"), .nonoperative, 99508⟩,
  -- (A) If the facility assumes responsibility for a member’s funds, the facility must deposit funds in excess of $50 into a PNA account, that is, an interest-bearing trustee account separate from any of the facility’s operating accounts.
  ⟨.duty, "the facility", (.fact "If the facility assumes responsibility for a member’s funds"), .no, "deposit funds in excess of $50 into a PNA account, that is, an interest-bearing trustee account separate from any of the facility’s operating accounts", [⟨"in excess of $50",.gt,50,1,"dollar"⟩], (.fact "deposit funds in excess of $50 into a PNA account, that is, an interest-bearing trustee account separate from any of the facility’s operating accounts"), .draft, 99509⟩,
  -- (B) The facility must ensure that PNA accounts are not available for any purpose except the personal needs of the member.
  ⟨.duty, "The facility", .yes, (.fact "except the personal needs of the member"), "ensure that PNA accounts are not available for any purpose", [], (.fact "ensure that PNA accounts are not available for any purpose"), .draft, 99510⟩,
  -- The funds must not be lent or be used as collateral for a loan for anyone including the facility.
  ⟨.ban, "The funds", .yes, .no, "be lent or be used as collateral for a loan for anyone including the facility", [], (.fact "be lent or be used as collateral for a loan for anyone including the facility"), .review, 99511⟩,
  -- 456.604: PNA Recordkeeping Requirements
  ⟨.statement, "", .yes, .no, "456.604: PNA Recordkeeping Requirements", [], (.fact "456.604: PNA Recordkeeping Requirements"), .nonoperative, 99512⟩,
  -- (A) The facility must establish and maintain a system of recordkeeping that ensures a complete and separate accounting of the PNA funds according to generally accepted accounting principles.
  ⟨.duty, "The facility", .yes, .no, "establish and maintain a system of recordkeeping that ensures a complete and separate accounting of the PNA funds according to generally accepted accounting principles", [], (.fact "establish and maintain a system of recordkeeping that ensures a complete and separate accounting of the PNA funds according to generally accepted accounting principles"), .review, 99513⟩,
  -- The system must prevent any commingling of the members’ PNA funds with facility funds or with the funds of any other person other than another resident of the facility.
  ⟨.duty, "The system", .yes, (.fact "other than another resident of the facility"), "prevent any commingling of the members’ PNA funds with facility funds or with the funds of any other person", [], (.fact "prevent any commingling of the members’ PNA funds with facility funds or with the funds of any other person"), .review, 99514⟩,
  -- If the facility does not manage the PNA funds for any member, it is not required to maintain such records.
  ⟨.statement, "", .yes, .no, "If the facility does not manage the PNA funds for any member, it is not required to maintain such records.", [], (.fact "If the facility does not manage the PNA funds for any member, it is not required to maintain such records."), .nonoperative, 99515⟩,
  -- (B) (1) The facility must ensure a separate accounting of each member’s PNA funds, maintain a written record of all financial transactions involving the PNA funds, and allow the member or the member’s authorized representative access to the accounting record.
  ⟨.duty, "The facility", .yes, .no, "ensure a separate accounting of each member’s PNA funds, maintain a written record of all financial transactions involving the PNA funds, and allow the member or the member’s authorized representative access to the accounting record", [], (.fact "ensure a separate accounting of each member’s PNA funds, maintain a written record of all financial transactions involving the PNA funds, and allow the member or the member’s authorized representative access to the accounting record"), .review, 99516⟩,
  -- (2) The bank-account statements and the general ledger must be in agreement and reconcilable at all times.
  ⟨.duty, "The bank-account statements and the general ledger", .yes, .no, "be in agreement and reconcilable at all times", [], (.fact "be in agreement and reconcilable at all times"), .review, 99517⟩,
  -- All bank statements, canceled checks, and supporting documentation relating to the PNA account must be kept in the facility for at least four years from the date of the transaction.
  ⟨.duty, "All bank statements, canceled checks, and supporting documentation relating to the PNA account", .yes, .no, "be kept in the facility for at least four years from the date of the transaction", [⟨"at least four years",.ge,4,1,"year"⟩], (.fact "be kept in the facility for at least four years from the date of the transaction"), .review, 99518⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99519⟩
]
def art7095p1 : Array Rule := #[
  -- Program Regulations 4-16 Provider Manual Series (130 CMR 456.600) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-9 12/11/98
  ⟨.statement, "", .yes, .no, "Program Regulations 4-16 Provider Manual Series (130 CMR 456.600) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-9 12/11/98", [], (.fact "Program Regulations 4-16 Provider Manual Series (130 CMR 456.600) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-9 12/11/98"), .nonoperative, 99520⟩,
  -- (3) All checks or cash received on behalf of the member must be deposited into the PNA account no later than 30 days after the receipt of the money by the facility.
  ⟨.duty, "All checks or cash received on behalf of the member", .yes, .no, "be deposited into the PNA account no later than 30 days after the receipt of the money by the facility", [⟨"no later than 30 days",.le,30,1,"day"⟩], (.both (.fact "be deposited into the PNA account") (.quantity "elapsed | no later than 30 days after the receipt of the money by the facility" ⟨"no later than 30 days",.le,30,1,"day"⟩)), .review, 99521⟩,
  -- (4) The facility must maintain for each member with a PNA account a record of receipts and disbursements separate from other members’ records.
  ⟨.duty, "The facility", .yes, .no, "maintain for each member with a PNA account a record of receipts and disbursements separate from other members’ records", [], (.fact "maintain for each member with a PNA account a record of receipts and disbursements separate from other members’ records"), .review, 99522⟩,
  -- The facility must clearly label all PNA receipts and disbursements in the general ledger.
  ⟨.duty, "The facility", .yes, .no, "clearly label all PNA receipts and disbursements in the general ledger", [], (.fact "clearly label all PNA receipts and disbursements in the general ledger"), .review, 99523⟩,
  -- (5) At a minimum, all receipts and disbursements must be recorded in the ledger as follows: Receipts Disbursements 1.
  ⟨.duty, "At a minimum, all receipts and disbursements", .yes, .no, "be recorded in the ledger as follows: Receipts Disbursements 1", [], (.fact "be recorded in the ledger as follows: Receipts Disbursements 1"), .review, 99524⟩,
  -- Date of entry 1. Date of entry 2. Amount 2.
  ⟨.statement, "", .yes, .no, "Date of entry 1. Date of entry 2. Amount 2.", [], (.fact "Date of entry 1. Date of entry 2. Amount 2."), .nonoperative, 99525⟩,
  -- Specific description (Avoid 3. Source “misc.,” “personal needs,” etc.) 4.
  ⟨.statement, "", .yes, .no, "Specific description (Avoid 3. Source “misc.,” “personal needs,” etc.) 4.", [], (.fact "Specific description (Avoid 3. Source “misc.,” “personal needs,” etc.) 4."), .nonoperative, 99526⟩,
  -- Balance 3. Amount 4. Signature of member or person receiving disbursement 5.
  ⟨.statement, "", .yes, .no, "Balance 3. Amount 4. Signature of member or person receiving disbursement 5.", [], (.fact "Balance 3. Amount 4. Signature of member or person receiving disbursement 5."), .nonoperative, 99527⟩,
  -- Invoice number or date (6) General ledger records must be updated at least once a month.
  ⟨.duty, "Invoice number or date (6) General ledger records", .yes, .no, "be updated at least once a month", [], (.fact "be updated at least once a month"), .review, 99528⟩,
  -- (7) The facility must ensure that funds are available to members in the form of actual cash or check for no less than 10 hours a week and on no less than three days a week.
  ⟨.duty, "The facility", .yes, .no, "ensure that funds are available to members in the form of actual cash or check for no less than 10 hours a week and on no less than three days a week", [⟨"no less than 10 hours",.ge,10,1,"hour"⟩, ⟨"no less than three days",.ge,3,1,"day"⟩], (.fact "ensure that funds are available to members in the form of actual cash or check for no less than 10 hours a week and on no less than three days a week"), .review, 99529⟩,
  -- The facility must inform the members of the times when they may receive their money.
  ⟨.duty, "The facility", (.fact "when they may receive their money"), .no, "inform the members of the times", [], (.fact "inform the members of the times"), .review, 99530⟩,
  -- (8) All money disbursed to or on behalf of a member must be at the request of the member or the member’s representative.
  ⟨.duty, "All money disbursed to or on behalf of a member", .yes, .no, "be at the request of the member or the member’s representative", [], (.fact "be at the request of the member or the member’s representative"), .review, 99531⟩,
  -- The nursing facility may not make any disbursements on behalf of a member for a service that is covered by either Medicare or MassHealth.
  ⟨.ban, "The nursing facility", .yes, .no, "make any disbursements on behalf of a member for a service that is covered by either Medicare or MassHealth", [], (.fact "make any disbursements on behalf of a member for a service that is covered by either Medicare or MassHealth"), .review, 99532⟩,
  -- (9) If a facility disburses money to a member by means of a check, or if the member signs petty cash vouchers, the facility does not need to obtain a signature in the ledger.
  ⟨.definition, "", (.both (.fact "If a facility disburses money to a member by") (.fact "if the member signs petty cash vouchers, the facility does not need to obtain a signature in the ledger")), .no, "of a check, or", [], (.fact "of a check, or"), .review, 99533⟩,
  -- (10) The facility does not need to itemize cash disbursements to members.
  ⟨.statement, "", .yes, .no, "(10) The facility does not need to itemize cash disbursements to members.", [], (.fact "(10) The facility does not need to itemize cash disbursements to members."), .nonoperative, 99534⟩,
  -- (11) The facility must provide the member or the member’s representative every three months and upon the member’s request with an accounting of all financial transactions made on the member’s behalf.
  ⟨.duty, "The facility", (.fact "upon the member’s request with an accounting of all financial transactions made on the member’s behalf"), .no, "provide the member or the member’s representative every three months and", [], (.fact "provide the member or the member’s representative every three months and"), .review, 99535⟩,
  -- 456.605: Petty Cash in the Facility The facility may, if it chooses, maintain a petty cash fund in order to make direct cash distributions to residents.
  ⟨.permission, "456.605: Petty Cash in the Facility The facility", (.fact "if it chooses"), .no, "maintain a petty cash fund in order to make direct cash distributions to residents", [], (.fact "maintain a petty cash fund in order to make direct cash distributions to residents"), .review, 99536⟩,
  -- The total of this petty-cash fund must not exceed an amount equal to $5 per member for whom the facility manages a PNA account;
  ⟨.ban, "The total of this petty-cash fund", .yes, .no, "exceed an amount equal to $5 per member for whom the facility manages a PNA account", [], (.fact "exceed an amount equal to $5 per member for whom the facility manages a PNA account"), .review, 99537⟩,
  -- however, a maximum of $250 is allowable regardless of the number of members.
  ⟨.statement, "", .yes, .no, "however, a maximum of $250 is allowable regardless of the number of members.", [], (.fact "however, a maximum of $250 is allowable regardless of the number of members."), .nonoperative, 99538⟩,
  -- 456.606: Assurance of Financial Security The facility must purchase a surety bond to assure the security of all personal funds of members deposited with the facility.
  ⟨.duty, "456.606: Assurance of Financial Security The facility", .yes, .no, "purchase a surety bond to assure the security of all personal funds of members deposited with the facility", [], (.fact "purchase a surety bond to assure the security of all personal funds of members deposited with the facility"), .review, 99539⟩,
  -- The facility must keep this bond at the facility.
  ⟨.duty, "The facility", .yes, .no, "keep this bond at the facility", [], (.fact "keep this bond at the facility"), .draft, 99540⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99541⟩,
  -- Program Regulations 4-17 Provider Manual Series (130 CMR 456.600) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-13 02/01/00 456.607: Availability of PNA Records to Division Personnel All PNA records, including the accompanying bank statements, canceled checks, and supporting documentation, must be kept in the facility at all times and must be available to Division of Medical Assistance personnel upon request.
  ⟨.duty, "Program Regulations 4-17 Provider Manual Series (130 CMR 456.600) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-13 02/01/00 456.607: Availability of PNA Records to Division Personnel All PNA records, including the accompanying bank statements, canceled checks, and supporting documentation", (.fact "upon request"), .no, "be kept in the facility at all times and must be available to Division of Medical Assistance personnel", [], (.both (.fact "be kept in the facility at all times") (.fact "be available to Division of Medical Assistance personnel")), .review, 99542⟩,
  -- The request may be made by telephone, in person, or by mail.
  ⟨.permission, "The request", .yes, .no, "be made by telephone, in person, or by mail", [], (.fact "be made by telephone, in person, or by mail"), .review, 99543⟩
]
def art7095p2 : Array Rule := #[
  -- 456.608: Member Signature If the member cannot sign his or her own name, a staff member or business employee of the facility may sign as witness that the member has received cash from his or her PNA account.
  ⟨.ban, "456.608: Member Signature", (.fact "If the member"), .no, "sign his or her own name, a staff member or business employee of the facility may sign as witness that the member has received cash from his or her PNA account", [], (.fact "sign his or her own name, a staff member or business employee of the facility may sign as witness that the member has received cash from his or her PNA account"), .review, 99544⟩,
  -- 456.609: Notification of Account Balance
  ⟨.statement, "", .yes, .no, "456.609: Notification of Account Balance", [], (.fact "456.609: Notification of Account Balance"), .nonoperative, 99545⟩,
  -- (A) The facility must notify each member for whom it has established a PNA account when the balance reaches a total of $1800, which is $200 less than the maximum countable assets allowed per member.
  ⟨.duty, "The facility", (.fact "when the balance reaches a total of $1800, which is $200 less than the maximum countable assets allowed per member"), .no, "notify each member for whom it has established a PNA account", [], (.fact "notify each member for whom it has established a PNA account"), .draft, 99546⟩,
  -- The notification must state that, if the member’s countable assets exceed the maximum allowable amount of $2000, the member may lose MassHealth eligibility.
  ⟨.duty, "The notification", (.fact "if the member’s countable assets exceed the maximum allowable amount of $2000, the member may lose MassHealth eligibility"), .no, "state that", [], (.fact "state that"), .review, 99547⟩,
  -- (B) If the member’s balance exceeds the maximum allowable amount, the member may apply the excess to the cost of care in the facility.
  ⟨.permission, "the member", (.fact "If the member’s balance exceeds the maximum allowable amount"), .no, "apply the excess to the cost of care in the facility", [], (.fact "apply the excess to the cost of care in the facility"), .draft, 99548⟩,
  -- 456.610: Availability of PNA Records to Members The facility must, within one working day of a request, allow the member or the member’s authorized representative to examine the PNA records of the member.
  ⟨.duty, "456.610: Availability of PNA Records to Members The facility", .yes, .no, "within one working day of a request, allow the member or the member’s authorized representative to examine the PNA records of the member", [⟨"within one working day",.le,1,1,"working day"⟩], (.fact "within one working day of a request, allow the member or the member’s authorized representative to examine the PNA records of the member"), .review, 99549⟩,
  -- 456.611: PNA Funds of a Member Transferred to Another Facility If a member is transferred to another facility, all of the member's funds held in trust by the facility must be sent to the new facility within 10 days of the transfer date.
  ⟨.duty, "456.611: PNA Funds of a Member Transferred to Another Facility all of the member's funds held in trust by the facility", (.fact "If a member is transferred to another facility"), .no, "be sent to the new facility within 10 days of the transfer date", [⟨"within 10 days",.le,10,1,"day"⟩], (.both (.fact "be sent to the new facility") (.quantity "elapsed | within 10 days of the transfer date" ⟨"within 10 days",.le,10,1,"day"⟩)), .review, 99550⟩,
  -- 456.612: PNA Funds of a Member Discharged to the Community If a member has been discharged from the facility to the community, he or she must receive his or her bank book back from the facility or receive a check for the balance of his or her PNA account.
  ⟨.duty, "456.612: PNA Funds of a Member Discharged to the Community he or she", (.fact "If a member has been discharged from the facility to the community"), .no, "receive his or her bank book back from the facility or receive a check for the balance of his or her PNA account", [], (.fact "receive his or her bank book back from the facility or receive a check for the balance of his or her PNA account"), .review, 99551⟩,
  -- The amount of the check must reflect the cash held on behalf of the member by the facility plus the bank balance.
  ⟨.duty, "The amount of the check", .yes, .no, "reflect the cash held on behalf of the member by the facility plus the bank balance", [], (.fact "reflect the cash held on behalf of the member by the facility plus the bank balance"), .draft, 99552⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99553⟩,
  -- Program Regulations 4-18 Provider Manual Series (130 CMR 456.600) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-13 02/01/00 456.613: Member Is Transferred to a Hospital and Does Not Return to the Facility If a member is transferred to a hospital and does not return to the facility, the balance of the PNA account must be sent to the member at his or her new address within 10 days after he or she leaves the facility.
  ⟨.duty, "Program Regulations 4-18 Provider Manual Series (130 CMR 456.600) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-13 02/01/00 456.613: Member Is Transferred to a Hospital and Does Not Return to the Facility the balance of the PNA account", (.fact "If a member is transferred to a hospital and does not return to the facility"), .no, "be sent to the member at his or her new address within 10 days after he or she leaves the facility", [⟨"within 10 days",.le,10,1,"day"⟩], (.fact "be sent to the member at his or her new address within 10 days after he or she leaves the facility"), .review, 99554⟩,
  -- 456.614: Death of a Member (A) Upon the death of a MassHealth member, the facility must:
  ⟨.duty, "456.614: Death of a Member (A) the facility", (.fact "Upon the death of a MassHealth member"), .no, "456.614: Death of a Member (A) Upon the death of a MassHealth member, the facility must:", [], (.fact "456.614: Death of a Member (A) Upon the death of a MassHealth member, the facility must:"), .review, 99555⟩,
  -- (1) render an accounting of the member’s PNA funds.
  ⟨.statement, "", .yes, .no, "(1) render an accounting of the member’s PNA funds.", [], (.fact "(1) render an accounting of the member’s PNA funds."), .nonoperative, 99556⟩,
  -- The funds must remain at the facility for 30 days after the death of a member to allow for the appointment of an administrator or executor of the estate and for the payment of burial expenses;
  ⟨.duty, "The funds", .yes, .no, "remain at the facility for 30 days after the death of a member to allow for the appointment of an administrator or executor of the estate and for the payment of burial expenses", [], (.fact "remain at the facility for 30 days after the death of a member to allow for the appointment of an administrator or executor of the estate and for the payment of burial expenses"), .review, 99557⟩,
  -- and (2) notify the next of kin or the person who served as the member’s representative in official business with the facility of any remaining funds, determine whether or not an executor or administrator has been or will be appointed, and explain to the next of kin or the member’s representative how to obtain the funds from the facility.
  ⟨.procedure, "and (2) notify the next of kin or the person", (.fact "who served as the member’s representative in official business with the facility of any remaining funds, determine whether or not an executor or administrator has been or"), .no, "be appointed, and explain to the next of kin or the member’s representative how to obtain the funds from the facility", [], (.fact "be appointed, and explain to the next of kin or the member’s representative how to obtain the funds from the facility"), .review, 99558⟩,
  -- (a) If there is an outstanding balance due on a funeral bill, the funeral home may submit an itemized funeral bill to the facility and the facility may pay the bill from the PNA funds.
  ⟨.permission, "the funeral home", (.fact "If there is an outstanding balance due on a funeral bill"), .no, "submit an itemized funeral bill to the facility and the facility may pay the bill from the PNA funds", [], (.fact "submit an itemized funeral bill to the facility and the facility may pay the bill from the PNA funds"), .review, 99559⟩,
  -- (b) If an executor or administrator is appointed within 30 days after the death of a member, the facility must send the balance of the PNA account and a final accounting of the member’s account to the administrator or executor of the member's estate.
  ⟨.duty, "the facility", (.fact "If an executor or administrator is appointed within 30 days after the death of a member"), .no, "send the balance of the PNA account and a final accounting of the member’s account to the administrator or executor of the member's estate", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "send the balance of the PNA account and a final accounting of the member’s account to the administrator or executor of the member's estate"), .review, 99560⟩,
  -- If any payment has been made to the funeral home under 130 CMR 456.414(A)(2)(a), the final accounting must reflect that payment.
  ⟨.duty, "the final accounting", (.fact "If any payment has been made to the funeral home under 130 CMR 456.414(A)(2)(a)"), .no, "reflect that payment", [], (.fact "reflect that payment"), .draft, 99561⟩,
  -- (B) If any funds still remain in the PNA account after 30 days, the facility must
  ⟨.duty, "the facility", (.fact "If any funds still remain in the PNA account after 30 days"), .no, "(B) If any funds still remain in the PNA account after 30 days, the facility must", [], (.fact "(B) If any funds still remain in the PNA account after 30 days, the facility must"), .review, 99562⟩,
  -- (1) send a check for the balance and a final accounting of the member’s account to the Division of Medical Assistance;
  ⟨.statement, "", .yes, .no, "(1) send a check for the balance and a final accounting of the member’s account to the Division of Medical Assistance;", [], (.fact "(1) send a check for the balance and a final accounting of the member’s account to the Division of Medical Assistance;"), .nonoperative, 99563⟩,
  -- and (2) notify the next of kin or the member’s representative of the amount of the funds and the address to which they are being sent and tell them they may apply for the funds, if they are appointed executor or administrator of the member’s estate.
  ⟨.permission, "and (2) notify the next of kin or the member’s representative of the amount of the funds and the address to", (.both (.fact "if they are appointed executor or administrator of the member’s estate") (.fact "which they are being sent and tell them they")), .no, "apply for the funds", [], (.fact "apply for the funds"), .review, 99564⟩,
  -- (C) A final accounting of the PNA funds must include any transactions that occurred during the previous three months and for the 30 days following the member’s death.
  ⟨.duty, "A final accounting of the PNA funds", .yes, .no, "include any transactions that occurred during the previous three months and for the 30 days following the member’s death", [], (.fact "include any transactions that occurred during the previous three months and for the 30 days following the member’s death"), .review, 99565⟩,
  -- If there are no PNA funds, the facility is not required to submit the final accounting;
  ⟨.statement, "", .yes, .no, "If there are no PNA funds, the facility is not required to submit the final accounting;", [], (.fact "If there are no PNA funds, the facility is not required to submit the final accounting;"), .nonoperative, 99566⟩,
  -- however, the facility must maintain all member records according to 130 CMR 456.604.
  ⟨.duty, "however, the facility", .yes, .no, "maintain all member records according to 130 CMR 456.604", [], (.fact "maintain all member records according to 130 CMR 456.604"), .review, 99567⟩
]
def art7095p3 : Array Rule := #[
  -- (D) The facility must include with the returned PNA balance and the accounting the following information:
  ⟨.duty, "The facility", .yes, .no, "include with the returned PNA balance and the accounting the following information", [], (.fact "include with the returned PNA balance and the accounting the following information"), .review, 99568⟩,
  -- (1) the member's name and social security number;
  ⟨.statement, "", .yes, .no, "(1) the member's name and social security number;", [], (.fact "(1) the member's name and social security number;"), .nonoperative, 99569⟩,
  -- (2) the member’s date of birth and date of death;
  ⟨.statement, "", .yes, .no, "(2) the member’s date of birth and date of death;", [], (.fact "(2) the member’s date of birth and date of death;"), .nonoperative, 99570⟩,
  -- (3) the name, address, and relationship of the next of kin or the member’s representative;
  ⟨.statement, "", .yes, .no, "(3) the name, address, and relationship of the next of kin or the member’s representative;", [], (.fact "(3) the name, address, and relationship of the next of kin or the member’s representative;"), .nonoperative, 99571⟩,
  -- (4) the name, address, and MassHealth provider number of the facility;
  ⟨.statement, "", .yes, .no, "(4) the name, address, and MassHealth provider number of the facility;", [], (.fact "(4) the name, address, and MassHealth provider number of the facility;"), .nonoperative, 99572⟩,
  -- and (5) the name and address of the funeral director.
  ⟨.statement, "", .yes, .no, "and (5) the name and address of the funeral director.", [], (.fact "and (5) the name and address of the funeral director."), .nonoperative, 99573⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99574⟩,
  -- Program Regulations 4-19 Provider Manual Series (130 CMR 456.600) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-13 02/01/00 456.615: Annual Accounting to the Division of the PNA Balance
  ⟨.statement, "", .yes, .no, "Program Regulations 4-19 Provider Manual Series (130 CMR 456.600) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-13 02/01/00 456.615: Annual Accounting to the Division of the PNA Balance", [], (.fact "Program Regulations 4-19 Provider Manual Series (130 CMR 456.600) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-13 02/01/00 456.615: Annual Accounting to the Division of the PNA Balance"), .nonoperative, 99575⟩,
  -- (A) Annually, at least by each June 1, an accounting must be made to the Division of the balance of each PNA account.
  ⟨.duty, "Annually, at least by each June 1, an accounting", .yes, .no, "be made to the Division of the balance of each PNA account", [], (.fact "be made to the Division of the balance of each PNA account"), .review, 99576⟩,
  -- If the facility is not a trustee for any member’s money, it must report this fact by each June 1 to the Division.
  ⟨.duty, "it", (.fact "If the facility is not a trustee for any member’s money"), .no, "report this fact by each June 1 to the Division", [], (.fact "report this fact by each June 1 to the Division"), .review, 99577⟩,
  -- The accounting to the Division must be submitted on the Statement of MassHealth Member’s Personal Needs Account (PNA-1) and must be dated and signed under the pains and penalty of perjury by the administrator of the facility and mailed to the Division.
  ⟨.duty, "The accounting to the Division", .yes, .no, "be submitted on the Statement of MassHealth Member’s Personal Needs Account (PNA-1) and must be dated and signed under the pains and penalty of perjury by the administrator of the facility and mailed to the Division", [], (.both (.fact "be submitted on the Statement of MassHealth Member’s Personal Needs Account (PNA-1)") (.fact "be dated and signed under the pains and penalty of perjury by the administrator of the facility and mailed to the Division")), .review, 99578⟩,
  -- (B) The accounting must consist of the following:
  ⟨.construction, "The accounting", .yes, .no, "consist of the following", [], (.fact "consist of the following"), .review, 99579⟩,
  -- (1) the member's name; (2) the member's social security number;
  ⟨.statement, "", .yes, .no, "(1) the member's name; (2) the member's social security number;", [], (.fact "(1) the member's name; (2) the member's social security number;"), .nonoperative, 99580⟩,
  -- (3) the amount of petty cash held in the facility for the member;
  ⟨.statement, "", .yes, .no, "(3) the amount of petty cash held in the facility for the member;", [], (.fact "(3) the amount of petty cash held in the facility for the member;"), .nonoperative, 99581⟩,
  -- (4) the balance held in any individual bank account for the member;
  ⟨.statement, "", .yes, .no, "(4) the balance held in any individual bank account for the member;", [], (.fact "(4) the balance held in any individual bank account for the member;"), .nonoperative, 99582⟩,
  -- (5) the balance held in the trustee account for the member;
  ⟨.statement, "", .yes, .no, "(5) the balance held in the trustee account for the member;", [], (.fact "(5) the balance held in the trustee account for the member;"), .nonoperative, 99583⟩,
  -- (6) any other money being held by the facility for the member;
  ⟨.statement, "", .yes, .no, "(6) any other money being held by the facility for the member;", [], (.fact "(6) any other money being held by the facility for the member;"), .nonoperative, 99584⟩,
  -- and (7) if funds are held in an aggregate trustee bank account, then a copy of the bank statement for that account must be submitted with the accounting.
  ⟨.duty, "and (7) then a copy of the bank statement for", (.both (.fact "if funds are held in an aggregate trustee bank account") (.fact "that account")), .no, "be submitted with the accounting", [], (.fact "be submitted with the accounting"), .review, 99585⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99586⟩,
  -- Program Regulations 4-20 Provider Manual Series (130 CMR 456.600) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-13 02/01/00 This page is reserved.
  ⟨.statement, "", .yes, .no, "Program Regulations 4-20 Provider Manual Series (130 CMR 456.600) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-13 02/01/00 This page is reserved.", [], (.fact "Program Regulations 4-20 Provider Manual Series (130 CMR 456.600) Transmittal Letter Date Psychiatric Inpatient Hospital Manual PIH-13 02/01/00 This page is reserved."), .nonoperative, 99587⟩
]
def art7095 : Article := ⟨7095,"130 CMR 425.424",((art7095p0 ++ art7095p1) ++ (art7095p2 ++ art7095p3))⟩

-- 130 CMR 426.401 https://www.mass.gov/regulations/130-CMR-426000-audiologist-services
def art7096p0 : Array Rule := #[
  -- 130 CMR 426.000 governs services provided by audiologists under MassHealth.
  ⟨.scope, "130 CMR 426.000", .yes, .no, "services provided by audiologists under MassHealth", [], (.fact "services provided by audiologists under MassHealth"), .review, 99588⟩,
  -- An independent audiologist who is licensed and certified in accordance with 130 CMR 426.404 and engages in the practice of audiology is eligible to become a provider in MassHealth.
  ⟨.right, "An independent audiologist", (.fact "who is licensed and certified in accordance with 130 CMR 426.404 and engages in the practice of audiology"), .no, "to become a provider in MassHealth", [], (.fact "to become a provider in MassHealth"), .review, 99589⟩,
  -- All audiologists participating in MassHealth must comply with MassHealth regulations, including but not limited to those set forth in 130 CMR 426.000 and 450.000: Administrative and Billing Regulations.
  ⟨.duty, "All audiologists participating in MassHealth", .yes, .no, "comply with MassHealth regulations, including but not limited to those set forth in 130 CMR 426.000 and 450.000: Administrative and Billing Regulations", [], (.fact "comply with MassHealth regulations, including but not limited to those set forth in 130 CMR 426.000 and 450.000: Administrative and Billing Regulations"), .review, 99590⟩
]
def art7096 : Article := ⟨7096,"130 CMR 426.401",art7096p0⟩

-- 130 CMR 426.402 https://www.mass.gov/regulations/130-CMR-426000-audiologist-services
def art7097p0 : Array Rule := #[
  -- The following terms used in 130 CMR 426.000 have the meanings given in 130 CMR 426.402 unless the context clearly requires a different meaning.
  ⟨.statement, "", .yes, .no, "The following terms used in 130 CMR 426.000 have the meanings given in 130 CMR 426.402 unless the context clearly requires a different meaning.", [], (.fact "The following terms used in 130 CMR 426.000 have the meanings given in 130 CMR 426.402 unless the context clearly requires a different meaning."), .nonoperative, 99591⟩,
  -- The reimbursability of services defined in 130 CMR 426.402 is not determined by these definitions, but by application of regulations elsewhere in 130 CMR 426.000 and 450.000: Administrative and Billing Regulations.
  ⟨.statement, "", .yes, .no, "The reimbursability of services defined in 130 CMR 426.402 is not determined by these definitions, but by application of regulations elsewhere in 130 CMR 426.000 and 450.000: Administrative and Billing Regulations.", [], (.fact "The reimbursability of services defined in 130 CMR 426.402 is not determined by these definitions, but by application of regulations elsewhere in 130 CMR 426.000 and 450.000: Administrative and Billing Regulations."), .nonoperative, 99592⟩,
  -- Accessories — those essential items or options on a hearing aid, purchased by an audiologist that are not intrinsic components of the basic hearing-aid unit.
  ⟨.statement, "", .yes, .no, "Accessories — those essential items or options on a hearing aid, purchased by an audiologist that are not intrinsic components of the basic hearing-aid unit.", [], (.fact "Accessories — those essential items or options on a hearing aid, purchased by an audiologist that are not intrinsic components of the basic hearing-aid unit."), .nonoperative, 99593⟩,
  -- Accessories do not include nonessential items such as carrying cases.
  ⟨.exclusion, "Accessories", .yes, .no, "nonessential items such as carrying cases", [], (.fact "nonessential items such as carrying cases"), .review, 99594⟩,
  -- Adjusted Acquisition Cost — the unit price paid to a manufacturer by an audiologist for a hearing aid or accessories, excluding postal-insurance charges.
  ⟨.statement, "", .yes, .no, "Adjusted Acquisition Cost — the unit price paid to a manufacturer by an audiologist for a hearing aid or accessories, excluding postal-insurance charges.", [], (.fact "Adjusted Acquisition Cost — the unit price paid to a manufacturer by an audiologist for a hearing aid or accessories, excluding postal-insurance charges."), .nonoperative, 99595⟩,
  -- The adjusted acquisition cost does not exceed the manufacturer's current catalog price and is verified by a copy of the manufacturer's invoice retained by the audiologist in the member's medical record as described under 130 CMR 426.419.
  ⟨.statement, "", .yes, .no, "The adjusted acquisition cost does not exceed the manufacturer's current catalog price and is verified by a copy of the manufacturer's invoice retained by the audiologist in the member's medical record as described under 130 CMR 426.419.", [], (.fact "The adjusted acquisition cost does not exceed the manufacturer's current catalog price and is verified by a copy of the manufacturer's invoice retained by the audiologist in the member's medical record as described under 130 CMR 426.419."), .nonoperative, 99596⟩,
  -- Audiological Services — these services include, but are not limited to, testing related to the determination of hearing loss, evaluation for hearing aids, prescription for hearing-aid devices, and aural rehabilitation.
  ⟨.inclusion, "Audiological Services — these services", .yes, .no, "but are not limited to, testing related to the determination of hearing loss, evaluation for hearing aids, prescription for hearing-aid devices, and aural rehabilitation", [], (.fact "but are not limited to, testing related to the determination of hearing loss, evaluation for hearing aids, prescription for hearing-aid devices, and aural rehabilitation"), .review, 99597⟩,
  -- Auditory Training — the training of the auditory modality to improve understanding of the speech or language of other speakers.
  ⟨.statement, "", .yes, .no, "Auditory Training — the training of the auditory modality to improve understanding of the speech or language of other speakers.", [], (.fact "Auditory Training — the training of the auditory modality to improve understanding of the speech or language of other speakers."), .nonoperative, 99598⟩,
  -- Auditory training is one of the components of aural rehabilitation.
  ⟨.statement, "", .yes, .no, "Auditory training is one of the components of aural rehabilitation.", [], (.fact "Auditory training is one of the components of aural rehabilitation."), .nonoperative, 99599⟩,
  -- Aural Rehabilitation — therapy, including, but not limited to, speech reading and auditory training, provided by a licensed certified audiologist either in a group or individually.
  ⟨.statement, "", .yes, .no, "Aural Rehabilitation — therapy, including, but not limited to, speech reading and auditory training, provided by a licensed certified audiologist either in a group or individually.", [], (.fact "Aural Rehabilitation — therapy, including, but not limited to, speech reading and auditory training, provided by a licensed certified audiologist either in a group or individually."), .nonoperative, 99600⟩,
  -- Binaural — the type of fitting or hearing aid necessitated by varying degrees of hearing loss in both ears that requires unparalleled amplification via the use of two microphones and two receivers.
  ⟨.statement, "", .yes, .no, "Binaural — the type of fitting or hearing aid necessitated by varying degrees of hearing loss in both ears that requires unparalleled amplification via the use of two microphones and two receivers.", [], (.fact "Binaural — the type of fitting or hearing aid necessitated by varying degrees of hearing loss in both ears that requires unparalleled amplification via the use of two microphones and two receivers."), .nonoperative, 99601⟩,
  -- Binaural Fitting — the fitting of two hearing aids, one to each ear, by the audiologist;
  ⟨.statement, "", .yes, .no, "Binaural Fitting — the fitting of two hearing aids, one to each ear, by the audiologist;", [], (.fact "Binaural Fitting — the fitting of two hearing aids, one to each ear, by the audiologist;"), .nonoperative, 99602⟩,
  -- the fitting to the second ear taking place no later than six months after the fitting to the first ear.
  ⟨.statement, "", .yes, .no, "the fitting to the second ear taking place no later than six months after the fitting to the first ear.", [], (.fact "the fitting to the second ear taking place no later than six months after the fitting to the first ear."), .nonoperative, 99603⟩,
  -- Complete Audiological Evaluation — an evaluation that includes a routine audiological examination (air and bone conduction, spondee thresholds, and word discrimination testing) as recommended by a physician.
  ⟨.inclusion, "Complete Audiological Evaluation — an evaluation", (.fact "that"), .no, "a routine audiological examination (air and bone conduction, spondee thresholds, and word discrimination testing) as recommended by a physician", [], (.fact "a routine audiological examination (air and bone conduction, spondee thresholds, and word discrimination testing) as recommended by a physician"), .review, 99604⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99605⟩,
  -- Program Regulations 4-2 Provider Manual Series (130 CMR 426.000) Transmittal Letter Date Audiologist Manual AUD-17 01/02/15 Date of Service — the date on which the medical service is furnished to a member or, in the case of custom-made goods, the date on which the goods are delivered to a member.
  ⟨.statement, "", .yes, .no, "Program Regulations 4-2 Provider Manual Series (130 CMR 426.000) Transmittal Letter Date Audiologist Manual AUD-17 01/02/15 Date of Service — the date on which the medical service is furnished to a member or, in the case of custom-made goods, the date on which the goods are delivered to a member.", [], (.fact "Program Regulations 4-2 Provider Manual Series (130 CMR 426.000) Transmittal Letter Date Audiologist Manual AUD-17 01/02/15 Date of Service — the date on which the medical service is furnished to a member or, in the case of custom-made goods, the date on which the goods are delivered to a member."), .nonoperative, 99606⟩,
  -- Dispense — the prescription of a hearing aid, its modification, its fitting, orientation to its use, and any adjustments required within the manufacturer's trial warranty period.
  ⟨.statement, "", .yes, .no, "Dispense — the prescription of a hearing aid, its modification, its fitting, orientation to its use, and any adjustments required within the manufacturer's trial warranty period.", [], (.fact "Dispense — the prescription of a hearing aid, its modification, its fitting, orientation to its use, and any adjustments required within the manufacturer's trial warranty period."), .nonoperative, 99607⟩,
  -- Dispensing Fee — a one-time-only fee for dispensing monaural or binaural hearing aids.
  ⟨.statement, "", .yes, .no, "Dispensing Fee — a one-time-only fee for dispensing monaural or binaural hearing aids.", [], (.fact "Dispensing Fee — a one-time-only fee for dispensing monaural or binaural hearing aids."), .nonoperative, 99608⟩,
  -- The fee includes initial programming, fitting, orientation to its use, and any adjustments required during the manufacturer’s trial warranty period.
  ⟨.inclusion, "The fee", .yes, .no, "initial programming, fitting, orientation to its use, and any adjustments required during the manufacturer’s trial warranty period", [], (.fact "initial programming, fitting, orientation to its use, and any adjustments required during the manufacturer’s trial warranty period"), .review, 99609⟩,
  -- Group Session — therapeutic services directed by the audiologist toward more than one patient in a single encounter, using group participation as a treatment technique.
  ⟨.statement, "", .yes, .no, "Group Session — therapeutic services directed by the audiologist toward more than one patient in a single encounter, using group participation as a treatment technique.", [], (.fact "Group Session — therapeutic services directed by the audiologist toward more than one patient in a single encounter, using group participation as a treatment technique."), .nonoperative, 99610⟩,
  -- Hearing Aid — a hearing aid is a small electronic device consisting of a microphone, amplifier and a receiver.
  ⟨.statement, "", .yes, .no, "Hearing Aid — a hearing aid is a small electronic device consisting of a microphone, amplifier and a receiver.", [], (.fact "Hearing Aid — a hearing aid is a small electronic device consisting of a microphone, amplifier and a receiver."), .nonoperative, 99611⟩,
  -- Hearing-Aid Evaluation — a procedure conducted by an audiologist that may include an assessment of the member's response to appropriate tests (real ear measurements or functional gain measurements).
  ⟨.permission, "Hearing-Aid Evaluation — a procedure conducted by an audiologist", (.fact "that"), .no, "include an assessment of the member's response to appropriate tests (real ear measurements or functional gain measurements)", [], (.fact "include an assessment of the member's response to appropriate tests (real ear measurements or functional gain measurements)"), .review, 99612⟩,
  -- Impedance — an evaluation that includes tympanometry, stapedial acoustic reflex testing, and acoustic reflex decay.
  ⟨.inclusion, "Impedance — an evaluation", (.fact "that"), .no, "tympanometry, stapedial acoustic reflex testing, and acoustic reflex decay", [], (.fact "tympanometry, stapedial acoustic reflex testing, and acoustic reflex decay"), .review, 99613⟩,
  -- Independent Audiologist — an audiologist who is licensed in accordance with 130 CMR 426.404 and who is engaged in the practice of audiology through a private practice or self-employment, or both.
  ⟨.statement, "", .yes, .no, "Independent Audiologist — an audiologist who is licensed in accordance with 130 CMR 426.404 and who is engaged in the practice of audiology through a private practice or self-employment, or both.", [], (.fact "Independent Audiologist — an audiologist who is licensed in accordance with 130 CMR 426.404 and who is engaged in the practice of audiology through a private practice or self-employment, or both."), .nonoperative, 99614⟩
]
def art7097p1 : Array Rule := #[
  -- Major Repair — a repair to a hearing aid that must be made at a repair facility other than the audiologist's place of business.
  ⟨.duty, "Major Repair — a repair to a hearing aid", (.fact "that"), (.fact "other than the audiologist's place of business"), "be made at a repair facility", [], (.fact "be made at a repair facility"), .review, 99615⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99616⟩,
  -- Program Regulations 4-3 Provider Manual Series (130 CMR 426.000) Transmittal Letter Date Audiologist Manual AUD-16 03/15/09 Minor Repair — a repair to a hearing aid performed at the audiologist's place of business, such as, but not limited to, the replacement or cleaning of tubing.
  ⟨.statement, "", .yes, .no, "Program Regulations 4-3 Provider Manual Series (130 CMR 426.000) Transmittal Letter Date Audiologist Manual AUD-16 03/15/09 Minor Repair — a repair to a hearing aid performed at the audiologist's place of business, such as, but not limited to, the replacement or cleaning of tubing.", [], (.fact "Program Regulations 4-3 Provider Manual Series (130 CMR 426.000) Transmittal Letter Date Audiologist Manual AUD-16 03/15/09 Minor Repair — a repair to a hearing aid performed at the audiologist's place of business, such as, but not limited to, the replacement or cleaning of tubing."), .nonoperative, 99617⟩,
  -- Monaural Fitting — the fitting of one hearing aid by an audiologist.
  ⟨.statement, "", .yes, .no, "Monaural Fitting — the fitting of one hearing aid by an audiologist.", [], (.fact "Monaural Fitting — the fitting of one hearing aid by an audiologist."), .nonoperative, 99618⟩,
  -- Out-of-Office Visit — treatment provided in a nursing facility or at the member's residence rather than at the audiologist's usual place of business.
  ⟨.statement, "", .yes, .no, "Out-of-Office Visit — treatment provided in a nursing facility or at the member's residence rather than at the audiologist's usual place of business.", [], (.fact "Out-of-Office Visit — treatment provided in a nursing facility or at the member's residence rather than at the audiologist's usual place of business."), .nonoperative, 99619⟩,
  -- Speech Reading — the training of the visual modality to improve the understanding of the speech or language of other speakers.
  ⟨.statement, "", .yes, .no, "Speech Reading — the training of the visual modality to improve the understanding of the speech or language of other speakers.", [], (.fact "Speech Reading — the training of the visual modality to improve the understanding of the speech or language of other speakers."), .nonoperative, 99620⟩,
  -- Speech reading is one of the components of aural rehabilitation.
  ⟨.statement, "", .yes, .no, "Speech reading is one of the components of aural rehabilitation.", [], (.fact "Speech reading is one of the components of aural rehabilitation."), .nonoperative, 99621⟩
]
def art7097 : Article := ⟨7097,"130 CMR 426.402",(art7097p0 ++ art7097p1)⟩

-- 130 CMR 426.403 https://www.mass.gov/regulations/130-CMR-426000-audiologist-services
def art7098p0 : Array Rule := #[
  -- (A) (1) MassHealth Members. The MassHealth agency covers audiological services only when provided to eligible MassHealth members, subject to the restrictions and limitations described in the MassHealth regulations.
  ⟨.scope, "MassHealth Members. The MassHealth agency", (.fact "when provided to eligible MassHealth members, subject to the restrictions and limitations described in the MassHealth regulations"), .no, "audiological services only", [], (.fact "audiological services only"), .review, 99622⟩,
  -- MassHealth regulations at 130 CMR 450.105 specifically state, for each MassHealth coverage type, which services are covered and which members are eligible to receive those services.
  ⟨.right, "MassHealth regulations at 130 CMR 450.105 specifically state, for each MassHealth coverage type", (.fact "which services"), .no, "and which members are eligible to receive those services", [], (.fact "and which members are eligible to receive those services"), .review, 99623⟩,
  -- (2) Recipients of the Emergency Aid to the Elderly, Disabled and Children Program.
  ⟨.statement, "", .yes, .no, "(2) Recipients of the Emergency Aid to the Elderly, Disabled and Children Program.", [], (.fact "(2) Recipients of the Emergency Aid to the Elderly, Disabled and Children Program."), .nonoperative, 99624⟩,
  -- For information on covered services for recipients of the Emergency Aid to the Elderly, Disabled and Children Program, see 130 CMR 450.106.
  ⟨.statement, "", .yes, .no, "For information on covered services for recipients of the Emergency Aid to the Elderly, Disabled and Children Program, see 130 CMR 450.106.", [], (.fact "For information on covered services for recipients of the Emergency Aid to the Elderly, Disabled and Children Program, see 130 CMR 450.106."), .nonoperative, 99625⟩,
  -- (B) For information on verifying member eligibility and coverage type, see 130 CMR 450.107.
  ⟨.statement, "", .yes, .no, "(B) For information on verifying member eligibility and coverage type, see 130 CMR 450.107.", [], (.fact "(B) For information on verifying member eligibility and coverage type, see 130 CMR 450.107."), .nonoperative, 99626⟩
]
def art7098 : Article := ⟨7098,"130 CMR 426.403",art7098p0⟩

-- 130 CMR 426.404 https://www.mass.gov/regulations/130-CMR-426000-audiologist-services
def art7099p0 : Array Rule := #[
  -- (A) In State. The following requirements apply when the audiology practice is located in Massachusetts.
  ⟨.statement, "", .yes, .no, "(A) In State. The following requirements apply when the audiology practice is located in Massachusetts.", [], (.fact "(A) In State. The following requirements apply when the audiology practice is located in Massachusetts."), .nonoperative, 99627⟩,
  -- (1) Independent Audiologist. An independent audiologist engaged in private practice in Massachusetts is eligible to participate in MassHealth only if the individual is licensed as an audiologist by the Commonwealth of Massachusetts, Division of Professional Licensure, Board of Registration in Speech-Language Pathology and Audiology.
  ⟨.right, "Independent Audiologist. An independent audiologist engaged in private practice in Massachusetts", (.fact "only if the individual is licensed as an audiologist by the Commonwealth of Massachusetts, Division of Professional Licensure, Board of Registration in Speech-Language Pathology and Audiology"), .no, "to participate in MassHealth", [], (.fact "to participate in MassHealth"), .review, 99628⟩,
  -- (2) Acute Hospital Outpatient Department, Hospital-Licensed Health Center, or Other Satellite Clinic.
  ⟨.statement, "", .yes, .no, "(2) Acute Hospital Outpatient Department, Hospital-Licensed Health Center, or Other Satellite Clinic.", [], (.fact "(2) Acute Hospital Outpatient Department, Hospital-Licensed Health Center, or Other Satellite Clinic."), .nonoperative, 99629⟩,
  -- An acute hospital’s outpatient department, hospital-licensed health center, or other satellite clinic that participates in MassHealth pursuant to the Executive Office of Health and Human Services (EOHHS) Acute Hospital Request for Applications (RFA) and contract is eligible to provide services designated as hearing aid services in Subchapter 6 of the MassHealth Audiologist Manual for providers under 130 CMR 426.000.
  ⟨.statement, "", .yes, .no, "An acute hospital’s outpatient department, hospital-licensed health center, or other satellite clinic that participates in MassHealth pursuant to the Executive Office of Health and Human Services (EOHHS) Acute Hospital Request for Applications (RFA) and contract is eligible to provide services designated as hearing aid services in Subchapter 6 of the MassHealth Audiologist Manual for providers under 130 CMR 426.000.", [], (.fact "An acute hospital’s outpatient department, hospital-licensed health center, or other satellite clinic that participates in MassHealth pursuant to the Executive Office of Health and Human Services (EOHHS) Acute Hospital Request for Applications (RFA) and contract is eligible to provide services designated as hearing aid services in Subchapter 6 of the MassHealth Audiologist Manual for providers under 130 CMR 426.000."), .nonoperative, 99630⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99631⟩,
  -- Program Regulations 4-4 Provider Manual Series (130 CMR 426.000) Transmittal Letter Date Audiologist Manual AUD-16 03/15/09
  ⟨.statement, "", .yes, .no, "Program Regulations 4-4 Provider Manual Series (130 CMR 426.000) Transmittal Letter Date Audiologist Manual AUD-16 03/15/09", [], (.fact "Program Regulations 4-4 Provider Manual Series (130 CMR 426.000) Transmittal Letter Date Audiologist Manual AUD-16 03/15/09"), .nonoperative, 99632⟩,
  -- (B) Out of State. To participate in MassHealth, an independent audiologist practicing outside of Massachusetts must:
  ⟨.duty, "Out of State. To participate in MassHealth, an independent audiologist practicing outside of Massachusetts", .yes, .no, "(B) Out of State. To participate in MassHealth, an independent audiologist practicing outside of Massachusetts must:", [], (.fact "(B) Out of State. To participate in MassHealth, an independent audiologist practicing outside of Massachusetts must:"), .review, 99633⟩,
  -- (1) participate in the Title XIX medical assistance program in the audiologist’s own state;
  ⟨.statement, "", .yes, .no, "(1) participate in the Title XIX medical assistance program in the audiologist’s own state;", [], (.fact "(1) participate in the Title XIX medical assistance program in the audiologist’s own state;"), .nonoperative, 99634⟩,
  -- (2) in a state that licenses independent audiologists, be licensed by the appropriate licensing agency in its own state;
  ⟨.statement, "", .yes, .no, "(2) in a state that licenses independent audiologists, be licensed by the appropriate licensing agency in its own state;", [], (.fact "(2) in a state that licenses independent audiologists, be licensed by the appropriate licensing agency in its own state;"), .nonoperative, 99635⟩,
  -- and (3) possess a Certificate of Clinical Competence in Audiology (CCC-A) issued by the American Speech-Language-Hearing Association (ASHA), if any of the following conditions apply:
  ⟨.statement, "", .yes, .no, "and (3) possess a Certificate of Clinical Competence in Audiology (CCC-A) issued by the American Speech-Language-Hearing Association (ASHA), if any of the following conditions apply:", [], (.fact "and (3) possess a Certificate of Clinical Competence in Audiology (CCC-A) issued by the American Speech-Language-Hearing Association (ASHA), if any of the following conditions apply:"), .nonoperative, 99636⟩,
  -- (a) the audiologist’s own state does not license independent audiologists;
  ⟨.statement, "", .yes, .no, "(a) the audiologist’s own state does not license independent audiologists;", [], (.fact "(a) the audiologist’s own state does not license independent audiologists;"), .nonoperative, 99637⟩,
  -- (b) the audiologist’s own state does license independent audiologists, but such licensure is not in full compliance with minimum state licensure requirements, specified in 42 CFR 440.110(3);
  ⟨.statement, "", .yes, .no, "(b) the audiologist’s own state does license independent audiologists, but such licensure is not in full compliance with minimum state licensure requirements, specified in 42 CFR 440.110(3);", [], (.fact "(b) the audiologist’s own state does license independent audiologists, but such licensure is not in full compliance with minimum state licensure requirements, specified in 42 CFR 440.110(3);"), .nonoperative, 99638⟩,
  -- or (c) the audiologist’s own state does license independent audiologists, but such licensure does not, at minimum, meet the academic and clinical requirements of the CCC-A.
  ⟨.statement, "", .yes, .no, "or (c) the audiologist’s own state does license independent audiologists, but such licensure does not, at minimum, meet the academic and clinical requirements of the CCC-A.", [], (.fact "or (c) the audiologist’s own state does license independent audiologists, but such licensure does not, at minimum, meet the academic and clinical requirements of the CCC-A."), .nonoperative, 99639⟩
]
def art7099 : Article := ⟨7099,"130 CMR 426.404",art7099p0⟩

-- 130 CMR 426.405 https://www.mass.gov/regulations/130-CMR-426000-audiologist-services
def art7100p0 : Array Rule := #[
  -- The MassHealth agency pays out-of-state audiologists in accordance with 130 CMR 450.109.
  ⟨.statement, "", .yes, .no, "The MassHealth agency pays out-of-state audiologists in accordance with 130 CMR 450.109.", [], (.fact "The MassHealth agency pays out-of-state audiologists in accordance with 130 CMR 450.109."), .nonoperative, 99640⟩
]
def art7100 : Article := ⟨7100,"130 CMR 426.405",art7100p0⟩

-- 130 CMR 426.406 https://www.mass.gov/regulations/130-CMR-426000-audiologist-services
def art7101p0 : Array Rule := #[
  -- The MassHealth agency pays the lower of the following for audiological services, hearing aids, and related services:
  ⟨.statement, "", .yes, .no, "The MassHealth agency pays the lower of the following for audiological services, hearing aids, and related services:", [], (.fact "The MassHealth agency pays the lower of the following for audiological services, hearing aids, and related services:"), .nonoperative, 99641⟩,
  -- (A) the audiologist's usual and customary fee;
  ⟨.statement, "", .yes, .no, "(A) the audiologist's usual and customary fee;", [], (.fact "(A) the audiologist's usual and customary fee;"), .nonoperative, 99642⟩,
  -- or (B) the maximum fee listed in the applicable fee schedule of the Massachusetts Division of Health Care Finance and Policy.
  ⟨.statement, "", .yes, .no, "or (B) the maximum fee listed in the applicable fee schedule of the Massachusetts Division of Health Care Finance and Policy.", [], (.fact "or (B) the maximum fee listed in the applicable fee schedule of the Massachusetts Division of Health Care Finance and Policy."), .nonoperative, 99643⟩
]
def art7101 : Article := ⟨7101,"130 CMR 426.406",art7101p0⟩

-- 130 CMR 426.407 https://www.mass.gov/regulations/130-CMR-426000-audiologist-services
def art7102p0 : Array Rule := #[
  -- Services designated "I.C." in the list of service codes and descriptions in Subchapter 6 of the Audiologist Manual are given individual consideration by the MassHealth agency to determine the amount of payment to be made to the audiologist.
  ⟨.statement, "", .yes, .no, "Services designated \"I.C.\" in the list of service codes and descriptions in Subchapter 6 of the Audiologist Manual are given individual consideration by the MassHealth agency to determine the amount of payment to be made to the audiologist.", [], (.fact "Services designated \"I.C.\" in the list of service codes and descriptions in Subchapter 6 of the Audiologist Manual are given individual consideration by the MassHealth agency to determine the amount of payment to be made to the audiologist."), .nonoperative, 99644⟩,
  -- The MassHealth agency determines the amount of payment using the following criteria:
  ⟨.statement, "", .yes, .no, "The MassHealth agency determines the amount of payment using the following criteria:", [], (.fact "The MassHealth agency determines the amount of payment using the following criteria:"), .nonoperative, 99645⟩,
  -- (A) the time required to perform the procedure;
  ⟨.statement, "", .yes, .no, "(A) the time required to perform the procedure;", [], (.fact "(A) the time required to perform the procedure;"), .nonoperative, 99646⟩,
  -- (B) the degree of skill required to perform the procedure;
  ⟨.statement, "", .yes, .no, "(B) the degree of skill required to perform the procedure;", [], (.fact "(B) the degree of skill required to perform the procedure;"), .nonoperative, 99647⟩,
  -- (C) the severity or complexity of the member's hearing disorder or disability;
  ⟨.statement, "", .yes, .no, "(C) the severity or complexity of the member's hearing disorder or disability;", [], (.fact "(C) the severity or complexity of the member's hearing disorder or disability;"), .nonoperative, 99648⟩,
  -- (D) the policies, procedures, and practices of other third-party purchasers of health care;
  ⟨.statement, "", .yes, .no, "(D) the policies, procedures, and practices of other third-party purchasers of health care;", [], (.fact "(D) the policies, procedures, and practices of other third-party purchasers of health care;"), .nonoperative, 99649⟩,
  -- and (E) the reasonable and customary practices of audiologists.
  ⟨.statement, "", .yes, .no, "and (E) the reasonable and customary practices of audiologists.", [], (.fact "and (E) the reasonable and customary practices of audiologists."), .nonoperative, 99650⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99651⟩,
  -- Program Regulations 4-5 Provider Manual Series (130 CMR 426.000) Transmittal Letter Date Audiologist Manual AUD-17 01/02/15
  ⟨.statement, "", .yes, .no, "Program Regulations 4-5 Provider Manual Series (130 CMR 426.000) Transmittal Letter Date Audiologist Manual AUD-17 01/02/15", [], (.fact "Program Regulations 4-5 Provider Manual Series (130 CMR 426.000) Transmittal Letter Date Audiologist Manual AUD-17 01/02/15"), .nonoperative, 99652⟩
]
def art7102 : Article := ⟨7102,"130 CMR 426.407",art7102p0⟩

-- 130 CMR 426.408 https://www.mass.gov/regulations/130-CMR-426000-audiologist-services
def art7103p0 : Array Rule := #[
  -- Services designated "P.A." in the list of service codes and descriptions in Subchapter 6 of the Audiologist Manual require prior authorization from the MassHealth agency.
  ⟨.statement, "", .yes, .no, "Services designated \"P.A.\" in the list of service codes and descriptions in Subchapter 6 of the Audiologist Manual require prior authorization from the MassHealth agency.", [], (.fact "Services designated \"P.A.\" in the list of service codes and descriptions in Subchapter 6 of the Audiologist Manual require prior authorization from the MassHealth agency."), .nonoperative, 99653⟩,
  -- (A) The MassHealth agency requires prior authorization for
  ⟨.statement, "", .yes, .no, "(A) The MassHealth agency requires prior authorization for", [], (.fact "(A) The MassHealth agency requires prior authorization for"), .nonoperative, 99654⟩,
  -- (1) any hearing aid that costs more than the amount indicated in the applicable service description in Subchapter 6 of the Audiologist Manual;
  ⟨.statement, "", .yes, .no, "(1) any hearing aid that costs more than the amount indicated in the applicable service description in Subchapter 6 of the Audiologist Manual;", [], (.fact "(1) any hearing aid that costs more than the amount indicated in the applicable service description in Subchapter 6 of the Audiologist Manual;"), .nonoperative, 99655⟩,
  -- (2) the replacement of a hearing aid, regardless of the cost of the hearing aid, due to
  ⟨.statement, "", .yes, .no, "(2) the replacement of a hearing aid, regardless of the cost of the hearing aid, due to", [], (.fact "(2) the replacement of a hearing aid, regardless of the cost of the hearing aid, due to"), .nonoperative, 99656⟩,
  -- (a) a medical change; (b) loss of the hearing aid;
  ⟨.statement, "", .yes, .no, "(a) a medical change; (b) loss of the hearing aid;", [], (.fact "(a) a medical change; (b) loss of the hearing aid;"), .nonoperative, 99657⟩,
  -- or (c) damage beyond repair to the hearing aid;
  ⟨.statement, "", .yes, .no, "or (c) damage beyond repair to the hearing aid;", [], (.fact "or (c) damage beyond repair to the hearing aid;"), .nonoperative, 99658⟩,
  -- (3) certain hearing aid related services as specified in Subchapter 6 of the Audiologist Manual;
  ⟨.statement, "", .yes, .no, "(3) certain hearing aid related services as specified in Subchapter 6 of the Audiologist Manual;", [], (.fact "(3) certain hearing aid related services as specified in Subchapter 6 of the Audiologist Manual;"), .nonoperative, 99659⟩,
  -- and (4) any replacement of cochlear implant external components.
  ⟨.statement, "", .yes, .no, "and (4) any replacement of cochlear implant external components.", [], (.fact "and (4) any replacement of cochlear implant external components."), .nonoperative, 99660⟩,
  -- (B) The MassHealth agency requires the following documents from the provider requesting prior authorization for replacement of hearing aids, or certain hearing aid related services, as applicable:
  ⟨.statement, "", .yes, .no, "(B) The MassHealth agency requires the following documents from the provider requesting prior authorization for replacement of hearing aids, or certain hearing aid related services, as applicable:", [], (.fact "(B) The MassHealth agency requires the following documents from the provider requesting prior authorization for replacement of hearing aids, or certain hearing aid related services, as applicable:"), .nonoperative, 99661⟩,
  -- (1) the audiological evaluation required under 130 CMR 426.414(A);
  ⟨.statement, "", .yes, .no, "(1) the audiological evaluation required under 130 CMR 426.414(A);", [], (.fact "(1) the audiological evaluation required under 130 CMR 426.414(A);"), .nonoperative, 99662⟩,
  -- (2) the previous audiological evaluation if the replacement hearing aid is needed because of a medical change;
  ⟨.statement, "", .yes, .no, "(2) the previous audiological evaluation if the replacement hearing aid is needed because of a medical change;", [], (.fact "(2) the previous audiological evaluation if the replacement hearing aid is needed because of a medical change;"), .nonoperative, 99663⟩,
  -- (3) a comprehensive report that justifies the medical necessity for the hearing aid;
  ⟨.statement, "", .yes, .no, "(3) a comprehensive report that justifies the medical necessity for the hearing aid;", [], (.fact "(3) a comprehensive report that justifies the medical necessity for the hearing aid;"), .nonoperative, 99664⟩,
  -- (4) a statement of the circumstances of the loss or destruction of the hearing aid (where applicable);
  ⟨.statement, "", .yes, .no, "(4) a statement of the circumstances of the loss or destruction of the hearing aid (where applicable);", [], (.fact "(4) a statement of the circumstances of the loss or destruction of the hearing aid (where applicable);"), .nonoperative, 99665⟩,
  -- (5) the medical clearance required under 130 CMR 426.414(B);
  ⟨.statement, "", .yes, .no, "(5) the medical clearance required under 130 CMR 426.414(B);", [], (.fact "(5) the medical clearance required under 130 CMR 426.414(B);"), .nonoperative, 99666⟩,
  -- and (6) an itemized estimate of the anticipated cost of the hearing aid.
  ⟨.statement, "", .yes, .no, "and (6) an itemized estimate of the anticipated cost of the hearing aid.", [], (.fact "and (6) an itemized estimate of the anticipated cost of the hearing aid."), .nonoperative, 99667⟩,
  -- (C) The MassHealth agency requires the following documents from the provider requesting prior authorization for the replacement of a cochlear implant processor:
  ⟨.statement, "", .yes, .no, "(C) The MassHealth agency requires the following documents from the provider requesting prior authorization for the replacement of a cochlear implant processor:", [], (.fact "(C) The MassHealth agency requires the following documents from the provider requesting prior authorization for the replacement of a cochlear implant processor:"), .nonoperative, 99668⟩,
  -- (1) a comprehensive report that justifies the medical necessity.
  ⟨.statement, "", .yes, .no, "(1) a comprehensive report that justifies the medical necessity.", [], (.fact "(1) a comprehensive report that justifies the medical necessity."), .nonoperative, 99669⟩,
  -- The report must be within six months prior to the date of service and must include the following:
  ⟨.duty, "The report", .yes, .no, "be within six months prior to the date of service and must include the following", [⟨"within six months",.le,6,1,"month"⟩], (.both (.fact "be within six months prior to the date of service") (.fact "include the following")), .review, 99670⟩,
  -- (a) a description and status of the member’s current equipment;
  ⟨.statement, "", .yes, .no, "(a) a description and status of the member’s current equipment;", [], (.fact "(a) a description and status of the member’s current equipment;"), .nonoperative, 99671⟩,
  -- (b) documentation of the current processor’s obsolescence;
  ⟨.statement, "", .yes, .no, "(b) documentation of the current processor’s obsolescence;", [], (.fact "(b) documentation of the current processor’s obsolescence;"), .nonoperative, 99672⟩,
  -- (c) member’s current sound field results and speech testing results utilizing the member’s current cochlear implant processor;
  ⟨.statement, "", .yes, .no, "(c) member’s current sound field results and speech testing results utilizing the member’s current cochlear implant processor;", [], (.fact "(c) member’s current sound field results and speech testing results utilizing the member’s current cochlear implant processor;"), .nonoperative, 99673⟩,
  -- and (d) invoice stating cost of equipment requested.
  ⟨.statement, "", .yes, .no, "and (d) invoice stating cost of equipment requested.", [], (.fact "and (d) invoice stating cost of equipment requested."), .nonoperative, 99674⟩,
  -- (2) In the case of loss of a processor, a description of the circumstances regarding the loss, an invoice stating cost of equipment requested, and a list of the member’s current equipment.
  ⟨.statement, "", .yes, .no, "(2) In the case of loss of a processor, a description of the circumstances regarding the loss, an invoice stating cost of equipment requested, and a list of the member’s current equipment.", [], (.fact "(2) In the case of loss of a processor, a description of the circumstances regarding the loss, an invoice stating cost of equipment requested, and a list of the member’s current equipment."), .nonoperative, 99675⟩,
  -- (D) All prior-authorization requests must be submitted in accordance with the administrative and billing instructions in Subchapter 5 of the Audiologist Manual.
  ⟨.duty, "All prior-authorization requests", .yes, .no, "be submitted in accordance with the administrative and billing instructions in Subchapter 5 of the Audiologist Manual", [], (.fact "be submitted in accordance with the administrative and billing instructions in Subchapter 5 of the Audiologist Manual"), .review, 99676⟩
]
def art7103p1 : Array Rule := #[
  -- Prior authorization determines only the medical necessity of the authorized service and does not establish or waive any other prerequisites for payment such as member eligibility or resort to health insurance payment.
  ⟨.statement, "", .yes, .no, "Prior authorization determines only the medical necessity of the authorized service and does not establish or waive any other prerequisites for payment such as member eligibility or resort to health insurance payment.", [], (.fact "Prior authorization determines only the medical necessity of the authorized service and does not establish or waive any other prerequisites for payment such as member eligibility or resort to health insurance payment."), .nonoperative, 99677⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99678⟩,
  -- Program Regulations 4-6 Provider Manual Series (130 CMR 426.000) Transmittal Letter Date Audiologist Manual AUD-17 01/02/15
  ⟨.statement, "", .yes, .no, "Program Regulations 4-6 Provider Manual Series (130 CMR 426.000) Transmittal Letter Date Audiologist Manual AUD-17 01/02/15", [], (.fact "Program Regulations 4-6 Provider Manual Series (130 CMR 426.000) Transmittal Letter Date Audiologist Manual AUD-17 01/02/15"), .nonoperative, 99679⟩
]
def art7103 : Article := ⟨7103,"130 CMR 426.408",(art7103p0 ++ art7103p1)⟩

-- 130 CMR 426.409 https://www.mass.gov/regulations/130-CMR-426000-audiologist-services
def art7104p0 : Array Rule := #[
  -- Some procedures are commonly carried out as an integral part of a total service, and as such do not warrant a separate identification.
  ⟨.statement, "", .yes, .no, "Some procedures are commonly carried out as an integral part of a total service, and as such do not warrant a separate identification.", [], (.fact "Some procedures are commonly carried out as an integral part of a total service, and as such do not warrant a separate identification."), .nonoperative, 99680⟩,
  -- When, however, such a procedure is performed independently of, and is not immediately related to, other services, it is designated as a "separate procedure" or "S.P." in the list of service codes and descriptions in Subchapter 6 of the Audiologist Manual.
  ⟨.statement, "", .yes, .no, "When, however, such a procedure is performed independently of, and is not immediately related to, other services, it is designated as a \"separate procedure\" or \"S.P.\" in the list of service codes and descriptions in Subchapter 6 of the Audiologist Manual.", [], (.fact "When, however, such a procedure is performed independently of, and is not immediately related to, other services, it is designated as a \"separate procedure\" or \"S.P.\" in the list of service codes and descriptions in Subchapter 6 of the Audiologist Manual."), .nonoperative, 99681⟩,
  -- Thus, when a procedure is performed alone for a specific purpose, it must be considered a separate procedure.
  ⟨.construction, "Thus, it", (.fact "when a procedure is performed alone for a specific purpose"), .no, "be considered a separate procedure", [], (.fact "be considered a separate procedure"), .review, 99682⟩
]
def art7104 : Article := ⟨7104,"130 CMR 426.409",art7104p0⟩

-- 130 CMR 426.410 https://www.mass.gov/regulations/130-CMR-426000-audiologist-services
def art7105p0 : Array Rule := #[
  -- The MassHealth agency pays for all medically necessary audiologist services for EPSDT- eligible members in accordance with 130 CMR 450.140: Early and Periodic Screening, Diagnosis and Treatment (EPSDT) Services: Introduction, without regard to service limitations described in 130 CMR 426.000, and with prior authorization.
  ⟨.right, "The MassHealth agency", .yes, .no, "for all medically necessary audiologist services for EPSDT- eligible members in accordance with 130 CMR 450.140: Early and Periodic Screening, Diagnosis and Treatment (EPSDT) Services: Introduction, without regard to service limitations described in 130 CMR 426.000, and with prior authorization", [], (.fact "for all medically necessary audiologist services for EPSDT- eligible members in accordance with 130 CMR 450.140: Early and Periodic Screening, Diagnosis and Treatment (EPSDT) Services: Introduction, without regard to service limitations described in 130 CMR 426.000, and with prior authorization"), .review, 99683⟩,
  -- (130 CMR 426.411 through 426.413 Reserved)
  ⟨.statement, "", .yes, .no, "(130 CMR 426.411 through 426.413 Reserved)", [], (.fact "(130 CMR 426.411 through 426.413 Reserved)"), .nonoperative, 99684⟩
]
def art7105 : Article := ⟨7105,"130 CMR 426.410",art7105p0⟩

-- 130 CMR 426.414 https://www.mass.gov/regulations/130-CMR-426000-audiologist-services
def art7106p0 : Array Rule := #[
  -- An audiologist may dispense a hearing aid only after receiving the following documentation.
  ⟨.permission, "An audiologist", .yes, .no, "dispense a hearing aid only after receiving the following documentation", [], (.fact "dispense a hearing aid only after receiving the following documentation"), .review, 99685⟩,
  -- (A) Complete Audiological Evaluation.
  ⟨.statement, "", .yes, .no, "(A) Complete Audiological Evaluation.", [], (.fact "(A) Complete Audiological Evaluation."), .nonoperative, 99686⟩,
  -- A complete audiological evaluation includes air and bone conduction, spondee thresholds, and word discrimination testing.
  ⟨.inclusion, "A complete audiological evaluation", .yes, .no, "air and bone conduction, spondee thresholds, and word discrimination testing", [], (.fact "air and bone conduction, spondee thresholds, and word discrimination testing"), .review, 99687⟩,
  -- (1) The audiologist must have personally completed or received a complete audiological evaluation performed by one of the following:
  ⟨.duty, "The audiologist", .yes, .no, "have personally completed or received a complete audiological evaluation performed by one of the following", [], (.fact "have personally completed or received a complete audiological evaluation performed by one of the following"), .review, 99688⟩,
  -- (a) an independent audiologist who personally performed and completed the audiological evaluation;
  ⟨.statement, "", .yes, .no, "(a) an independent audiologist who personally performed and completed the audiological evaluation;", [], (.fact "(a) an independent audiologist who personally performed and completed the audiological evaluation;"), .nonoperative, 99689⟩,
  -- (b) a licensed audiologist who is employed at a speech and hearing clinic and who personally performed and completed the audiological evaluation;
  ⟨.statement, "", .yes, .no, "(b) a licensed audiologist who is employed at a speech and hearing clinic and who personally performed and completed the audiological evaluation;", [], (.fact "(b) a licensed audiologist who is employed at a speech and hearing clinic and who personally performed and completed the audiological evaluation;"), .nonoperative, 99690⟩,
  -- or (c) a licensed audiologist who is employed by a physician, or by an acute hospital’s outpatient department, hospital-licensed health center, or other satellite clinic.
  ⟨.statement, "", .yes, .no, "or (c) a licensed audiologist who is employed by a physician, or by an acute hospital’s outpatient department, hospital-licensed health center, or other satellite clinic.", [], (.fact "or (c) a licensed audiologist who is employed by a physician, or by an acute hospital’s outpatient department, hospital-licensed health center, or other satellite clinic."), .nonoperative, 99691⟩,
  -- (2) Audiological evaluations for members under age 18 must be performed by a licensed audiologist pursuant to M.G.L. c. 93 §§ 71 and 72.
  ⟨.duty, "Audiological evaluations for members under age 18", .yes, .no, "be performed by a licensed audiologist pursuant to M.G.L. c. 93 §§ 71 and 72", [], (.fact "be performed by a licensed audiologist pursuant to M.G.L. c. 93 §§ 71 and 72"), .review, 99692⟩,
  -- For members aged 18 or older, the audiological evaluation may also be performed by a licensed hearing instrument specialist.
  ⟨.permission, "For members aged 18 or older, the audiological evaluation", .yes, .no, "also be performed by a licensed hearing instrument specialist", [], (.fact "also be performed by a licensed hearing instrument specialist"), .draft, 99693⟩,
  -- Hearing testing performed by a hearing instrument specialist must meet the requirements of the Massachusetts Rules and Regulations Governing Hearing Instrument Specialists of the Division of Professional Licensure at 265 CMR 2.00 through 10.00.
  ⟨.duty, "Hearing testing performed by a hearing instrument specialist", .yes, .no, "meet the requirements of the Massachusetts Rules and Regulations Governing Hearing Instrument Specialists of the Division of Professional Licensure at 265 CMR 2.00 through 10.00", [], (.fact "meet the requirements of the Massachusetts Rules and Regulations Governing Hearing Instrument Specialists of the Division of Professional Licensure at 265 CMR 2.00 through 10.00"), .review, 99694⟩,
  -- (3) This evaluation must contain the following information:
  ⟨.duty, "This evaluation", .yes, .no, "contain the following information", [], (.fact "contain the following information"), .review, 99695⟩,
  -- (a) the date of the evaluation; (b) a written summary of findings and impressions, which must include a favorable prognosis for hearing aid use and an assurance that no physiological causes exist that would make the member unable to use a hearing aid;
  ⟨.duty, "the date of the evaluation; (b) a written summary of findings and impressions", (.fact "which"), .no, "include a favorable prognosis for hearing aid use and an assurance that no physiological causes exist that would make the member unable to use a hearing aid", [], (.fact "include a favorable prognosis for hearing aid use and an assurance that no physiological causes exist that would make the member unable to use a hearing aid"), .review, 99696⟩,
  -- (c) the recommended hearing aid make and model;
  ⟨.statement, "", .yes, .no, "(c) the recommended hearing aid make and model;", [], (.fact "(c) the recommended hearing aid make and model;"), .nonoperative, 99697⟩,
  -- (d) whether or not the amplification should be monaural (and if so, for which ear) or binaural;
  ⟨.procedure, "whether or not the amplification", (.fact "if so, for which ear) or binaural"), .no, "be monaural (and", [], (.fact "be monaural (and"), .review, 99698⟩,
  -- and (e) the signature of the audiologist or hearing instrument specialist who performed the evaluation, including the individual’s name and credentials printed clearly and legibly next to the signature.
  ⟨.statement, "", .yes, .no, "and (e) the signature of the audiologist or hearing instrument specialist who performed the evaluation, including the individual’s name and credentials printed clearly and legibly next to the signature.", [], (.fact "and (e) the signature of the audiologist or hearing instrument specialist who performed the evaluation, including the individual’s name and credentials printed clearly and legibly next to the signature."), .nonoperative, 99699⟩,
  -- (4) The evaluation must have been performed no more than six months before the dispensing date of the hearing aid.
  ⟨.duty, "The evaluation", .yes, .no, "have been performed no more than six months before the dispensing date of the hearing aid", [⟨"no more than six months",.le,6,1,"month"⟩], (.fact "have been performed no more than six months before the dispensing date of the hearing aid"), .review, 99700⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99701⟩,
  -- Program Regulations 4-7 Provider Manual Series (130 CMR 426.000) Transmittal Letter Date Audiologist Manual AUD-17 01/02/15
  ⟨.statement, "", .yes, .no, "Program Regulations 4-7 Provider Manual Series (130 CMR 426.000) Transmittal Letter Date Audiologist Manual AUD-17 01/02/15", [], (.fact "Program Regulations 4-7 Provider Manual Series (130 CMR 426.000) Transmittal Letter Date Audiologist Manual AUD-17 01/02/15"), .nonoperative, 99702⟩,
  -- (5) The make, model, and specifications such as maximum output, frequency response configuration, and any other special requirements of the hearing aid dispensed must be the same as or comparable to that recommended in the audiological evaluation.
  ⟨.construction, "The make, model, and specifications such as maximum output, frequency response configuration, and any other special requirements of the hearing aid dispensed", .yes, .no, "be the same as or comparable to that recommended in the audiological evaluation", [], (.fact "be the same as or comparable to that recommended in the audiological evaluation"), .review, 99703⟩,
  -- (B) Medical Clearance. The audiologist must have received and must maintain in the member’s medical record pursuant to 130 CMR 426.419(B) a medical clearance from a physician that meets the following conditions:
  ⟨.duty, "Medical Clearance. The audiologist", .yes, .no, "have received and must maintain in the member’s medical record pursuant to 130 CMR 426.419(B) a medical clearance from a physician that meets the following conditions", [], (.both (.fact "have received") (.fact "maintain in the member’s medical record pursuant to 130 CMR 426.419(B) a medical clearance from a physician that meets the following conditions")), .review, 99704⟩,
  -- (1) the medical clearance must state that the member is a candidate for and has no medical conditions that would contraindicate the use of a hearing aid;
  ⟨.duty, "the medical clearance", .yes, .no, "state that the member is a candidate for and has no medical conditions that would contraindicate the use of a hearing aid", [], (.fact "state that the member is a candidate for and has no medical conditions that would contraindicate the use of a hearing aid"), .review, 99705⟩,
  -- (2) the medical examination by the physician must have been performed no more than six months before the dispensing date of the hearing aid;
  ⟨.duty, "the medical examination by the physician", .yes, .no, "have been performed no more than six months before the dispensing date of the hearing aid", [⟨"no more than six months",.le,6,1,"month"⟩], (.fact "have been performed no more than six months before the dispensing date of the hearing aid"), .review, 99706⟩,
  -- (3) the medical clearance must be signed by the physician.
  ⟨.duty, "the medical clearance", .yes, .no, "be signed by the physician", [], (.fact "be signed by the physician"), .review, 99707⟩,
  -- If the medical clearance is not printed on the physician’s letterhead, the physician’s name and credentials must also be printed clearly and legibly on the medical clearance;
  ⟨.duty, "the physician’s name and credentials", (.fact "If the medical clearance is not printed on the physician’s letterhead"), .no, "also be printed clearly and legibly on the medical clearance", [], (.fact "also be printed clearly and legibly on the medical clearance"), .review, 99708⟩
]
def art7106p1 : Array Rule := #[
  -- and (4) the medical clearance must include the date of the medical clearance, identify which ears are cleared, and indicate whether or not the member, at the time of the medical examination, currently owns or uses a hearing aid for the designated ear.
  ⟨.duty, "and (4) the medical clearance", .yes, .no, "include the date of the medical clearance, identify which ears are cleared, and indicate whether or not the member, at the time of the medical examination, currently owns or uses a hearing aid for the designated ear", [], (.fact "include the date of the medical clearance, identify which ears are cleared, and indicate whether or not the member, at the time of the medical examination, currently owns or uses a hearing aid for the designated ear"), .review, 99709⟩
]
def art7106 : Article := ⟨7106,"130 CMR 426.414",(art7106p0 ++ art7106p1)⟩

-- 130 CMR 426.415 https://www.mass.gov/regulations/130-CMR-426000-audiologist-services
def art7107p0 : Array Rule := #[
  -- All claims must be submitted in accordance with the administrative and billing instructions in Subchapter 5 of the Audiologist Manual.
  ⟨.duty, "All claims", .yes, .no, "be submitted in accordance with the administrative and billing instructions in Subchapter 5 of the Audiologist Manual", [], (.fact "be submitted in accordance with the administrative and billing instructions in Subchapter 5 of the Audiologist Manual"), .review, 99710⟩
]
def art7107 : Article := ⟨7107,"130 CMR 426.415",art7107p0⟩

-- 130 CMR 426.416 https://www.mass.gov/regulations/130-CMR-426000-audiologist-services
def art7108p0 : Array Rule := #[
  -- (A) Complete Audiological Evaluation.
  ⟨.statement, "", .yes, .no, "(A) Complete Audiological Evaluation.", [], (.fact "(A) Complete Audiological Evaluation."), .nonoperative, 99711⟩,
  -- (1) Payment for a complete audiological evaluation will be made only if the evaluation is recommended by a physician.
  ⟨.procedure, "Payment for a complete audiological evaluation", (.fact "only if the evaluation is recommended by a physician"), .no, "be made", [], (.fact "be made"), .review, 99712⟩,
  -- (2) Two Audiologists. The MassHealth agency will pay for two audiologists working together to perform an evaluation of an individual member under those circumstances where the knowledge, skills, and experience of the primary audiologist have identified a need for a second audiologist to aid in completing the initial test battery, such as for the testing of very young children or those with other pertinent developmental, physical, cognitive, or maturational factors.
  ⟨.procedure, "Two Audiologists. The MassHealth agency", (.fact "where the knowledge, skills, and experience of the primary audiologist have identified a need for a second audiologist to aid in completing the initial test battery, such as for the testing of very young children or those with other pertinent developmental, physical, cognitive, or maturational factors"), .no, "pay for two audiologists working together to perform an evaluation of an individual member under those circumstances", [], (.fact "pay for two audiologists working together to perform an evaluation of an individual member under those circumstances"), .review, 99713⟩,
  -- Circumstances warranting the services of two audiologists must be fully documented in the member’s medical record.
  ⟨.duty, "Circumstances warranting the services of two audiologists", .yes, .no, "be fully documented in the member’s medical record", [], (.fact "be fully documented in the member’s medical record"), .review, 99714⟩,
  -- To receive full payment, both audiologists must use the appropriate service code and modifier combination listed in Subchapter 6 of the Audiologist Manual.
  ⟨.duty, "To receive full payment, both audiologists", .yes, .no, "use the appropriate service code and modifier combination listed in Subchapter 6 of the Audiologist Manual", [], (.fact "use the appropriate service code and modifier combination listed in Subchapter 6 of the Audiologist Manual"), .review, 99715⟩,
  -- The MassHealth agency pays one-half of the total reimbursement for two audiologists to each individual provider.
  ⟨.statement, "", .yes, .no, "The MassHealth agency pays one-half of the total reimbursement for two audiologists to each individual provider.", [], (.fact "The MassHealth agency pays one-half of the total reimbursement for two audiologists to each individual provider."), .nonoperative, 99716⟩,
  -- (B) Hearing-Aid Purchase. Payment for a hearing-aid purchase includes the following:
  ⟨.inclusion, "Hearing-Aid Purchase. Payment for a hearing-aid purchase", .yes, .no, "the following", [], (.fact "the following"), .review, 99717⟩,
  -- (1) the hearing aid and standard accessories and options required for the proper operation of the hearing aid;
  ⟨.statement, "", .yes, .no, "(1) the hearing aid and standard accessories and options required for the proper operation of the hearing aid;", [], (.fact "(1) the hearing aid and standard accessories and options required for the proper operation of the hearing aid;"), .nonoperative, 99718⟩,
  -- (2) the proper fitting and instruction in the use, care, and maintenance of the hearing aid;
  ⟨.statement, "", .yes, .no, "(2) the proper fitting and instruction in the use, care, and maintenance of the hearing aid;", [], (.fact "(2) the proper fitting and instruction in the use, care, and maintenance of the hearing aid;"), .nonoperative, 99719⟩,
  -- (3) maintenance, minor repair, and servicing of the hearing aid that is furnished free of charge to non-MassHealth patients;
  ⟨.statement, "", .yes, .no, "(3) maintenance, minor repair, and servicing of the hearing aid that is furnished free of charge to non-MassHealth patients;", [], (.fact "(3) maintenance, minor repair, and servicing of the hearing aid that is furnished free of charge to non-MassHealth patients;"), .nonoperative, 99720⟩,
  -- (4) the initial manufacturer's warranty against loss or damage;
  ⟨.statement, "", .yes, .no, "(4) the initial manufacturer's warranty against loss or damage;", [], (.fact "(4) the initial manufacturer's warranty against loss or damage;"), .nonoperative, 99721⟩,
  -- and (5) the loan of a hearing aid to the member by the audiologist, when necessary.
  ⟨.statement, "", .yes, .no, "and (5) the loan of a hearing aid to the member by the audiologist, when necessary.", [], (.fact "and (5) the loan of a hearing aid to the member by the audiologist, when necessary."), .nonoperative, 99722⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99723⟩,
  -- Program Regulations 4-8 Provider Manual Series (130 CMR 426.000) Transmittal Letter Date Audiologist Manual AUD-17 01/02/15
  ⟨.statement, "", .yes, .no, "Program Regulations 4-8 Provider Manual Series (130 CMR 426.000) Transmittal Letter Date Audiologist Manual AUD-17 01/02/15", [], (.fact "Program Regulations 4-8 Provider Manual Series (130 CMR 426.000) Transmittal Letter Date Audiologist Manual AUD-17 01/02/15"), .nonoperative, 99724⟩,
  -- (C) Earmold. The provider may not claim payment for an earmold until the earmold has actually been delivered to the member.
  ⟨.ban, "Earmold. The provider", .yes, .no, "claim payment for an earmold until the earmold has actually been delivered to the member", [], (.fact "claim payment for an earmold until the earmold has actually been delivered to the member"), .review, 99725⟩,
  -- The date of service for the earmold is the date on which the earmold was delivered to the member.
  ⟨.statement, "", .yes, .no, "The date of service for the earmold is the date on which the earmold was delivered to the member.", [], (.fact "The date of service for the earmold is the date on which the earmold was delivered to the member."), .nonoperative, 99726⟩,
  -- An earmold is not reimbursable if it is included in the manufacturer's price of the hearing aid or if the member already has an appropriate earmold.
  ⟨.exclusion, "An earmold", .yes, .no, "if it is included in the manufacturer's price of the hearing aid or if the member already has an appropriate earmold", [], (.fact "if it is included in the manufacturer's price of the hearing aid or if the member already has an appropriate earmold"), .review, 99727⟩,
  -- Payment for an earmold includes the following:
  ⟨.inclusion, "Payment for an earmold", .yes, .no, "the following", [], (.fact "the following"), .review, 99728⟩,
  -- (1) the ear impression; (2) the proper fitting of the earmold;
  ⟨.statement, "", .yes, .no, "(1) the ear impression; (2) the proper fitting of the earmold;", [], (.fact "(1) the ear impression; (2) the proper fitting of the earmold;"), .nonoperative, 99729⟩,
  -- and (3) any adjustments that may be needed during the operational life of the earmold.
  ⟨.permission, "and (3) any adjustments", (.fact "that"), .no, "be needed during the operational life of the earmold", [], (.fact "be needed during the operational life of the earmold"), .review, 99730⟩,
  -- (D) Ear Impression. (1) Ear Impression for an ITE/ITC Hearing Aid.
  ⟨.statement, "", .yes, .no, "(D) Ear Impression. (1) Ear Impression for an ITE/ITC Hearing Aid.", [], (.fact "(D) Ear Impression. (1) Ear Impression for an ITE/ITC Hearing Aid."), .nonoperative, 99731⟩,
  -- Payment for an ear impression for a hearing aid includes one properly formed ear impression for each in-the-ear (ITE) or in-the-canal (ITC) hearing aid purchased.
  ⟨.inclusion, "Payment for an ear impression for a hearing aid", .yes, .no, "one properly formed ear impression for each in-the-ear (ITE) or in-the-canal (ITC) hearing aid purchased", [], (.fact "one properly formed ear impression for each in-the-ear (ITE) or in-the-canal (ITC) hearing aid purchased"), .review, 99732⟩,
  -- The provider may not claim payment for an ear impression for a hearing aid until the hearing aid has actually been delivered to the member.
  ⟨.ban, "The provider", .yes, .no, "claim payment for an ear impression for a hearing aid until the hearing aid has actually been delivered to the member", [], (.fact "claim payment for an ear impression for a hearing aid until the hearing aid has actually been delivered to the member"), .draft, 99733⟩,
  -- (2) Ear Impression for an Earmold for a BTE Hearing Aid.
  ⟨.statement, "", .yes, .no, "(2) Ear Impression for an Earmold for a BTE Hearing Aid.", [], (.fact "(2) Ear Impression for an Earmold for a BTE Hearing Aid."), .nonoperative, 99734⟩
]
def art7108p1 : Array Rule := #[
  -- Payment for an ear impression for a hearing aid includes one properly formed ear impression for each behind-the-ear (BTE) hearing aid.
  ⟨.inclusion, "Payment for an ear impression for a hearing aid", .yes, .no, "one properly formed ear impression for each behind-the-ear (BTE) hearing aid", [], (.fact "one properly formed ear impression for each behind-the-ear (BTE) hearing aid"), .review, 99735⟩,
  -- (E) Batteries. Batteries must be new at the time of purchase.
  ⟨.duty, "Batteries. Batteries", .yes, .no, "be new at the time of purchase", [], (.fact "be new at the time of purchase"), .review, 99736⟩,
  -- (F) Accessories. Payment for accessories and hearing aid options includes proper fitting and adjustment of the accessory as needed.
  ⟨.inclusion, "Accessories. Payment for accessories and hearing aid options", .yes, .no, "proper fitting and adjustment of the accessory as needed", [], (.fact "proper fitting and adjustment of the accessory as needed"), .review, 99737⟩,
  -- Accessories must be billed separately from the basic hearing aid unit.
  ⟨.duty, "Accessories", .yes, .no, "be billed separately from the basic hearing aid unit", [], (.fact "be billed separately from the basic hearing aid unit"), .review, 99738⟩,
  -- (G) Major Repairs. The provider of a repair service is responsible for the quality of the workmanship and parts, and for ensuring that the repaired hearing aid is in proper working condition.
  ⟨.statement, "", .yes, .no, "(G) Major Repairs. The provider of a repair service is responsible for the quality of the workmanship and parts, and for ensuring that the repaired hearing aid is in proper working condition.", [], (.fact "(G) Major Repairs. The provider of a repair service is responsible for the quality of the workmanship and parts, and for ensuring that the repaired hearing aid is in proper working condition."), .nonoperative, 99739⟩,
  -- The audiologist is responsible for ensuring that the repaired hearing aid is in proper working condition upon returning the aid to the member.
  ⟨.statement, "", .yes, .no, "The audiologist is responsible for ensuring that the repaired hearing aid is in proper working condition upon returning the aid to the member.", [], (.fact "The audiologist is responsible for ensuring that the repaired hearing aid is in proper working condition upon returning the aid to the member."), .nonoperative, 99740⟩,
  -- Payment for a major repair to a hearing aid is limited to the following conditions.
  ⟨.statement, "", .yes, .no, "Payment for a major repair to a hearing aid is limited to the following conditions.", [], (.fact "Payment for a major repair to a hearing aid is limited to the following conditions."), .nonoperative, 99741⟩,
  -- (1) All warranties and insurance must have expired.
  ⟨.duty, "All warranties and insurance", .yes, .no, "have expired", [], (.fact "have expired"), .draft, 99742⟩,
  -- (2) The hearing aid must be sent directly to the repair facility or manufacturer that will perform the repair.
  ⟨.duty, "The hearing aid", .yes, .no, "be sent directly to the repair facility or manufacturer that will perform the repair", [], (.fact "be sent directly to the repair facility or manufacturer that will perform the repair"), .review, 99743⟩,
  -- (The handling charges of an intermediary are not reimbursable.)
  ⟨.exclusion, "(The handling charges of an intermediary", .yes, .no, ")", [], (.fact ")"), .review, 99744⟩,
  -- (3) The repair service must include a written warranty against all defects for a minimum of six months.
  ⟨.duty, "The repair service", .yes, .no, "include a written warranty against all defects for a minimum of six months", [], (.fact "include a written warranty against all defects for a minimum of six months"), .draft, 99745⟩,
  -- (4) A copy of the invoice from the repair facility or manufacturer for the cost of the repair must be kept in the member’s medical record.
  ⟨.duty, "A copy of the invoice from the repair facility or manufacturer for the cost of the repair", .yes, .no, "be kept in the member’s medical record", [], (.fact "be kept in the member’s medical record"), .review, 99746⟩,
  -- (H) Office Visits for Evaluation and Management Services.
  ⟨.statement, "", .yes, .no, "(H) Office Visits for Evaluation and Management Services.", [], (.fact "(H) Office Visits for Evaluation and Management Services."), .nonoperative, 99747⟩,
  -- The MassHealth agency pays for an office visit for evaluation and management services only when one or more of the following services is required and is provided as part of the visit:
  ⟨.right, "The MassHealth agency", (.fact "when one or more of the following services is required and is provided as part of the visit"), .no, "for an office visit for evaluation and management services only", [], (.fact "for an office visit for evaluation and management services only"), .review, 99748⟩,
  -- (1) minor adjustments to the hearing aid to ensure a proper fitting, such as an earmold adjustment, when the provider is not the provider who initially fit the hearing aid, and the provider who initially fit the hearing aid is no longer a MassHealth provider;
  ⟨.statement, "", .yes, .no, "(1) minor adjustments to the hearing aid to ensure a proper fitting, such as an earmold adjustment, when the provider is not the provider who initially fit the hearing aid, and the provider who initially fit the hearing aid is no longer a MassHealth provider;", [], (.fact "(1) minor adjustments to the hearing aid to ensure a proper fitting, such as an earmold adjustment, when the provider is not the provider who initially fit the hearing aid, and the provider who initially fit the hearing aid is no longer a MassHealth provider;"), .nonoperative, 99749⟩,
  -- (2) minor office repairs for which the provider customarily charges non-MassHealth members;
  ⟨.statement, "", .yes, .no, "(2) minor office repairs for which the provider customarily charges non-MassHealth members;", [], (.fact "(2) minor office repairs for which the provider customarily charges non-MassHealth members;"), .nonoperative, 99750⟩,
  -- (3) cleaning of the hearing aid; or
  ⟨.statement, "", .yes, .no, "(3) cleaning of the hearing aid; or", [], (.fact "(3) cleaning of the hearing aid; or"), .nonoperative, 99751⟩,
  -- (4) replacement of parts such as, but not limited to, tubing, hooks, battery doors, and recasing.
  ⟨.statement, "", .yes, .no, "(4) replacement of parts such as, but not limited to, tubing, hooks, battery doors, and recasing.", [], (.fact "(4) replacement of parts such as, but not limited to, tubing, hooks, battery doors, and recasing."), .nonoperative, 99752⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99753⟩,
  -- Program Regulations 4-9 Provider Manual Series (130 CMR 426.000) Transmittal Letter Date Audiologist Manual AUD-17 01/02/15
  ⟨.statement, "", .yes, .no, "Program Regulations 4-9 Provider Manual Series (130 CMR 426.000) Transmittal Letter Date Audiologist Manual AUD-17 01/02/15", [], (.fact "Program Regulations 4-9 Provider Manual Series (130 CMR 426.000) Transmittal Letter Date Audiologist Manual AUD-17 01/02/15"), .nonoperative, 99754⟩,
  -- (I) Refitting Services and Other Professional Services.
  ⟨.statement, "", .yes, .no, "(I) Refitting Services and Other Professional Services.", [], (.fact "(I) Refitting Services and Other Professional Services."), .nonoperative, 99755⟩,
  -- The MassHealth agency pays for additional fitting or refitting services only where the hearing aid was dispensed more than one year prior to the date of service of the refitting services.
  ⟨.right, "The MassHealth agency", (.fact "where the hearing aid was dispensed more than one year prior to the date of service of the refitting services"), .no, "for additional fitting or refitting services only", [⟨"more than one year",.gt,1,1,"year"⟩], (.fact "for additional fitting or refitting services only"), .review, 99756⟩,
  -- These professional services include refitting of the aid, orientation, counseling with the member or member’s family, contact with interpreters, fitting of a loaner aid, and similar services.
  ⟨.inclusion, "These professional services", .yes, .no, "refitting of the aid, orientation, counseling with the member or member’s family, contact with interpreters, fitting of a loaner aid, and similar services", [], (.fact "refitting of the aid, orientation, counseling with the member or member’s family, contact with interpreters, fitting of a loaner aid, and similar services"), .review, 99757⟩,
  -- Payment for these services must include a face-to-face encounter with the member.
  ⟨.duty, "Payment for these services", .yes, .no, "include a face-to-face encounter with the member", [], (.fact "include a face-to-face encounter with the member"), .draft, 99758⟩
]
def art7108p2 : Array Rule := #[
  -- (J) Cochlear Implant Service Contract.
  ⟨.statement, "", .yes, .no, "(J) Cochlear Implant Service Contract.", [], (.fact "(J) Cochlear Implant Service Contract."), .nonoperative, 99759⟩,
  -- The MassHealth agency pays for the following cochlear implant services:
  ⟨.right, "The MassHealth agency", .yes, .no, "for the following cochlear implant services", [], (.fact "for the following cochlear implant services"), .review, 99760⟩,
  -- (1) A service or maintenance contract from the manufacturer of cochlear implant external component that is approved by the U.S.
  ⟨.statement, "", .yes, .no, "(1) A service or maintenance contract from the manufacturer of cochlear implant external component that is approved by the U.S.", [], (.fact "(1) A service or maintenance contract from the manufacturer of cochlear implant external component that is approved by the U.S."), .nonoperative, 99761⟩,
  -- Department of Health and Human Services Food and Drug Administration (FDA), which covers certain costs for repair and replacement parts for an eligible member’s existing cochlear implant external component and is subject to the provisions of 130 CMR 426.416(J)(2) below.
  ⟨.scope, "Department of Health and Human Services Food and Drug Administration (FDA)", (.both (.fact "subject to the provisions of 130 CMR 426.416(J)(2) below") (.fact "which")), .no, "certain costs for repair and replacement parts for an eligible member’s existing cochlear implant external component and is", [], (.fact "certain costs for repair and replacement parts for an eligible member’s existing cochlear implant external component and is"), .review, 99762⟩,
  -- (2) The following restrictions apply to the service contract:
  ⟨.scope, "The following restrictions", .yes, .no, "the service contract", [], (.fact "the service contract"), .review, 99763⟩,
  -- (a) The service contract must be for a minimum period of one year, paid in full with the enrollment.
  ⟨.duty, "The service contract", .yes, .no, "be for a minimum period of one year, paid in full with the enrollment", [], (.fact "be for a minimum period of one year, paid in full with the enrollment"), .review, 99764⟩,
  -- The MassHealth agency does not pay for a service contract purchased under an installment payment plan, where payment in full at enrollment is also an option.
  ⟨.exclusion, "The MassHealth agency", (.fact "where payment in full at enrollment is also an option"), .no, "for a service contract purchased under an installment payment plan", [], (.fact "for a service contract purchased under an installment payment plan"), .review, 99765⟩,
  -- (b) The service contract, when available as a combined option, must include repair and replacement coverage for both the headpiece, controller, and processor.
  ⟨.duty, "The service contract", (.fact "when available as a combined option"), .no, "include repair and replacement coverage for both the headpiece, controller, and processor", [], (.fact "include repair and replacement coverage for both the headpiece, controller, and processor"), .review, 99766⟩,
  -- (c) The service contract is not covered until the manufacturer’s original warranty, which is obtained at the time of initial implantation, expires.
  ⟨.exclusion, "The service contract", .yes, .no, "until the manufacturer’s original warranty, which is obtained at the time of initial implantation, expires", [], (.fact "until the manufacturer’s original warranty, which is obtained at the time of initial implantation, expires"), .review, 99767⟩,
  -- (d) A copy of the invoice from the manufacturer for the cost of the service contract must accompany the claim form.
  ⟨.duty, "A copy of the invoice from the manufacturer for the cost of the service contract", .yes, .no, "accompany the claim form", [], (.fact "accompany the claim form"), .draft, 99768⟩,
  -- (e) The service contract must be between the manufacturer and the MassHealth participating provider supplying cochlear implant external services.
  ⟨.duty, "The service contract", .yes, .no, "be between the manufacturer and the MassHealth participating provider supplying cochlear implant external services", [], (.fact "be between the manufacturer and the MassHealth participating provider supplying cochlear implant external services"), .review, 99769⟩,
  -- (K) Replacement and Repair of Cochlear Implant External Components.
  ⟨.statement, "", .yes, .no, "(K) Replacement and Repair of Cochlear Implant External Components.", [], (.fact "(K) Replacement and Repair of Cochlear Implant External Components."), .nonoperative, 99770⟩,
  -- (1) Replacement of cochlear implant processor requires prior authorization in accordance with 130 CMR 426.408.
  ⟨.statement, "", .yes, .no, "(1) Replacement of cochlear implant processor requires prior authorization in accordance with 130 CMR 426.408.", [], (.fact "(1) Replacement of cochlear implant processor requires prior authorization in accordance with 130 CMR 426.408."), .nonoperative, 99771⟩,
  -- Replacement of a cochlear implant processor is covered, only when:
  ⟨.right, "Replacement of a cochlear implant processor", (.fact "when"), .no, "only", [], (.fact "only"), .review, 99772⟩,
  -- (a) the existing processor is obsolete;
  ⟨.statement, "", .yes, .no, "(a) the existing processor is obsolete;", [], (.fact "(a) the existing processor is obsolete;"), .nonoperative, 99773⟩,
  -- that is, the manufacturer no longer supports repairs on the existing processor;
  ⟨.statement, "", .yes, .no, "that is, the manufacturer no longer supports repairs on the existing processor;", [], (.fact "that is, the manufacturer no longer supports repairs on the existing processor;"), .nonoperative, 99774⟩,
  -- or (b) the existing processor is lost.
  ⟨.statement, "", .yes, .no, "or (b) the existing processor is lost.", [], (.fact "or (b) the existing processor is lost."), .nonoperative, 99775⟩,
  -- A lost cochlear implant processor will be replaced by the same make/model as the lost processor, unless the processor is obsolete, in which case it would be substituted by the replacement model;
  ⟨.procedure, "A lost cochlear implant processor", .yes, (.fact "unless the processor is obsolete, in which case it would be substituted by the replacement model"), "be replaced by the same make/model as the lost processor", [], (.fact "be replaced by the same make/model as the lost processor"), .review, 99776⟩,
  -- and (c) the existing processor is beyond repair.
  ⟨.statement, "", .yes, .no, "and (c) the existing processor is beyond repair.", [], (.fact "and (c) the existing processor is beyond repair."), .nonoperative, 99777⟩,
  -- (2) Replacement of cochlear implant external components, other than the cochlear implant external processor, are covered only when:
  ⟨.right, "Replacement of cochlear implant external components", (.fact "when"), (.fact "other than the cochlear implant external processor"), "only", [], (.fact "only"), .review, 99778⟩,
  -- (a) the existing component is lost.
  ⟨.statement, "", .yes, .no, "(a) the existing component is lost.", [], (.fact "(a) the existing component is lost."), .nonoperative, 99779⟩,
  -- A lost cochlear implant component will be replaced by the same make/mode as the lost component.
  ⟨.procedure, "A lost cochlear implant component", .yes, .no, "be replaced by the same make/mode as the lost component", [], (.fact "be replaced by the same make/mode as the lost component"), .review, 99780⟩,
  -- (b) the existing processor is beyond repair.
  ⟨.statement, "", .yes, .no, "(b) the existing processor is beyond repair.", [], (.fact "(b) the existing processor is beyond repair."), .nonoperative, 99781⟩,
  -- (3) MassHealth covers repairs of cochlear implant external components.
  ⟨.scope, "MassHealth", .yes, .no, "repairs of cochlear implant external components", [], (.fact "repairs of cochlear implant external components"), .review, 99782⟩
]
def art7108p3 : Array Rule := #[
  -- (4) The replacement or repair services must be performed in a cochlear implant clinic.
  ⟨.duty, "The replacement or repair services", .yes, .no, "be performed in a cochlear implant clinic", [], (.fact "be performed in a cochlear implant clinic"), .review, 99783⟩
]
def art7108 : Article := ⟨7108,"130 CMR 426.416",((art7108p0 ++ art7108p1) ++ (art7108p2 ++ art7108p3))⟩

-- 130 CMR 426.417 https://www.mass.gov/regulations/130-CMR-426000-audiologist-services
def art7109p0 : Array Rule := #[
  -- The MassHealth agency does not pay for any of the following services:
  ⟨.exclusion, "The MassHealth agency", .yes, .no, "for any of the following services", [], (.fact "for any of the following services"), .review, 99784⟩,
  -- (A) the rental of hearing aids; Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "(A) the rental of hearing aids; Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "(A) the rental of hearing aids; Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99785⟩,
  -- Program Regulations 4-10 Provider Manual Series (130 CMR 426.000) Transmittal Letter Date Audiologist Manual AUD-17 01/02/15
  ⟨.statement, "", .yes, .no, "Program Regulations 4-10 Provider Manual Series (130 CMR 426.000) Transmittal Letter Date Audiologist Manual AUD-17 01/02/15", [], (.fact "Program Regulations 4-10 Provider Manual Series (130 CMR 426.000) Transmittal Letter Date Audiologist Manual AUD-17 01/02/15"), .nonoperative, 99786⟩,
  -- (B) hearing aids that are completely in the ear canal (CIC);
  ⟨.statement, "", .yes, .no, "(B) hearing aids that are completely in the ear canal (CIC);", [], (.fact "(B) hearing aids that are completely in the ear canal (CIC);"), .nonoperative, 99787⟩,
  -- (C) personal FM systems; or (D) assistive technology devices provided under 34 CFR 300.308, where such devices are maintained at the school facility for the general use of disabled students, and assistive technology services provided under 34 CFR 300.308 relating to the use of such devices.
  ⟨.statement, "", .yes, .no, "(C) personal FM systems; or (D) assistive technology devices provided under 34 CFR 300.308, where such devices are maintained at the school facility for the general use of disabled students, and assistive technology services provided under 34 CFR 300.308 relating to the use of such devices.", [], (.fact "(C) personal FM systems; or (D) assistive technology devices provided under 34 CFR 300.308, where such devices are maintained at the school facility for the general use of disabled students, and assistive technology services provided under 34 CFR 300.308 relating to the use of such devices."), .nonoperative, 99788⟩
]
def art7109 : Article := ⟨7109,"130 CMR 426.417",art7109p0⟩

-- 130 CMR 426.418 https://www.mass.gov/regulations/130-CMR-426000-audiologist-services
def art7110p0 : Array Rule := #[
  -- (A) The MassHealth agency does not pay for more than one hearing aid per ear per member in a 60-month period without prior authorization in accordance with 130 CMR 426.408.
  ⟨.exclusion, "The MassHealth agency", .yes, .no, "for more than one hearing aid per ear per member in a 60-month period without prior authorization in accordance with 130 CMR 426.408", [], (.fact "for more than one hearing aid per ear per member in a 60-month period without prior authorization in accordance with 130 CMR 426.408"), .review, 99789⟩,
  -- One hearing aid per ear consists of either one binaural hearing-aid fitting, or two monaural hearing aids dispensed more than six months apart, with one dispensed for the left ear and the other dispensed for the right ear.
  ⟨.statement, "", .yes, .no, "One hearing aid per ear consists of either one binaural hearing-aid fitting, or two monaural hearing aids dispensed more than six months apart, with one dispensed for the left ear and the other dispensed for the right ear.", [⟨"more than six months",.gt,6,1,"month"⟩], (.fact "One hearing aid per ear consists of either one binaural hearing-aid fitting, or two monaural hearing aids dispensed more than six months apart, with one dispensed for the left ear and the other dispensed for the right ear."), .nonoperative, 99790⟩,
  -- (B) Two monaural fittings dispensed within a six-month period, with one aid dispensed for the left ear and the other for the right ear, are defined as a single binaural fitting.
  ⟨.definition, "Two monaural fittings dispensed within a six-month period, with one aid dispensed for the left ear and the other for the right ear", .yes, .no, "a single binaural fitting", [], (.fact "a single binaural fitting"), .draft, 99791⟩,
  -- The MassHealth agency does not pay two monaural dispensing fees for this service.
  ⟨.exclusion, "The MassHealth agency", .yes, .no, "two monaural dispensing fees for this service", [], (.fact "two monaural dispensing fees for this service"), .review, 99792⟩,
  -- MassHealth pays only one binaural dispensing fee for this service.
  ⟨.statement, "", .yes, .no, "MassHealth pays only one binaural dispensing fee for this service.", [], (.fact "MassHealth pays only one binaural dispensing fee for this service."), .nonoperative, 99793⟩
]
def art7110 : Article := ⟨7110,"130 CMR 426.418",art7110p0⟩

-- 130 CMR 426.419 https://www.mass.gov/regulations/130-CMR-426000-audiologist-services
def art7111p0 : Array Rule := #[
  -- An audiologist must maintain a medical record for each member for a period of at least as long as the minimum period required by 130 CMR 450.205(G).
  ⟨.duty, "An audiologist", .yes, .no, "maintain a medical record for each member for a period of at least as long as the minimum period required by 130 CMR 450.205(G)", [], (.fact "maintain a medical record for each member for a period of at least as long as the minimum period required by 130 CMR 450.205(G)"), .review, 99794⟩,
  -- The MassHealth agency does not pay a provider for services if the provider does not have adequate documentation to substantiate the provision of services payable under MassHealth.
  ⟨.statement, "", .yes, .no, "The MassHealth agency does not pay a provider for services if the provider does not have adequate documentation to substantiate the provision of services payable under MassHealth.", [], (.fact "The MassHealth agency does not pay a provider for services if the provider does not have adequate documentation to substantiate the provision of services payable under MassHealth."), .nonoperative, 99795⟩,
  -- The medical record must contain all pertinent information about the services provided, including the date of service and the dates on which materials were ordered and dispensed.
  ⟨.duty, "The medical record", .yes, .no, "contain all pertinent information about the services provided, including the date of service and the dates on which materials were ordered and dispensed", [], (.fact "contain all pertinent information about the services provided, including the date of service and the dates on which materials were ordered and dispensed"), .review, 99796⟩,
  -- In no instance does the completion of the appropriate MassHealth claim form, the maintenance of a copy of such a claim, or the simple notation of service codes constitute sufficient documentation for the purposes of 130 CMR 426.419.
  ⟨.statement, "", .yes, .no, "In no instance does the completion of the appropriate MassHealth claim form, the maintenance of a copy of such a claim, or the simple notation of service codes constitute sufficient documentation for the purposes of 130 CMR 426.419.", [], (.fact "In no instance does the completion of the appropriate MassHealth claim form, the maintenance of a copy of such a claim, or the simple notation of service codes constitute sufficient documentation for the purposes of 130 CMR 426.419."), .nonoperative, 99797⟩,
  -- The recordkeeping requirements are specific to each type of service and are described as follows.
  ⟨.statement, "", .yes, .no, "The recordkeeping requirements are specific to each type of service and are described as follows.", [], (.fact "The recordkeeping requirements are specific to each type of service and are described as follows."), .nonoperative, 99798⟩,
  -- (A) Cochlear Implant External Components.
  ⟨.statement, "", .yes, .no, "(A) Cochlear Implant External Components.", [], (.fact "(A) Cochlear Implant External Components."), .nonoperative, 99799⟩,
  -- The audiologist must maintain the following information in the member's medical record:
  ⟨.duty, "The audiologist", .yes, .no, "maintain the following information in the member's medical record", [], (.fact "maintain the following information in the member's medical record"), .review, 99800⟩,
  -- (1) A history of the member's hearing loss and use of the cochlear implant.
  ⟨.statement, "", .yes, .no, "(1) A history of the member's hearing loss and use of the cochlear implant.", [], (.fact "(1) A history of the member's hearing loss and use of the cochlear implant."), .nonoperative, 99801⟩,
  -- The history must contain the following information:
  ⟨.duty, "The history", .yes, .no, "contain the following information", [], (.fact "contain the following information"), .review, 99802⟩,
  -- (a) the make, model number, type, and date of purchase of the cochlear implant external components;
  ⟨.statement, "", .yes, .no, "(a) the make, model number, type, and date of purchase of the cochlear implant external components;", [], (.fact "(a) the make, model number, type, and date of purchase of the cochlear implant external components;"), .nonoperative, 99803⟩,
  -- (b) a description of any speech and hearing therapy received by the member;
  ⟨.statement, "", .yes, .no, "(b) a description of any speech and hearing therapy received by the member;", [], (.fact "(b) a description of any speech and hearing therapy received by the member;"), .nonoperative, 99804⟩,
  -- and (c) a description of any medical condition that the member has that may impair vision or affect cochlear implant use.
  ⟨.permission, "and (c) a description of any medical condition", (.fact "that the member has that"), .no, "impair vision or affect cochlear implant use", [], (.fact "impair vision or affect cochlear implant use"), .review, 99805⟩,
  -- (2) The manufacturer's invoice indicating the actual acquisition cost of the cochlear implant external components, including all discounts, and the warranty indicating the terms of repair or replacement in the event of loss of or damage to the cochlear implant external components.
  ⟨.statement, "", .yes, .no, "(2) The manufacturer's invoice indicating the actual acquisition cost of the cochlear implant external components, including all discounts, and the warranty indicating the terms of repair or replacement in the event of loss of or damage to the cochlear implant external components.", [], (.fact "(2) The manufacturer's invoice indicating the actual acquisition cost of the cochlear implant external components, including all discounts, and the warranty indicating the terms of repair or replacement in the event of loss of or damage to the cochlear implant external components."), .nonoperative, 99806⟩,
  -- (B) Earmolds. The audiologist must maintain the manufacturer's invoice in the member’s medical record, indicating the actual acquisition cost for the earmold.
  ⟨.duty, "Earmolds. The audiologist", .yes, .no, "maintain the manufacturer's invoice in the member’s medical record, indicating the actual acquisition cost for the earmold", [], (.fact "maintain the manufacturer's invoice in the member’s medical record, indicating the actual acquisition cost for the earmold"), .review, 99807⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99808⟩,
  -- Program Regulations 4-11 Provider Manual Series (130 CMR 426.000) Transmittal Letter Date Audiologist Manual AUD-17 01/02/15
  ⟨.statement, "", .yes, .no, "Program Regulations 4-11 Provider Manual Series (130 CMR 426.000) Transmittal Letter Date Audiologist Manual AUD-17 01/02/15", [], (.fact "Program Regulations 4-11 Provider Manual Series (130 CMR 426.000) Transmittal Letter Date Audiologist Manual AUD-17 01/02/15"), .nonoperative, 99809⟩,
  -- (C) Hearing Aids. The audiologist must maintain the following information in the member's medical record:
  ⟨.duty, "Hearing Aids. The audiologist", .yes, .no, "maintain the following information in the member's medical record", [], (.fact "maintain the following information in the member's medical record"), .review, 99810⟩,
  -- (1) a history of the member's hearing loss and use of hearing aids.
  ⟨.statement, "", .yes, .no, "(1) a history of the member's hearing loss and use of hearing aids.", [], (.fact "(1) a history of the member's hearing loss and use of hearing aids."), .nonoperative, 99811⟩,
  -- The history must contain the following information:
  ⟨.duty, "The history", .yes, .no, "contain the following information", [], (.fact "contain the following information"), .review, 99812⟩,
  -- (a) the etiology and chronology of the member's hearing loss, including the member's age at the onset of the loss and an indication of whether the hearing loss is progressive;
  ⟨.statement, "", .yes, .no, "(a) the etiology and chronology of the member's hearing loss, including the member's age at the onset of the loss and an indication of whether the hearing loss is progressive;", [], (.fact "(a) the etiology and chronology of the member's hearing loss, including the member's age at the onset of the loss and an indication of whether the hearing loss is progressive;"), .nonoperative, 99813⟩,
  -- (b) the make, model number, type, and date of purchase of each hearing aid previously worn by the member;
  ⟨.statement, "", .yes, .no, "(b) the make, model number, type, and date of purchase of each hearing aid previously worn by the member;", [], (.fact "(b) the make, model number, type, and date of purchase of each hearing aid previously worn by the member;"), .nonoperative, 99814⟩,
  -- (c) a description of any speech and hearing therapy received by the member;
  ⟨.statement, "", .yes, .no, "(c) a description of any speech and hearing therapy received by the member;", [], (.fact "(c) a description of any speech and hearing therapy received by the member;"), .nonoperative, 99815⟩,
  -- and (d) a description of any medical condition that the member has that may impair vision or affect hearing-aid use;
  ⟨.permission, "and (d) a description of any medical condition", (.fact "that the member has that"), .no, "impair vision or affect hearing-aid use", [], (.fact "impair vision or affect hearing-aid use"), .review, 99816⟩,
  -- (2) all audiological evaluations. The evaluations must have been performed no more than six months before the dispensing date of the hearing aid;
  ⟨.duty, "all audiological evaluations. The evaluations", .yes, .no, "have been performed no more than six months before the dispensing date of the hearing aid", [⟨"no more than six months",.le,6,1,"month"⟩], (.fact "have been performed no more than six months before the dispensing date of the hearing aid"), .review, 99817⟩
]
def art7111p1 : Array Rule := #[
  -- (3) the medical clearance from a physician obtained in accordance with 130 CMR 426.414(B);
  ⟨.statement, "", .yes, .no, "(3) the medical clearance from a physician obtained in accordance with 130 CMR 426.414(B);", [], (.fact "(3) the medical clearance from a physician obtained in accordance with 130 CMR 426.414(B);"), .nonoperative, 99818⟩,
  -- and (4) the manufacturer's invoice indicating the actual acquisition cost of the hearing aid, including all discounts, and the warranty indicating the terms of repair or replacement in the event of loss of or damage to the hearing aid.
  ⟨.statement, "", .yes, .no, "and (4) the manufacturer's invoice indicating the actual acquisition cost of the hearing aid, including all discounts, and the warranty indicating the terms of repair or replacement in the event of loss of or damage to the hearing aid.", [], (.fact "and (4) the manufacturer's invoice indicating the actual acquisition cost of the hearing aid, including all discounts, and the warranty indicating the terms of repair or replacement in the event of loss of or damage to the hearing aid."), .nonoperative, 99819⟩,
  -- (D) Replacement Hearing Aids. (1) If the member's hearing aid has been lost, the audiologist must maintain in the member's medical record a statement from the member or someone acting on the member's behalf (for example, an immediate family member or other legal representative) that describes the circumstances of the loss of the hearing aid.
  ⟨.duty, "Replacement Hearing Aids. (1) the audiologist", (.fact "If the member's hearing aid has been lost"), .no, "maintain in the member's medical record a statement from the member or someone acting on the member's behalf (for example, an immediate family member or other legal representative) that describes the circumstances of the loss of the hearing aid", [], (.fact "maintain in the member's medical record a statement from the member or someone acting on the member's behalf (for example, an immediate family member or other legal representative) that describes the circumstances of the loss of the hearing aid"), .review, 99820⟩,
  -- (2) If the member's hearing aid has been irreparably damaged, the audiologist must maintain in the member's medical record a statement from the manufacturer documenting that the hearing aid cannot be repaired.
  ⟨.duty, "the audiologist", (.fact "If the member's hearing aid has been irreparably damaged"), .no, "maintain in the member's medical record a statement from the manufacturer documenting that the hearing aid cannot be repaired", [], (.fact "maintain in the member's medical record a statement from the manufacturer documenting that the hearing aid cannot be repaired"), .review, 99821⟩,
  -- (E) Accessories/Options. The audiologist must maintain in the member's medical record the manufacturer's invoice indicating the actual acquisition cost of all accessories/options.
  ⟨.duty, "Accessories/Options. The audiologist", .yes, .no, "maintain in the member's medical record the manufacturer's invoice indicating the actual acquisition cost of all accessories/options", [], (.fact "maintain in the member's medical record the manufacturer's invoice indicating the actual acquisition cost of all accessories/options"), .review, 99822⟩,
  -- (F) Audiological Evaluation. The results of all audiological evaluations must be fully documented in the member’s medical record.
  ⟨.duty, "Audiological Evaluation. The results of all audiological evaluations", .yes, .no, "be fully documented in the member’s medical record", [], (.fact "be fully documented in the member’s medical record"), .review, 99823⟩,
  -- (G) Office Visits for Evaluation and Management Services.
  ⟨.statement, "", .yes, .no, "(G) Office Visits for Evaluation and Management Services.", [], (.fact "(G) Office Visits for Evaluation and Management Services."), .nonoperative, 99824⟩,
  -- The audiologist must maintain in the member's medical record documentation substantiating the necessity of the office visit and detailing the services provided.
  ⟨.duty, "The audiologist", .yes, .no, "maintain in the member's medical record documentation substantiating the necessity of the office visit and detailing the services provided", [], (.fact "maintain in the member's medical record documentation substantiating the necessity of the office visit and detailing the services provided"), .review, 99825⟩,
  -- (H) Refitting Services and Other Professional Services.
  ⟨.statement, "", .yes, .no, "(H) Refitting Services and Other Professional Services.", [], (.fact "(H) Refitting Services and Other Professional Services."), .nonoperative, 99826⟩,
  -- The audiologist must maintain in the member's medical record documentation substantiating the necessity of the office visit and detailing the services provided.
  ⟨.duty, "The audiologist", .yes, .no, "maintain in the member's medical record documentation substantiating the necessity of the office visit and detailing the services provided", [], (.fact "maintain in the member's medical record documentation substantiating the necessity of the office visit and detailing the services provided"), .review, 99827⟩,
  -- REGULATORY AUTHORITY 130 CMR 426.000: M.G.L. c. 118E, §§ 7 and 12.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 130 CMR 426.000: M.G.L. c. 118E, §§ 7 and 12.", [], (.fact "REGULATORY AUTHORITY 130 CMR 426.000: M.G.L. c. 118E, §§ 7 and 12."), .nonoperative, 99828⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99829⟩,
  -- Program Regulations 4-12 Provider Manual Series (130 CMR 426.000) Transmittal Letter Date Audiologist Manual AUD-17 01/02/15 This page is reserved.
  ⟨.statement, "", .yes, .no, "Program Regulations 4-12 Provider Manual Series (130 CMR 426.000) Transmittal Letter Date Audiologist Manual AUD-17 01/02/15 This page is reserved.", [], (.fact "Program Regulations 4-12 Provider Manual Series (130 CMR 426.000) Transmittal Letter Date Audiologist Manual AUD-17 01/02/15 This page is reserved."), .nonoperative, 99830⟩
]
def art7111 : Article := ⟨7111,"130 CMR 426.419",(art7111p0 ++ art7111p1)⟩

-- 130 CMR 427.401 https://www.mass.gov/regulations/130-CMR-427000-oxygen-and-respiratory-therapy-equipment
def art7112p0 : Array Rule := #[
  -- 130 CMR 427.000 establishes the requirements and procedures for the purchase, rental, and repair of oxygen and respiratory therapy equipment and supplies under the Medical Assistance Program.
  ⟨.purpose, "130 CMR 427.000", .yes, .no, "the requirements and procedures for the purchase, rental, and repair of oxygen and respiratory therapy equipment and supplies under the Medical Assistance Program", [], (.fact "the requirements and procedures for the purchase, rental, and repair of oxygen and respiratory therapy equipment and supplies under the Medical Assistance Program"), .review, 99831⟩
]
def art7112 : Article := ⟨7112,"130 CMR 427.401",art7112p0⟩

-- 130 CMR 427.402 https://www.mass.gov/regulations/130-CMR-427000-oxygen-and-respiratory-therapy-equipment
def art7113p0 : Array Rule := #[
  -- The following terms used in 130 CMR 427.000 have the meanings given in 130 CMR 427.402 unless the context clearly requires a different meaning.
  ⟨.statement, "", .yes, .no, "The following terms used in 130 CMR 427.000 have the meanings given in 130 CMR 427.402 unless the context clearly requires a different meaning.", [], (.fact "The following terms used in 130 CMR 427.000 have the meanings given in 130 CMR 427.402 unless the context clearly requires a different meaning."), .nonoperative, 99832⟩,
  -- Accessory Equipment — a product fabricated primarily and customarily to modify or enhance the usefulness or functional capability of other equipment and that is generally useful only in the presence of other equipment.
  ⟨.statement, "", .yes, .no, "Accessory Equipment — a product fabricated primarily and customarily to modify or enhance the usefulness or functional capability of other equipment and that is generally useful only in the presence of other equipment.", [], (.fact "Accessory Equipment — a product fabricated primarily and customarily to modify or enhance the usefulness or functional capability of other equipment and that is generally useful only in the presence of other equipment."), .nonoperative, 99833⟩,
  -- Apnea Monitor — a device that has the ability to recognize central or mixed apneas and bradycardia as they occur and to record these events for subsequent review.
  ⟨.statement, "", .yes, .no, "Apnea Monitor — a device that has the ability to recognize central or mixed apneas and bradycardia as they occur and to record these events for subsequent review.", [], (.fact "Apnea Monitor — a device that has the ability to recognize central or mixed apneas and bradycardia as they occur and to record these events for subsequent review."), .nonoperative, 99834⟩,
  -- It must: (1) have alarms that accurately reflect the predisposing condition and that consistently alert and are understandable to the caregiver;
  ⟨.duty, "It", .yes, .no, "(1) have alarms that accurately reflect the predisposing condition and that consistently alert and are understandable to the caregiver", [], (.fact "(1) have alarms that accurately reflect the predisposing condition and that consistently alert and are understandable to the caregiver"), .review, 99835⟩,
  -- (2) be capable of monitoring its own internal essential functions to assure proper operation;
  ⟨.statement, "", .yes, .no, "(2) be capable of monitoring its own internal essential functions to assure proper operation;", [], (.fact "(2) be capable of monitoring its own internal essential functions to assure proper operation;"), .nonoperative, 99836⟩,
  -- (3) be noninvasive; and (4) be easy to use and understand.
  ⟨.statement, "", .yes, .no, "(3) be noninvasive; and (4) be easy to use and understand.", [], (.fact "(3) be noninvasive; and (4) be easy to use and understand."), .nonoperative, 99837⟩,
  -- Adjusted Acquisition Cost — the price paid to a supplier by a provider for oxygen and respiratory therapy equipment, excluding all associated costs such as, but not limited to, shipping, handling, and insurance costs.
  ⟨.statement, "", .yes, .no, "Adjusted Acquisition Cost — the price paid to a supplier by a provider for oxygen and respiratory therapy equipment, excluding all associated costs such as, but not limited to, shipping, handling, and insurance costs.", [], (.fact "Adjusted Acquisition Cost — the price paid to a supplier by a provider for oxygen and respiratory therapy equipment, excluding all associated costs such as, but not limited to, shipping, handling, and insurance costs."), .nonoperative, 99838⟩,
  -- Customized Equipment — durable medical equipment that is made or adapted to meet the specific needs of a particular patient and that is sufficiently specialized or modified to preclude the use of such equipment by subsequent patients.
  ⟨.statement, "", .yes, .no, "Customized Equipment — durable medical equipment that is made or adapted to meet the specific needs of a particular patient and that is sufficiently specialized or modified to preclude the use of such equipment by subsequent patients.", [], (.fact "Customized Equipment — durable medical equipment that is made or adapted to meet the specific needs of a particular patient and that is sufficiently specialized or modified to preclude the use of such equipment by subsequent patients."), .nonoperative, 99839⟩,
  -- Customized equipment may be either custom fabricated or custom fitted.
  ⟨.permission, "Customized equipment", .yes, .no, "be either custom fabricated or custom fitted", [], (.fact "be either custom fabricated or custom fitted"), .review, 99840⟩,
  -- (1) custom fabricated — equipment made for a patient from measurement or patterns, or both.
  ⟨.statement, "", .yes, .no, "(1) custom fabricated — equipment made for a patient from measurement or patterns, or both.", [], (.fact "(1) custom fabricated — equipment made for a patient from measurement or patterns, or both."), .nonoperative, 99841⟩,
  -- The following list describes various types of custom-fabricated equipment:
  ⟨.purpose, "The following list", .yes, .no, "various types of custom-fabricated equipment", [], (.fact "various types of custom-fabricated equipment"), .review, 99842⟩,
  -- (a) casting — encasing a body part in a cast;
  ⟨.statement, "", .yes, .no, "(a) casting — encasing a body part in a cast;", [], (.fact "(a) casting — encasing a body part in a cast;"), .nonoperative, 99843⟩,
  -- (b) molded to patient model — equipment that is fabricated from a positive mold developed from a plaster cast taken of the involved portion of the patient's body;
  ⟨.statement, "", .yes, .no, "(b) molded to patient model — equipment that is fabricated from a positive mold developed from a plaster cast taken of the involved portion of the patient's body;", [], (.fact "(b) molded to patient model — equipment that is fabricated from a positive mold developed from a plaster cast taken of the involved portion of the patient's body;"), .nonoperative, 99844⟩,
  -- (c) non-molded — no casting or molding techniques are used in the fabrication of the equipment, which may be either a stock item or made from measurement or patterns, or both.
  ⟨.permission, "non-molded — no casting or molding techniques are used in the fabrication of the equipment", (.fact "which"), .no, "be either a stock item or made from measurement or patterns, or both", [], (.fact "be either a stock item or made from measurement or patterns, or both"), .review, 99845⟩,
  -- (2) custom fitted — no casting or molding techniques used in the fabrication of the equipment, which is a stock item that is fitted and adjusted to the patient.
  ⟨.statement, "", .yes, .no, "(2) custom fitted — no casting or molding techniques used in the fabrication of the equipment, which is a stock item that is fitted and adjusted to the patient.", [], (.fact "(2) custom fitted — no casting or molding techniques used in the fabrication of the equipment, which is a stock item that is fitted and adjusted to the patient."), .nonoperative, 99846⟩,
  -- Durable Medical Equipment — products that are:
  ⟨.statement, "", .yes, .no, "Durable Medical Equipment — products that are:", [], (.fact "Durable Medical Equipment — products that are:"), .nonoperative, 99847⟩,
  -- (1) fabricated primarily and customarily to fulfill a medical purpose;
  ⟨.statement, "", .yes, .no, "(1) fabricated primarily and customarily to fulfill a medical purpose;", [], (.fact "(1) fabricated primarily and customarily to fulfill a medical purpose;"), .nonoperative, 99848⟩,
  -- (2) generally useful only in the presence of illness or injury;
  ⟨.statement, "", .yes, .no, "(2) generally useful only in the presence of illness or injury;", [], (.fact "(2) generally useful only in the presence of illness or injury;"), .nonoperative, 99849⟩,
  -- (3) able to withstand repeated use over an extended period of time;
  ⟨.statement, "", .yes, .no, "(3) able to withstand repeated use over an extended period of time;", [], (.fact "(3) able to withstand repeated use over an extended period of time;"), .nonoperative, 99850⟩,
  -- and (4) appropriate for home use. Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "and (4) appropriate for home use. Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "and (4) appropriate for home use. Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99851⟩,
  -- Program Regulations 4-2 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23 EOHHS – the Executive Office of Health and Human Services established under M.G.L. c. 6A.
  ⟨.statement, "", .yes, .no, "Program Regulations 4-2 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23 EOHHS – the Executive Office of Health and Human Services established under M.G.L. c. 6A.", [], (.fact "Program Regulations 4-2 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23 EOHHS – the Executive Office of Health and Human Services established under M.G.L. c. 6A."), .nonoperative, 99852⟩,
  -- Licensed Physician — a physician who is licensed by the Massachusetts Board of Registration in Medicine or by the appropriate board of registration in the state in which the physician practices.
  ⟨.statement, "", .yes, .no, "Licensed Physician — a physician who is licensed by the Massachusetts Board of Registration in Medicine or by the appropriate board of registration in the state in which the physician practices.", [], (.fact "Licensed Physician — a physician who is licensed by the Massachusetts Board of Registration in Medicine or by the appropriate board of registration in the state in which the physician practices."), .nonoperative, 99853⟩,
  -- Licensed Respiratory Care Practitioner — a respiratory therapist or technician recognized by the Commonwealth of Massachusetts, Division of Registration, as qualified to provide respiratory care services in Massachusetts.
  ⟨.statement, "", .yes, .no, "Licensed Respiratory Care Practitioner — a respiratory therapist or technician recognized by the Commonwealth of Massachusetts, Division of Registration, as qualified to provide respiratory care services in Massachusetts.", [], (.fact "Licensed Respiratory Care Practitioner — a respiratory therapist or technician recognized by the Commonwealth of Massachusetts, Division of Registration, as qualified to provide respiratory care services in Massachusetts."), .nonoperative, 99854⟩,
  -- MassHealth ⎯ the medical assistance and benefit programs administered by EOHHS pursuant to Title XIX of the Social Security Act (42 U.S.C. 1396), Title XXI of the Social Security Act (42 U.S.C. 1397), M.G.L. c. 118E, and other applicable laws and waivers to provider and pay for medical services to eligible members.
  ⟨.statement, "", .yes, .no, "MassHealth ⎯ the medical assistance and benefit programs administered by EOHHS pursuant to Title XIX of the Social Security Act (42 U.S.C. 1396), Title XXI of the Social Security Act (42 U.S.C. 1397), M.G.L. c. 118E, and other applicable laws and waivers to provider and pay for medical services to eligible members.", [], (.fact "MassHealth ⎯ the medical assistance and benefit programs administered by EOHHS pursuant to Title XIX of the Social Security Act (42 U.S.C. 1396), Title XXI of the Social Security Act (42 U.S.C. 1397), M.G.L. c. 118E, and other applicable laws and waivers to provider and pay for medical services to eligible members."), .nonoperative, 99855⟩
]
def art7113p1 : Array Rule := #[
  -- Medical and Surgical Supplies — medical products that are:
  ⟨.statement, "", .yes, .no, "Medical and Surgical Supplies — medical products that are:", [], (.fact "Medical and Surgical Supplies — medical products that are:"), .nonoperative, 99856⟩,
  -- (1) fabricated primarily and customarily to fulfill a medical or surgical purpose;
  ⟨.statement, "", .yes, .no, "(1) fabricated primarily and customarily to fulfill a medical or surgical purpose;", [], (.fact "(1) fabricated primarily and customarily to fulfill a medical or surgical purpose;"), .nonoperative, 99857⟩,
  -- (2) generally useful only in the presence of illness or injury;
  ⟨.statement, "", .yes, .no, "(2) generally useful only in the presence of illness or injury;", [], (.fact "(2) generally useful only in the presence of illness or injury;"), .nonoperative, 99858⟩,
  -- (3) used in the treatment of a specific medical condition;
  ⟨.statement, "", .yes, .no, "(3) used in the treatment of a specific medical condition;", [], (.fact "(3) used in the treatment of a specific medical condition;"), .nonoperative, 99859⟩,
  -- and (4) nonreusable and disposable.
  ⟨.statement, "", .yes, .no, "and (4) nonreusable and disposable.", [], (.fact "and (4) nonreusable and disposable."), .nonoperative, 99860⟩,
  -- Member (formerly “recipient”) — a person determined by the MassHealth agency to be eligible for MassHealth.
  ⟨.statement, "", .yes, .no, "Member (formerly “recipient”) — a person determined by the MassHealth agency to be eligible for MassHealth.", [], (.fact "Member (formerly “recipient”) — a person determined by the MassHealth agency to be eligible for MassHealth."), .nonoperative, 99861⟩,
  -- Oximetry — provides estimates of arterial oxyhemoglobin saturation (SaO2) by utilizing selective wavelengths of light to determine noninvasively the percentage of hemoglobin saturated with oxygen.
  ⟨.statement, "", .yes, .no, "Oximetry — provides estimates of arterial oxyhemoglobin saturation (SaO2) by utilizing selective wavelengths of light to determine noninvasively the percentage of hemoglobin saturated with oxygen.", [], (.fact "Oximetry — provides estimates of arterial oxyhemoglobin saturation (SaO2) by utilizing selective wavelengths of light to determine noninvasively the percentage of hemoglobin saturated with oxygen."), .nonoperative, 99862⟩,
  -- Oxygen — gaseous or liquid medical-grade oxygen that conforms to United States Pharmacopoeia Standards.
  ⟨.statement, "", .yes, .no, "Oxygen — gaseous or liquid medical-grade oxygen that conforms to United States Pharmacopoeia Standards.", [], (.fact "Oxygen — gaseous or liquid medical-grade oxygen that conforms to United States Pharmacopoeia Standards."), .nonoperative, 99863⟩,
  -- Oxygen and Respiratory Therapy Equipment — equipment and supplies used in the administration of oxygen therapy or the administration of respiratory therapy.
  ⟨.statement, "", .yes, .no, "Oxygen and Respiratory Therapy Equipment — equipment and supplies used in the administration of oxygen therapy or the administration of respiratory therapy.", [], (.fact "Oxygen and Respiratory Therapy Equipment — equipment and supplies used in the administration of oxygen therapy or the administration of respiratory therapy."), .nonoperative, 99864⟩,
  -- Oxygen and Respiratory Therapy Equipment Provider ⎯ an organization or individual that has enrolled with MassHealth and has signed a provider contract with the MassHealth agency that meets all applicable requirements of 130 CMR 427.404 and 130 CMR 450.000: Administrative and Billing Regulations.
  ⟨.statement, "", .yes, .no, "Oxygen and Respiratory Therapy Equipment Provider ⎯ an organization or individual that has enrolled with MassHealth and has signed a provider contract with the MassHealth agency that meets all applicable requirements of 130 CMR 427.404 and 130 CMR 450.000: Administrative and Billing Regulations.", [], (.fact "Oxygen and Respiratory Therapy Equipment Provider ⎯ an organization or individual that has enrolled with MassHealth and has signed a provider contract with the MassHealth agency that meets all applicable requirements of 130 CMR 427.404 and 130 CMR 450.000: Administrative and Billing Regulations."), .nonoperative, 99865⟩,
  -- Oxygen and respiratory therapy equipment providers may include MassHealth providers also enrolled as MassHealth participating durable medical equipment and supplies (DME) providers, orthotic services providers, or prosthetic services providers who meet all program-specific requirements;
  ⟨.permission, "Oxygen and respiratory therapy equipment providers", .yes, .no, "include MassHealth providers also enrolled as MassHealth participating durable medical equipment and supplies (DME) providers, orthotic services providers, or prosthetic services providers who meet all program-specific requirements", [], (.fact "include MassHealth providers also enrolled as MassHealth participating durable medical equipment and supplies (DME) providers, orthotic services providers, or prosthetic services providers who meet all program-specific requirements"), .review, 99866⟩,
  -- and pharmacy providers eligible to enroll with an oxygen specialty under 130 CMR 427.404(B), who also meet all applicable requirements of 130 CMR 427.000.
  ⟨.statement, "", .yes, .no, "and pharmacy providers eligible to enroll with an oxygen specialty under 130 CMR 427.404(B), who also meet all applicable requirements of 130 CMR 427.000.", [], (.fact "and pharmacy providers eligible to enroll with an oxygen specialty under 130 CMR 427.404(B), who also meet all applicable requirements of 130 CMR 427.000."), .nonoperative, 99867⟩,
  -- Oxygen-Generating Equipment — any device suitable for domiciliary use that produces oxygen by any chemical or physical means, such as, but not limited to, oxygen concentrators and oxygen enrichers, and that conforms to such standards as may be required by federal or state law.
  ⟨.definition, "Oxygen-Generating Equipment — any device suitable for domiciliary use", (.fact "that produces oxygen by any chemical or physical"), .no, "such as, but not limited to, oxygen concentrators and oxygen enrichers, and that conforms to such standards as may be required by federal or state law", [], (.fact "such as, but not limited to, oxygen concentrators and oxygen enrichers, and that conforms to such standards as may be required by federal or state law"), .review, 99868⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99869⟩,
  -- Program Regulations 4-3 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23 Oxygen Delivery Systems — a comprehensive oxygen service that includes, but is not limited to, gaseous and liquid oxygen, oxygen-generating equipment and related delivery-systems container or cylinder, manifold system whenever high-volume oxygen is used, stand, cart, walker or stroller, supply reservoir, contents indicator, regulator with flow gauge, humidification devices, cannula, mask, and special administration device tubing and refill adapter.
  ⟨.inclusion, "Program Regulations 4-3 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23 Oxygen Delivery Systems — a comprehensive oxygen service", (.both (.fact "whenever high-volume oxygen is used, stand, cart, walker or stroller, supply reservoir, contents indicator, regulator with flow gauge, humidification devices, cannula, mask, and special administration device tubing and refill adapter") (.fact "that")), .no, "but is not limited to, gaseous and liquid oxygen, oxygen-generating equipment and related delivery-systems container or cylinder, manifold system", [], (.fact "but is not limited to, gaseous and liquid oxygen, oxygen-generating equipment and related delivery-systems container or cylinder, manifold system"), .review, 99870⟩,
  -- Oxygen Therapy — the administration of oxygen at concentrations greater than that in the ambient air with the intent of treating the signs and symptoms of tissue hypoxia resulting from abnormal blood oxygen levels.
  ⟨.purpose, "Oxygen Therapy — the administration of oxygen at concentrations greater than", (.fact "that in the ambient air with the"), .no, "treating the signs and symptoms of tissue hypoxia resulting from abnormal blood oxygen levels", [], (.fact "treating the signs and symptoms of tissue hypoxia resulting from abnormal blood oxygen levels"), .review, 99871⟩,
  -- Respiratory Therapy — treatment that maintains or improves the ventilatory function of the respiratory tract.
  ⟨.statement, "", .yes, .no, "Respiratory Therapy — treatment that maintains or improves the ventilatory function of the respiratory tract.", [], (.fact "Respiratory Therapy — treatment that maintains or improves the ventilatory function of the respiratory tract."), .nonoperative, 99872⟩,
  -- Respiratory Therapy Equipment and Supplies — modalities and necessary ancillary equipment generally used in the care and treatment of pulmonary insufficiency that are prescribed by a licensed physician or independent nurse practitioner for therapeutic and remedial effect and that meet standards required by federal or state law.
  ⟨.statement, "", .yes, .no, "Respiratory Therapy Equipment and Supplies — modalities and necessary ancillary equipment generally used in the care and treatment of pulmonary insufficiency that are prescribed by a licensed physician or independent nurse practitioner for therapeutic and remedial effect and that meet standards required by federal or state law.", [], (.fact "Respiratory Therapy Equipment and Supplies — modalities and necessary ancillary equipment generally used in the care and treatment of pulmonary insufficiency that are prescribed by a licensed physician or independent nurse practitioner for therapeutic and remedial effect and that meet standards required by federal or state law."), .nonoperative, 99873⟩,
  -- Respiratory therapy devices include, but are not limited to, the complete device and its related delivery-system accessories, including regulator, humidification and heating units, filters, cannulas, masks, and special administration device tubing adapters.
  ⟨.inclusion, "Respiratory therapy devices", .yes, .no, "but are not limited to, the complete device and its related delivery-system accessories, including regulator, humidification and heating units, filters, cannulas, masks, and special administration device tubing adapters", [], (.fact "but are not limited to, the complete device and its related delivery-system accessories, including regulator, humidification and heating units, filters, cannulas, masks, and special administration device tubing adapters"), .review, 99874⟩,
  -- Servicing Facility — a business or branch of a business where oxygen and respiratory therapy equipment, supplies, and services, especially repairs and replacements, can be obtained.
  ⟨.statement, "", .yes, .no, "Servicing Facility — a business or branch of a business where oxygen and respiratory therapy equipment, supplies, and services, especially repairs and replacements, can be obtained.", [], (.fact "Servicing Facility — a business or branch of a business where oxygen and respiratory therapy equipment, supplies, and services, especially repairs and replacements, can be obtained."), .nonoperative, 99875⟩,
  -- Usual and Customary Charge — the lowest fee charged by an oxygen and respiratory therapy equipment provider to the general public.
  ⟨.statement, "", .yes, .no, "Usual and Customary Charge — the lowest fee charged by an oxygen and respiratory therapy equipment provider to the general public.", [], (.fact "Usual and Customary Charge — the lowest fee charged by an oxygen and respiratory therapy equipment provider to the general public."), .nonoperative, 99876⟩
]
def art7113 : Article := ⟨7113,"130 CMR 427.402",(art7113p0 ++ art7113p1)⟩

-- 130 CMR 427.403 https://www.mass.gov/regulations/130-CMR-427000-oxygen-and-respiratory-therapy-equipment
def art7114p0 : Array Rule := #[
  -- (A) MassHealth Members. MassHealth covers oxygen and respiratory therapy equipment provided to eligible MassHealth members, subject to the restrictions and limitations described in regulations at 130 CMR 427.000 and 450.000: Administrative and Billing Regulations.
  ⟨.scope, "MassHealth Members. MassHealth", (.fact "subject to the restrictions and limitations described in regulations at 130 CMR 427.000 and 450.000: Administrative and Billing Regulations"), .no, "oxygen and respiratory therapy equipment provided to eligible MassHealth members", [], (.fact "oxygen and respiratory therapy equipment provided to eligible MassHealth members"), .review, 99877⟩,
  -- 130 CMR 450.105: Coverage Types specifically states, for each coverage type, which services are covered and which members are eligible to receive those services.
  ⟨.right, "130 CMR 450.105: Coverage Types specifically states, for each coverage type", (.fact "which services"), .no, "and which members are eligible to receive those services", [], (.fact "and which members are eligible to receive those services"), .review, 99878⟩,
  -- (B) Recipients of the Emergency Aid to the Elderly, Disabled and Children Program.
  ⟨.statement, "", .yes, .no, "(B) Recipients of the Emergency Aid to the Elderly, Disabled and Children Program.", [], (.fact "(B) Recipients of the Emergency Aid to the Elderly, Disabled and Children Program."), .nonoperative, 99879⟩,
  -- For information on covered services for recipients of the Emergency Aid to the Elderly, Disabled and Children Program, see 130 CMR 450.106: Emergency Aid to the Elderly, Disabled and Children Program.
  ⟨.statement, "", .yes, .no, "For information on covered services for recipients of the Emergency Aid to the Elderly, Disabled and Children Program, see 130 CMR 450.106: Emergency Aid to the Elderly, Disabled and Children Program.", [], (.fact "For information on covered services for recipients of the Emergency Aid to the Elderly, Disabled and Children Program, see 130 CMR 450.106: Emergency Aid to the Elderly, Disabled and Children Program."), .nonoperative, 99880⟩,
  -- (C) Verification of Member Eligibility.
  ⟨.statement, "", .yes, .no, "(C) Verification of Member Eligibility.", [], (.fact "(C) Verification of Member Eligibility."), .nonoperative, 99881⟩,
  -- For information about verifying member eligibility and coverage type, see 130 CMR 450.107: Eligible Members and the MassHealth Card.
  ⟨.statement, "", .yes, .no, "For information about verifying member eligibility and coverage type, see 130 CMR 450.107: Eligible Members and the MassHealth Card.", [], (.fact "For information about verifying member eligibility and coverage type, see 130 CMR 450.107: Eligible Members and the MassHealth Card."), .nonoperative, 99882⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99883⟩,
  -- Program Regulations 4-4 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23
  ⟨.statement, "", .yes, .no, "Program Regulations 4-4 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23", [], (.fact "Program Regulations 4-4 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23"), .nonoperative, 99884⟩
]
def art7114 : Article := ⟨7114,"130 CMR 427.403",art7114p0⟩

-- 130 CMR 427.404 https://www.mass.gov/regulations/130-CMR-427000-oxygen-and-respiratory-therapy-equipment
def art7115p0 : Array Rule := #[
  -- (A) Participating Provider Requirement.
  ⟨.statement, "", .yes, .no, "(A) Participating Provider Requirement.", [], (.fact "(A) Participating Provider Requirement."), .nonoperative, 99885⟩,
  -- Payment for the services described in 130 CMR 427.000 is made to oxygen and respiratory therapy equipment providers and repair service providers who are participating in MassHealth;
  ⟨.statement, "", .yes, .no, "Payment for the services described in 130 CMR 427.000 is made to oxygen and respiratory therapy equipment providers and repair service providers who are participating in MassHealth;", [], (.fact "Payment for the services described in 130 CMR 427.000 is made to oxygen and respiratory therapy equipment providers and repair service providers who are participating in MassHealth;"), .nonoperative, 99886⟩,
  -- to providers also enrolled as MassHealth participating durable medical equipment and supplies (DME) providers, orthotic services providers, or prosthetic services providers who meet all program-specific requirements;
  ⟨.statement, "", .yes, .no, "to providers also enrolled as MassHealth participating durable medical equipment and supplies (DME) providers, orthotic services providers, or prosthetic services providers who meet all program-specific requirements;", [], (.fact "to providers also enrolled as MassHealth participating durable medical equipment and supplies (DME) providers, orthotic services providers, or prosthetic services providers who meet all program-specific requirements;"), .nonoperative, 99887⟩,
  -- and to MassHealth-enrolled pharmacy providers who have been assigned an oxygen and respiratory therapy equipment specialty in accordance with 130 CMR 427.404(B).
  ⟨.statement, "", .yes, .no, "and to MassHealth-enrolled pharmacy providers who have been assigned an oxygen and respiratory therapy equipment specialty in accordance with 130 CMR 427.404(B).", [], (.fact "and to MassHealth-enrolled pharmacy providers who have been assigned an oxygen and respiratory therapy equipment specialty in accordance with 130 CMR 427.404(B)."), .nonoperative, 99888⟩,
  -- Participating oxygen and respiratory therapy equipment providers must be accredited by an accrediting body that is acceptable to the Centers for Medicare & Medicaid Services.
  ⟨.duty, "Participating oxygen and respiratory therapy equipment providers", .yes, .no, "be accredited by an accrediting body that is acceptable to the Centers for Medicare & Medicaid Services", [], (.fact "be accredited by an accrediting body that is acceptable to the Centers for Medicare & Medicaid Services"), .review, 99889⟩,
  -- Applicants must meet the requirements in 130 CMR 450.000: Administrative and Billing Regulations, as well as the requirements in 130 CMR 427.000.
  ⟨.duty, "Applicants", .yes, .no, "meet the requirements in 130 CMR 450.000: Administrative and Billing Regulations, as well as the requirements in 130 CMR 427.000", [], (.fact "meet the requirements in 130 CMR 450.000: Administrative and Billing Regulations, as well as the requirements in 130 CMR 427.000"), .review, 99890⟩,
  -- Participating oxygen and respiratory therapy equipment providers must continue to meet provider eligibility participation requirements throughout the period of their provider contract with the MassHealth agency.
  ⟨.duty, "Participating oxygen and respiratory therapy equipment providers", .yes, .no, "continue to meet provider eligibility participation requirements throughout the period of their provider contract with the MassHealth agency", [], (.fact "continue to meet provider eligibility participation requirements throughout the period of their provider contract with the MassHealth agency"), .draft, 99891⟩,
  -- (B) Pharmacy Providers Assigned Oxygen and Respiratory Therapy Equipment Specialty.
  ⟨.statement, "", .yes, .no, "(B) Pharmacy Providers Assigned Oxygen and Respiratory Therapy Equipment Specialty.", [], (.fact "(B) Pharmacy Providers Assigned Oxygen and Respiratory Therapy Equipment Specialty."), .nonoperative, 99892⟩,
  -- Applicants or providers enrolled as a MassHealth pharmacy provider under 130 CMR 406.000: Pharmacy Services may qualify to provide oxygen and respiratory therapy equipment services if the following conditions are met:
  ⟨.permission, "Applicants or providers enrolled as a MassHealth pharmacy provider under 130 CMR 406.000: Pharmacy Services", (.fact "if the following conditions are met"), .no, "qualify to provide oxygen and respiratory therapy equipment services", [], (.fact "qualify to provide oxygen and respiratory therapy equipment services"), .review, 99893⟩,
  -- (1) the applicant or provider meets all other conditions under CMR 427.000 to provide oxygen and respiratory therapy equipment and supplies;
  ⟨.statement, "", .yes, .no, "(1) the applicant or provider meets all other conditions under CMR 427.000 to provide oxygen and respiratory therapy equipment and supplies;", [], (.fact "(1) the applicant or provider meets all other conditions under CMR 427.000 to provide oxygen and respiratory therapy equipment and supplies;"), .nonoperative, 99894⟩,
  -- and (2) the MassHealth agency has assigned a specialty of oxygen and respiratory therapy equipment to the applicant’s or provider’s existing provider number for pharmacy services.
  ⟨.statement, "", .yes, .no, "and (2) the MassHealth agency has assigned a specialty of oxygen and respiratory therapy equipment to the applicant’s or provider’s existing provider number for pharmacy services.", [], (.fact "and (2) the MassHealth agency has assigned a specialty of oxygen and respiratory therapy equipment to the applicant’s or provider’s existing provider number for pharmacy services."), .nonoperative, 99895⟩,
  -- (C) In State. (1) A provider located in Massachusetts must engage in the business of supplying oxygen and respiratory therapy equipment to the public and must meet all state and local requirements for engaging in such business.
  ⟨.duty, "In State. (1) A provider located in Massachusetts", .yes, .no, "engage in the business of supplying oxygen and respiratory therapy equipment to the public and must meet all state and local requirements for engaging in such business", [], (.both (.fact "engage in the business of supplying oxygen and respiratory therapy equipment to the public") (.fact "meet all state and local requirements for engaging in such business")), .review, 99896⟩,
  -- (2) A provider located in Massachusetts must employ a minimum of one respiratory care practitioner licensed by the Commonwealth of Massachusetts.
  ⟨.duty, "A provider located in Massachusetts", .yes, .no, "employ a minimum of one respiratory care practitioner licensed by the Commonwealth of Massachusetts", [], (.fact "employ a minimum of one respiratory care practitioner licensed by the Commonwealth of Massachusetts"), .draft, 99897⟩,
  -- (3) A provider who furnishes services to recipients in Massachusetts and whose main office is located out of state must have a servicing facility in Massachusetts.
  ⟨.duty, "A provider", (.fact "who furnishes services to recipients in Massachusetts and whose main office is located out of state"), .no, "have a servicing facility in Massachusetts", [], (.fact "have a servicing facility in Massachusetts"), .review, 99898⟩,
  -- (D) Out of State. A provider located outside of Massachusetts is eligible to participate in MassHealth only if it participates in the Medicaid program (or equivalent) of the state in which it primarily conducts business and meets the requirements in 130 CMR 427.404(A).
  ⟨.right, "Out of State. A provider located outside of Massachusetts", (.fact "only if it participates in the Medicaid program (or equivalent) of the state in which it primarily conducts business and meets the requirements in 130 CMR 427.404(A)"), .no, "to participate in MassHealth", [], (.fact "to participate in MassHealth"), .review, 99899⟩
]
def art7115 : Article := ⟨7115,"130 CMR 427.404",art7115p0⟩

-- 130 CMR 427.405 https://www.mass.gov/regulations/130-CMR-427000-oxygen-and-respiratory-therapy-equipment
def art7116p0 : Array Rule := #[
  -- The Division pays for services provided in another state to the same extent that it pays for services within its boundaries if the services are provided to a recipient who is a resident of Massachusetts and any of the following conditions are met:
  ⟨.right, "The Division", (.fact "if the services are provided to a recipient who is a resident of Massachusetts and any of the following conditions are met"), .no, "for services provided in another state to the same extent that it pays for services within its boundaries", [], (.fact "for services provided in another state to the same extent that it pays for services within its boundaries"), .review, 99900⟩,
  -- (A) services are needed because of a medical emergency;
  ⟨.statement, "", .yes, .no, "(A) services are needed because of a medical emergency;", [], (.fact "(A) services are needed because of a medical emergency;"), .nonoperative, 99901⟩,
  -- (B) services are needed and the recipient’s health would be endangered if the recipient were required to travel to the Commonwealth;
  ⟨.statement, "", .yes, .no, "(B) services are needed and the recipient’s health would be endangered if the recipient were required to travel to the Commonwealth;", [], (.fact "(B) services are needed and the recipient’s health would be endangered if the recipient were required to travel to the Commonwealth;"), .nonoperative, 99902⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99903⟩,
  -- Program Regulations 4-5 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23
  ⟨.statement, "", .yes, .no, "Program Regulations 4-5 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23", [], (.fact "Program Regulations 4-5 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23"), .nonoperative, 99904⟩,
  -- (C) the Division determines, on the basis of medical advice, that the needed services, or necessary supplementary resources, are more readily available in another state;
  ⟨.statement, "", .yes, .no, "(C) the Division determines, on the basis of medical advice, that the needed services, or necessary supplementary resources, are more readily available in another state;", [], (.fact "(C) the Division determines, on the basis of medical advice, that the needed services, or necessary supplementary resources, are more readily available in another state;"), .nonoperative, 99905⟩,
  -- or (D) the recipient lives in an area of Massachusetts that borders another state, and it is a general practice of recipients in that area to use medical resources in the adjacent state.
  ⟨.statement, "", .yes, .no, "or (D) the recipient lives in an area of Massachusetts that borders another state, and it is a general practice of recipients in that area to use medical resources in the adjacent state.", [], (.fact "or (D) the recipient lives in an area of Massachusetts that borders another state, and it is a general practice of recipients in that area to use medical resources in the adjacent state."), .nonoperative, 99906⟩
]
def art7116 : Article := ⟨7116,"130 CMR 427.405",art7116p0⟩

-- 130 CMR 427.406 https://www.mass.gov/regulations/130-CMR-427000-oxygen-and-respiratory-therapy-equipment
def art7117p0 : Array Rule := #[
  -- The Division pays for the purchase, rental, and repair of oxygen and respiratory therapy equipment and supplies subject to the restrictions and limitations in 130 CMR 427.000.
  ⟨.right, "The Division", (.fact "subject to the restrictions and limitations in 130 CMR 427.000"), .no, "for the purchase, rental, and repair of oxygen and respiratory therapy equipment and supplies", [], (.fact "for the purchase, rental, and repair of oxygen and respiratory therapy equipment and supplies"), .review, 99907⟩
]
def art7117 : Article := ⟨7117,"130 CMR 427.406",art7117p0⟩

-- 130 CMR 427.407 https://www.mass.gov/regulations/130-CMR-427000-oxygen-and-respiratory-therapy-equipment
def art7118p0 : Array Rule := #[
  -- The Division does not pay for the following equipment and services:
  ⟨.exclusion, "The Division", .yes, .no, "for the following equipment and services", [], (.fact "for the following equipment and services"), .review, 99908⟩,
  -- (A) any equipment or services that are investigative or experimental in nature;
  ⟨.statement, "", .yes, .no, "(A) any equipment or services that are investigative or experimental in nature;", [], (.fact "(A) any equipment or services that are investigative or experimental in nature;"), .nonoperative, 99909⟩,
  -- (B) any equipment or services for which, under comparable circumstances, the provider does not customarily bill private patients who do not have health insurance;
  ⟨.statement, "", .yes, .no, "(B) any equipment or services for which, under comparable circumstances, the provider does not customarily bill private patients who do not have health insurance;", [], (.fact "(B) any equipment or services for which, under comparable circumstances, the provider does not customarily bill private patients who do not have health insurance;"), .nonoperative, 99910⟩,
  -- (C) nonmedical equipment or supplies.
  ⟨.statement, "", .yes, .no, "(C) nonmedical equipment or supplies.", [], (.fact "(C) nonmedical equipment or supplies."), .nonoperative, 99911⟩,
  -- Equipment that is used primarily and customarily for a nonmedical purpose is not considered medical equipment, even if such equipment has a medically related use.
  ⟨.statement, "", .yes, .no, "Equipment that is used primarily and customarily for a nonmedical purpose is not considered medical equipment, even if such equipment has a medically related use.", [], (.fact "Equipment that is used primarily and customarily for a nonmedical purpose is not considered medical equipment, even if such equipment has a medically related use."), .nonoperative, 99912⟩,
  -- For example, equipment whose primary function is environmental control, comfort, or convenience is not reimbursable;
  ⟨.exclusion, "For example, equipment", (.fact "whose primary function is environmental control, comfort, or convenience"), .no, "For example, equipment whose primary function is environmental control, comfort, or convenience is not reimbursable;", [], (.fact "For example, equipment whose primary function is environmental control, comfort, or convenience is not reimbursable;"), .review, 99913⟩,
  -- (D) any equipment or services that are not both necessary and reasonable for the treatment of a recipient’s pulmonary condition.
  ⟨.statement, "", .yes, .no, "(D) any equipment or services that are not both necessary and reasonable for the treatment of a recipient’s pulmonary condition.", [], (.fact "(D) any equipment or services that are not both necessary and reasonable for the treatment of a recipient’s pulmonary condition."), .nonoperative, 99914⟩,
  -- This includes but is not limited to:
  ⟨.inclusion, "This", .yes, .no, "but is not limited to", [], (.fact "but is not limited to"), .review, 99915⟩,
  -- (1) equipment or services that cannot, based on medical standards as determined by the Division, reasonably be expected to make a meaningful contribution to the treatment of a recipient’s pulmonary condition;
  ⟨.ban, "equipment or services", (.fact "that"), .no, "based on medical standards as determined by the Division, reasonably be expected to make a meaningful contribution to the treatment of a recipient’s pulmonary condition", [], (.fact "based on medical standards as determined by the Division, reasonably be expected to make a meaningful contribution to the treatment of a recipient’s pulmonary condition"), .review, 99916⟩,
  -- (2) equipment or services that are substantially more costly than a medically appropriate and feasible alternative;
  ⟨.statement, "", .yes, .no, "(2) equipment or services that are substantially more costly than a medically appropriate and feasible alternative;", [], (.fact "(2) equipment or services that are substantially more costly than a medically appropriate and feasible alternative;"), .nonoperative, 99917⟩,
  -- and (3) equipment or services that serve essentially the same purpose as equipment already available to the recipient;
  ⟨.statement, "", .yes, .no, "and (3) equipment or services that serve essentially the same purpose as equipment already available to the recipient;", [], (.fact "and (3) equipment or services that serve essentially the same purpose as equipment already available to the recipient;"), .nonoperative, 99918⟩,
  -- (E) accessory equipment (except when the item it accessorizes is reimbursable);
  ⟨.right, "accessory equipment (", .yes, (.fact "except when the item it accessorizes"), ")", [], (.fact ")"), .review, 99919⟩,
  -- (F) the repair of equipment that is not reimbursable under these regulations;
  ⟨.exclusion, "the repair of equipment", (.fact "that"), .no, "under these regulations", [], (.fact "under these regulations"), .review, 99920⟩,
  -- (G) routine periodic testing, cleaning, regulating, and checking of equipment.
  ⟨.statement, "", .yes, .no, "(G) routine periodic testing, cleaning, regulating, and checking of equipment.", [], (.fact "(G) routine periodic testing, cleaning, regulating, and checking of equipment."), .nonoperative, 99921⟩,
  -- This limitation does not apply to extensive maintenance that, based on the manufacturer’s recommendations, must be performed by authorized technicians.
  ⟨.exceptionRule, "This limitation", .yes, .no, "extensive maintenance that, based on the manufacturer’s recommendations, must be performed by authorized technicians", [], (.fact "extensive maintenance that, based on the manufacturer’s recommendations, must be performed by authorized technicians"), .review, 99922⟩,
  -- Such extensive maintenance is a repair service reimbursable under 130 CMR 427.426;
  ⟨.statement, "", .yes, .no, "Such extensive maintenance is a repair service reimbursable under 130 CMR 427.426;", [], (.fact "Such extensive maintenance is a repair service reimbursable under 130 CMR 427.426;"), .nonoperative, 99923⟩,
  -- (H) equipment and supplies that are not of proven quality and dependability;
  ⟨.statement, "", .yes, .no, "(H) equipment and supplies that are not of proven quality and dependability;", [], (.fact "(H) equipment and supplies that are not of proven quality and dependability;"), .nonoperative, 99924⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99925⟩,
  -- Program Regulations 4-6 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23
  ⟨.statement, "", .yes, .no, "Program Regulations 4-6 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23", [], (.fact "Program Regulations 4-6 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23"), .nonoperative, 99926⟩,
  -- (I) equipment that does not conform to all applicable federal and state product standards;
  ⟨.statement, "", .yes, .no, "(I) equipment that does not conform to all applicable federal and state product standards;", [], (.fact "(I) equipment that does not conform to all applicable federal and state product standards;"), .nonoperative, 99927⟩,
  -- and (J) diagnostic tests used to determine the medical need for oxygen or respiratory therapy equipment, or associated medical supplies.
  ⟨.statement, "", .yes, .no, "and (J) diagnostic tests used to determine the medical need for oxygen or respiratory therapy equipment, or associated medical supplies.", [], (.fact "and (J) diagnostic tests used to determine the medical need for oxygen or respiratory therapy equipment, or associated medical supplies."), .nonoperative, 99928⟩
]
def art7118 : Article := ⟨7118,"130 CMR 427.407",art7118p0⟩

-- 130 CMR 427.408 https://www.mass.gov/regulations/130-CMR-427000-oxygen-and-respiratory-therapy-equipment
def art7119p0 : Array Rule := #[
  -- (A) The purchase or rental of any equipment or services described in 130 CMR 427.000 is reimbursable only after the provider has obtained a written prescription signed by a licensed physician or independent nurse practitioner.
  ⟨.statement, "", .yes, .no, "(A) The purchase or rental of any equipment or services described in 130 CMR 427.000 is reimbursable only after the provider has obtained a written prescription signed by a licensed physician or independent nurse practitioner.", [], (.fact "(A) The purchase or rental of any equipment or services described in 130 CMR 427.000 is reimbursable only after the provider has obtained a written prescription signed by a licensed physician or independent nurse practitioner."), .nonoperative, 99929⟩,
  -- The prescription must be dated within 90 days of the initial date of service and include the following information:
  ⟨.duty, "The prescription", .yes, .no, "be dated within 90 days of the initial date of service and include the following information", [⟨"within 90 days",.le,90,1,"day"⟩], (.fact "be dated within 90 days of the initial date of service and include the following information"), .review, 99930⟩,
  -- (1) the recipient’s name, address, and recipient identification number (RID);
  ⟨.statement, "", .yes, .no, "(1) the recipient’s name, address, and recipient identification number (RID);", [], (.fact "(1) the recipient’s name, address, and recipient identification number (RID);"), .nonoperative, 99931⟩,
  -- (2) the oxygen and respiratory equipment requested;
  ⟨.statement, "", .yes, .no, "(2) the oxygen and respiratory equipment requested;", [], (.fact "(2) the oxygen and respiratory equipment requested;"), .nonoperative, 99932⟩,
  -- (3) the diagnosis associated with the prescribed therapy
  ⟨.statement, "", .yes, .no, "(3) the diagnosis associated with the prescribed therapy", [], (.fact "(3) the diagnosis associated with the prescribed therapy"), .nonoperative, 99933⟩,
  -- (4) specific therapeutic objectives;
  ⟨.statement, "", .yes, .no, "(4) specific therapeutic objectives;", [], (.fact "(4) specific therapeutic objectives;"), .nonoperative, 99934⟩,
  -- (5) for oxygen therapy equipment, the liter flow and hours per day;
  ⟨.statement, "", .yes, .no, "(5) for oxygen therapy equipment, the liter flow and hours per day;", [], (.fact "(5) for oxygen therapy equipment, the liter flow and hours per day;"), .nonoperative, 99935⟩,
  -- (6) for respiratory therapy equipment, the frequency of use per day;
  ⟨.statement, "", .yes, .no, "(6) for respiratory therapy equipment, the frequency of use per day;", [], (.fact "(6) for respiratory therapy equipment, the frequency of use per day;"), .nonoperative, 99936⟩,
  -- (7) the estimated length of time that the equipment will be used by the recipient;
  ⟨.procedure, "the estimated length of time", (.fact "that the equipment"), .no, "be used by the recipient", [], (.fact "be used by the recipient"), .review, 99937⟩,
  -- (8) the prescriber’s address and telephone number;
  ⟨.statement, "", .yes, .no, "(8) the prescriber’s address and telephone number;", [], (.fact "(8) the prescriber’s address and telephone number;"), .nonoperative, 99938⟩,
  -- and (9) the date the prescription was signed by the prescriber.
  ⟨.statement, "", .yes, .no, "and (9) the date the prescription was signed by the prescriber.", [], (.fact "and (9) the date the prescription was signed by the prescriber."), .nonoperative, 99939⟩,
  -- (B) The Division shall accept a prescription in the following forms:
  ⟨.duty, "The Division", .yes, .no, "accept a prescription in the following forms", [], (.fact "accept a prescription in the following forms"), .review, 99940⟩,
  -- (1) on a sheet from the prescriber’s desk pad;
  ⟨.statement, "", .yes, .no, "(1) on a sheet from the prescriber’s desk pad;", [], (.fact "(1) on a sheet from the prescriber’s desk pad;"), .nonoperative, 99941⟩,
  -- (2) on the prescriber’s letterhead stationery;
  ⟨.statement, "", .yes, .no, "(2) on the prescriber’s letterhead stationery;", [], (.fact "(2) on the prescriber’s letterhead stationery;"), .nonoperative, 99942⟩,
  -- or (3) on a Certificate of Medical Necessity from the Durable Medical Equipment Regional Carrier (DMERC) for the federal Health Care Financing Administration’s Region A.
  ⟨.statement, "", .yes, .no, "or (3) on a Certificate of Medical Necessity from the Durable Medical Equipment Regional Carrier (DMERC) for the federal Health Care Financing Administration’s Region A.", [], (.fact "or (3) on a Certificate of Medical Necessity from the Durable Medical Equipment Regional Carrier (DMERC) for the federal Health Care Financing Administration’s Region A."), .nonoperative, 99943⟩,
  -- If this certificate is used, it must be completed in accordance with the instructions established by the Region A DMERC and satisfy all requirements in 130 CMR 427.000.
  ⟨.duty, "it", (.fact "If this certificate is used"), .no, "be completed in accordance with the instructions established by the Region A DMERC and satisfy all requirements in 130 CMR 427.000", [], (.fact "be completed in accordance with the instructions established by the Region A DMERC and satisfy all requirements in 130 CMR 427.000"), .review, 99944⟩
]
def art7119 : Article := ⟨7119,"130 CMR 427.408",art7119p0⟩

-- 130 CMR 427.409 https://www.mass.gov/regulations/130-CMR-427000-oxygen-and-respiratory-therapy-equipment
def art7120p0 : Array Rule := #[
  -- (A) The Division requires that the provider obtain prior authorization as a prerequisite to payment for the oxygen and respiratory therapy equipment and services listed in 130 CMR 427.410 and 427.411, except as specified in 130 CMR 427.427(B).
  ⟨.statement, "", .yes, .no, "(A) The Division requires that the provider obtain prior authorization as a prerequisite to payment for the oxygen and respiratory therapy equipment and services listed in 130 CMR 427.410 and 427.411, except as specified in 130 CMR 427.427(B).", [], (.fact "(A) The Division requires that the provider obtain prior authorization as a prerequisite to payment for the oxygen and respiratory therapy equipment and services listed in 130 CMR 427.410 and 427.411, except as specified in 130 CMR 427.427(B)."), .nonoperative, 99945⟩,
  -- Prior authorization determines only the medical necessity of the authorized item or service and does not waive any other prerequisites to payment such as recipient eligibility or resort to health insurance payment.
  ⟨.statement, "", .yes, .no, "Prior authorization determines only the medical necessity of the authorized item or service and does not waive any other prerequisites to payment such as recipient eligibility or resort to health insurance payment.", [], (.fact "Prior authorization determines only the medical necessity of the authorized item or service and does not waive any other prerequisites to payment such as recipient eligibility or resort to health insurance payment."), .nonoperative, 99946⟩,
  -- (B) Providers must submit requests for prior authorization in accordance with the instructions in Subchapter 5 of the Oxygen and Respiratory Therapy Equipment Manual.
  ⟨.duty, "Providers", .yes, .no, "submit requests for prior authorization in accordance with the instructions in Subchapter 5 of the Oxygen and Respiratory Therapy Equipment Manual", [], (.fact "submit requests for prior authorization in accordance with the instructions in Subchapter 5 of the Oxygen and Respiratory Therapy Equipment Manual"), .review, 99947⟩,
  -- Before determining the medical necessity of an item or service for which prior authorization is requested, the Division may, at its discretion, require the prescriber to submit an assessment of the recipient's pulmonary disability and to describe the specific therapeutic goals of the requested service.
  ⟨.permission, "the Division", (.fact "Before determining the medical necessity of an item or service for which prior authorization is requested"), .no, "at its discretion, require the prescriber to submit an assessment of the recipient's pulmonary disability and to describe the specific therapeutic goals of the requested service", [], (.fact "at its discretion, require the prescriber to submit an assessment of the recipient's pulmonary disability and to describe the specific therapeutic goals of the requested service"), .review, 99948⟩,
  -- (C) For each item requested, the prior-authorization request must include an invoice that reflects the provider's adjusted acquisition cost as described in 130 CMR 427.420.
  ⟨.duty, "For each item requested, the prior-authorization request", .yes, .no, "include an invoice that reflects the provider's adjusted acquisition cost as described in 130 CMR 427.420", [], (.fact "include an invoice that reflects the provider's adjusted acquisition cost as described in 130 CMR 427.420"), .review, 99949⟩,
  -- The invoice must be placed in the recipient's record and made available to the Division pursuant to 130 CMR 427.430.
  ⟨.duty, "The invoice", .yes, .no, "be placed in the recipient's record and made available to the Division pursuant to 130 CMR 427.430", [], (.fact "be placed in the recipient's record and made available to the Division pursuant to 130 CMR 427.430"), .review, 99950⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99951⟩,
  -- Program Regulations 4-7 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23
  ⟨.statement, "", .yes, .no, "Program Regulations 4-7 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23", [], (.fact "Program Regulations 4-7 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23"), .nonoperative, 99952⟩,
  -- (D) The provider must submit the prior-authorization request within 90 days of the requested date of service (date of delivery).
  ⟨.duty, "The provider", .yes, .no, "submit the prior-authorization request within 90 days of the requested date of service (date of delivery)", [⟨"within 90 days",.le,90,1,"day"⟩], (.both (.fact "submit the prior-authorization request") (.quantity "elapsed | within 90 days of the requested date of service (date of delivery)" ⟨"within 90 days",.le,90,1,"day"⟩)), .review, 99953⟩,
  -- Failure to submit the request within this 90-day period will result in denial of the request.
  ⟨.procedure, "Failure to submit the request within this 90-day period", .yes, .no, "result in denial of the request", [], (.fact "result in denial of the request"), .review, 99954⟩,
  -- (E) The Division will send written notification of the prior authorization decision to the recipient and the provider.
  ⟨.procedure, "The Division", .yes, .no, "send written notification of the prior authorization decision to the recipient and the provider", [], (.fact "send written notification of the prior authorization decision to the recipient and the provider"), .review, 99955⟩,
  -- The notification will indicate approval, deferral because additional information is necessary, modification, or denial.
  ⟨.procedure, "The notification", .yes, .no, "indicate approval, deferral because additional information is necessary, modification, or denial", [], (.fact "indicate approval, deferral because additional information is necessary, modification, or denial"), .review, 99956⟩,
  -- Notification of denial will include the reason for denial.
  ⟨.procedure, "Notification of denial", .yes, .no, "include the reason for denial", [], (.fact "include the reason for denial"), .review, 99957⟩,
  -- The recipient, the provider, and the prescriber have the right to resubmit a request and furnish additional information.
  ⟨.right, "The recipient, the provider, and the prescriber", .yes, .no, "resubmit a request and furnish additional information", [], (.fact "resubmit a request and furnish additional information"), .review, 99958⟩,
  -- The recipient may appeal the denial of a prior-authorization request within 30 days after the date of the notice of denial.
  ⟨.permission, "The recipient", .yes, .no, "appeal the denial of a prior-authorization request within 30 days after the date of the notice of denial", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "appeal the denial of a prior-authorization request within 30 days after the date of the notice of denial"), .review, 99959⟩,
  -- Procedures for such an appeal are set forth in 130 CMR 610.000.
  ⟨.statement, "", .yes, .no, "Procedures for such an appeal are set forth in 130 CMR 610.000.", [], (.fact "Procedures for such an appeal are set forth in 130 CMR 610.000."), .nonoperative, 99960⟩
]
def art7120 : Article := ⟨7120,"130 CMR 427.409",art7120p0⟩

-- 130 CMR 427.410 https://www.mass.gov/regulations/130-CMR-427000-oxygen-and-respiratory-therapy-equipment
def art7121p0 : Array Rule := #[
  -- The purchase of any of the following requires prior authorization:
  ⟨.statement, "", .yes, .no, "The purchase of any of the following requires prior authorization:", [], (.fact "The purchase of any of the following requires prior authorization:"), .nonoperative, 99961⟩,
  -- (A) oxygen or respiratory therapy equipment costing more than $35.00;
  ⟨.statement, "", .yes, .no, "(A) oxygen or respiratory therapy equipment costing more than $35.00;", [], (.fact "(A) oxygen or respiratory therapy equipment costing more than $35.00;"), .nonoperative, 99962⟩,
  -- (B) gaseous or liquid oxygen; and
  ⟨.statement, "", .yes, .no, "(B) gaseous or liquid oxygen; and", [], (.fact "(B) gaseous or liquid oxygen; and"), .nonoperative, 99963⟩,
  -- (C) repair services costing more than $35.00.
  ⟨.statement, "", .yes, .no, "(C) repair services costing more than $35.00.", [], (.fact "(C) repair services costing more than $35.00."), .nonoperative, 99964⟩
]
def art7121 : Article := ⟨7121,"130 CMR 427.410",art7121p0⟩

-- 130 CMR 427.411 https://www.mass.gov/regulations/130-CMR-427000-oxygen-and-respiratory-therapy-equipment
def art7122p0 : Array Rule := #[
  -- The rental of any of the following requires prior authorization:
  ⟨.statement, "", .yes, .no, "The rental of any of the following requires prior authorization:", [], (.fact "The rental of any of the following requires prior authorization:"), .nonoperative, 99965⟩,
  -- (A) oxygen or respiratory therapy delivery systems;
  ⟨.statement, "", .yes, .no, "(A) oxygen or respiratory therapy delivery systems;", [], (.fact "(A) oxygen or respiratory therapy delivery systems;"), .nonoperative, 99966⟩,
  -- (B) suction apparatus; (C) nebulizers;
  ⟨.statement, "", .yes, .no, "(B) suction apparatus; (C) nebulizers;", [], (.fact "(B) suction apparatus; (C) nebulizers;"), .nonoperative, 99967⟩,
  -- (D) intermittent positive pressure breathing (IPPB) machines;
  ⟨.statement, "", .yes, .no, "(D) intermittent positive pressure breathing (IPPB) machines;", [], (.fact "(D) intermittent positive pressure breathing (IPPB) machines;"), .nonoperative, 99968⟩,
  -- and (E) equipment that is not listed as a rental item in Subchapter 6 of the Oxygen and Respiratory Therapy Equipment Manual.
  ⟨.statement, "", .yes, .no, "and (E) equipment that is not listed as a rental item in Subchapter 6 of the Oxygen and Respiratory Therapy Equipment Manual.", [], (.fact "and (E) equipment that is not listed as a rental item in Subchapter 6 of the Oxygen and Respiratory Therapy Equipment Manual."), .nonoperative, 99969⟩,
  -- (130 CMR 427.412 through 427.419 Reserved) Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "(130 CMR 427.412 through 427.419 Reserved) Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "(130 CMR 427.412 through 427.419 Reserved) Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99970⟩,
  -- Program Regulations 4-8 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23
  ⟨.statement, "", .yes, .no, "Program Regulations 4-8 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23", [], (.fact "Program Regulations 4-8 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23"), .nonoperative, 99971⟩
]
def art7122 : Article := ⟨7122,"130 CMR 427.411",art7122p0⟩

-- 130 CMR 427.420 https://www.mass.gov/regulations/130-CMR-427000-oxygen-and-respiratory-therapy-equipment
def art7123p0 : Array Rule := #[
  -- (A) The adjusted acquisition cost must not exceed the manufacturer’s current catalog (list) price and must be evidenced by the purchase price of the equipment listed on a copy of a receipted invoice from the seller.
  ⟨.ban, "The adjusted acquisition cost", .yes, .no, "exceed the manufacturer’s current catalog (list) price and must be evidenced by the purchase price of the equipment listed on a copy of a receipted invoice from the seller", [], (.fact "exceed the manufacturer’s current catalog (list) price and must be evidenced by the purchase price of the equipment listed on a copy of a receipted invoice from the seller"), .review, 99972⟩,
  -- (B) Any additional discounts must be properly disclosed and appropriately reflected in the cost claimed or charges made by the provider pursuant to M.G.L. c. 118E, § 41, and U.S.C. § 1320a- 7b(b)(3)(A).
  ⟨.duty, "Any additional discounts", .yes, .no, "be properly disclosed and appropriately reflected in the cost claimed or charges made by the provider pursuant to M.G.L. c. 118E, § 41, and U.S.C. § 1320a- 7b(b)(3)(A)", [], (.fact "be properly disclosed and appropriately reflected in the cost claimed or charges made by the provider pursuant to M.G.L. c. 118E, § 41, and U.S.C. § 1320a- 7b(b)(3)(A)"), .review, 99973⟩,
  -- (C) If the equipment has not been purchased by the provider at the time of the prior-authorization request, a quote reflecting the absolute lowest price of the item and the catalog (list) price may be substituted for the receipted invoice.
  ⟨.permission, "a quote reflecting the absolute lowest price of the item and the catalog (list) price", (.fact "If the equipment has not been purchased by the provider at the time of the prior-authorization request"), .no, "be substituted for the receipted invoice", [], (.fact "be substituted for the receipted invoice"), .review, 99974⟩,
  -- The quotation shall be on the manufacturer’s letterhead or form and be addressed to the provider.
  ⟨.duty, "The quotation", .yes, .no, "be on the manufacturer’s letterhead or form and be addressed to the provider", [], (.fact "be on the manufacturer’s letterhead or form and be addressed to the provider"), .review, 99975⟩,
  -- (D) The actual receipted invoice must be placed in the recipient’s records.
  ⟨.duty, "The actual receipted invoice", .yes, .no, "be placed in the recipient’s records", [], (.fact "be placed in the recipient’s records"), .review, 99976⟩,
  -- This record shall be maintained and available to the Division pursuant to 130 CMR 427.430.
  ⟨.duty, "This record", .yes, .no, "be maintained and available to the Division pursuant to 130 CMR 427.430", [], (.fact "be maintained and available to the Division pursuant to 130 CMR 427.430"), .review, 99977⟩
]
def art7123 : Article := ⟨7123,"130 CMR 427.420",art7123p0⟩

-- 130 CMR 427.421 https://www.mass.gov/regulations/130-CMR-427000-oxygen-and-respiratory-therapy-equipment
def art7124p0 : Array Rule := #[
  -- The Massachusetts Division of Health Care Finance and Policy determines the maximum allowable fees for oxygen and respiratory therapy equipment.
  ⟨.statement, "", .yes, .no, "The Massachusetts Division of Health Care Finance and Policy determines the maximum allowable fees for oxygen and respiratory therapy equipment.", [], (.fact "The Massachusetts Division of Health Care Finance and Policy determines the maximum allowable fees for oxygen and respiratory therapy equipment."), .nonoperative, 99978⟩,
  -- Payment is always subject to the conditions, exclusions, and limitations set forth in 130 CMR 427.000.
  ⟨.statement, "", .yes, .no, "Payment is always subject to the conditions, exclusions, and limitations set forth in 130 CMR 427.000.", [], (.fact "Payment is always subject to the conditions, exclusions, and limitations set forth in 130 CMR 427.000."), .nonoperative, 99979⟩
]
def art7124 : Article := ⟨7124,"130 CMR 427.421",art7124p0⟩

-- 130 CMR 427.422 https://www.mass.gov/regulations/130-CMR-427000-oxygen-and-respiratory-therapy-equipment
def art7125p0 : Array Rule := #[
  -- (A) Some services listed in Subchapter 6 of the Oxygen and Respiratory Therapy Equipment Manual are designated “I.C.”, an abbreviation for individual consideration.
  ⟨.statement, "", .yes, .no, "(A) Some services listed in Subchapter 6 of the Oxygen and Respiratory Therapy Equipment Manual are designated “I.C.”, an abbreviation for individual consideration.", [], (.fact "(A) Some services listed in Subchapter 6 of the Oxygen and Respiratory Therapy Equipment Manual are designated “I.C.”, an abbreviation for individual consideration."), .nonoperative, 99980⟩,
  -- Individual consideration means that a fee could not be established by the Division of Health Care Finance and Policy.
  ⟨.definition, "Individual consideration", .yes, .no, "that a fee could not be established by the Division of Health Care Finance and Policy", [], (.fact "that a fee could not be established by the Division of Health Care Finance and Policy"), .review, 99981⟩,
  -- The payment for an individual-consideration service will be determined by the Division’s professional advisors.
  ⟨.procedure, "The payment for an individual-consideration service", .yes, .no, "be determined by the Division’s professional advisors", [], (.fact "be determined by the Division’s professional advisors"), .review, 99982⟩,
  -- Before making a determination, the Division's professional advisors will analyze the provider’s report of services submitted, the cost of constructing or adapting the device, and the adjusted acquisition cost of the materials.
  ⟨.procedure, "the Division's professional advisors", (.fact "Before making a determination"), .no, "analyze the provider’s report of services submitted, the cost of constructing or adapting the device, and the adjusted acquisition cost of the materials", [], (.fact "analyze the provider’s report of services submitted, the cost of constructing or adapting the device, and the adjusted acquisition cost of the materials"), .review, 99983⟩,
  -- (B) Providers must maintain adequate records to determine the appropriateness of individual- consideration claims and must provide these documents to the Division upon demand.
  ⟨.duty, "Providers", (.fact "upon demand"), .no, "maintain adequate records to determine the appropriateness of individual- consideration claims and must provide these documents to the Division", [], (.both (.fact "maintain adequate records to determine the appropriateness of individual- consideration claims") (.fact "provide these documents to the Division")), .review, 99984⟩,
  -- Payment to a provider for an individual-consideration claim shall be in accordance with 130 CMR 427.000.
  ⟨.duty, "Payment to a provider for an individual-consideration claim", .yes, .no, "be in accordance with 130 CMR 427.000", [], (.fact "be in accordance with 130 CMR 427.000"), .review, 99985⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 99986⟩,
  -- Program Regulations 4-9 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23
  ⟨.statement, "", .yes, .no, "Program Regulations 4-9 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23", [], (.fact "Program Regulations 4-9 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23"), .nonoperative, 99987⟩
]
def art7125 : Article := ⟨7125,"130 CMR 427.422",art7125p0⟩

-- 130 CMR 427.423 https://www.mass.gov/regulations/130-CMR-427000-oxygen-and-respiratory-therapy-equipment
def art7126p0 : Array Rule := #[
  -- (A) Payment to a provider for the purchase of oxygen and respiratory therapy equipment shall be the lowest of:
  ⟨.construction, "Payment to a provider for the purchase of oxygen and respiratory therapy equipment", .yes, .no, "be the lowest of", [], (.fact "be the lowest of"), .review, 99988⟩,
  -- (1) the provider’s usual and customary charge to the general public;
  ⟨.statement, "", .yes, .no, "(1) the provider’s usual and customary charge to the general public;", [], (.fact "(1) the provider’s usual and customary charge to the general public;"), .nonoperative, 99989⟩,
  -- (2) the adjusted acquisition cost of the item plus a markup not to exceed:
  ⟨.statement, "", .yes, .no, "(2) the adjusted acquisition cost of the item plus a markup not to exceed:", [], (.fact "(2) the adjusted acquisition cost of the item plus a markup not to exceed:"), .nonoperative, 99990⟩,
  -- (a) 50% for any item whose adjusted acquisition cost is less than $25;
  ⟨.statement, "", .yes, .no, "(a) 50% for any item whose adjusted acquisition cost is less than $25;", [⟨"less than $25",.lt,25,1,"dollar"⟩], (.fact "(a) 50% for any item whose adjusted acquisition cost is less than $25;"), .nonoperative, 99991⟩,
  -- (b) 45% for any item whose adjusted acquisition cost is $25 or greater and less than $100;
  ⟨.statement, "", .yes, .no, "(b) 45% for any item whose adjusted acquisition cost is $25 or greater and less than $100;", [⟨"less than $100",.lt,100,1,"dollar"⟩], (.fact "(b) 45% for any item whose adjusted acquisition cost is $25 or greater and less than $100;"), .nonoperative, 99992⟩,
  -- (c) 40% for any item whose adjusted acquisition cost is $100 or greater and less than $200;
  ⟨.statement, "", .yes, .no, "(c) 40% for any item whose adjusted acquisition cost is $100 or greater and less than $200;", [⟨"less than $200",.lt,200,1,"dollar"⟩], (.fact "(c) 40% for any item whose adjusted acquisition cost is $100 or greater and less than $200;"), .nonoperative, 99993⟩,
  -- (d) 35% for any item whose adjusted acquisition cost is $200 or greater and less than $300;
  ⟨.statement, "", .yes, .no, "(d) 35% for any item whose adjusted acquisition cost is $200 or greater and less than $300;", [⟨"less than $300",.lt,300,1,"dollar"⟩], (.fact "(d) 35% for any item whose adjusted acquisition cost is $200 or greater and less than $300;"), .nonoperative, 99994⟩,
  -- or (e) 30% for any item whose adjusted acquisition cost is $300 or greater;
  ⟨.statement, "", .yes, .no, "or (e) 30% for any item whose adjusted acquisition cost is $300 or greater;", [], (.fact "or (e) 30% for any item whose adjusted acquisition cost is $300 or greater;"), .nonoperative, 99995⟩,
  -- and (3) the fee set forth in the applicable fee schedule of the Division of Health Care Finance and Policy.
  ⟨.statement, "", .yes, .no, "and (3) the fee set forth in the applicable fee schedule of the Division of Health Care Finance and Policy.", [], (.fact "and (3) the fee set forth in the applicable fee schedule of the Division of Health Care Finance and Policy."), .nonoperative, 99996⟩,
  -- (B) When oxygen is provided in partially full tanks, the rate of payment shall be prorated by multiplying the maximum allowable fee by the percentage of the complete tank consumed.
  ⟨.duty, "the rate of payment", (.fact "When oxygen is provided in partially full tanks"), .no, "be prorated by multiplying the maximum allowable fee by the percentage of the complete tank consumed", [], (.fact "be prorated by multiplying the maximum allowable fee by the percentage of the complete tank consumed"), .review, 99997⟩,
  -- (C) Payment for the following is included in the fee for the purchase of gaseous and liquid oxygen calculated in accordance with 130 CMR 427.423(A):
  ⟨.statement, "", .yes, .no, "(C) Payment for the following is included in the fee for the purchase of gaseous and liquid oxygen calculated in accordance with 130 CMR 427.423(A):", [], (.fact "(C) Payment for the following is included in the fee for the purchase of gaseous and liquid oxygen calculated in accordance with 130 CMR 427.423(A):"), .nonoperative, 99998⟩,
  -- (1) delivery of gaseous or liquid oxygen, including the cost of 24-hour service;
  ⟨.statement, "", .yes, .no, "(1) delivery of gaseous or liquid oxygen, including the cost of 24-hour service;", [], (.fact "(1) delivery of gaseous or liquid oxygen, including the cost of 24-hour service;"), .nonoperative, 99999⟩,
  -- (2) instruction of the recipient and caregiver, if any, in the safe and proper use of oxygen;
  ⟨.statement, "", .yes, .no, "(2) instruction of the recipient and caregiver, if any, in the safe and proper use of oxygen;", [], (.fact "(2) instruction of the recipient and caregiver, if any, in the safe and proper use of oxygen;"), .nonoperative, 100000⟩,
  -- and (3) accessories required for the initial setup.
  ⟨.statement, "", .yes, .no, "and (3) accessories required for the initial setup.", [], (.fact "and (3) accessories required for the initial setup."), .nonoperative, 100001⟩,
  -- (D) Payment for the following is included in the fee for the purchase of oxygen and respiratory therapy equipment calculated in accordance with 130 CMR 427.423(A):
  ⟨.statement, "", .yes, .no, "(D) Payment for the following is included in the fee for the purchase of oxygen and respiratory therapy equipment calculated in accordance with 130 CMR 427.423(A):", [], (.fact "(D) Payment for the following is included in the fee for the purchase of oxygen and respiratory therapy equipment calculated in accordance with 130 CMR 427.423(A):"), .nonoperative, 100002⟩,
  -- (1) delivery to and installation at the site where the equipment will be used;
  ⟨.procedure, "delivery to and installation at the site", (.fact "where the equipment"), .no, "be used", [], (.fact "be used"), .review, 100003⟩,
  -- (2) instruction of the recipient and caregiver, if any, in the proper operation of the equipment;
  ⟨.statement, "", .yes, .no, "(2) instruction of the recipient and caregiver, if any, in the proper operation of the equipment;", [], (.fact "(2) instruction of the recipient and caregiver, if any, in the proper operation of the equipment;"), .nonoperative, 100004⟩,
  -- and (3) accessories required for the initial setup.
  ⟨.statement, "", .yes, .no, "and (3) accessories required for the initial setup.", [], (.fact "and (3) accessories required for the initial setup."), .nonoperative, 100005⟩,
  -- (E) Purchased oxygen and respiratory therapy equipment must be:
  ⟨.duty, "Purchased oxygen and respiratory therapy equipment", .yes, .no, "be", [], (.fact "be"), .review, 100006⟩,
  -- (1) clean and sterilized when appropriate;
  ⟨.statement, "", .yes, .no, "(1) clean and sterilized when appropriate;", [], (.fact "(1) clean and sterilized when appropriate;"), .nonoperative, 100007⟩,
  -- (2) in proper working condition; and
  ⟨.statement, "", .yes, .no, "(2) in proper working condition; and", [], (.fact "(2) in proper working condition; and"), .nonoperative, 100008⟩,
  -- (3) new at the time of purchase, except for equipment purchased pursuant to 130 CMR 427.425.
  ⟨.statement, "", .yes, .no, "(3) new at the time of purchase, except for equipment purchased pursuant to 130 CMR 427.425.", [], (.fact "(3) new at the time of purchase, except for equipment purchased pursuant to 130 CMR 427.425."), .nonoperative, 100009⟩
]
def art7126 : Article := ⟨7126,"130 CMR 427.423",art7126p0⟩

-- 130 CMR 427.424 https://www.mass.gov/regulations/130-CMR-427000-oxygen-and-respiratory-therapy-equipment
def art7127p0 : Array Rule := #[
  -- (A) The monthly rental payment to a provider for respiratory therapy equipment shall be the lowest of:
  ⟨.construction, "The monthly rental payment to a provider for respiratory therapy equipment", .yes, .no, "be the lowest of", [], (.fact "be the lowest of"), .review, 100010⟩,
  -- (1) 1/6 of the adjusted acquisition cost of the equipment for the first six months and 1/12 of the adjusted acquisition cost of the equipment for each month after the first six months;
  ⟨.statement, "", .yes, .no, "(1) 1/6 of the adjusted acquisition cost of the equipment for the first six months and 1/12 of the adjusted acquisition cost of the equipment for each month after the first six months;", [], (.fact "(1) 1/6 of the adjusted acquisition cost of the equipment for the first six months and 1/12 of the adjusted acquisition cost of the equipment for each month after the first six months;"), .nonoperative, 100011⟩,
  -- (2) the provider’s usual and customary rental charge to the general public for one month;
  ⟨.statement, "", .yes, .no, "(2) the provider’s usual and customary rental charge to the general public for one month;", [], (.fact "(2) the provider’s usual and customary rental charge to the general public for one month;"), .nonoperative, 100012⟩,
  -- or (3) the fee set forth in the applicable fee schedule of the Division of Health Care Finance and Policy.
  ⟨.statement, "", .yes, .no, "or (3) the fee set forth in the applicable fee schedule of the Division of Health Care Finance and Policy.", [], (.fact "or (3) the fee set forth in the applicable fee schedule of the Division of Health Care Finance and Policy."), .nonoperative, 100013⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 100014⟩,
  -- Program Regulations 4-10 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23
  ⟨.statement, "", .yes, .no, "Program Regulations 4-10 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23", [], (.fact "Program Regulations 4-10 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23"), .nonoperative, 100015⟩,
  -- (B) The monthly rental payment to a provider for oxygen-generating and delivery devices shall be the lowest of:
  ⟨.construction, "The monthly rental payment to a provider for oxygen-generating and delivery devices", .yes, .no, "be the lowest of", [], (.fact "be the lowest of"), .review, 100016⟩,
  -- (1) the provider’s usual and customary charge to the general public;
  ⟨.statement, "", .yes, .no, "(1) the provider’s usual and customary charge to the general public;", [], (.fact "(1) the provider’s usual and customary charge to the general public;"), .nonoperative, 100017⟩,
  -- or (2) the fee set forth in the applicable fee schedule of the Division of Health Care Finance and Policy.
  ⟨.statement, "", .yes, .no, "or (2) the fee set forth in the applicable fee schedule of the Division of Health Care Finance and Policy.", [], (.fact "or (2) the fee set forth in the applicable fee schedule of the Division of Health Care Finance and Policy."), .nonoperative, 100018⟩,
  -- (C) Payment for accessory equipment necessary for the proper functioning of the rented equipment shall be included in the fee calculated in accordance with 130 CMR 427.424(A) and (B) Accessory equipment includes but is not limited to:
  ⟨.duty, "Payment for accessory equipment necessary for the proper functioning of the rented equipment", .yes, .no, "be included in the fee calculated in accordance with 130 CMR 427.424(A) and (B) Accessory equipment includes but is not limited to", [], (.fact "be included in the fee calculated in accordance with 130 CMR 427.424(A) and (B) Accessory equipment includes but is not limited to"), .review, 100019⟩,
  -- (1) flowmeter; (2) regulator; (3) reservoir;
  ⟨.statement, "", .yes, .no, "(1) flowmeter; (2) regulator; (3) reservoir;", [], (.fact "(1) flowmeter; (2) regulator; (3) reservoir;"), .nonoperative, 100020⟩,
  -- (4) manifold; (4) walker, stand, or cart;
  ⟨.statement, "", .yes, .no, "(4) manifold; (4) walker, stand, or cart;", [], (.fact "(4) manifold; (4) walker, stand, or cart;"), .nonoperative, 100021⟩,
  -- and (6) backup gaseous oxygen and delivery systems (when use of an oxygen-generating device is prescribed).
  ⟨.statement, "", .yes, .no, "and (6) backup gaseous oxygen and delivery systems (when use of an oxygen-generating device is prescribed).", [], (.fact "and (6) backup gaseous oxygen and delivery systems (when use of an oxygen-generating device is prescribed)."), .nonoperative, 100022⟩,
  -- (D) Payment for disposable items necessary for the proper functioning of the rented equipment shall be included in the fee calculated in accordance with 130 CMR 427.424(A) and (B).
  ⟨.duty, "Payment for disposable items necessary for the proper functioning of the rented equipment", .yes, .no, "be included in the fee calculated in accordance with 130 CMR 427.424(A) and (B)", [], (.fact "be included in the fee calculated in accordance with 130 CMR 427.424(A) and (B)"), .review, 100023⟩,
  -- Accessory equipment includes but is not limited to:
  ⟨.inclusion, "Accessory equipment", .yes, .no, "but is not limited to", [], (.fact "but is not limited to"), .review, 100024⟩,
  -- (1) tubing; (2) humidification devices;
  ⟨.statement, "", .yes, .no, "(1) tubing; (2) humidification devices;", [], (.fact "(1) tubing; (2) humidification devices;"), .nonoperative, 100025⟩,
  -- (3) cannulas; (4) masks; (5) filters;
  ⟨.statement, "", .yes, .no, "(3) cannulas; (4) masks; (5) filters;", [], (.fact "(3) cannulas; (4) masks; (5) filters;"), .nonoperative, 100026⟩,
  -- and (6) nebulizers. (E) Payment for the maintenance, cleaning, and inspection of the rented equipment shall be included in the fee calculated in accordance with 130 CMR 427.424(A) and (B).
  ⟨.duty, "and (6) nebulizers. (E) Payment for the maintenance, cleaning, and inspection of the rented equipment", .yes, .no, "be included in the fee calculated in accordance with 130 CMR 427.424(A) and (B)", [], (.fact "be included in the fee calculated in accordance with 130 CMR 427.424(A) and (B)"), .review, 100027⟩,
  -- This includes the replacement of disposable parts periodically or as needed.
  ⟨.inclusion, "This", .yes, .no, "the replacement of disposable parts periodically or as needed", [], (.fact "the replacement of disposable parts periodically or as needed"), .review, 100028⟩,
  -- (F) Payment for repairs necessary to ensure the proper functioning of rented equipment shall be included in the fee calculated in accordance with 130 CMR 427.424(A) and (B).
  ⟨.duty, "Payment for repairs necessary to ensure the proper functioning of rented equipment", .yes, .no, "be included in the fee calculated in accordance with 130 CMR 427.424(A) and (B)", [], (.fact "be included in the fee calculated in accordance with 130 CMR 427.424(A) and (B)"), .review, 100029⟩,
  -- This includes the replacement of defective parts and the loan of replacement equipment while rented equipment is being repaired.
  ⟨.inclusion, "This", .yes, .no, "the replacement of defective parts and the loan of replacement equipment while rented equipment is being repaired", [], (.fact "the replacement of defective parts and the loan of replacement equipment while rented equipment is being repaired"), .review, 100030⟩,
  -- (G) Payment for delivery to and installation at the site where the equipment will be used shall be included in the fee calculated in accordance with 130 CMR 427.424(A) and (B).
  ⟨.duty, "Payment for delivery to and installation at the site", (.fact "where the equipment will be used"), .no, "be included in the fee calculated in accordance with 130 CMR 427.424(A) and (B)", [], (.fact "be included in the fee calculated in accordance with 130 CMR 427.424(A) and (B)"), .review, 100031⟩,
  -- (H) Payment for instruction of the recipient in the proper use of the equipment shall be included in the fee calculated in accordance with 130 CMR 427.424(A) and (B).
  ⟨.duty, "Payment for instruction of the recipient in the proper use of the equipment", .yes, .no, "be included in the fee calculated in accordance with 130 CMR 427.424(A) and (B)", [], (.fact "be included in the fee calculated in accordance with 130 CMR 427.424(A) and (B)"), .review, 100032⟩,
  -- (I) Rented oxygen and respiratory therapy equipment must be in proper working order.
  ⟨.duty, "Rented oxygen and respiratory therapy equipment", .yes, .no, "be in proper working order", [], (.fact "be in proper working order"), .review, 100033⟩
]
def art7127p1 : Array Rule := #[
  -- Equipment must be clean and, when appropriate, sterilized at the time of rented.
  ⟨.duty, "Equipment", (.fact "when appropriate, sterilized at the time of rented"), .no, "be clean and", [], (.fact "be clean and"), .review, 100034⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 100035⟩,
  -- Program Regulations 4-11 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23
  ⟨.statement, "", .yes, .no, "Program Regulations 4-11 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23", [], (.fact "Program Regulations 4-11 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23"), .nonoperative, 100036⟩
]
def art7127 : Article := ⟨7127,"130 CMR 427.424",(art7127p0 ++ art7127p1)⟩

-- 130 CMR 427.425 https://www.mass.gov/regulations/130-CMR-427000-oxygen-and-respiratory-therapy-equipment
def art7128p0 : Array Rule := #[
  -- The Division at its discretion may purchase, at the following rates of payment, oxygen and respiratory therapy equipment that is being provided on a monthly rental basis.
  ⟨.permission, "The Division at its discretion", .yes, .no, "purchase, at the following rates of payment, oxygen and respiratory therapy equipment that is being provided on a monthly rental basis", [], (.fact "purchase, at the following rates of payment, oxygen and respiratory therapy equipment that is being provided on a monthly rental basis"), .review, 100037⟩,
  -- (A) If the Division exercises the option to purchase the equipment within three months from the date of delivery of the equipment, 70% of the total rental payments shall be applied toward the maximum allowable purchase price computed in accordance with 130 CMR 427.423(A) and (B).
  ⟨.duty, "70% of the total rental payments", (.fact "If the Division exercises the option to purchase the equipment within three months from the date of delivery of the equipment"), .no, "be applied toward the maximum allowable purchase price computed in accordance with 130 CMR 427.423(A) and (B)", [⟨"within three months",.le,3,1,"month"⟩], (.fact "be applied toward the maximum allowable purchase price computed in accordance with 130 CMR 427.423(A) and (B)"), .review, 100038⟩,
  -- (B) If the Division exercises the option to purchase the equipment any time after three months from the date of delivery of the equipment, 70% of the first three monthly rental payments and 50% of all subsequent monthly rental payments shall be applied toward the maximum allowable purchase price computed in accordance with 130 CMR 427.423(A) and (B).
  ⟨.duty, "70% of the first three monthly rental payments and 50% of all subsequent monthly rental payments", (.fact "If the Division exercises the option to purchase the equipment any time after three months from the date of delivery of the equipment"), .no, "be applied toward the maximum allowable purchase price computed in accordance with 130 CMR 427.423(A) and (B)", [], (.fact "be applied toward the maximum allowable purchase price computed in accordance with 130 CMR 427.423(A) and (B)"), .review, 100039⟩
]
def art7128 : Article := ⟨7128,"130 CMR 427.425",art7128p0⟩

-- 130 CMR 427.426 https://www.mass.gov/regulations/130-CMR-427000-oxygen-and-respiratory-therapy-equipment
def art7129p0 : Array Rule := #[
  -- (A) Prior authorization is required for all repair services costing more than $35.
  ⟨.statement, "", .yes, .no, "(A) Prior authorization is required for all repair services costing more than $35.", [⟨"more than $35",.gt,35,1,"dollar"⟩], (.fact "(A) Prior authorization is required for all repair services costing more than $35."), .nonoperative, 100040⟩,
  -- Prior authorization requests for repair services must be submitted in accordance with the instructions in Subchapter 5 of the Oxygen and Respiratory Therapy Equipment Manual.
  ⟨.duty, "Prior authorization requests for repair services", .yes, .no, "be submitted in accordance with the instructions in Subchapter 5 of the Oxygen and Respiratory Therapy Equipment Manual", [], (.fact "be submitted in accordance with the instructions in Subchapter 5 of the Oxygen and Respiratory Therapy Equipment Manual"), .review, 100041⟩,
  -- (B) All claims for repair services costing $35 or less must be accompanied by a service report written on the provider’s business stationary.
  ⟨.duty, "All claims for repair services costing $35 or less", .yes, .no, "be accompanied by a service report written on the provider’s business stationary", [], (.fact "be accompanied by a service report written on the provider’s business stationary"), .review, 100042⟩,
  -- The report must include the following information:
  ⟨.duty, "The report", .yes, .no, "include the following information", [], (.fact "include the following information"), .review, 100043⟩,
  -- (1) the name of the person who requested the service and the date of the request;
  ⟨.statement, "", .yes, .no, "(1) the name of the person who requested the service and the date of the request;", [], (.fact "(1) the name of the person who requested the service and the date of the request;"), .nonoperative, 100044⟩,
  -- (2) a specific description of the equipment malfunction that was repaired;
  ⟨.statement, "", .yes, .no, "(2) a specific description of the equipment malfunction that was repaired;", [], (.fact "(2) a specific description of the equipment malfunction that was repaired;"), .nonoperative, 100045⟩,
  -- (3) a list of procedures and parts furnished to complete the repair;
  ⟨.statement, "", .yes, .no, "(3) a list of procedures and parts furnished to complete the repair;", [], (.fact "(3) a list of procedures and parts furnished to complete the repair;"), .nonoperative, 100046⟩,
  -- and (4) the cost of each procedure and part furnished and the time required to complete the repair.
  ⟨.statement, "", .yes, .no, "and (4) the cost of each procedure and part furnished and the time required to complete the repair.", [], (.fact "and (4) the cost of each procedure and part furnished and the time required to complete the repair."), .nonoperative, 100047⟩,
  -- (C) If equipment cannot be repaired immediately at the recipient’s place of residence, the provider must supply on a rental basis comparable equipment for the recipient’s use during the time that the purchased equipment is being repaired.
  ⟨.ban, "", (.fact "If equipment"), .no, "be repaired immediately at the recipient’s place of residence, the provider must supply on a rental basis comparable equipment for the recipient’s use during the time that the purchased equipment is being repaired", [], (.fact "be repaired immediately at the recipient’s place of residence, the provider must supply on a rental basis comparable equipment for the recipient’s use during the time that the purchased equipment is being repaired"), .review, 100048⟩,
  -- The daily rental fee shall be 1/30 of the monthly rental fee calculated in accordance with 130 CMR 427.424(A) and (B).
  ⟨.duty, "The daily rental fee", .yes, .no, "be 1/30 of the monthly rental fee calculated in accordance with 130 CMR 427.424(A) and (B)", [], (.fact "be 1/30 of the monthly rental fee calculated in accordance with 130 CMR 427.424(A) and (B)"), .review, 100049⟩,
  -- No payment for the rental of substitute equipment shall be made for any day following the fifth business day after the date of removal of the equipment from the residence unless the provider obtains prior authorization from the Division.
  ⟨.ban, "payment for the rental of substitute equipment", .yes, (.fact "unless the provider obtains prior authorization from the Division"), "be made for any day following the fifth business day after the date of removal of the equipment from the residence", [], (.fact "be made for any day following the fifth business day after the date of removal of the equipment from the residence"), .review, 100050⟩,
  -- (D) The provider of repair services is responsible for the quality of the workmanship and parts and for ensuring that repaired equipment is in proper working condition.
  ⟨.statement, "", .yes, .no, "(D) The provider of repair services is responsible for the quality of the workmanship and parts and for ensuring that repaired equipment is in proper working condition.", [], (.fact "(D) The provider of repair services is responsible for the quality of the workmanship and parts and for ensuring that repaired equipment is in proper working condition."), .nonoperative, 100051⟩,
  -- (E) The Division does not pay for repairs or damage resulting from abuse or misuse of equipment.
  ⟨.exclusion, "The Division", .yes, .no, "for repairs or damage resulting from abuse or misuse of equipment", [], (.fact "for repairs or damage resulting from abuse or misuse of equipment"), .review, 100052⟩,
  -- (F) The Division does not pay for the repair of oxygen or respiratory therapy equipment if a repair or replacement of the item was performed within the preceding 12 months.
  ⟨.exclusion, "The Division", (.fact "if a repair or replacement of the item was performed within the preceding 12 months"), .no, "for the repair of oxygen or respiratory therapy equipment", [], (.fact "for the repair of oxygen or respiratory therapy equipment"), .review, 100053⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 100054⟩,
  -- Program Regulations 4-12 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23
  ⟨.statement, "", .yes, .no, "Program Regulations 4-12 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23", [], (.fact "Program Regulations 4-12 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23"), .nonoperative, 100055⟩
]
def art7129 : Article := ⟨7129,"130 CMR 427.426",art7129p0⟩

-- 130 CMR 427.427 https://www.mass.gov/regulations/130-CMR-427000-oxygen-and-respiratory-therapy-equipment
def art7130p0 : Array Rule := #[
  -- (A) When Medicare-covered oxygen and respiratory therapy equipment or services are furnished to a recipient who receives Medicare Part B benefits, the rate of payment is always based on the Medicare amount approved.
  ⟨.statement, "", .yes, .no, "(A) When Medicare-covered oxygen and respiratory therapy equipment or services are furnished to a recipient who receives Medicare Part B benefits, the rate of payment is always based on the Medicare amount approved.", [], (.fact "(A) When Medicare-covered oxygen and respiratory therapy equipment or services are furnished to a recipient who receives Medicare Part B benefits, the rate of payment is always based on the Medicare amount approved."), .nonoperative, 100056⟩,
  -- The Division’s payment for such services is limited to the coinsurance and deductible amounts.
  ⟨.statement, "", .yes, .no, "The Division’s payment for such services is limited to the coinsurance and deductible amounts.", [], (.fact "The Division’s payment for such services is limited to the coinsurance and deductible amounts."), .nonoperative, 100057⟩,
  -- The provider must submit claims for services furnished to recipients receiving Medicare benefits in accordance with the instructions in Subchapter 5 of the Oxygen and Respiratory Therapy Equipment Manual.
  ⟨.duty, "The provider", .yes, .no, "submit claims for services furnished to recipients receiving Medicare benefits in accordance with the instructions in Subchapter 5 of the Oxygen and Respiratory Therapy Equipment Manual", [], (.fact "submit claims for services furnished to recipients receiving Medicare benefits in accordance with the instructions in Subchapter 5 of the Oxygen and Respiratory Therapy Equipment Manual"), .review, 100058⟩,
  -- (B) Prior authorization from the Division is not required for Medicare-covered services that are furnished to recipients who receive Medicare Part B benefits.
  ⟨.statement, "", .yes, .no, "(B) Prior authorization from the Division is not required for Medicare-covered services that are furnished to recipients who receive Medicare Part B benefits.", [], (.fact "(B) Prior authorization from the Division is not required for Medicare-covered services that are furnished to recipients who receive Medicare Part B benefits."), .nonoperative, 100059⟩,
  -- (C) When Medicare Part B, or any other primary insurer, denies services or considers services not covered, the provider must obtain prior authorization in accordance with 130 CMR 427.409 through 427.411.
  ⟨.duty, "or any other primary insurer, denies services or considers services not covered, the provider", (.fact "When Medicare Part B"), .no, "obtain prior authorization in accordance with 130 CMR 427.409 through 427.411", [], (.fact "obtain prior authorization in accordance with 130 CMR 427.409 through 427.411"), .review, 100060⟩
]
def art7130 : Article := ⟨7130,"130 CMR 427.427",art7130p0⟩

-- 130 CMR 427.428 https://www.mass.gov/regulations/130-CMR-427000-oxygen-and-respiratory-therapy-equipment
def art7131p0 : Array Rule := #[
  -- (A) Nursing Facilities. The Division pays for the purchase, rental, and repair of oxygen and respiratory therapy equipment provided to a recipient residing in a nursing facility, subject to the limitations set forth in 130 CMR 427.000, with the following exception: the Division does not pay for oxygen or respiratory therapy equipment prescribed for standby emergency or pro re nata
  ⟨.right, "Nursing Facilities. The Division", (.fact "subject to the limitations set forth in 130 CMR 427.000, with the following exception: the Division does not pay for oxygen or respiratory therapy equipment prescribed for standby emergency or pro re nata"), .no, "for the purchase, rental, and repair of oxygen and respiratory therapy equipment provided to a recipient residing in a nursing facility", [], (.fact "for the purchase, rental, and repair of oxygen and respiratory therapy equipment provided to a recipient residing in a nursing facility"), .review, 100061⟩,
  -- (PRN) use, which is covered under the nursing facility’s per diem rate.
  ⟨.right, "use", (.fact "which"), .no, "under the nursing facility’s per diem rate", [], (.fact "under the nursing facility’s per diem rate"), .review, 100062⟩,
  -- (B) Acute Inpatient Hospitals, Chronic Disease Hospitals, and Rehabilitation Hospitals.
  ⟨.statement, "", .yes, .no, "(B) Acute Inpatient Hospitals, Chronic Disease Hospitals, and Rehabilitation Hospitals.", [], (.fact "(B) Acute Inpatient Hospitals, Chronic Disease Hospitals, and Rehabilitation Hospitals."), .nonoperative, 100063⟩,
  -- The Division does not pay for the purchase, rental, or repair of oxygen or respiratory therapy equipment furnished to a hospitalized recipient, except for oxygen and respiratory therapy equipment prescribed primarily for the home use of the recipient after discharge.
  ⟨.exclusion, "The Division", .yes, (.fact "except for oxygen and respiratory therapy equipment prescribed primarily for the home use of the recipient after discharge"), "for the purchase, rental, or repair of oxygen or respiratory therapy equipment furnished to a hospitalized recipient", [], (.fact "for the purchase, rental, or repair of oxygen or respiratory therapy equipment furnished to a hospitalized recipient"), .review, 100064⟩,
  -- (C) Intermediate Care Facilities for the Mentally Retarded (ICFs/MR) with 16 Beds or More (State Schools).
  ⟨.statement, "", .yes, .no, "(C) Intermediate Care Facilities for the Mentally Retarded (ICFs/MR) with 16 Beds or More (State Schools).", [], (.fact "(C) Intermediate Care Facilities for the Mentally Retarded (ICFs/MR) with 16 Beds or More (State Schools)."), .nonoperative, 100065⟩,
  -- The Division does not pay for the purchase, rental, or repair of oxygen or respiratory therapy equipment furnished to a recipient residing in a state school.
  ⟨.exclusion, "The Division", .yes, .no, "for the purchase, rental, or repair of oxygen or respiratory therapy equipment furnished to a recipient residing in a state school", [], (.fact "for the purchase, rental, or repair of oxygen or respiratory therapy equipment furnished to a recipient residing in a state school"), .review, 100066⟩
]
def art7131 : Article := ⟨7131,"130 CMR 427.428",art7131p0⟩

-- 130 CMR 427.429 https://www.mass.gov/regulations/130-CMR-427000-oxygen-and-respiratory-therapy-equipment
def art7132p0 : Array Rule := #[
  -- (A) The provider must make reasonably certain that the oxygen and respiratory therapy equipment and supplies furnished are the most cost effective available, given the medical need for which they are prescribed and the recipient’s physical limitations.
  ⟨.duty, "The provider", .yes, .no, "make reasonably certain that the oxygen and respiratory therapy equipment and supplies furnished are the most cost effective available, given the medical need for which they are prescribed and the recipient’s physical limitations", [], (.fact "make reasonably certain that the oxygen and respiratory therapy equipment and supplies furnished are the most cost effective available, given the medical need for which they are prescribed and the recipient’s physical limitations"), .review, 100067⟩,
  -- (B) Before purchasing oxygen or respiratory therapy equipment and supplies, the provider must make a reasonable effort to purchase from the least costly reliable source by comparing prices charged by different suppliers for comparable items.
  ⟨.duty, "the provider", (.fact "Before purchasing oxygen or respiratory therapy equipment and supplies"), .no, "make a reasonable effort to purchase from the least costly reliable source by comparing prices charged by different suppliers for comparable items", [], (.fact "make a reasonable effort to purchase from the least costly reliable source by comparing prices charged by different suppliers for comparable items"), .review, 100068⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 100069⟩,
  -- Program Regulations 4-13 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23
  ⟨.statement, "", .yes, .no, "Program Regulations 4-13 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23", [], (.fact "Program Regulations 4-13 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23"), .nonoperative, 100070⟩
]
def art7132 : Article := ⟨7132,"130 CMR 427.429",art7132p0⟩

-- 130 CMR 427.430 https://www.mass.gov/regulations/130-CMR-427000-oxygen-and-respiratory-therapy-equipment
def art7133p0 : Array Rule := #[
  -- Payment for any service listed in 130 CMR 427.000 is conditioned upon its full and complete documentation in the recipient’s medical record.
  ⟨.statement, "", .yes, .no, "Payment for any service listed in 130 CMR 427.000 is conditioned upon its full and complete documentation in the recipient’s medical record.", [], (.fact "Payment for any service listed in 130 CMR 427.000 is conditioned upon its full and complete documentation in the recipient’s medical record."), .nonoperative, 100071⟩,
  -- In addition to fulfilling all the recordkeeping requirements of 130 CMR 450.205, the provider must keep a record of all oxygen and respiratory therapy equipment and repair services furnished to a recipient for at least four years following the date of service.
  ⟨.duty, "In addition to fulfilling all the recordkeeping requirements of 130 CMR 450.205, the provider", .yes, .no, "keep a record of all oxygen and respiratory therapy equipment and repair services furnished to a recipient for at least four years following the date of service", [⟨"at least four years",.ge,4,1,"year"⟩], (.fact "keep a record of all oxygen and respiratory therapy equipment and repair services furnished to a recipient for at least four years following the date of service"), .review, 100072⟩,
  -- This record must include the following:
  ⟨.duty, "This record", .yes, .no, "include the following", [], (.fact "include the following"), .review, 100073⟩,
  -- (A) a prescription for all rentals and purchases that fulfills the requirements of 130 CMR 427.408;
  ⟨.statement, "", .yes, .no, "(A) a prescription for all rentals and purchases that fulfills the requirements of 130 CMR 427.408;", [], (.fact "(A) a prescription for all rentals and purchases that fulfills the requirements of 130 CMR 427.408;"), .nonoperative, 100074⟩,
  -- (B) a copy of the approved prior-authorization request for all equipment, supplies, or services requiring prior authorization;
  ⟨.statement, "", .yes, .no, "(B) a copy of the approved prior-authorization request for all equipment, supplies, or services requiring prior authorization;", [], (.fact "(B) a copy of the approved prior-authorization request for all equipment, supplies, or services requiring prior authorization;"), .nonoperative, 100075⟩,
  -- (C) an acknowledgment of receipt, including:
  ⟨.statement, "", .yes, .no, "(C) an acknowledgment of receipt, including:", [], (.fact "(C) an acknowledgment of receipt, including:"), .nonoperative, 100076⟩,
  -- (1) the date the equipment was delivered or the service was furnished;
  ⟨.statement, "", .yes, .no, "(1) the date the equipment was delivered or the service was furnished;", [], (.fact "(1) the date the equipment was delivered or the service was furnished;"), .nonoperative, 100077⟩,
  -- (2) a description of the equipment or service, including the manufacturer’s brand name, model number, and serial number;
  ⟨.statement, "", .yes, .no, "(2) a description of the equipment or service, including the manufacturer’s brand name, model number, and serial number;", [], (.fact "(2) a description of the equipment or service, including the manufacturer’s brand name, model number, and serial number;"), .nonoperative, 100078⟩,
  -- and (3) the signature of the recipient or the recipient’s legal representative, acknowledging receipt of the equipment, supplies, or services on that date;
  ⟨.statement, "", .yes, .no, "and (3) the signature of the recipient or the recipient’s legal representative, acknowledging receipt of the equipment, supplies, or services on that date;", [], (.fact "and (3) the signature of the recipient or the recipient’s legal representative, acknowledging receipt of the equipment, supplies, or services on that date;"), .nonoperative, 100079⟩,
  -- and (D) a manufacturer’s invoice or cost report demonstrating the cost to the provider of the materials.
  ⟨.statement, "", .yes, .no, "and (D) a manufacturer’s invoice or cost report demonstrating the cost to the provider of the materials.", [], (.fact "and (D) a manufacturer’s invoice or cost report demonstrating the cost to the provider of the materials."), .nonoperative, 100080⟩,
  -- (130 CMR 427.431 through 427.439 Reserved) Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "(130 CMR 427.431 through 427.439 Reserved) Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "(130 CMR 427.431 through 427.439 Reserved) Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 100081⟩,
  -- Program Regulations 4-14 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23
  ⟨.statement, "", .yes, .no, "Program Regulations 4-14 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23", [], (.fact "Program Regulations 4-14 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23"), .nonoperative, 100082⟩
]
def art7133 : Article := ⟨7133,"130 CMR 427.430",art7133p0⟩

-- 130 CMR 427.440 https://www.mass.gov/regulations/130-CMR-427000-oxygen-and-respiratory-therapy-equipment
def art7134p0 : Array Rule := #[
  -- Any deviation from the following clinical requirements must be justified through the submission of clear and objective data supporting therapeutic intervention.
  ⟨.duty, "Any deviation from the following clinical requirements", .yes, .no, "be justified through the submission of clear and objective data supporting therapeutic intervention", [], (.fact "be justified through the submission of clear and objective data supporting therapeutic intervention"), .review, 100083⟩,
  -- This data must originate from recognized medical journals and demonstrate statistically significant and generally accepted results.
  ⟨.duty, "This data", .yes, .no, "originate from recognized medical journals and demonstrate statistically significant and generally accepted results", [], (.fact "originate from recognized medical journals and demonstrate statistically significant and generally accepted results"), .review, 100084⟩,
  -- Documentation of medical necessity must be submitted with the prior- authorization request (see 130 CMR 427.409).
  ⟨.duty, "Documentation of medical necessity", .yes, .no, "be submitted with the prior- authorization request (see 130 CMR 427.409)", [], (.fact "be submitted with the prior- authorization request (see 130 CMR 427.409)"), .review, 100085⟩,
  -- For services that do not require prior authorization, this documentation must be kept in the recipient record for review pursuant to 130 CMR 450.205.
  ⟨.duty, "For services", (.fact "that do not require prior authorization, this documentation"), .no, "be kept in the recipient record for review pursuant to 130 CMR 450.205", [], (.fact "be kept in the recipient record for review pursuant to 130 CMR 450.205"), .review, 100086⟩,
  -- In addition, all services must meet Division regulations regarding cost and alternative available treatment at 130 CMR 427.407 through 427.411 and 427.420 through 427.422.
  ⟨.duty, "In addition, all services", .yes, .no, "meet Division regulations regarding cost and alternative available treatment at 130 CMR 427.407 through 427.411 and 427.420 through 427.422", [], (.fact "meet Division regulations regarding cost and alternative available treatment at 130 CMR 427.407 through 427.411 and 427.420 through 427.422"), .review, 100087⟩
]
def art7134 : Article := ⟨7134,"130 CMR 427.440",art7134p0⟩

-- 130 CMR 427.441 https://www.mass.gov/regulations/130-CMR-427000-oxygen-and-respiratory-therapy-equipment
def art7135p0 : Array Rule := #[
  -- (A) Requirements for Coverage. Oxygen therapy equipment is reimbursable for the treatment of severe lung diseases (for example, chronic bronchitis, emphysema, and interstitial lung disease) that cause hypoxemia and where oxygen therapy can reasonably be expected to correct the patient’s hypoxemia.
  ⟨.right, "Requirements for Coverage. Oxygen therapy equipment", (.fact "where oxygen therapy can reasonably be expected to correct the patient’s hypoxemia"), .no, "for the treatment of severe lung diseases (for example, chronic bronchitis, emphysema, and interstitial lung disease) that cause hypoxemia and", [], (.fact "for the treatment of severe lung diseases (for example, chronic bronchitis, emphysema, and interstitial lung disease) that cause hypoxemia and"), .review, 100088⟩,
  -- (B) Laboratory Evidence. (1) The initial prior-authorization request for oxygen therapy equipment in the home must include laboratory evidence of chronic hypoxemia.
  ⟨.duty, "Laboratory Evidence. (1) The initial prior-authorization request for oxygen therapy equipment in the home", .yes, .no, "include laboratory evidence of chronic hypoxemia", [], (.fact "include laboratory evidence of chronic hypoxemia"), .draft, 100089⟩,
  -- This evidence must be in the form of an arterial blood gas analysis (PaO2 ≤ 55 torr while breathing room air) or an oximetry reading (SaO2 ≤ 88% while breathing room air).
  ⟨.duty, "This evidence", .yes, .no, "be in the form of an arterial blood gas analysis (PaO2 ≤ 55 torr while breathing room air) or an oximetry reading (SaO2 ≤ 88% while breathing room air)", [], (.fact "be in the form of an arterial blood gas analysis (PaO2 ≤ 55 torr while breathing room air) or an oximetry reading (SaO2 ≤ 88% while breathing room air)"), .review, 100090⟩,
  -- (2) The arterial blood gas analysis or oximetry reading must reflect the recipient’s baseline and stable blood-oxygen status.
  ⟨.duty, "The arterial blood gas analysis or oximetry reading", .yes, .no, "reflect the recipient’s baseline and stable blood-oxygen status", [], (.fact "reflect the recipient’s baseline and stable blood-oxygen status"), .review, 100091⟩,
  -- The reading must be performed as close as possible to the time of discharge from the hospital or close to the set up time of the equipment in the home.
  ⟨.duty, "The reading", .yes, .no, "be performed as close as possible to the time of discharge from the hospital or close to the set up time of the equipment in the home", [], (.fact "be performed as close as possible to the time of discharge from the hospital or close to the set up time of the equipment in the home"), .review, 100092⟩,
  -- (3) The test for evidence of hypoxemia must be performed while the recipient is in a resting state and breathing room air.
  ⟨.duty, "The test for evidence of hypoxemia", .yes, .no, "be performed while the recipient is in a resting state and breathing room air", [], (.fact "be performed while the recipient is in a resting state and breathing room air"), .review, 100093⟩,
  -- Prior authorization will be deferred for services based on tests performed while the recipient is breathing supplemental oxygen unless the physician can certify that removing the oxygen from the patient could be life threatening.
  ⟨.procedure, "Prior authorization", .yes, (.fact "unless the physician can certify that removing the oxygen from the patient could be life threatening"), "be deferred for services based on tests performed while the recipient is breathing supplemental oxygen", [], (.fact "be deferred for services based on tests performed while the recipient is breathing supplemental oxygen"), .review, 100094⟩,
  -- (C) Evidence of Hypoxemia. One or both of the following test results are sufficient evidence of hypoxemia if they are performed while the patient is breathing room air and are in association with cor pulmonale, congestive heart failure, or erythrocythemia with a hematocrit of more than 56:
  ⟨.statement, "", .yes, .no, "(C) Evidence of Hypoxemia. One or both of the following test results are sufficient evidence of hypoxemia if they are performed while the patient is breathing room air and are in association with cor pulmonale, congestive heart failure, or erythrocythemia with a hematocrit of more than 56:", [], (.fact "(C) Evidence of Hypoxemia. One or both of the following test results are sufficient evidence of hypoxemia if they are performed while the patient is breathing room air and are in association with cor pulmonale, congestive heart failure, or erythrocythemia with a hematocrit of more than 56:"), .nonoperative, 100095⟩,
  -- (1) PaO2 = 56 - 59 torr, or (2) SaO2 ≤ 89%.
  ⟨.statement, "", .yes, .no, "(1) PaO2 = 56 - 59 torr, or (2) SaO2 ≤ 89%.", [], (.fact "(1) PaO2 = 56 - 59 torr, or (2) SaO2 ≤ 89%."), .nonoperative, 100096⟩,
  -- (D) Qualification for Supplemental Oxygen Therapy Equipment.
  ⟨.statement, "", .yes, .no, "(D) Qualification for Supplemental Oxygen Therapy Equipment.", [], (.fact "(D) Qualification for Supplemental Oxygen Therapy Equipment."), .nonoperative, 100097⟩,
  -- Some recipients may not qualify for oxygen at rest, but may qualify for supplemental oxygen during ambulation, sleep, or exercise.
  ⟨.ban, "Some recipients", .yes, .no, "qualify for oxygen at rest, but may qualify for supplemental oxygen during ambulation, sleep, or exercise", [], (.fact "qualify for oxygen at rest, but may qualify for supplemental oxygen during ambulation, sleep, or exercise"), .review, 100098⟩,
  -- Oxygen therapy equipment may be reimbursable during these specific activities when SaO2 is demonstrated to fall to 88% or less.
  ⟨.permission, "Oxygen therapy equipment", (.fact "when SaO2 is demonstrated to fall to 88% or less"), .no, "be reimbursable during these specific activities", [], (.fact "be reimbursable during these specific activities"), .review, 100099⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 100100⟩,
  -- Program Regulations 4-15 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23
  ⟨.statement, "", .yes, .no, "Program Regulations 4-15 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23", [], (.fact "Program Regulations 4-15 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23"), .nonoperative, 100101⟩,
  -- (E) Prescriptions for Supplemental Oxygen Therapy Equipment.
  ⟨.statement, "", .yes, .no, "(E) Prescriptions for Supplemental Oxygen Therapy Equipment.", [], (.fact "(E) Prescriptions for Supplemental Oxygen Therapy Equipment."), .nonoperative, 100102⟩,
  -- Prescriptions for noncontinuous supplemental oxygen therapy must include the following information:
  ⟨.duty, "Prescriptions for noncontinuous supplemental oxygen therapy", .yes, .no, "include the following information", [], (.fact "include the following information"), .review, 100103⟩,
  -- (1) the number of hours per day supplemental oxygen will be required;
  ⟨.procedure, "the number of hours per day supplemental oxygen", .yes, .no, "be required", [], (.fact "be required"), .review, 100104⟩,
  -- (2) the activity during which the prescribed supplemental oxygen will be utilized;
  ⟨.procedure, "the activity during", (.fact "which the prescribed supplemental oxygen"), .no, "be utilized", [], (.fact "be utilized"), .review, 100105⟩,
  -- and (3) the total hours of use per day.
  ⟨.statement, "", .yes, .no, "and (3) the total hours of use per day.", [], (.fact "and (3) the total hours of use per day."), .nonoperative, 100106⟩,
  -- Example: Nasal cannula (2 liters/minute): 8 hours sleeping +2 hours walking 10 hours total
  ⟨.statement, "", .yes, .no, "Example: Nasal cannula (2 liters/minute): 8 hours sleeping +2 hours walking 10 hours total", [], (.fact "Example: Nasal cannula (2 liters/minute): 8 hours sleeping +2 hours walking 10 hours total"), .nonoperative, 100107⟩,
  -- (F) Requirements for Portable Oxygen.
  ⟨.statement, "", .yes, .no, "(F) Requirements for Portable Oxygen.", [], (.fact "(F) Requirements for Portable Oxygen."), .nonoperative, 100108⟩,
  -- A patient meeting all of these requirements may qualify for a portable oxygen system.
  ⟨.permission, "A patient meeting all of these requirements", .yes, .no, "qualify for a portable oxygen system", [], (.fact "qualify for a portable oxygen system"), .draft, 100109⟩,
  -- The prescriber must document that the recipient’s activities take him or her beyond the functional limits of the stationary system.
  ⟨.duty, "The prescriber", .yes, .no, "document that the recipient’s activities take him or her beyond the functional limits of the stationary system", [], (.fact "document that the recipient’s activities take him or her beyond the functional limits of the stationary system"), .review, 100110⟩,
  -- (G) Reasons for Noncoverage. Oxygen therapy shall not be approved for the following conditions:
  ⟨.ban, "Reasons for Noncoverage. Oxygen therapy", .yes, .no, "be approved for the following conditions", [], (.fact "be approved for the following conditions"), .review, 100111⟩
]
def art7135p1 : Array Rule := #[
  -- (1) angina pectoris in the absence of hypoxemia;
  ⟨.statement, "", .yes, .no, "(1) angina pectoris in the absence of hypoxemia;", [], (.fact "(1) angina pectoris in the absence of hypoxemia;"), .nonoperative, 100112⟩,
  -- (2) breathlessness without cor pulmonale or evidence of hypoxemia;
  ⟨.statement, "", .yes, .no, "(2) breathlessness without cor pulmonale or evidence of hypoxemia;", [], (.fact "(2) breathlessness without cor pulmonale or evidence of hypoxemia;"), .nonoperative, 100113⟩,
  -- (3) peripheral vascular disease resulting in desaturation in one or more extremities without evidence of central hypoxemia;
  ⟨.statement, "", .yes, .no, "(3) peripheral vascular disease resulting in desaturation in one or more extremities without evidence of central hypoxemia;", [], (.fact "(3) peripheral vascular disease resulting in desaturation in one or more extremities without evidence of central hypoxemia;"), .nonoperative, 100114⟩,
  -- and (4) terminal illness that does not involve the lungs.
  ⟨.statement, "", .yes, .no, "and (4) terminal illness that does not involve the lungs.", [], (.fact "and (4) terminal illness that does not involve the lungs."), .nonoperative, 100115⟩,
  -- (H) Required Documentation. The provider must submit the following documentation for reimbursement for oxygen therapy:
  ⟨.duty, "Required Documentation. The provider", .yes, .no, "submit the following documentation for reimbursement for oxygen therapy", [], (.fact "submit the following documentation for reimbursement for oxygen therapy"), .review, 100116⟩,
  -- (1) a written prescription pursuant to 130 CMR 427.408;
  ⟨.statement, "", .yes, .no, "(1) a written prescription pursuant to 130 CMR 427.408;", [], (.fact "(1) a written prescription pursuant to 130 CMR 427.408;"), .nonoperative, 100117⟩,
  -- (2) prior authorization pursuant to 130 CMR 427.409;
  ⟨.statement, "", .yes, .no, "(2) prior authorization pursuant to 130 CMR 427.409;", [], (.fact "(2) prior authorization pursuant to 130 CMR 427.409;"), .nonoperative, 100118⟩,
  -- and (3) documentation of the medical necessity for oxygen therapy in the treatment of hypoxemia (see 130 CMR 427.407(D) and 450.208).
  ⟨.statement, "", .yes, .no, "and (3) documentation of the medical necessity for oxygen therapy in the treatment of hypoxemia (see 130 CMR 427.407(D) and 450.208).", [], (.fact "and (3) documentation of the medical necessity for oxygen therapy in the treatment of hypoxemia (see 130 CMR 427.407(D) and 450.208)."), .nonoperative, 100119⟩
]
def art7135 : Article := ⟨7135,"130 CMR 427.441",(art7135p0 ++ art7135p1)⟩

-- 130 CMR 427.442 https://www.mass.gov/regulations/130-CMR-427000-oxygen-and-respiratory-therapy-equipment
def art7136p0 : Array Rule := #[
  -- (A) Requirements for Coverage. The Division pays for apnea monitoring for certain infants at high risk for sudden death.
  ⟨.right, "Requirements for Coverage. The Division", .yes, .no, "for apnea monitoring for certain infants at high risk for sudden death", [], (.fact "for apnea monitoring for certain infants at high risk for sudden death"), .review, 100120⟩,
  -- A pneumogram or multichannel sleep study is not required, but may serve to document one or more of the following requirements:
  ⟨.permission, "A pneumogram or multichannel sleep study is not required, but", .yes, .no, "serve to document one or more of the following requirements", [], (.fact "serve to document one or more of the following requirements"), .review, 100121⟩,
  -- (1) infants with one or more documented severe apparent life-threatening events (ALTEs) requiring mouth-to-mouth resuscitation or vigorous stimulation;
  ⟨.statement, "", .yes, .no, "(1) infants with one or more documented severe apparent life-threatening events (ALTEs) requiring mouth-to-mouth resuscitation or vigorous stimulation;", [], (.fact "(1) infants with one or more documented severe apparent life-threatening events (ALTEs) requiring mouth-to-mouth resuscitation or vigorous stimulation;"), .nonoperative, 100122⟩,
  -- (2) symptomatic pre-term infants (exhibiting pathologic apnea or bradycardia associated with cyanosis, marked pallor, or hypotonia at the time of discharge);
  ⟨.statement, "", .yes, .no, "(2) symptomatic pre-term infants (exhibiting pathologic apnea or bradycardia associated with cyanosis, marked pallor, or hypotonia at the time of discharge);", [], (.fact "(2) symptomatic pre-term infants (exhibiting pathologic apnea or bradycardia associated with cyanosis, marked pallor, or hypotonia at the time of discharge);"), .nonoperative, 100123⟩,
  -- (3) a sibling of two or more victims of sudden infant death syndrome (SIDS);
  ⟨.statement, "", .yes, .no, "(3) a sibling of two or more victims of sudden infant death syndrome (SIDS);", [], (.fact "(3) a sibling of two or more victims of sudden infant death syndrome (SIDS);"), .nonoperative, 100124⟩,
  -- (4) a sibling of one SIDS victim, if both the primary care provider and the parents agree that monitoring is indicated and agree that if the infant has one or two continuous months without significant numbers of alarms or episodes of apnea (that is, without requiring vigorous stimulation or resuscitation) monitoring will be discontinued;
  ⟨.procedure, "a sibling of one SIDS victim, without requiring vigorous stimulation or resuscitation) monitoring", (.fact "if both the primary care provider and the parents agree that monitoring is indicated and agree that if the infant has one or two continuous months without significant numbers of alarms or episodes of apnea (that is"), .no, "be discontinued", [], (.fact "be discontinued"), .review, 100125⟩,
  -- (5) central hypoventilation documented by oximetry;
  ⟨.statement, "", .yes, .no, "(5) central hypoventilation documented by oximetry;", [], (.fact "(5) central hypoventilation documented by oximetry;"), .nonoperative, 100126⟩,
  -- and (6) other conditions in which the infant is at an extraordinarily high risk for sudden death that monitoring can help prevent.
  ⟨.statement, "", .yes, .no, "and (6) other conditions in which the infant is at an extraordinarily high risk for sudden death that monitoring can help prevent.", [], (.fact "and (6) other conditions in which the infant is at an extraordinarily high risk for sudden death that monitoring can help prevent."), .nonoperative, 100127⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 100128⟩,
  -- Program Regulations 4-16 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23
  ⟨.statement, "", .yes, .no, "Program Regulations 4-16 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23", [], (.fact "Program Regulations 4-16 Provider Manual Series (130 CMR 427.000) Transmittal Letter Date Oxygen and Respiratory Therapy Equipment Manual OXY-35 04/28/23"), .nonoperative, 100129⟩,
  -- (B) Reasons for Noncoverage. An apnea monitor shall not be approved for the following:
  ⟨.ban, "Reasons for Noncoverage. An apnea monitor", .yes, .no, "be approved for the following", [], (.fact "be approved for the following"), .review, 100130⟩,
  -- (1) normal asymptomatic newborns; (2) routine monitoring of asymptomatic pre-term infants;
  ⟨.statement, "", .yes, .no, "(1) normal asymptomatic newborns; (2) routine monitoring of asymptomatic pre-term infants;", [], (.fact "(1) normal asymptomatic newborns; (2) routine monitoring of asymptomatic pre-term infants;"), .nonoperative, 100131⟩,
  -- and (3) when an infant with ALTEs has had one or two continuous months without significant numbers of alarms or episodes of apnea, bradycardia, or cyanosis that require vigorous stimulation or resuscitation.
  ⟨.statement, "", .yes, .no, "and (3) when an infant with ALTEs has had one or two continuous months without significant numbers of alarms or episodes of apnea, bradycardia, or cyanosis that require vigorous stimulation or resuscitation.", [], (.fact "and (3) when an infant with ALTEs has had one or two continuous months without significant numbers of alarms or episodes of apnea, bradycardia, or cyanosis that require vigorous stimulation or resuscitation."), .nonoperative, 100132⟩,
  -- Discontinuance or renewal of services must be documented through personal observations of professional caregivers at home or through data captured by a smart monitor and documented by a pediatrician.
  ⟨.duty, "Discontinuance or renewal of services", .yes, .no, "be documented through personal observations of professional caregivers at home or through data captured by a smart monitor and documented by a pediatrician", [], (.fact "be documented through personal observations of professional caregivers at home or through data captured by a smart monitor and documented by a pediatrician"), .review, 100133⟩,
  -- (C) Required Documentation. The provider must submit the following documentation for reimbursement for apnea monitoring:
  ⟨.duty, "Required Documentation. The provider", .yes, .no, "submit the following documentation for reimbursement for apnea monitoring", [], (.fact "submit the following documentation for reimbursement for apnea monitoring"), .review, 100134⟩,
  -- (1) a written prescription pursuant to 130 CMR 427.408;
  ⟨.statement, "", .yes, .no, "(1) a written prescription pursuant to 130 CMR 427.408;", [], (.fact "(1) a written prescription pursuant to 130 CMR 427.408;"), .nonoperative, 100135⟩,
  -- (2) prior authorization pursuant to 130 CMR 427.409;
  ⟨.statement, "", .yes, .no, "(2) prior authorization pursuant to 130 CMR 427.409;", [], (.fact "(2) prior authorization pursuant to 130 CMR 427.409;"), .nonoperative, 100136⟩,
  -- and (3) documentation of the medical necessity for an apnea monitor, consisting of notation in the patient record of apneic episodes (see 130 CMR 427.407(D) and 450.206).
  ⟨.statement, "", .yes, .no, "and (3) documentation of the medical necessity for an apnea monitor, consisting of notation in the patient record of apneic episodes (see 130 CMR 427.407(D) and 450.206).", [], (.fact "and (3) documentation of the medical necessity for an apnea monitor, consisting of notation in the patient record of apneic episodes (see 130 CMR 427.407(D) and 450.206)."), .nonoperative, 100137⟩,
  -- A pneumogram or multichannel sleep study is not required, but may serve to document one or more of the requirements in 130 CMR 427.442(B).
  ⟨.permission, "A pneumogram or multichannel sleep study is not required, but", .yes, .no, "serve to document one or more of the requirements in 130 CMR 427.442(B)", [], (.fact "serve to document one or more of the requirements in 130 CMR 427.442(B)"), .review, 100138⟩
]
def art7136 : Article := ⟨7136,"130 CMR 427.442",art7136p0⟩

-- 130 CMR 427.443 https://www.mass.gov/regulations/130-CMR-427000-oxygen-and-respiratory-therapy-equipment
def art7137p0 : Array Rule := #[
  -- (A) Requirements for Use. (1) Spot Checks.
  ⟨.statement, "", .yes, .no, "(A) Requirements for Use. (1) Spot Checks.", [], (.fact "(A) Requirements for Use. (1) Spot Checks."), .nonoperative, 100139⟩,
  -- Spot checks are reimbursable when used to document the presence of hypoxemia and to quantitate the response of arterial oxyhemoglobin saturation to therapeutic intervention when hypoxemia is transient and unpredictable even in the presence of supplemental oxygen.
  ⟨.right, "Spot checks", .yes, .no, "when used to document the presence of hypoxemia and to quantitate the response of arterial oxyhemoglobin saturation to therapeutic intervention when hypoxemia is transient and unpredictable even in the presence of supplemental oxygen", [], (.fact "when used to document the presence of hypoxemia and to quantitate the response of arterial oxyhemoglobin saturation to therapeutic intervention when hypoxemia is transient and unpredictable even in the presence of supplemental oxygen"), .review, 100140⟩,
  -- (2) Continuous. Continuous oximetry is reimbursable when hypoxemia (SaO2 is less than 90% or decreases 5% from baseline) is transient, variable, and unpredictable, even in the presence of supplemental oxygen, and occurs frequently on a regular basis, so that it requires frequent changes in the supplemental oxygen in response to and to correct hypoxemic episodes.
  ⟨.right, "Continuous. Continuous oximetry", (.fact "when hypoxemia (SaO2 is less than 90% or decreases 5% from baseline) is transient"), .no, "variable, and unpredictable, even in the presence of supplemental oxygen, and occurs frequently on a regular basis, so that it requires frequent changes in the supplemental oxygen in response to and to correct hypoxemic episodes", [], (.fact "variable, and unpredictable, even in the presence of supplemental oxygen, and occurs frequently on a regular basis, so that it requires frequent changes in the supplemental oxygen in response to and to correct hypoxemic episodes"), .review, 100141⟩,
  -- (B) Reasons for Noncoverage. If oximetry demonstrates hypoxemia that is correctable and stabilized with supplemental oxygen (that is, during sleep, exercise, or seizures) or some other therapeutic intervention, continued monitoring is not reimbursable.
  ⟨.exclusion, "Reasons for Noncoverage. during sleep, exercise, or seizures) or some other therapeutic intervention, continued monitoring", (.fact "If oximetry demonstrates hypoxemia that is correctable and stabilized with supplemental oxygen (that is"), .no, "(B) Reasons for Noncoverage. If oximetry demonstrates hypoxemia that is correctable and stabilized with supplemental oxygen (that is, during sleep, exercise, or seizures) or some other therapeutic intervention, continued monitoring is not reimbursable.", [], (.fact "(B) Reasons for Noncoverage. If oximetry demonstrates hypoxemia that is correctable and stabilized with supplemental oxygen (that is, during sleep, exercise, or seizures) or some other therapeutic intervention, continued monitoring is not reimbursable."), .review, 100142⟩,
  -- (C) Required Documentation. The provider must submit the following documentation for reimbursement for oximetry:
  ⟨.duty, "Required Documentation. The provider", .yes, .no, "submit the following documentation for reimbursement for oximetry", [], (.fact "submit the following documentation for reimbursement for oximetry"), .review, 100143⟩,
  -- (1) a written prescription pursuant to 130 CMR 427.408;
  ⟨.statement, "", .yes, .no, "(1) a written prescription pursuant to 130 CMR 427.408;", [], (.fact "(1) a written prescription pursuant to 130 CMR 427.408;"), .nonoperative, 100144⟩,
  -- (2) prior authorization pursuant to 130 CMR 427.409;
  ⟨.statement, "", .yes, .no, "(2) prior authorization pursuant to 130 CMR 427.409;", [], (.fact "(2) prior authorization pursuant to 130 CMR 427.409;"), .nonoperative, 100145⟩,
  -- and (3) documentation of the medical necessity for oximetry and that the test was performed and results documented under the conditions that the oximeter is requested through notation in the medical record and in the prior-authorization request of the results, therapeutic intervention, and clinical decisions based on SaO2 measurements (see 130 CMR 427.407(D) and 450.206).
  ⟨.statement, "", .yes, .no, "and (3) documentation of the medical necessity for oximetry and that the test was performed and results documented under the conditions that the oximeter is requested through notation in the medical record and in the prior-authorization request of the results, therapeutic intervention, and clinical decisions based on SaO2 measurements (see 130 CMR 427.407(D) and 450.206).", [], (.fact "and (3) documentation of the medical necessity for oximetry and that the test was performed and results documented under the conditions that the oximeter is requested through notation in the medical record and in the prior-authorization request of the results, therapeutic intervention, and clinical decisions based on SaO2 measurements (see 130 CMR 427.407(D) and 450.206)."), .nonoperative, 100146⟩,
  -- REGULATORY AUTHORITY 130 CMR 427.000: M.G.L. c. 118E, §§ 7 and 12.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 130 CMR 427.000: M.G.L. c. 118E, §§ 7 and 12.", [], (.fact "REGULATORY AUTHORITY 130 CMR 427.000: M.G.L. c. 118E, §§ 7 and 12."), .nonoperative, 100147⟩
]
def art7137 : Article := ⟨7137,"130 CMR 427.443",art7137p0⟩

-- 130 CMR 428.401 https://www.mass.gov/regulations/130-CMR-428000-prosthetics-services
def art7138p0 : Array Rule := #[
  -- 130 CMR 428.000 states the requirements and procedures for the purchase and repair of prosthetic devices, customized equipment, and supplies under MassHealth.
  ⟨.statement, "", .yes, .no, "130 CMR 428.000 states the requirements and procedures for the purchase and repair of prosthetic devices, customized equipment, and supplies under MassHealth.", [], (.fact "130 CMR 428.000 states the requirements and procedures for the purchase and repair of prosthetic devices, customized equipment, and supplies under MassHealth."), .nonoperative, 100148⟩,
  -- All providers of prosthetic services participating in MassHealth must comply with the regulations governing MassHealth, including, but not limited to, MassHealth regulations set forth in 130 CMR 428.000 and 130 CMR 450.000: Administrative and Billing Regulations.
  ⟨.duty, "All providers of prosthetic services participating in MassHealth", .yes, .no, "comply with the regulations governing MassHealth, including, but not limited to, MassHealth regulations set forth in 130 CMR 428.000 and 130 CMR 450.000: Administrative and Billing Regulations", [], (.fact "comply with the regulations governing MassHealth, including, but not limited to, MassHealth regulations set forth in 130 CMR 428.000 and 130 CMR 450.000: Administrative and Billing Regulations"), .review, 100149⟩
]
def art7138 : Article := ⟨7138,"130 CMR 428.401",art7138p0⟩

-- 130 CMR 428.402 https://www.mass.gov/regulations/130-CMR-428000-prosthetics-services
def art7139p0 : Array Rule := #[
  -- The following terms used in 130 CMR 428.000 have the meanings given in 130 CMR 428.402 unless the context clearly requires a different meaning.
  ⟨.statement, "", .yes, .no, "The following terms used in 130 CMR 428.000 have the meanings given in 130 CMR 428.402 unless the context clearly requires a different meaning.", [], (.fact "The following terms used in 130 CMR 428.000 have the meanings given in 130 CMR 428.402 unless the context clearly requires a different meaning."), .nonoperative, 100150⟩,
  -- The reimbursability of services defined in 130 CMR 428.000 is not determined by these definitions, but by application of regulations elsewhere in 130 CMR 428.000 and 130 CMR 450.000: Administrative and Billing Regulations.
  ⟨.statement, "", .yes, .no, "The reimbursability of services defined in 130 CMR 428.000 is not determined by these definitions, but by application of regulations elsewhere in 130 CMR 428.000 and 130 CMR 450.000: Administrative and Billing Regulations.", [], (.fact "The reimbursability of services defined in 130 CMR 428.000 is not determined by these definitions, but by application of regulations elsewhere in 130 CMR 428.000 and 130 CMR 450.000: Administrative and Billing Regulations."), .nonoperative, 100151⟩,
  -- Accessory Equipment. Equipment that is fabricated primarily and customarily to modify or enhance the usefulness or functional capability of another piece of prosthetic equipment and that is generally not useful in the absence of such prosthetic equipment.
  ⟨.statement, "", .yes, .no, "Accessory Equipment. Equipment that is fabricated primarily and customarily to modify or enhance the usefulness or functional capability of another piece of prosthetic equipment and that is generally not useful in the absence of such prosthetic equipment.", [], (.fact "Accessory Equipment. Equipment that is fabricated primarily and customarily to modify or enhance the usefulness or functional capability of another piece of prosthetic equipment and that is generally not useful in the absence of such prosthetic equipment."), .nonoperative, 100152⟩,
  -- Adjusted Acquisition Cost. Except where the manufacturer is the provider, the price paid by the provider to the manufacturer or any other supplier for prosthetic devices, customized equipment, or supplies, excluding all associated costs such as shipping, handling, and insurance costs in accordance with 130 CMR 428.422.
  ⟨.statement, "", .yes, .no, "Adjusted Acquisition Cost. Except where the manufacturer is the provider, the price paid by the provider to the manufacturer or any other supplier for prosthetic devices, customized equipment, or supplies, excluding all associated costs such as shipping, handling, and insurance costs in accordance with 130 CMR 428.422.", [], (.fact "Adjusted Acquisition Cost. Except where the manufacturer is the provider, the price paid by the provider to the manufacturer or any other supplier for prosthetic devices, customized equipment, or supplies, excluding all associated costs such as shipping, handling, and insurance costs in accordance with 130 CMR 428.422."), .nonoperative, 100153⟩,
  -- Where the manufacturer is the provider, the adjusted acquisition cost is the actual cost of manufacturing such prosthetic devices, customized equipment, or supplies.
  ⟨.statement, "", .yes, .no, "Where the manufacturer is the provider, the adjusted acquisition cost is the actual cost of manufacturing such prosthetic devices, customized equipment, or supplies.", [], (.fact "Where the manufacturer is the provider, the adjusted acquisition cost is the actual cost of manufacturing such prosthetic devices, customized equipment, or supplies."), .nonoperative, 100154⟩,
  -- American Board for Certification in Orthotics, Prosthetics and Pedorthics, Inc.
  ⟨.statement, "", .yes, .no, "American Board for Certification in Orthotics, Prosthetics and Pedorthics, Inc.", [], (.fact "American Board for Certification in Orthotics, Prosthetics and Pedorthics, Inc."), .nonoperative, 100155⟩,
  -- (ABC). The national certifying and accrediting body for the orthotic, prosthetic, and pedorthic professions.
  ⟨.statement, "", .yes, .no, "(ABC). The national certifying and accrediting body for the orthotic, prosthetic, and pedorthic professions.", [], (.fact "(ABC). The national certifying and accrediting body for the orthotic, prosthetic, and pedorthic professions."), .nonoperative, 100156⟩,
  -- Board of Certification/Accreditation, International (BOC).
  ⟨.statement, "", .yes, .no, "Board of Certification/Accreditation, International (BOC).", [], (.fact "Board of Certification/Accreditation, International (BOC)."), .nonoperative, 100157⟩,
  -- A credentialing entity for practitioners and suppliers of comprehensive orthotic and prosthetic care.
  ⟨.statement, "", .yes, .no, "A credentialing entity for practitioners and suppliers of comprehensive orthotic and prosthetic care.", [], (.fact "A credentialing entity for practitioners and suppliers of comprehensive orthotic and prosthetic care."), .nonoperative, 100158⟩,
  -- Certified Mastectomy Fitter (CMF).
  ⟨.statement, "", .yes, .no, "Certified Mastectomy Fitter (CMF).", [], (.fact "Certified Mastectomy Fitter (CMF)."), .nonoperative, 100159⟩,
  -- A health care professional with current certification through the ABC or BOC who is specifically educated and trained in the provision of breast prostheses and post-mastectomy services, including patient assessment, formulation of a treatment plan, implementation of the treatment plan and follow-up, and practice management.
  ⟨.statement, "", .yes, .no, "A health care professional with current certification through the ABC or BOC who is specifically educated and trained in the provision of breast prostheses and post-mastectomy services, including patient assessment, formulation of a treatment plan, implementation of the treatment plan and follow-up, and practice management.", [], (.fact "A health care professional with current certification through the ABC or BOC who is specifically educated and trained in the provision of breast prostheses and post-mastectomy services, including patient assessment, formulation of a treatment plan, implementation of the treatment plan and follow-up, and practice management."), .nonoperative, 100160⟩,
  -- Date of Service. The date the prosthesis is delivered and fitted to the MassHealth member.
  ⟨.definition, "Date of Service", .yes, .no, "The date the prosthesis is delivered and fitted to the MassHealth member", [], (.fact "The date the prosthesis is delivered and fitted to the MassHealth member"), .review, 100161⟩,
  -- If the prosthetic service involves a series of fittings and adjustments, the date of service is the date on which the final adjustment is made.
  ⟨.statement, "", .yes, .no, "If the prosthetic service involves a series of fittings and adjustments, the date of service is the date on which the final adjustment is made.", [], (.fact "If the prosthetic service involves a series of fittings and adjustments, the date of service is the date on which the final adjustment is made."), .nonoperative, 100162⟩,
  -- If the prosthetic service involves only the provision of a service (for example, a repair), then the date of service is the date on which the service was completed.
  ⟨.statement, "", .yes, .no, "If the prosthetic service involves only the provision of a service (for example, a repair), then the date of service is the date on which the service was completed.", [], (.fact "If the prosthetic service involves only the provision of a service (for example, a repair), then the date of service is the date on which the service was completed."), .nonoperative, 100163⟩,
  -- Discount. Any remuneration or reduction of payment of any kind, whether direct or indirect, received by the provider.
  ⟨.definition, "Discount", .yes, .no, "Any remuneration or reduction of payment of any kind, whether direct or indirect, received by the provider", [], (.fact "Any remuneration or reduction of payment of any kind, whether direct or indirect, received by the provider"), .review, 100164⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-2 Provider Manual Series (130 CMR 428.000) Transmittal Letter Date Prosthetics Manual PRT-32 07/31/26 Nursing Facility.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-2 Provider Manual Series (130 CMR 428.000) Transmittal Letter Date Prosthetics Manual PRT-32 07/31/26 Nursing Facility.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-2 Provider Manual Series (130 CMR 428.000) Transmittal Letter Date Prosthetics Manual PRT-32 07/31/26 Nursing Facility."), .nonoperative, 100165⟩,
  -- A licensed facility that meets the provider-eligibility and certification requirements of 130 CMR 456.404: Requirements for Provider Participation: In-state or 130 CMR 456.405: Requirements for Provider Participation: Out-of-state and whose members meet the medical eligibility criteria under 130 CMR 456.409: Services Requirement for Medical Eligibility.
  ⟨.statement, "", .yes, .no, "A licensed facility that meets the provider-eligibility and certification requirements of 130 CMR 456.404: Requirements for Provider Participation: In-state or 130 CMR 456.405: Requirements for Provider Participation: Out-of-state and whose members meet the medical eligibility criteria under 130 CMR 456.409: Services Requirement for Medical Eligibility.", [], (.fact "A licensed facility that meets the provider-eligibility and certification requirements of 130 CMR 456.404: Requirements for Provider Participation: In-state or 130 CMR 456.405: Requirements for Provider Participation: Out-of-state and whose members meet the medical eligibility criteria under 130 CMR 456.409: Services Requirement for Medical Eligibility."), .nonoperative, 100166⟩,
  -- Nursing facilities do not include facilities such as rest homes, state schools, and state hospitals.
  ⟨.exclusion, "Nursing facilities", .yes, .no, "facilities such as rest homes, state schools, and state hospitals", [], (.fact "facilities such as rest homes, state schools, and state hospitals"), .review, 100167⟩,
  -- Nursing Facility Visit. A visit by a provider to a nursing facility for the purpose of providing prosthetic services.
  ⟨.definition, "Nursing Facility Visit", .yes, .no, "A visit by a provider to a nursing facility for the purpose of providing prosthetic services", [], (.fact "A visit by a provider to a nursing facility for the purpose of providing prosthetic services"), .review, 100168⟩,
  -- Prior Authorization (PA) Request. A request submitted by the orthotics provider to the MassHealth agency to determine medical necessity in accordance with 130 CMR 442.412: Prior Authorization, 450.204: Medical Necessity, and 450.303: Prior Authorization.
  ⟨.definition, "Prior Authorization (PA) Request", .yes, .no, "A request submitted by the orthotics provider to the MassHealth agency to determine medical necessity in accordance with 130 CMR 442.412: Prior Authorization, 450.204: Medical Necessity, and 450.303: Prior Authorization", [], (.fact "A request submitted by the orthotics provider to the MassHealth agency to determine medical necessity in accordance with 130 CMR 442.412: Prior Authorization, 450.204: Medical Necessity, and 450.303: Prior Authorization"), .review, 100169⟩,
  -- Prosthesis (or Prosthetic Equipment).
  ⟨.statement, "", .yes, .no, "Prosthesis (or Prosthetic Equipment).", [], (.fact "Prosthesis (or Prosthetic Equipment)."), .nonoperative, 100170⟩,
  -- An artificial replacement for a missing body part, such as an artificial limb or total joint replacement.
  ⟨.statement, "", .yes, .no, "An artificial replacement for a missing body part, such as an artificial limb or total joint replacement.", [], (.fact "An artificial replacement for a missing body part, such as an artificial limb or total joint replacement."), .nonoperative, 100171⟩,
  -- Prosthetics Provider. An organization or individual that has enrolled with MassHealth and has signed a provider contract with the MassHealth agency who meets all applicable requirements of 130 CMR 428.404 and 450.000: Administrative and Billing Regulations.
  ⟨.definition, "Prosthetics Provider", .yes, .no, "An organization or individual that has enrolled with MassHealth and has signed a provider contract with the MassHealth agency who meets all applicable requirements of 130 CMR 428.404 and 450.000: Administrative and Billing Regulations", [], (.fact "An organization or individual that has enrolled with MassHealth and has signed a provider contract with the MassHealth agency who meets all applicable requirements of 130 CMR 428.404 and 450.000: Administrative and Billing Regulations"), .review, 100172⟩,
  -- Prosthetics providers may include providers also enrolled as MassHealth participating durable medical equipment
  ⟨.permission, "Prosthetics providers", .yes, .no, "include providers also enrolled as MassHealth participating durable medical equipment", [], (.fact "include providers also enrolled as MassHealth participating durable medical equipment"), .draft, 100173⟩
]
def art7139p1 : Array Rule := #[
  -- (DME) and supplies providers, oxygen and respiratory therapy equipment and supplies (OXY) providers, or orthotics services providers, who meet all program-specific requirements.
  ⟨.statement, "", .yes, .no, "(DME) and supplies providers, oxygen and respiratory therapy equipment and supplies (OXY) providers, or orthotics services providers, who meet all program-specific requirements.", [], (.fact "(DME) and supplies providers, oxygen and respiratory therapy equipment and supplies (OXY) providers, or orthotics services providers, who meet all program-specific requirements."), .nonoperative, 100174⟩,
  -- Prosthetic Service. The purchase, customization, fitting, repair, replacement, or adjustment of a prosthesis or component part, or other activity performed or equipment provided in accordance with 130 CMR 428.000.
  ⟨.definition, "Prosthetic Service", .yes, .no, "The purchase, customization, fitting, repair, replacement, or adjustment of a prosthesis or component part, or other activity performed or equipment provided in accordance with 130 CMR 428.000", [], (.fact "The purchase, customization, fitting, repair, replacement, or adjustment of a prosthesis or component part, or other activity performed or equipment provided in accordance with 130 CMR 428.000"), .review, 100175⟩,
  -- Prosthetic Supplies. Products that are:
  ⟨.statement, "", .yes, .no, "Prosthetic Supplies. Products that are:", [], (.fact "Prosthetic Supplies. Products that are:"), .nonoperative, 100176⟩,
  -- (1) fabricated primarily and customarily to fulfill a medical purpose;
  ⟨.statement, "", .yes, .no, "(1) fabricated primarily and customarily to fulfill a medical purpose;", [], (.fact "(1) fabricated primarily and customarily to fulfill a medical purpose;"), .nonoperative, 100177⟩,
  -- (2) used in conjunction with a prosthesis or prosthetic equipment;
  ⟨.statement, "", .yes, .no, "(2) used in conjunction with a prosthesis or prosthetic equipment;", [], (.fact "(2) used in conjunction with a prosthesis or prosthetic equipment;"), .nonoperative, 100178⟩,
  -- (3) generally not useful in the absence of a prosthesis;
  ⟨.statement, "", .yes, .no, "(3) generally not useful in the absence of a prosthesis;", [], (.fact "(3) generally not useful in the absence of a prosthesis;"), .nonoperative, 100179⟩,
  -- and (4) non-reusable and disposable.
  ⟨.statement, "", .yes, .no, "and (4) non-reusable and disposable.", [], (.fact "and (4) non-reusable and disposable."), .nonoperative, 100180⟩,
  -- Prosthetics. The design, fitting, and attachment of an artificial replacement of a missing body part.
  ⟨.definition, "Prosthetics", .yes, .no, "The design, fitting, and attachment of an artificial replacement of a missing body part", [], (.fact "The design, fitting, and attachment of an artificial replacement of a missing body part"), .review, 100181⟩,
  -- Service Facility. The place of business, physically accessible to MassHealth members, where prosthetic services, especially those involving fitting, adjustment, repair, and replacement of prostheses, are performed.
  ⟨.definition, "Service Facility", (.fact "where prosthetic services, especially those involving fitting, adjustment, repair, and replacement of prostheses, are performed"), .no, "The place of business, physically accessible to MassHealth members", [], (.fact "The place of business, physically accessible to MassHealth members"), .review, 100182⟩,
  -- A service facility does not include a MassHealth member’s place of residence.
  ⟨.exclusion, "A service facility", .yes, .no, "a MassHealth member’s place of residence", [], (.fact "a MassHealth member’s place of residence"), .review, 100183⟩
]
def art7139 : Article := ⟨7139,"130 CMR 428.402",(art7139p0 ++ art7139p1)⟩

-- 130 CMR 428.403 https://www.mass.gov/regulations/130-CMR-428000-prosthetics-services
def art7140p0 : Array Rule := #[
  -- (A) (1) MassHealth Members. MassHealth covers prosthetic services only when provided to eligible MassHealth members, subject to the restrictions and limitations in 130 CMR 428.000 and 450.000: Administrative and Billing Regulations.
  ⟨.scope, "MassHealth Members. MassHealth", (.fact "when provided to eligible MassHealth members, subject to the restrictions and limitations in 130 CMR 428.000 and 450.000: Administrative and Billing Regulations"), .no, "prosthetic services only", [], (.fact "prosthetic services only"), .review, 100184⟩,
  -- 130 CMR 450.105: Coverage Types specifically states, for each coverage type, which services are covered and which members are eligible to receive those services.
  ⟨.right, "130 CMR 450.105: Coverage Types specifically states, for each coverage type", (.fact "which services"), .no, "and which members are eligible to receive those services", [], (.fact "and which members are eligible to receive those services"), .review, 100185⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-3 Provider Manual Series (130 CMR 428.000) Transmittal Letter Date Prosthetics Manual PRT-32 07/31/26
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-3 Provider Manual Series (130 CMR 428.000) Transmittal Letter Date Prosthetics Manual PRT-32 07/31/26", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-3 Provider Manual Series (130 CMR 428.000) Transmittal Letter Date Prosthetics Manual PRT-32 07/31/26"), .nonoperative, 100186⟩,
  -- (2) Age Limitations. In addition to any other restrictions and limitations set forth in 130 CMR 428.000 and 450.000: Administrative and Billing Regulations, MassHealth covers prosthetic services only when provided to eligible MassHealth members, subject to the age limitations set forth in Subchapter 6 of the Prosthetics Manual.
  ⟨.scope, "Age Limitations. In addition to any other restrictions and limitations set forth in 130 CMR 428.000 and 450.000: Administrative and Billing Regulations, MassHealth", (.fact "when provided to eligible MassHealth members, subject to the age limitations set forth in Subchapter 6 of the Prosthetics Manual"), .no, "prosthetic services only", [], (.fact "prosthetic services only"), .review, 100187⟩,
  -- (3) Recipients of the Emergency Aid to the Elderly, Disabled and Children Program.
  ⟨.statement, "", .yes, .no, "(3) Recipients of the Emergency Aid to the Elderly, Disabled and Children Program.", [], (.fact "(3) Recipients of the Emergency Aid to the Elderly, Disabled and Children Program."), .nonoperative, 100188⟩,
  -- For information on covered services for recipients of the Emergency Aid to the Elderly, Disabled and Children Program, see 130 CMR 450.106: Emergency Aid to the Elderly, Disabled and Children Program.
  ⟨.statement, "", .yes, .no, "For information on covered services for recipients of the Emergency Aid to the Elderly, Disabled and Children Program, see 130 CMR 450.106: Emergency Aid to the Elderly, Disabled and Children Program.", [], (.fact "For information on covered services for recipients of the Emergency Aid to the Elderly, Disabled and Children Program, see 130 CMR 450.106: Emergency Aid to the Elderly, Disabled and Children Program."), .nonoperative, 100189⟩,
  -- (B) For information on verifying member eligibility and coverage type, see 130 CMR 450.107: Eligible Members and the MassHealth Card.
  ⟨.statement, "", .yes, .no, "(B) For information on verifying member eligibility and coverage type, see 130 CMR 450.107: Eligible Members and the MassHealth Card.", [], (.fact "(B) For information on verifying member eligibility and coverage type, see 130 CMR 450.107: Eligible Members and the MassHealth Card."), .nonoperative, 100190⟩
]
def art7140 : Article := ⟨7140,"130 CMR 428.403",art7140p0⟩

-- 130 CMR 428.404 https://www.mass.gov/regulations/130-CMR-428000-prosthetics-services
def art7141p0 : Array Rule := #[
  -- (A) Provider Participation Requirements.
  ⟨.statement, "", .yes, .no, "(A) Provider Participation Requirements.", [], (.fact "(A) Provider Participation Requirements."), .nonoperative, 100191⟩,
  -- Payment for services described in 130 CMR 428.000 is made to providers who are participating in MassHealth as prosthetic providers;
  ⟨.statement, "", .yes, .no, "Payment for services described in 130 CMR 428.000 is made to providers who are participating in MassHealth as prosthetic providers;", [], (.fact "Payment for services described in 130 CMR 428.000 is made to providers who are participating in MassHealth as prosthetic providers;"), .nonoperative, 100192⟩,
  -- to providers also enrolled as MassHealth participating DME providers;
  ⟨.statement, "", .yes, .no, "to providers also enrolled as MassHealth participating DME providers;", [], (.fact "to providers also enrolled as MassHealth participating DME providers;"), .nonoperative, 100193⟩,
  -- OXY providers, or orthotic services providers and who meet all program-specific requirements.
  ⟨.statement, "", .yes, .no, "OXY providers, or orthotic services providers and who meet all program-specific requirements.", [], (.fact "OXY providers, or orthotic services providers and who meet all program-specific requirements."), .nonoperative, 100194⟩,
  -- Applicants must meet the requirements in 130 CMR 450.000: Administrative and Billing Regulations as well as the requirements in 130 CMR 428.000.
  ⟨.duty, "Applicants", .yes, .no, "meet the requirements in 130 CMR 450.000: Administrative and Billing Regulations as well as the requirements in 130 CMR 428.000", [], (.fact "meet the requirements in 130 CMR 450.000: Administrative and Billing Regulations as well as the requirements in 130 CMR 428.000"), .review, 100195⟩,
  -- Participating prosthetic providers must continue to meet provider eligibility participation requirements throughout the period of their provider contract with the MassHealth agency.
  ⟨.duty, "Participating prosthetic providers", .yes, .no, "continue to meet provider eligibility participation requirements throughout the period of their provider contract with the MassHealth agency", [], (.fact "continue to meet provider eligibility participation requirements throughout the period of their provider contract with the MassHealth agency"), .draft, 100196⟩,
  -- (B) In State. To participate in MassHealth, a provider with a service facility in Massachusetts must:
  ⟨.duty, "In State. To participate in MassHealth, a provider with a service facility in Massachusetts", .yes, .no, "(B) In State. To participate in MassHealth, a provider with a service facility in Massachusetts must:", [], (.fact "(B) In State. To participate in MassHealth, a provider with a service facility in Massachusetts must:"), .review, 100197⟩,
  -- (1) primarily engage in the business of providing prosthetic and repair services to the public;
  ⟨.statement, "", .yes, .no, "(1) primarily engage in the business of providing prosthetic and repair services to the public;", [], (.fact "(1) primarily engage in the business of providing prosthetic and repair services to the public;"), .nonoperative, 100198⟩,
  -- (2) meet all state and local requirements for engaging in such business;
  ⟨.statement, "", .yes, .no, "(2) meet all state and local requirements for engaging in such business;", [], (.fact "(2) meet all state and local requirements for engaging in such business;"), .nonoperative, 100199⟩,
  -- (3) be or employ a prosthetist currently certified by the American Board for Certification in Orthotics, Prosthetics, and Pedorthics Inc.
  ⟨.statement, "", .yes, .no, "(3) be or employ a prosthetist currently certified by the American Board for Certification in Orthotics, Prosthetics, and Pedorthics Inc.", [], (.fact "(3) be or employ a prosthetist currently certified by the American Board for Certification in Orthotics, Prosthetics, and Pedorthics Inc."), .nonoperative, 100200⟩,
  -- (ABC), or the Board of Certification/Accreditation, International (BOC), unless the provider intends to solely provide breast prostheses and accessories, in which case the provider must employ, for each service facility location, at least one full-time certified mastectomy fitter, who is currently certified by the ABC or BOC.
  ⟨.duty, "or the Board of Certification/Accreditation, International (BOC), in", (.fact "which case the provider"), (.fact "unless the provider intends to solely provide breast prostheses and accessories"), "employ, for each service facility location, at least one full-time certified mastectomy fitter, who is currently certified by the ABC or BOC", [], (.fact "employ, for each service facility location, at least one full-time certified mastectomy fitter, who is currently certified by the ABC or BOC"), .review, 100201⟩,
  -- (4) be a Medicare provider; (5) have a service facility that is physically accessible to MassHealth members during reasonable business hours;
  ⟨.statement, "", .yes, .no, "(4) be a Medicare provider; (5) have a service facility that is physically accessible to MassHealth members during reasonable business hours;", [], (.fact "(4) be a Medicare provider; (5) have a service facility that is physically accessible to MassHealth members during reasonable business hours;"), .nonoperative, 100202⟩,
  -- (6) maintain a visible sign identifying the business and hours of operation;
  ⟨.statement, "", .yes, .no, "(6) maintain a visible sign identifying the business and hours of operation;", [], (.fact "(6) maintain a visible sign identifying the business and hours of operation;"), .nonoperative, 100203⟩,
  -- (7) maintain a primary business telephone listed under the name of the business in a local directory.
  ⟨.statement, "", .yes, .no, "(7) maintain a primary business telephone listed under the name of the business in a local directory.", [], (.fact "(7) maintain a primary business telephone listed under the name of the business in a local directory."), .nonoperative, 100204⟩,
  -- The exclusive use of a pager, answering machine, or cell phone is prohibited;
  ⟨.ban, "The exclusive use of a pager, answering machine, or cell phone", .yes, .no, "The exclusive use of a pager, answering machine, or cell phone is prohibited;", [], (.fact "The exclusive use of a pager, answering machine, or cell phone is prohibited;"), .review, 100205⟩,
  -- and (8) obtain a provider number from MassHealth and, if the provider intends to solely provide breast prostheses and accessories, be designated by the MassHealth agency as a specialty provider of certified mastectomy fitter services.
  ⟨.statement, "", .yes, .no, "and (8) obtain a provider number from MassHealth and, if the provider intends to solely provide breast prostheses and accessories, be designated by the MassHealth agency as a specialty provider of certified mastectomy fitter services.", [], (.fact "and (8) obtain a provider number from MassHealth and, if the provider intends to solely provide breast prostheses and accessories, be designated by the MassHealth agency as a specialty provider of certified mastectomy fitter services."), .nonoperative, 100206⟩,
  -- (C) Out of State. A provider with no service facility in Massachusetts may participate in MassHealth only if the provider participates in the Medicaid program of the state in which the provider primarily conducts business and otherwise meets the requirements of 130 CMR 428.404(A).
  ⟨.permission, "Out of State. A provider with no service facility in Massachusetts", (.fact "only if the provider participates in the Medicaid program of the state in which the provider primarily conducts business and otherwise meets the requirements of 130 CMR 428.404(A)"), .no, "participate in MassHealth", [], (.fact "participate in MassHealth"), .review, 100207⟩,
  -- Such a provider may receive payment for MassHealth services only as set forth in 130 CMR 450.109: Out-of-state Services.
  ⟨.permission, "Such a provider", .yes, .no, "receive payment for MassHealth services only as set forth in 130 CMR 450.109: Out-of-state Services", [], (.fact "receive payment for MassHealth services only as set forth in 130 CMR 450.109: Out-of-state Services"), .review, 100208⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-4 Provider Manual Series (130 CMR 428.000) Transmittal Letter Date Prosthetics Manual PRT-32 07/31/26
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-4 Provider Manual Series (130 CMR 428.000) Transmittal Letter Date Prosthetics Manual PRT-32 07/31/26", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-4 Provider Manual Series (130 CMR 428.000) Transmittal Letter Date Prosthetics Manual PRT-32 07/31/26"), .nonoperative, 100209⟩
]
def art7141 : Article := ⟨7141,"130 CMR 428.404",art7141p0⟩

-- 130 CMR 428.405 https://www.mass.gov/regulations/130-CMR-428000-prosthetics-services
def art7142p0 : Array Rule := #[
  -- (A) The provider must ensure that all prosthetic equipment and supplies are:
  ⟨.duty, "The provider", .yes, .no, "ensure that all prosthetic equipment and supplies are", [], (.fact "ensure that all prosthetic equipment and supplies are"), .review, 100210⟩,
  -- (1) clean (sterilized when appropriate);
  ⟨.statement, "", .yes, .no, "(1) clean (sterilized when appropriate);", [], (.fact "(1) clean (sterilized when appropriate);"), .nonoperative, 100211⟩,
  -- (2) in proper working condition; (3) functional;
  ⟨.statement, "", .yes, .no, "(2) in proper working condition; (3) functional;", [], (.fact "(2) in proper working condition; (3) functional;"), .nonoperative, 100212⟩,
  -- (4) free from defects; and (5) new and unused at the time of purchase.
  ⟨.statement, "", .yes, .no, "(4) free from defects; and (5) new and unused at the time of purchase.", [], (.fact "(4) free from defects; and (5) new and unused at the time of purchase."), .nonoperative, 100213⟩,
  -- (B) The provider must ensure that all prosthetic services are the most cost effective, given the medical need for which they are prescribed and the member's physical limitations.
  ⟨.duty, "The provider", .yes, .no, "ensure that all prosthetic services are the most cost effective, given the medical need for which they are prescribed and the member's physical limitations", [], (.fact "ensure that all prosthetic services are the most cost effective, given the medical need for which they are prescribed and the member's physical limitations"), .review, 100214⟩,
  -- (C) The provider must make a reasonable effort to purchase the item from the least costly reliable source by comparing prices charged by different suppliers for comparable items.
  ⟨.duty, "The provider", .yes, .no, "make a reasonable effort to purchase the item from the least costly reliable source by comparing prices charged by different suppliers for comparable items", [], (.fact "make a reasonable effort to purchase the item from the least costly reliable source by comparing prices charged by different suppliers for comparable items"), .draft, 100215⟩
]
def art7142 : Article := ⟨7142,"130 CMR 428.405",art7142p0⟩

-- 130 CMR 428.406 https://www.mass.gov/regulations/130-CMR-428000-prosthetics-services
def art7143p0 : Array Rule := #[
  -- The MassHealth agency pays for only those prosthetic services listed in, and subject to the service limitations set forth in, Subchapter 6 of the Prosthetics Manual.
  ⟨.right, "The MassHealth agency", (.fact "subject to the service limitations set forth in, Subchapter 6 of the Prosthetics Manual"), .no, "for only those prosthetic services listed in, and", [], (.fact "for only those prosthetic services listed in, and"), .review, 100216⟩
]
def art7143 : Article := ⟨7143,"130 CMR 428.406",art7143p0⟩

-- 130 CMR 428.407 https://www.mass.gov/regulations/130-CMR-428000-prosthetics-services
def art7144p0 : Array Rule := #[
  -- The service limitations set forth in Subchapter 6 of the Prosthetics Manual apply, subject to the Early and Periodic Screening, Diagnosis, and Treatment provisions set forth in 130 CMR 450.144: EPSDT Services: Diagnosis and Treatment(A).
  ⟨.statement, "", .yes, .no, "The service limitations set forth in Subchapter 6 of the Prosthetics Manual apply, subject to the Early and Periodic Screening, Diagnosis, and Treatment provisions set forth in 130 CMR 450.144: EPSDT Services: Diagnosis and Treatment(A).", [], (.fact "The service limitations set forth in Subchapter 6 of the Prosthetics Manual apply, subject to the Early and Periodic Screening, Diagnosis, and Treatment provisions set forth in 130 CMR 450.144: EPSDT Services: Diagnosis and Treatment(A)."), .nonoperative, 100217⟩
]
def art7144 : Article := ⟨7144,"130 CMR 428.407",art7144p0⟩

-- 130 CMR 428.408 https://www.mass.gov/regulations/130-CMR-428000-prosthetics-services
def art7145p0 : Array Rule := #[
  -- The MassHealth agency does not pay for any of the following:
  ⟨.exclusion, "The MassHealth agency", .yes, .no, "for any of the following", [], (.fact "for any of the following"), .review, 100218⟩,
  -- (A) any prosthetic services for which, under comparable circumstances, the provider does not customarily bill private patients who do not have health insurance;
  ⟨.statement, "", .yes, .no, "(A) any prosthetic services for which, under comparable circumstances, the provider does not customarily bill private patients who do not have health insurance;", [], (.fact "(A) any prosthetic services for which, under comparable circumstances, the provider does not customarily bill private patients who do not have health insurance;"), .nonoperative, 100219⟩,
  -- (B) nonmedical prosthetic services.
  ⟨.statement, "", .yes, .no, "(B) nonmedical prosthetic services.", [], (.fact "(B) nonmedical prosthetic services."), .nonoperative, 100220⟩,
  -- Equipment that is used primarily and customarily for a nonmedical purpose is not considered medical equipment, even if such equipment has a medically related use;
  ⟨.statement, "", .yes, .no, "Equipment that is used primarily and customarily for a nonmedical purpose is not considered medical equipment, even if such equipment has a medically related use;", [], (.fact "Equipment that is used primarily and customarily for a nonmedical purpose is not considered medical equipment, even if such equipment has a medically related use;"), .nonoperative, 100221⟩,
  -- (C) storage of prosthetic equipment or associated items;
  ⟨.statement, "", .yes, .no, "(C) storage of prosthetic equipment or associated items;", [], (.fact "(C) storage of prosthetic equipment or associated items;"), .nonoperative, 100222⟩,
  -- and (D) prosthetic services that are not both medically necessary in accordance with 130 CMR 450.204: Medical Necessity and reasonable for the treatment of a member's condition.
  ⟨.statement, "", .yes, .no, "and (D) prosthetic services that are not both medically necessary in accordance with 130 CMR 450.204: Medical Necessity and reasonable for the treatment of a member's condition.", [], (.fact "and (D) prosthetic services that are not both medically necessary in accordance with 130 CMR 450.204: Medical Necessity and reasonable for the treatment of a member's condition."), .nonoperative, 100223⟩,
  -- This includes services that: (1) cannot reasonably be expected to make a meaningful contribution to the treatment of a member's condition or the performance of the member's activities of daily living;
  ⟨.ban, "This includes services", (.fact "that: (1)"), .no, "reasonably be expected to make a meaningful contribution to the treatment of a member's condition or the performance of the member's activities of daily living", [], (.fact "reasonably be expected to make a meaningful contribution to the treatment of a member's condition or the performance of the member's activities of daily living"), .review, 100224⟩,
  -- and (2) are more costly than a medically comparable and suitable alternative or that serve essentially the same purpose as equipment already available to the member.
  ⟨.statement, "", .yes, .no, "and (2) are more costly than a medically comparable and suitable alternative or that serve essentially the same purpose as equipment already available to the member.", [], (.fact "and (2) are more costly than a medically comparable and suitable alternative or that serve essentially the same purpose as equipment already available to the member."), .nonoperative, 100225⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-5 Provider Manual Series (130 CMR 428.000) Transmittal Letter Date Prosthetics Manual PRT-32 07/31/26
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-5 Provider Manual Series (130 CMR 428.000) Transmittal Letter Date Prosthetics Manual PRT-32 07/31/26", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-5 Provider Manual Series (130 CMR 428.000) Transmittal Letter Date Prosthetics Manual PRT-32 07/31/26"), .nonoperative, 100226⟩
]
def art7145 : Article := ⟨7145,"130 CMR 428.408",art7145p0⟩

-- 130 CMR 428.409 https://www.mass.gov/regulations/130-CMR-428000-prosthetics-services
def art7146p0 : Array Rule := #[
  -- (A) The purchase of prosthetic equipment requires a written prescription signed by a licensed physician or an independent nurse practitioner.
  ⟨.statement, "", .yes, .no, "(A) The purchase of prosthetic equipment requires a written prescription signed by a licensed physician or an independent nurse practitioner.", [], (.fact "(A) The purchase of prosthetic equipment requires a written prescription signed by a licensed physician or an independent nurse practitioner."), .nonoperative, 100227⟩,
  -- The prescription must be written on the prescriber's prescription form and must include the following information:
  ⟨.duty, "The prescription", .yes, .no, "be written on the prescriber's prescription form and must include the following information", [], (.both (.fact "be written on the prescriber's prescription form") (.fact "include the following information")), .review, 100228⟩,
  -- (1) the member's name and address;
  ⟨.statement, "", .yes, .no, "(1) the member's name and address;", [], (.fact "(1) the member's name and address;"), .nonoperative, 100229⟩,
  -- (2) the member’s MassHealth identification number;
  ⟨.statement, "", .yes, .no, "(2) the member’s MassHealth identification number;", [], (.fact "(2) the member’s MassHealth identification number;"), .nonoperative, 100230⟩,
  -- (3) specific identification of the prescribed item;
  ⟨.statement, "", .yes, .no, "(3) specific identification of the prescribed item;", [], (.fact "(3) specific identification of the prescribed item;"), .nonoperative, 100231⟩,
  -- (4) medical justification for the use of the item, including the member’s diagnosis;
  ⟨.statement, "", .yes, .no, "(4) medical justification for the use of the item, including the member’s diagnosis;", [], (.fact "(4) medical justification for the use of the item, including the member’s diagnosis;"), .nonoperative, 100232⟩,
  -- (5) the prescriber's address and telephone number;
  ⟨.statement, "", .yes, .no, "(5) the prescriber's address and telephone number;", [], (.fact "(5) the prescriber's address and telephone number;"), .nonoperative, 100233⟩,
  -- and (6) the date on which the prescription was signed by the prescriber.
  ⟨.statement, "", .yes, .no, "and (6) the date on which the prescription was signed by the prescriber.", [], (.fact "and (6) the date on which the prescription was signed by the prescriber."), .nonoperative, 100234⟩,
  -- (B) The provider must keep the prescription on file for the period of time required by 130 CMR 450.205: Recordkeeping and Disclosure.
  ⟨.duty, "The provider", .yes, .no, "keep the prescription on file for the period of time required by 130 CMR 450.205: Recordkeeping and Disclosure", [], (.fact "keep the prescription on file for the period of time required by 130 CMR 450.205: Recordkeeping and Disclosure"), .review, 100235⟩
]
def art7146 : Article := ⟨7146,"130 CMR 428.409",art7146p0⟩

-- 130 CMR 428.410 https://www.mass.gov/regulations/130-CMR-428000-prosthetics-services
def art7147p0 : Array Rule := #[
  -- (A) Nursing Facilities. The MassHealth agency pays prosthetic providers for:
  ⟨.statement, "", .yes, .no, "(A) Nursing Facilities. The MassHealth agency pays prosthetic providers for:", [], (.fact "(A) Nursing Facilities. The MassHealth agency pays prosthetic providers for:"), .nonoperative, 100236⟩,
  -- (1) the purchase and repair of prosthetic equipment;
  ⟨.statement, "", .yes, .no, "(1) the purchase and repair of prosthetic equipment;", [], (.fact "(1) the purchase and repair of prosthetic equipment;"), .nonoperative, 100237⟩,
  -- and (2) prosthetic supplies provided for the personal full-time use of a member residing in a nursing facility.
  ⟨.statement, "", .yes, .no, "and (2) prosthetic supplies provided for the personal full-time use of a member residing in a nursing facility.", [], (.fact "and (2) prosthetic supplies provided for the personal full-time use of a member residing in a nursing facility."), .nonoperative, 100238⟩,
  -- (B) Institutions Licensed as Hospitals, Chronic Disease Hospitals, and Rehabilitation Hospitals.
  ⟨.statement, "", .yes, .no, "(B) Institutions Licensed as Hospitals, Chronic Disease Hospitals, and Rehabilitation Hospitals.", [], (.fact "(B) Institutions Licensed as Hospitals, Chronic Disease Hospitals, and Rehabilitation Hospitals."), .nonoperative, 100239⟩,
  -- The MassHealth agency does not pay prosthetic providers for the purchase or repair of prosthetic equipment or for supplies provided to a hospitalized member, except for prosthetic equipment that is prescribed for home use after discharge.
  ⟨.exclusion, "The MassHealth agency", .yes, (.fact "except for prosthetic equipment that is prescribed for home use after discharge"), "prosthetic providers for the purchase or repair of prosthetic equipment or for supplies provided to a hospitalized member", [], (.fact "prosthetic providers for the purchase or repair of prosthetic equipment or for supplies provided to a hospitalized member"), .review, 100240⟩,
  -- The hospital record must document the member’s discharge plan and that the date of discharge was before the purchase or repair of the prescribed item.
  ⟨.duty, "The hospital record", .yes, .no, "document the member’s discharge plan and that the date of discharge was before the purchase or repair of the prescribed item", [], (.fact "document the member’s discharge plan and that the date of discharge was before the purchase or repair of the prescribed item"), .review, 100241⟩,
  -- (C) Intermediate Care Facilities for the Mentally Retarded with 16 Beds or More (State Schools).
  ⟨.statement, "", .yes, .no, "(C) Intermediate Care Facilities for the Mentally Retarded with 16 Beds or More (State Schools).", [], (.fact "(C) Intermediate Care Facilities for the Mentally Retarded with 16 Beds or More (State Schools)."), .nonoperative, 100242⟩,
  -- (1) The MassHealth agency pays prosthetic providers or the purchase and repair of customized prosthetic equipment provided for the personal full-time use of a member residing in an ICF/MR with 16 beds or more (a state school) only if the customization precludes the use of the equipment by subsequent residents in that institution.
  ⟨.statement, "", .yes, .no, "(1) The MassHealth agency pays prosthetic providers or the purchase and repair of customized prosthetic equipment provided for the personal full-time use of a member residing in an ICF/MR with 16 beds or more (a state school) only if the customization precludes the use of the equipment by subsequent residents in that institution.", [], (.fact "(1) The MassHealth agency pays prosthetic providers or the purchase and repair of customized prosthetic equipment provided for the personal full-time use of a member residing in an ICF/MR with 16 beds or more (a state school) only if the customization precludes the use of the equipment by subsequent residents in that institution."), .nonoperative, 100243⟩,
  -- (2) The MassHealth agency does not pay prosthetic providers for noncustomized equipment or supplies provided to a member residing in a state school.
  ⟨.exclusion, "The MassHealth agency", .yes, .no, "prosthetic providers for noncustomized equipment or supplies provided to a member residing in a state school", [], (.fact "prosthetic providers for noncustomized equipment or supplies provided to a member residing in a state school"), .review, 100244⟩,
  -- (D) Rest Homes. The MassHealth agency pays prosthetic providers for the purchase and repair of prosthetic equipment and for associated supplies provided for the personal full-time use of a member residing in a rest home.
  ⟨.statement, "", .yes, .no, "(D) Rest Homes. The MassHealth agency pays prosthetic providers for the purchase and repair of prosthetic equipment and for associated supplies provided for the personal full-time use of a member residing in a rest home.", [], (.fact "(D) Rest Homes. The MassHealth agency pays prosthetic providers for the purchase and repair of prosthetic equipment and for associated supplies provided for the personal full-time use of a member residing in a rest home."), .nonoperative, 100245⟩
]
def art7147 : Article := ⟨7147,"130 CMR 428.410",art7147p0⟩

-- 130 CMR 428.411 https://www.mass.gov/regulations/130-CMR-428000-prosthetics-services
def art7148p0 : Array Rule := #[
  -- (A) The MassHealth agency pays for all repair services on an individual-consideration basis as described in 130 CMR 428.421.
  ⟨.right, "The MassHealth agency", .yes, .no, "for all repair services on an individual-consideration basis as described in 130 CMR 428.421", [], (.fact "for all repair services on an individual-consideration basis as described in 130 CMR 428.421"), .review, 100246⟩,
  -- (B) The provider of repair services is liable for the quality of the workmanship and parts, and for ensuring that repaired equipment is in proper working condition.
  ⟨.statement, "", .yes, .no, "(B) The provider of repair services is liable for the quality of the workmanship and parts, and for ensuring that repaired equipment is in proper working condition.", [], (.fact "(B) The provider of repair services is liable for the quality of the workmanship and parts, and for ensuring that repaired equipment is in proper working condition."), .nonoperative, 100247⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-6 Provider Manual Series (130 CMR 428.000) Transmittal Letter Date Prosthetics Manual PRT-32 07/31/26
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-6 Provider Manual Series (130 CMR 428.000) Transmittal Letter Date Prosthetics Manual PRT-32 07/31/26", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-6 Provider Manual Series (130 CMR 428.000) Transmittal Letter Date Prosthetics Manual PRT-32 07/31/26"), .nonoperative, 100248⟩,
  -- (C) The provider of repair services must exhaust all manufacturer warrantees before submitting claims for repairs to prosthetic equipment to the MassHealth agency.
  ⟨.duty, "The provider of repair services", .yes, .no, "exhaust all manufacturer warrantees before submitting claims for repairs to prosthetic equipment to the MassHealth agency", [], (.fact "exhaust all manufacturer warrantees before submitting claims for repairs to prosthetic equipment to the MassHealth agency"), .draft, 100249⟩
]
def art7148 : Article := ⟨7148,"130 CMR 428.411",art7148p0⟩

-- 130 CMR 428.412 https://www.mass.gov/regulations/130-CMR-428000-prosthetics-services
def art7149p0 : Array Rule := #[
  -- (A) Services that require prior authorization as a prerequisite for payment are identified in 130 CMR 428.000 or are listed in Subchapter 6 of the Prosthetics Manual with the designation (P.A.) appearing after the service description.
  ⟨.statement, "", .yes, .no, "(A) Services that require prior authorization as a prerequisite for payment are identified in 130 CMR 428.000 or are listed in Subchapter 6 of the Prosthetics Manual with the designation (P.A.) appearing after the service description.", [], (.fact "(A) Services that require prior authorization as a prerequisite for payment are identified in 130 CMR 428.000 or are listed in Subchapter 6 of the Prosthetics Manual with the designation (P.A.) appearing after the service description."), .nonoperative, 100250⟩,
  -- To determine if prior authorization is required, the provider should review both 130 CMR 428.000 and Subchapter 6.
  ⟨.procedure, "To determine the provider", (.fact "if prior authorization is required"), .no, "review both 130 CMR 428.000 and Subchapter 6", [], (.fact "review both 130 CMR 428.000 and Subchapter 6"), .review, 100251⟩,
  -- Prior authorization determines only the medical necessity of the prescribed item or service and does not waive any other prerequisites to payment such as member eligibility or resort to health-insurance payment.
  ⟨.statement, "", .yes, .no, "Prior authorization determines only the medical necessity of the prescribed item or service and does not waive any other prerequisites to payment such as member eligibility or resort to health-insurance payment.", [], (.fact "Prior authorization determines only the medical necessity of the prescribed item or service and does not waive any other prerequisites to payment such as member eligibility or resort to health-insurance payment."), .nonoperative, 100252⟩,
  -- (B) The provider must request prior authorization in accordance with the billing instructions in Subchapter 5 of the Prosthetics Manual.
  ⟨.duty, "The provider", .yes, .no, "request prior authorization in accordance with the billing instructions in Subchapter 5 of the Prosthetics Manual", [], (.fact "request prior authorization in accordance with the billing instructions in Subchapter 5 of the Prosthetics Manual"), .draft, 100253⟩,
  -- Before determining the medical necessity of an item or service for which prior authorization is requested, the MassHealth agency may, at its discretion, require the prescriber to submit an assessment of the member's condition and the objectives of the requested service.
  ⟨.permission, "the MassHealth agency", (.fact "Before determining the medical necessity of an item or service for which prior authorization is requested"), .no, "at its discretion, require the prescriber to submit an assessment of the member's condition and the objectives of the requested service", [], (.fact "at its discretion, require the prescriber to submit an assessment of the member's condition and the objectives of the requested service"), .review, 100254⟩,
  -- The MassHealth agency may also, at its discretion, require an evaluation by a licensed prosthetist to determine whether the requested prosthetic service is useful to the member, given the member's physical condition and physical environment.
  ⟨.permission, "The MassHealth agency", .yes, .no, "also, at its discretion, require an evaluation by a licensed prosthetist to determine whether the requested prosthetic service is useful to the member, given the member's physical condition and physical environment", [], (.fact "also, at its discretion, require an evaluation by a licensed prosthetist to determine whether the requested prosthetic service is useful to the member, given the member's physical condition and physical environment"), .review, 100255⟩,
  -- (C) Notice of Approval, Denial, or Modification of a Standard or Expedited Prior-authorization Request
  ⟨.statement, "", .yes, .no, "(C) Notice of Approval, Denial, or Modification of a Standard or Expedited Prior-authorization Request", [], (.fact "(C) Notice of Approval, Denial, or Modification of a Standard or Expedited Prior-authorization Request"), .nonoperative, 100256⟩,
  -- (1) The MassHealth agency or its designee acts on prior authorization requests in accordance with 130 CMR 450.303: Prior Authorization.
  ⟨.statement, "", .yes, .no, "(1) The MassHealth agency or its designee acts on prior authorization requests in accordance with 130 CMR 450.303: Prior Authorization.", [], (.fact "(1) The MassHealth agency or its designee acts on prior authorization requests in accordance with 130 CMR 450.303: Prior Authorization."), .nonoperative, 100257⟩,
  -- (2) Notice of Approval. If the MassHealth agency or its designee approves a prior authorization request for DME, the MassHealth agency will send notice of its decision to the member and the DME provider, within the timeframe specified at 130 CMR 450.303: Prior Authorization.
  ⟨.procedure, "Notice of Approval. the MassHealth agency", (.fact "If the MassHealth agency or its designee approves a prior authorization request for DME"), .no, "send notice of its decision to the member and the DME provider, within the timeframe specified at 130 CMR 450.303: Prior Authorization", [], (.fact "send notice of its decision to the member and the DME provider, within the timeframe specified at 130 CMR 450.303: Prior Authorization"), .review, 100258⟩,
  -- (3) Notice of Denial or Modification.
  ⟨.statement, "", .yes, .no, "(3) Notice of Denial or Modification.", [], (.fact "(3) Notice of Denial or Modification."), .nonoperative, 100259⟩,
  -- If the MassHealth agency or its designee denies or approves with a modification a prior authorization request for DME, the MassHealth agency or its designee will notify the member and the DME provider, within the timeframe specified at 130 CMR 450.303: Prior Authorization.
  ⟨.procedure, "the MassHealth agency or its designee", (.fact "If the MassHealth agency or its designee denies or approves with a modification a prior authorization request for DME"), .no, "the member and the DME provider, within the timeframe specified at 130 CMR 450.303: Prior Authorization", [], (.fact "the member and the DME provider, within the timeframe specified at 130 CMR 450.303: Prior Authorization"), .review, 100260⟩,
  -- The notice will state the reason for the denial or modification and will inform the member of the right to appeal and of the appeal procedure in accordance with 130 CMR 610.000: MassHealth: Fair Hearing Rules.
  ⟨.procedure, "The notice", .yes, .no, "state the reason for the denial or modification and will inform the member of the right to appeal and of the appeal procedure in accordance with 130 CMR 610.000: MassHealth: Fair Hearing Rules", [], (.fact "state the reason for the denial or modification and will inform the member of the right to appeal and of the appeal procedure in accordance with 130 CMR 610.000: MassHealth: Fair Hearing Rules"), .review, 100261⟩,
  -- (4) Right of Appeal. A member may appeal a service denial or modification by requesting a fair hearing in accordance with 130 CMR 610.000: MassHealth: Fair Hearing Rules.
  ⟨.permission, "Right of Appeal. A member", .yes, .no, "appeal a service denial or modification by requesting a fair hearing in accordance with 130 CMR 610.000: MassHealth: Fair Hearing Rules", [], (.fact "appeal a service denial or modification by requesting a fair hearing in accordance with 130 CMR 610.000: MassHealth: Fair Hearing Rules"), .review, 100262⟩,
  -- (5) Notice of Deferral. If the MassHealth agency or its designee defers a prior authorization request due to an incomplete submission or lack of documentation to support medical necessity, the MassHealth agency or its designee will notify the member and the DME provider of the deferral and the reason for the deferral and will give the provider an opportunity to submit the incomplete or missing documentation.
  ⟨.procedure, "Notice of Deferral. the MassHealth agency or its designee", (.fact "If the MassHealth agency or its designee defers a prior authorization request due to an incomplete submission or lack of documentation to support medical necessity"), .no, "the member and the DME provider of the deferral and the reason for the deferral and will give the provider an opportunity to submit the incomplete or missing documentation", [], (.fact "the member and the DME provider of the deferral and the reason for the deferral and will give the provider an opportunity to submit the incomplete or missing documentation"), .review, 100263⟩,
  -- If the provider does not submit the required information within the timeframe specified at 130 CMR 450.303: Prior Authorization, the MassHealth agency or its designee will make a decision on the prior authorization request using all documentation and forms submitted to the MassHealth agency and will send notice of its decision to the provider and the member in accordance with 130 CMR 428.412(C).
  ⟨.procedure, "the MassHealth agency or its designee", (.fact "If the provider does not submit the required information within the timeframe specified at 130 CMR 450.303: Prior Authorization"), .no, "make a decision on the prior authorization request using all documentation and forms submitted to the MassHealth agency and will send notice of its decision to the provider and the member in accordance with 130 CMR 428.412(C)", [], (.fact "make a decision on the prior authorization request using all documentation and forms submitted to the MassHealth agency and will send notice of its decision to the provider and the member in accordance with 130 CMR 428.412(C)"), .review, 100264⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-7 Provider Manual Series (130 CMR 428.000) Transmittal Letter Date Prosthetics Manual PRT-32 07/31/26
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-7 Provider Manual Series (130 CMR 428.000) Transmittal Letter Date Prosthetics Manual PRT-32 07/31/26", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4 Program Regulations 4-7 Provider Manual Series (130 CMR 428.000) Transmittal Letter Date Prosthetics Manual PRT-32 07/31/26"), .nonoperative, 100265⟩
]
def art7149 : Article := ⟨7149,"130 CMR 428.412",art7149p0⟩

-- 130 CMR 428.413 https://www.mass.gov/regulations/130-CMR-428000-prosthetics-services
def art7150p0 : Array Rule := #[
  -- (A) The provider must obtain prior authorization from the MassHealth agency before providing any service that requires prior authorization.
  ⟨.duty, "The provider", .yes, .no, "obtain prior authorization from the MassHealth agency before providing any service that requires prior authorization", [], (.fact "obtain prior authorization from the MassHealth agency before providing any service that requires prior authorization"), .draft, 100266⟩,
  -- The provider must submit the Request for Prior Authorization within 90 days of the date of service requested on the prescription.
  ⟨.duty, "The provider", .yes, .no, "submit the Request for Prior Authorization within 90 days of the date of service requested on the prescription", [⟨"within 90 days",.le,90,1,"day"⟩], (.both (.fact "submit the Request for Prior Authorization") (.quantity "elapsed | within 90 days of the date of service requested on the prescription" ⟨"within 90 days",.le,90,1,"day"⟩)), .review, 100267⟩,
  -- (B) The Request for Prior Authorization must document the adjusted acquisition cost (see 130 CMR 428.422) and the medical necessity of the requested service.
  ⟨.duty, "The Request for Prior Authorization", .yes, .no, "document the adjusted acquisition cost (see 130 CMR 428.422) and the medical necessity of the requested service", [], (.fact "document the adjusted acquisition cost (see 130 CMR 428.422) and the medical necessity of the requested service"), .review, 100268⟩,
  -- The Request for Prior Authorization must contain the following documentation:
  ⟨.duty, "The Request for Prior Authorization", .yes, .no, "contain the following documentation", [], (.fact "contain the following documentation"), .review, 100269⟩,
  -- (1) a copy of the invoice or invoices from the manufacturer for the equipment, disclosing all discounts;
  ⟨.statement, "", .yes, .no, "(1) a copy of the invoice or invoices from the manufacturer for the equipment, disclosing all discounts;", [], (.fact "(1) a copy of the invoice or invoices from the manufacturer for the equipment, disclosing all discounts;"), .nonoperative, 100270⟩,
  -- (2) a copy of a current prescription that must not be older than 90 days from the requested date of service (see 130 CMR 428.409 for information that must be included in the prescription);
  ⟨.ban, "a copy of a current prescription", (.fact "that"), .no, "be older than 90 days from the requested date of service (see 130 CMR 428.409 for information that must be included in the prescription)", [], (.fact "be older than 90 days from the requested date of service (see 130 CMR 428.409 for information that must be included in the prescription)"), .review, 100271⟩,
  -- (3) if requested by the MassHealth agency, a current prosthetic evaluation for the equipment, performed independently of the provider by a licensed physician or prosthetist;
  ⟨.statement, "", .yes, .no, "(3) if requested by the MassHealth agency, a current prosthetic evaluation for the equipment, performed independently of the provider by a licensed physician or prosthetist;", [], (.fact "(3) if requested by the MassHealth agency, a current prosthetic evaluation for the equipment, performed independently of the provider by a licensed physician or prosthetist;"), .nonoperative, 100272⟩,
  -- (4) the date or projected date of service;
  ⟨.statement, "", .yes, .no, "(4) the date or projected date of service;", [], (.fact "(4) the date or projected date of service;"), .nonoperative, 100273⟩,
  -- (5) the projected duration of need for the equipment;
  ⟨.statement, "", .yes, .no, "(5) the projected duration of need for the equipment;", [], (.fact "(5) the projected duration of need for the equipment;"), .nonoperative, 100274⟩,
  -- and (6) if replacing existing equipment, the date the existing equipment was purchased.
  ⟨.statement, "", .yes, .no, "and (6) if replacing existing equipment, the date the existing equipment was purchased.", [], (.fact "and (6) if replacing existing equipment, the date the existing equipment was purchased."), .nonoperative, 100275⟩
]
def art7150 : Article := ⟨7150,"130 CMR 428.413",art7150p0⟩

-- 130 CMR 428.414 https://www.mass.gov/regulations/130-CMR-428000-prosthetics-services
def art7151p0 : Array Rule := #[
  -- (A) For Medicare and third-party-liability coverage, see 130 CMR 450.316 through 450.318.
  ⟨.statement, "", .yes, .no, "(A) For Medicare and third-party-liability coverage, see 130 CMR 450.316 through 450.318.", [], (.fact "(A) For Medicare and third-party-liability coverage, see 130 CMR 450.316 through 450.318."), .nonoperative, 100276⟩,
  -- (B) For Medicare-covered services that are provided to members who receive Medicare Part B benefits, the MassHealth agency does not require prior authorization.
  ⟨.statement, "", .yes, .no, "(B) For Medicare-covered services that are provided to members who receive Medicare Part B benefits, the MassHealth agency does not require prior authorization.", [], (.fact "(B) For Medicare-covered services that are provided to members who receive Medicare Part B benefits, the MassHealth agency does not require prior authorization."), .nonoperative, 100277⟩,
  -- (C) When Medicare denies a claim for prosthetic services or considers the services uncovered, the MassHealth agency requires prior authorization for those services that would require prior authorization for members without Medicare.
  ⟨.statement, "", .yes, .no, "(C) When Medicare denies a claim for prosthetic services or considers the services uncovered, the MassHealth agency requires prior authorization for those services that would require prior authorization for members without Medicare.", [], (.fact "(C) When Medicare denies a claim for prosthetic services or considers the services uncovered, the MassHealth agency requires prior authorization for those services that would require prior authorization for members without Medicare."), .nonoperative, 100278⟩
]
def art7151 : Article := ⟨7151,"130 CMR 428.414",art7151p0⟩

-- 130 CMR 428.415 https://www.mass.gov/regulations/130-CMR-428000-prosthetics-services
def art7152p0 : Array Rule := #[
  -- The MassHealth agency pays for all medically necessary prosthetics services for EPSDT- eligible members in accordance with 130 CMR 450.140: Early and Periodic Screening, Diagnosis and Treatment (EPSDT) Services: Introduction., without regard to service limitations described in 130 CMR 428.000, and with prior authorization.
  ⟨.right, "The MassHealth agency", .yes, .no, "for all medically necessary prosthetics services for EPSDT- eligible members in accordance with 130 CMR 450.140: Early and Periodic Screening, Diagnosis and Treatment (EPSDT) Services: Introduction., without regard to service limitations described in 130 CMR 428.000, and with prior authorization", [], (.fact "for all medically necessary prosthetics services for EPSDT- eligible members in accordance with 130 CMR 450.140: Early and Periodic Screening, Diagnosis and Treatment (EPSDT) Services: Introduction., without regard to service limitations described in 130 CMR 428.000, and with prior authorization"), .review, 100279⟩,
  -- (130 CMR 428.416 through 428.419 Reserved) Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "(130 CMR 428.416 through 428.419 Reserved) Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "(130 CMR 428.416 through 428.419 Reserved) Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 100280⟩,
  -- Program Regulations 4-8 Provider Manual Series (130 CMR 428.000) Transmittal Letter Date Prosthetics Manual PRT-32 07/31/26
  ⟨.statement, "", .yes, .no, "Program Regulations 4-8 Provider Manual Series (130 CMR 428.000) Transmittal Letter Date Prosthetics Manual PRT-32 07/31/26", [], (.fact "Program Regulations 4-8 Provider Manual Series (130 CMR 428.000) Transmittal Letter Date Prosthetics Manual PRT-32 07/31/26"), .nonoperative, 100281⟩
]
def art7152 : Article := ⟨7152,"130 CMR 428.415",art7152p0⟩

-- 130 CMR 428.420 https://www.mass.gov/regulations/130-CMR-428000-prosthetics-services
def art7153p0 : Array Rule := #[
  -- (A) Payment to a provider for prosthetic equipment and supplies is subject to the conditions and limitations in 130 CMR 428.000 and 450.000: Administrative and Billing Regulations, and will be the lower of:
  ⟨.scope, "Payment to a provider for prosthetic equipment and supplies", .yes, .no, "the conditions and limitations in 130 CMR 428.000 and 450.000: Administrative and Billing Regulations, and will be the lower of", [], (.fact "the conditions and limitations in 130 CMR 428.000 and 450.000: Administrative and Billing Regulations, and will be the lower of"), .review, 100282⟩,
  -- (1) the provider's usual and customary charge to the general public;
  ⟨.statement, "", .yes, .no, "(1) the provider's usual and customary charge to the general public;", [], (.fact "(1) the provider's usual and customary charge to the general public;"), .nonoperative, 100283⟩,
  -- or (2) the fee set forth in the schedule of maximum allowable fees established by the Massachusetts Executive Office of Health and Human Services.
  ⟨.statement, "", .yes, .no, "or (2) the fee set forth in the schedule of maximum allowable fees established by the Massachusetts Executive Office of Health and Human Services.", [], (.fact "or (2) the fee set forth in the schedule of maximum allowable fees established by the Massachusetts Executive Office of Health and Human Services."), .nonoperative, 100284⟩,
  -- (B) Payment for the following services is included in the provider payment under 130 CMR 428.420(A).
  ⟨.statement, "", .yes, .no, "(B) Payment for the following services is included in the provider payment under 130 CMR 428.420(A).", [], (.fact "(B) Payment for the following services is included in the provider payment under 130 CMR 428.420(A)."), .nonoperative, 100285⟩,
  -- No separate payment is allowed for:
  ⟨.statement, "", .yes, .no, "No separate payment is allowed for:", [], (.fact "No separate payment is allowed for:"), .nonoperative, 100286⟩,
  -- (1) the fitting of the prosthesis;
  ⟨.statement, "", .yes, .no, "(1) the fitting of the prosthesis;", [], (.fact "(1) the fitting of the prosthesis;"), .nonoperative, 100287⟩,
  -- (2) instructing the member in the use of the prosthesis;
  ⟨.statement, "", .yes, .no, "(2) instructing the member in the use of the prosthesis;", [], (.fact "(2) instructing the member in the use of the prosthesis;"), .nonoperative, 100288⟩,
  -- (3) the cost of the component parts and accessory equipment;
  ⟨.statement, "", .yes, .no, "(3) the cost of the component parts and accessory equipment;", [], (.fact "(3) the cost of the component parts and accessory equipment;"), .nonoperative, 100289⟩,
  -- (4) repairs due to normal wear and tear within 90 days of the date of delivery;
  ⟨.statement, "", .yes, .no, "(4) repairs due to normal wear and tear within 90 days of the date of delivery;", [], (.fact "(4) repairs due to normal wear and tear within 90 days of the date of delivery;"), .nonoperative, 100290⟩,
  -- and (5) adjustments to the prosthesis and any prosthetic component made when fitting the prosthesis and for 90 days from the date of delivery, when the adjustments are not necessitated by changes in the member's functional abilities.
  ⟨.statement, "", .yes, .no, "and (5) adjustments to the prosthesis and any prosthetic component made when fitting the prosthesis and for 90 days from the date of delivery, when the adjustments are not necessitated by changes in the member's functional abilities.", [], (.fact "and (5) adjustments to the prosthesis and any prosthetic component made when fitting the prosthesis and for 90 days from the date of delivery, when the adjustments are not necessitated by changes in the member's functional abilities."), .nonoperative, 100291⟩
]
def art7153 : Article := ⟨7153,"130 CMR 428.420",art7153p0⟩

-- 130 CMR 428.421 https://www.mass.gov/regulations/130-CMR-428000-prosthetics-services
def art7154p0 : Array Rule := #[
  -- When the rate of payment for the purchase or repair of certain prosthetic equipment has not been established by the Executive Office of Health and Human Services, the MassHealth agency pays for the service based on individual consideration, subject to all other conditions of payment.
  ⟨.right, "the MassHealth agency", (.both (.fact "When the rate of payment for the purchase or repair of certain prosthetic equipment has not been established by the Executive Office of Health and Human Services") (.fact "subject to all other conditions of payment")), .no, "for the service based on individual consideration", [], (.fact "for the service based on individual consideration"), .review, 100292⟩,
  -- Such items are identified in Subchapter 6 of the Prosthetics Manual by the designation (I.C.) next to the description of the item or service.
  ⟨.statement, "", .yes, .no, "Such items are identified in Subchapter 6 of the Prosthetics Manual by the designation (I.C.) next to the description of the item or service.", [], (.fact "Such items are identified in Subchapter 6 of the Prosthetics Manual by the designation (I.C.) next to the description of the item or service."), .nonoperative, 100293⟩,
  -- The MassHealth agency determines the rate of payment for an individual-consideration item or service based on the provider’s report of services and a current invoice that indicates the provider’s adjusted acquisition cost as defined in 130 CMR 428.421 and 428.422.
  ⟨.definition, "The MassHealth agency determines the rate of payment for an individual-consideration item or service based on the provider’s report of services and a current invoice", (.fact "that indicates the provider’s adjusted acquisition cost"), .no, "130 CMR 428.421 and 428.422", [], (.fact "130 CMR 428.421 and 428.422"), .review, 100294⟩,
  -- Payment for the fitting of a prosthesis is included in the adjusted acquisition cost.
  ⟨.statement, "", .yes, .no, "Payment for the fitting of a prosthesis is included in the adjusted acquisition cost.", [], (.fact "Payment for the fitting of a prosthesis is included in the adjusted acquisition cost."), .nonoperative, 100295⟩,
  -- Providers must maintain adequate records to document the individual consideration claim and must provide these documents to the MassHealth agency and the Attorney General’s Medicaid Fraud Control Unit upon demand (see 130 CMR 450.205: Recordkeeping and Disclosure).
  ⟨.duty, "Providers", (.fact "upon demand (see 130 CMR 450.205: Recordkeeping and Disclosure)"), .no, "maintain adequate records to document the individual consideration claim and must provide these documents to the MassHealth agency and the Attorney General’s Medicaid Fraud Control Unit", [], (.both (.fact "maintain adequate records to document the individual consideration claim") (.fact "provide these documents to the MassHealth agency and the Attorney General’s Medicaid Fraud Control Unit")), .review, 100296⟩,
  -- Payment to a provider for an individual consideration claim is the lower of:
  ⟨.statement, "", .yes, .no, "Payment to a provider for an individual consideration claim is the lower of:", [], (.fact "Payment to a provider for an individual consideration claim is the lower of:"), .nonoperative, 100297⟩,
  -- (A) the provider’s usual and customary charge to the general public;
  ⟨.statement, "", .yes, .no, "(A) the provider’s usual and customary charge to the general public;", [], (.fact "(A) the provider’s usual and customary charge to the general public;"), .nonoperative, 100298⟩,
  -- or (B) the adjusted acquisition cost of the item plus a markup not to exceed:
  ⟨.statement, "", .yes, .no, "or (B) the adjusted acquisition cost of the item plus a markup not to exceed:", [], (.fact "or (B) the adjusted acquisition cost of the item plus a markup not to exceed:"), .nonoperative, 100299⟩,
  -- (1) 70% for any item whose adjusted acquisition cost is less than $100;
  ⟨.statement, "", .yes, .no, "(1) 70% for any item whose adjusted acquisition cost is less than $100;", [⟨"less than $100",.lt,100,1,"dollar"⟩], (.fact "(1) 70% for any item whose adjusted acquisition cost is less than $100;"), .nonoperative, 100300⟩,
  -- (2) 50% for any item whose adjusted acquisition cost is $100 or greater and less than $200;
  ⟨.statement, "", .yes, .no, "(2) 50% for any item whose adjusted acquisition cost is $100 or greater and less than $200;", [⟨"less than $200",.lt,200,1,"dollar"⟩], (.fact "(2) 50% for any item whose adjusted acquisition cost is $100 or greater and less than $200;"), .nonoperative, 100301⟩,
  -- (3) 45% for any item whose adjusted acquisition cost is $200 or greater and less than $300;
  ⟨.statement, "", .yes, .no, "(3) 45% for any item whose adjusted acquisition cost is $200 or greater and less than $300;", [⟨"less than $300",.lt,300,1,"dollar"⟩], (.fact "(3) 45% for any item whose adjusted acquisition cost is $200 or greater and less than $300;"), .nonoperative, 100302⟩,
  -- or (4) 40% for any item whose adjusted acquisition cost is $300 or greater.
  ⟨.statement, "", .yes, .no, "or (4) 40% for any item whose adjusted acquisition cost is $300 or greater.", [], (.fact "or (4) 40% for any item whose adjusted acquisition cost is $300 or greater."), .nonoperative, 100303⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 100304⟩,
  -- Program Regulations 4-9 Provider Manual Series (130 CMR 428.000) Transmittal Letter Date Prosthetics Manual PRT-32 07/31/26
  ⟨.statement, "", .yes, .no, "Program Regulations 4-9 Provider Manual Series (130 CMR 428.000) Transmittal Letter Date Prosthetics Manual PRT-32 07/31/26", [], (.fact "Program Regulations 4-9 Provider Manual Series (130 CMR 428.000) Transmittal Letter Date Prosthetics Manual PRT-32 07/31/26"), .nonoperative, 100305⟩
]
def art7154 : Article := ⟨7154,"130 CMR 428.421",art7154p0⟩

-- 130 CMR 428.422 https://www.mass.gov/regulations/130-CMR-428000-prosthetics-services
def art7155p0 : Array Rule := #[
  -- (A) The provider must disclose all discounts, as defined in 130 CMR 428.402, and must reflect such discounts in the provider’s claim for payment pursuant to M.G.L. c. 118E, § 41, and U.S.C. § 1320a-7b(b)(3)(A).
  ⟨.duty, "The provider", .yes, .no, "disclose all discounts, as defined in 130 CMR 428.402, and must reflect such discounts in the provider’s claim for payment pursuant to M.G.L. c. 118E, § 41, and U.S.C. § 1320a-7b(b)(3)(A)", [], (.both (.fact "disclose all discounts, as defined in 130 CMR 428.402,") (.fact "reflect such discounts in the provider’s claim for payment pursuant to M.G.L. c. 118E, § 41, and U.S.C. § 1320a-7b(b)(3)(A)")), .review, 100306⟩,
  -- Any provider who fails to disclose and pass on any discounts to the MassHealth agency may be subject to civil and criminal penalties, including imprisonment, in accordance with state and federal laws.
  ⟨.permission, "Any provider", (.both (.fact "subject to civil and criminal penalties, including imprisonment, in accordance with state and federal laws") (.fact "who fails to disclose and pass on any discounts to the MassHealth agency")), .no, "be", [], (.fact "be"), .review, 100307⟩,
  -- (B) (1) Except where the manufacturer is the provider, the adjusted acquisition cost must not exceed the manufacturer’s current wholesale price and must be evidenced by the purchase price of the equipment or goods listed on a copy of the supplier’s invoice.
  ⟨.ban, "the adjusted acquisition cost", .yes, (.fact "Except where the manufacturer is the provider"), "exceed the manufacturer’s current wholesale price and must be evidenced by the purchase price of the equipment or goods listed on a copy of the supplier’s invoice", [], (.fact "exceed the manufacturer’s current wholesale price and must be evidenced by the purchase price of the equipment or goods listed on a copy of the supplier’s invoice"), .review, 100308⟩,
  -- (2) Where the manufacturer is the provider, the adjusted acquisition cost must not exceed the actual cost of manufacturing the items.
  ⟨.ban, "the adjusted acquisition cost", (.fact "Where the manufacturer is the provider"), .no, "exceed the actual cost of manufacturing the items", [], (.fact "exceed the actual cost of manufacturing the items"), .draft, 100309⟩,
  -- (C) Where the manufacturer is the provider of any item covered under 130 CMR 428.000, the manufacturer must submit documentation that demonstrates to the MassHealth agency’s satisfaction the actual cost of manufacturing the item, as set forth in 130 CMR 428.422(B).
  ⟨.duty, "the manufacturer", (.fact "Where the manufacturer is the provider of any item covered under 130 CMR 428.000"), .no, "submit documentation that demonstrates to the MassHealth agency’s satisfaction the actual cost of manufacturing the item, as set forth in 130 CMR 428.422(B)", [], (.fact "submit documentation that demonstrates to the MassHealth agency’s satisfaction the actual cost of manufacturing the item, as set forth in 130 CMR 428.422(B)"), .review, 100310⟩,
  -- (D) The provider must maintain the actual receipted invoice in the member’s record, and make it available to the Division and the Attorney General’s Medicaid Fraud Control Unit pursuant to 130 CMR 428.423 and 450.205: Recordkeeping and Disclosure.
  ⟨.duty, "The provider", .yes, .no, "maintain the actual receipted invoice in the member’s record, and make it available to the Division and the Attorney General’s Medicaid Fraud Control Unit pursuant to 130 CMR 428.423 and 450.205: Recordkeeping and Disclosure", [], (.fact "maintain the actual receipted invoice in the member’s record, and make it available to the Division and the Attorney General’s Medicaid Fraud Control Unit pursuant to 130 CMR 428.423 and 450.205: Recordkeeping and Disclosure"), .review, 100311⟩,
  -- (E) The provider may group together low-cost items (those with an adjusted acquisition cost of less than $5 each) to equal $5 or less, and bill the total adjusted acquisition cost plus the allowable markup listed in 130 CMR 428.421(B).
  ⟨.permission, "The provider", .yes, .no, "group together low-cost items (those with an adjusted acquisition cost of less than $5 each) to equal $5 or less, and bill the total adjusted acquisition cost plus the allowable markup listed in 130 CMR 428.421(B)", [⟨"less than $5",.lt,5,1,"dollar"⟩], (.fact "group together low-cost items (those with an adjusted acquisition cost of less than $5 each) to equal $5 or less, and bill the total adjusted acquisition cost plus the allowable markup listed in 130 CMR 428.421(B)"), .review, 100312⟩
]
def art7155 : Article := ⟨7155,"130 CMR 428.422",art7155p0⟩

-- 130 CMR 428.423 https://www.mass.gov/regulations/130-CMR-428000-prosthetics-services
def art7156p0 : Array Rule := #[
  -- The provider must keep a record of all prosthetic services, nursing facility visits, and the medical necessity of such services provided to a member for the period of time required by 130 CMR 450.205: Recordkeeping and Disclosure.
  ⟨.duty, "The provider", .yes, .no, "keep a record of all prosthetic services, nursing facility visits, and the medical necessity of such services provided to a member for the period of time required by 130 CMR 450.205: Recordkeeping and Disclosure", [], (.fact "keep a record of all prosthetic services, nursing facility visits, and the medical necessity of such services provided to a member for the period of time required by 130 CMR 450.205: Recordkeeping and Disclosure"), .review, 100313⟩,
  -- This record must include the following:
  ⟨.duty, "This record", .yes, .no, "include the following", [], (.fact "include the following"), .review, 100314⟩,
  -- (A) a prescription for all purchases;
  ⟨.statement, "", .yes, .no, "(A) a prescription for all purchases;", [], (.fact "(A) a prescription for all purchases;"), .nonoperative, 100315⟩,
  -- (B) a copy of the approved prior-authorization request for all prosthetic services requiring prior authorization;
  ⟨.statement, "", .yes, .no, "(B) a copy of the approved prior-authorization request for all prosthetic services requiring prior authorization;", [], (.fact "(B) a copy of the approved prior-authorization request for all prosthetic services requiring prior authorization;"), .nonoperative, 100316⟩,
  -- (C) an acknowledgment of receipt, signed by the member or the member’s representative, of prescribed equipment or supplies, including:
  ⟨.statement, "", .yes, .no, "(C) an acknowledgment of receipt, signed by the member or the member’s representative, of prescribed equipment or supplies, including:", [], (.fact "(C) an acknowledgment of receipt, signed by the member or the member’s representative, of prescribed equipment or supplies, including:"), .nonoperative, 100317⟩,
  -- (1) the date of receipt of equipment or supplies;
  ⟨.statement, "", .yes, .no, "(1) the date of receipt of equipment or supplies;", [], (.fact "(1) the date of receipt of equipment or supplies;"), .nonoperative, 100318⟩,
  -- (2) the condition of the equipment or supplies (for example, whether it is in proper working order or is damaged);
  ⟨.statement, "", .yes, .no, "(2) the condition of the equipment or supplies (for example, whether it is in proper working order or is damaged);", [], (.fact "(2) the condition of the equipment or supplies (for example, whether it is in proper working order or is damaged);"), .nonoperative, 100319⟩,
  -- (3) the manufacturer, brand name, model number, and serial number of the equipment or supplies;
  ⟨.statement, "", .yes, .no, "(3) the manufacturer, brand name, model number, and serial number of the equipment or supplies;", [], (.fact "(3) the manufacturer, brand name, model number, and serial number of the equipment or supplies;"), .nonoperative, 100320⟩,
  -- (4) for repair services, a complete description of the service, including the manufacturer, brand name, model number, and serial number of the repaired item;
  ⟨.statement, "", .yes, .no, "(4) for repair services, a complete description of the service, including the manufacturer, brand name, model number, and serial number of the repaired item;", [], (.fact "(4) for repair services, a complete description of the service, including the manufacturer, brand name, model number, and serial number of the repaired item;"), .nonoperative, 100321⟩,
  -- and Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "and Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "and Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 100322⟩,
  -- Program Regulations 4-10 Provider Manual Series (130 CMR 428.000) Transmittal Letter Date Prosthetics Manual PRT-32 07/31/26
  ⟨.statement, "", .yes, .no, "Program Regulations 4-10 Provider Manual Series (130 CMR 428.000) Transmittal Letter Date Prosthetics Manual PRT-32 07/31/26", [], (.fact "Program Regulations 4-10 Provider Manual Series (130 CMR 428.000) Transmittal Letter Date Prosthetics Manual PRT-32 07/31/26"), .nonoperative, 100323⟩,
  -- (5) next to the signature, an explanation of the representative’s relationship to the member by the individual acknowledging receipt.
  ⟨.statement, "", .yes, .no, "(5) next to the signature, an explanation of the representative’s relationship to the member by the individual acknowledging receipt.", [], (.fact "(5) next to the signature, an explanation of the representative’s relationship to the member by the individual acknowledging receipt."), .nonoperative, 100324⟩,
  -- This individual cannot be associated with either the provider or the delivery service.
  ⟨.ban, "This individual", .yes, .no, "be associated with either the provider or the delivery service", [], (.fact "be associated with either the provider or the delivery service"), .review, 100325⟩,
  -- (a) For routine delivery of supplies, the member must acknowledge receipt at least monthly.
  ⟨.duty, "For routine delivery of supplies, the member", .yes, .no, "acknowledge receipt at least monthly", [], (.fact "acknowledge receipt at least monthly"), .draft, 100326⟩,
  -- (b) A signature stamp may be used by or on behalf of a MassHealth member whose disability inhibits the member’s ability to write.
  ⟨.permission, "A signature stamp", .yes, .no, "be used by or on behalf of a MassHealth member whose disability inhibits the member’s ability to write", [], (.fact "be used by or on behalf of a MassHealth member whose disability inhibits the member’s ability to write"), .review, 100327⟩,
  -- A signature stamp may only be used by a member or the member’s representative, provided that the stamp is used by the member in his or her normal course of conducting business.
  ⟨.permission, "A signature stamp", (.fact "provided that the stamp is used by the member in his or her normal course of conducting business"), .no, "only be used by a member or the member’s representative", [], (.fact "only be used by a member or the member’s representative"), .review, 100328⟩,
  -- A signature stamp cannot be used by anyone associated with either the provider or the delivery service;
  ⟨.ban, "A signature stamp", .yes, .no, "be used by anyone associated with either the provider or the delivery service", [], (.fact "be used by anyone associated with either the provider or the delivery service"), .review, 100329⟩,
  -- (D) the actual invoice showing the cost to the provider of the materials (if the provider is not the manufacturer of the materials);
  ⟨.statement, "", .yes, .no, "(D) the actual invoice showing the cost to the provider of the materials (if the provider is not the manufacturer of the materials);", [], (.fact "(D) the actual invoice showing the cost to the provider of the materials (if the provider is not the manufacturer of the materials);"), .nonoperative, 100330⟩,
  -- (E) documentation demonstrating the cost of manufacturing the item provided (if the provider is the manufacturer);
  ⟨.statement, "", .yes, .no, "(E) documentation demonstrating the cost of manufacturing the item provided (if the provider is the manufacturer);", [], (.fact "(E) documentation demonstrating the cost of manufacturing the item provided (if the provider is the manufacturer);"), .nonoperative, 100331⟩,
  -- (F) copies of written warranties; and
  ⟨.statement, "", .yes, .no, "(F) copies of written warranties; and", [], (.fact "(F) copies of written warranties; and"), .nonoperative, 100332⟩,
  -- (G) documentation demonstrating efforts under 130 CMR 428.405(C) to purchase the item from the least costly reliable source.
  ⟨.statement, "", .yes, .no, "(G) documentation demonstrating efforts under 130 CMR 428.405(C) to purchase the item from the least costly reliable source.", [], (.fact "(G) documentation demonstrating efforts under 130 CMR 428.405(C) to purchase the item from the least costly reliable source."), .nonoperative, 100333⟩,
  -- REGULATORY AUTHORITY 130 CMR 428.000: M.G.L. c. 118E, §§ 7 and 12.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 130 CMR 428.000: M.G.L. c. 118E, §§ 7 and 12.", [], (.fact "REGULATORY AUTHORITY 130 CMR 428.000: M.G.L. c. 118E, §§ 7 and 12."), .nonoperative, 100334⟩
]
def art7156 : Article := ⟨7156,"130 CMR 428.423",art7156p0⟩

-- 130 CMR 429.401 https://www.mass.gov/regulations/130-CMR-429000-mental-health-center-services
def art7157p0 : Array Rule := #[
  -- 130 CMR 429.000 establishes requirements for participation of mental health centers in MassHealth and governs mental health centers operated by freestanding clinics and satellite clinics.
  ⟨.scope, "130 CMR 429.000 establishes requirements for participation of mental health centers in MassHealth and", .yes, .no, "mental health centers operated by freestanding clinics and satellite clinics", [], (.fact "mental health centers operated by freestanding clinics and satellite clinics"), .review, 100335⟩,
  -- All mental health centers participating in MassHealth must comply with the MassHealth regulations, including but not limited to, 130 CMR 429.000 and 130 CMR 450.000: Administrative and Billing Regulations.
  ⟨.duty, "All mental health centers participating in MassHealth", .yes, .no, "comply with the MassHealth regulations, including but not limited to, 130 CMR 429.000 and 130 CMR 450.000: Administrative and Billing Regulations", [], (.fact "comply with the MassHealth regulations, including but not limited to, 130 CMR 429.000 and 130 CMR 450.000: Administrative and Billing Regulations"), .review, 100336⟩
]
def art7157 : Article := ⟨7157,"130 CMR 429.401",art7157p0⟩

-- 130 CMR 429.402 https://www.mass.gov/regulations/130-CMR-429000-mental-health-center-services
def art7158p0 : Array Rule := #[
  -- The following terms used in 130 CMR 429.000 have the meanings given in 130 CMR 429.402 unless the context clearly requires a different meaning.
  ⟨.statement, "", .yes, .no, "The following terms used in 130 CMR 429.000 have the meanings given in 130 CMR 429.402 unless the context clearly requires a different meaning.", [], (.fact "The following terms used in 130 CMR 429.000 have the meanings given in 130 CMR 429.402 unless the context clearly requires a different meaning."), .nonoperative, 100337⟩,
  -- Adverse Incident. An occurrence that represents actual or potential serious harm to the well- being of a member, or to others under the care of the mental health center.
  ⟨.definition, "Adverse Incident", .yes, .no, "An occurrence that represents actual or potential serious harm to the well- being of a member, or to others under the care of the mental health center", [], (.fact "An occurrence that represents actual or potential serious harm to the well- being of a member, or to others under the care of the mental health center"), .review, 100338⟩,
  -- Adverse incidents may be the result of the actions of a member served, actions of a staff member providing services, or incidents that compromise the health, safety, or operations of the center.
  ⟨.permission, "Adverse incidents", .yes, .no, "be the result of the actions of a member served, actions of a staff member providing services, or incidents that compromise the health, safety, or operations of the center", [], (.fact "be the result of the actions of a member served, actions of a staff member providing services, or incidents that compromise the health, safety, or operations of the center"), .review, 100339⟩,
  -- American Society of Addiction Medicine (ASAM).
  ⟨.statement, "", .yes, .no, "American Society of Addiction Medicine (ASAM).", [], (.fact "American Society of Addiction Medicine (ASAM)."), .nonoperative, 100340⟩,
  -- A professional society in the field of addiction medicine that sets diagnostic and dimensional criteria for the delivery of substance use disorder treatment which includes a continuum of five basic levels of care from Early Intervention to Medically Managed Intensive Inpatient Treatment.
  ⟨.inclusion, "A professional society in the field of addiction medicine", (.fact "that sets diagnostic and dimensional criteria for the delivery of substance use disorder treatment which"), .no, "a continuum of five basic levels of care from Early Intervention to Medically Managed Intensive Inpatient Treatment", [], (.fact "a continuum of five basic levels of care from Early Intervention to Medically Managed Intensive Inpatient Treatment"), .review, 100341⟩,
  -- Behavioral Health Disorder. Any disorder pertaining to mental health or substance use as defined by the current edition of the Diagnostic and Statistical Manual of Mental Disorders.
  ⟨.definition, "Behavioral Health Disorder", .yes, .no, "Any disorder pertaining to mental health or substance use as defined by the current edition of the Diagnostic and Statistical Manual of Mental Disorders", [], (.fact "Any disorder pertaining to mental health or substance use as defined by the current edition of the Diagnostic and Statistical Manual of Mental Disorders"), .review, 100342⟩,
  -- Behavioral Health Urgent Care (BHUC) Provider.
  ⟨.statement, "", .yes, .no, "Behavioral Health Urgent Care (BHUC) Provider.", [], (.fact "Behavioral Health Urgent Care (BHUC) Provider."), .nonoperative, 100343⟩,
  -- A center that meets the requirements in 130 CMR 429.404(D).
  ⟨.statement, "", .yes, .no, "A center that meets the requirements in 130 CMR 429.404(D).", [], (.fact "A center that meets the requirements in 130 CMR 429.404(D)."), .nonoperative, 100344⟩,
  -- Case Consultation. Intervention, including scheduled audio-only telephonic, audio-video, or in- person meetings, for behavioral and medical management purposes on a member’s behalf with agencies, employers, or institutions which may include the preparation of reports of the member’s psychiatric status, history, treatment, or progress (other than for legal purposes) for other physicians, agencies, or insurance carriers.
  ⟨.permission, "Case Consultation. Intervention, including scheduled audio-only telephonic, audio-video, or in- person meetings, for behavioral and medical management purposes on a member’s behalf with agencies, employers, or institutions", (.fact "which"), (.fact "other than for legal purposes) for other physicians, agencies, or insurance carriers"), "include the preparation of reports of the member’s psychiatric status, history, treatment, or progress (", [], (.fact "include the preparation of reports of the member’s psychiatric status, history, treatment, or progress ("), .review, 100345⟩,
  -- Care Coordination. The organization of a member’s care across multiple services and supports.
  ⟨.definition, "Care Coordination", .yes, .no, "The organization of a member’s care across multiple services and supports", [], (.fact "The organization of a member’s care across multiple services and supports"), .review, 100346⟩,
  -- Certified Peer Specialist (CPS). A person who has been trained by an agency approved by the Department of Mental Health (DMH) who is self-identified as having lived experience of a mental health disorder and wellness who can effectively share their experiences and serve as a mentor, advocate, or facilitator for a member experiencing a mental health disorder.
  ⟨.definition, "Certified Peer Specialist (CPS)", .yes, .no, "A person who has been trained by an agency approved by the Department of Mental Health (DMH) who is self-identified as having lived experience of a mental health disorder and wellness who can effectively share their experiences and serve as a mentor, advocate, or facilitator for a member experiencing a mental health disorder", [], (.fact "A person who has been trained by an agency approved by the Department of Mental Health (DMH) who is self-identified as having lived experience of a mental health disorder and wellness who can effectively share their experiences and serve as a mentor, advocate, or facilitator for a member experiencing a mental health disorder"), .review, 100347⟩,
  -- Child and Adolescent Needs and Strengths (CANS).
  ⟨.statement, "", .yes, .no, "Child and Adolescent Needs and Strengths (CANS).", [], (.fact "Child and Adolescent Needs and Strengths (CANS)."), .nonoperative, 100348⟩,
  -- A standardized tool that organizes information gathered during behavioral health clinical assessments.
  ⟨.statement, "", .yes, .no, "A standardized tool that organizes information gathered during behavioral health clinical assessments.", [], (.fact "A standardized tool that organizes information gathered during behavioral health clinical assessments."), .nonoperative, 100349⟩,
  -- A Massachusetts version of the tool has been developed and is intended to be used as a treatment decision support tool for behavioral health providers serving MassHealth members younger than 21 years of age.
  ⟨.statement, "", .yes, .no, "A Massachusetts version of the tool has been developed and is intended to be used as a treatment decision support tool for behavioral health providers serving MassHealth members younger than 21 years of age.", [], (.fact "A Massachusetts version of the tool has been developed and is intended to be used as a treatment decision support tool for behavioral health providers serving MassHealth members younger than 21 years of age."), .nonoperative, 100350⟩,
  -- Communication Protocol. Formal descriptions of requirements that allow two or more providers to exchange information.
  ⟨.statement, "", .yes, .no, "Communication Protocol. Formal descriptions of requirements that allow two or more providers to exchange information.", [], (.fact "Communication Protocol. Formal descriptions of requirements that allow two or more providers to exchange information."), .nonoperative, 100351⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 100352⟩,
  -- Program Regulations 4-2 Provider Manual Series (130 CMR 429.000) Transmittal Letter Date Mental Health Center Manual MHC-53 9/1/2025 Co-occurring Disorder.
  ⟨.statement, "", .yes, .no, "Program Regulations 4-2 Provider Manual Series (130 CMR 429.000) Transmittal Letter Date Mental Health Center Manual MHC-53 9/1/2025 Co-occurring Disorder.", [], (.fact "Program Regulations 4-2 Provider Manual Series (130 CMR 429.000) Transmittal Letter Date Mental Health Center Manual MHC-53 9/1/2025 Co-occurring Disorder."), .nonoperative, 100353⟩,
  -- A diagnosis of both a substance use disorder and one or more behavioral health disorders.
  ⟨.statement, "", .yes, .no, "A diagnosis of both a substance use disorder and one or more behavioral health disorders.", [], (.fact "A diagnosis of both a substance use disorder and one or more behavioral health disorders."), .nonoperative, 100354⟩,
  -- Core Discipline. Licensed behavioral health disciplines, including, but not limited to psychiatry, social work, psychology, or psychiatric nursing (including an advanced practice registered nurse), which compose a mental health center's multidisciplinary staff.
  ⟨.statement, "", .yes, .no, "Core Discipline. Licensed behavioral health disciplines, including, but not limited to psychiatry, social work, psychology, or psychiatric nursing (including an advanced practice registered nurse), which compose a mental health center's multidisciplinary staff.", [], (.fact "Core Discipline. Licensed behavioral health disciplines, including, but not limited to psychiatry, social work, psychology, or psychiatric nursing (including an advanced practice registered nurse), which compose a mental health center's multidisciplinary staff."), .nonoperative, 100355⟩,
  -- Couples Therapy. Psychotherapeutic services provided to a couple whose primary issue is the disruption of their marriage, family, or relationship.
  ⟨.statement, "", .yes, .no, "Couples Therapy. Psychotherapeutic services provided to a couple whose primary issue is the disruption of their marriage, family, or relationship.", [], (.fact "Couples Therapy. Psychotherapeutic services provided to a couple whose primary issue is the disruption of their marriage, family, or relationship."), .nonoperative, 100356⟩,
  -- Crisis Intervention. An urgent evaluation including assessment of risk, diagnosis, short-term intervention, and rendering of a disposition for a member’s presenting crisis, which may include referral to an existing or new behavioral health provider.
  ⟨.permission, "Crisis Intervention. An urgent evaluation including assessment of risk, diagnosis, short-term intervention, and rendering of a disposition for a member’s presenting crisis", (.fact "which"), .no, "include referral to an existing or new behavioral health provider", [], (.fact "include referral to an existing or new behavioral health provider"), .review, 100357⟩,
  -- Developmental Assessment. The assessment of developmental status including the administration of developmental testing to assess fine and/or gross motor, language, cognitive level, social, memory, and/or executive functions.
  ⟨.definition, "Developmental Assessment", .yes, .no, "The assessment of developmental status including the administration of developmental testing to assess fine and/or gross motor, language, cognitive level, social, memory, and/or executive functions", [], (.fact "The assessment of developmental status including the administration of developmental testing to assess fine and/or gross motor, language, cognitive level, social, memory, and/or executive functions"), .review, 100358⟩,
  -- Developmental Testing. The assessment of fine and/or gross motor, language, cognitive level, social, memory, and/or executive functions by standardized developmental instruments, which may include the interpretation and reporting of results.
  ⟨.permission, "Developmental Testing. The assessment of fine and/or gross motor, language, cognitive level, social, memory, and/or executive functions by standardized developmental instruments", (.fact "which"), .no, "include the interpretation and reporting of results", [], (.fact "include the interpretation and reporting of results"), .review, 100359⟩,
  -- Diagnostic Evaluation Services. The examination and determination of a member’s physical, psychological, social, economic, educational, and vocational assets and disabilities for the purpose of designing a treatment plan.
  ⟨.definition, "Diagnostic Evaluation Services", .yes, .no, "The examination and determination of a member’s physical, psychological, social, economic, educational, and vocational assets and disabilities for the purpose of designing a treatment plan", [], (.fact "The examination and determination of a member’s physical, psychological, social, economic, educational, and vocational assets and disabilities for the purpose of designing a treatment plan"), .review, 100360⟩
]
def art7158p1 : Array Rule := #[
  -- Direct and Continuous Supervision.
  ⟨.statement, "", .yes, .no, "Direct and Continuous Supervision.", [], (.fact "Direct and Continuous Supervision."), .nonoperative, 100361⟩,
  -- Ongoing supervision provided to unlicensed staff and not independently licensed staff at a frequency of no fewer than one hour of supervision per week for full-time employees.
  ⟨.statement, "", .yes, .no, "Ongoing supervision provided to unlicensed staff and not independently licensed staff at a frequency of no fewer than one hour of supervision per week for full-time employees.", [], (.fact "Ongoing supervision provided to unlicensed staff and not independently licensed staff at a frequency of no fewer than one hour of supervision per week for full-time employees."), .nonoperative, 100362⟩,
  -- Supervision time may be pro-rated based on scheduled hours for employees employed less than full-time.
  ⟨.permission, "Supervision time", .yes, .no, "be pro-rated based on scheduled hours for employees employed less than full-time", [], (.fact "be pro-rated based on scheduled hours for employees employed less than full-time"), .review, 100363⟩,
  -- Direct and continuous supervision must be delivered by an independently licensed staff member or certified peer supervisor who is employed by the agency.
  ⟨.duty, "Direct and continuous supervision", .yes, .no, "be delivered by an independently licensed staff member or certified peer supervisor who is employed by the agency", [], (.fact "be delivered by an independently licensed staff member or certified peer supervisor who is employed by the agency"), .review, 100364⟩,
  -- Enhanced Structured Outpatient Addiction Program (E-SOAP).
  ⟨.statement, "", .yes, .no, "Enhanced Structured Outpatient Addiction Program (E-SOAP).", [], (.fact "Enhanced Structured Outpatient Addiction Program (E-SOAP)."), .nonoperative, 100365⟩,
  -- American Society of Addiction Medicine (ASAM) Level 2.1 Intensive Outpatient Services is a program that provides short-term, clinically intensive, structured day and/or evening substance use disorder services.
  ⟨.statement, "", .yes, .no, "American Society of Addiction Medicine (ASAM) Level 2.1 Intensive Outpatient Services is a program that provides short-term, clinically intensive, structured day and/or evening substance use disorder services.", [], (.fact "American Society of Addiction Medicine (ASAM) Level 2.1 Intensive Outpatient Services is a program that provides short-term, clinically intensive, structured day and/or evening substance use disorder services."), .nonoperative, 100366⟩,
  -- E-SOAP specifically serves specialty populations including homeless members and people at risk of homelessness, pregnant members, and adolescents.
  ⟨.statement, "", .yes, .no, "E-SOAP specifically serves specialty populations including homeless members and people at risk of homelessness, pregnant members, and adolescents.", [], (.fact "E-SOAP specifically serves specialty populations including homeless members and people at risk of homelessness, pregnant members, and adolescents."), .nonoperative, 100367⟩,
  -- E-SOAP services must meet requirements in 130 CMR 418.000: Substance Use Disorder Treatment Services.
  ⟨.duty, "E-SOAP services", .yes, .no, "meet requirements in 130 CMR 418.000: Substance Use Disorder Treatment Services", [], (.fact "meet requirements in 130 CMR 418.000: Substance Use Disorder Treatment Services"), .review, 100368⟩,
  -- Family Consultation. A scheduled meeting with one or more of the parents, legal guardian, or foster parents of a child who is being treated by clinical staff at the center, when the parents, legal guardian, or foster parents are not clients of the center.
  ⟨.definition, "Family Consultation", (.fact "when the parents, legal guardian, or foster parents are not clients of the center"), .no, "A scheduled meeting with one or more of the parents, legal guardian, or foster parents of a child who is being treated by clinical staff at the center", [], (.fact "A scheduled meeting with one or more of the parents, legal guardian, or foster parents of a child who is being treated by clinical staff at the center"), .review, 100369⟩,
  -- Family Therapy. The psychotherapeutic treatment of more than one member of a family simultaneously in the same visit.
  ⟨.definition, "Family Therapy", .yes, .no, "The psychotherapeutic treatment of more than one member of a family simultaneously in the same visit", [], (.fact "The psychotherapeutic treatment of more than one member of a family simultaneously in the same visit"), .review, 100370⟩,
  -- Freestanding Clinic. Any institution licensed as a clinic by the Massachusetts Department of Public Health pursuant to M.G.L. c. 111, s.
  ⟨.definition, "Freestanding Clinic", .yes, .no, "Any institution licensed as a clinic by the Massachusetts Department of Public Health pursuant to M.G.L. c. 111, s", [], (.fact "Any institution licensed as a clinic by the Massachusetts Department of Public Health pursuant to M.G.L. c. 111, s"), .review, 100371⟩,
  -- 51, that is not part of a hospital and that possesses its own legal identity, maintains its own patient records, and administers its own budget and Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "51, that is not part of a hospital and that possesses its own legal identity, maintains its own patient records, and administers its own budget and Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "51, that is not part of a hospital and that possesses its own legal identity, maintains its own patient records, and administers its own budget and Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 100372⟩,
  -- Program Regulations 4-3 Provider Manual Series (130 CMR 429.000) Transmittal Letter Date Mental Health Center Manual MHC-53 9/1/2025 personnel.
  ⟨.statement, "", .yes, .no, "Program Regulations 4-3 Provider Manual Series (130 CMR 429.000) Transmittal Letter Date Mental Health Center Manual MHC-53 9/1/2025 personnel.", [], (.fact "Program Regulations 4-3 Provider Manual Series (130 CMR 429.000) Transmittal Letter Date Mental Health Center Manual MHC-53 9/1/2025 personnel."), .nonoperative, 100373⟩,
  -- Such institutions include mental health centers and community health centers.
  ⟨.inclusion, "Such institutions", .yes, .no, "mental health centers and community health centers", [], (.fact "mental health centers and community health centers"), .review, 100374⟩,
  -- Group Therapy. The application of psychotherapeutic or counseling techniques to a group of members, most of whom are not related by blood, marriage, or legal guardianship.
  ⟨.definition, "Group Therapy", .yes, .no, "The application of psychotherapeutic or counseling techniques to a group of members, most of whom are not related by blood, marriage, or legal guardianship", [], (.fact "The application of psychotherapeutic or counseling techniques to a group of members, most of whom are not related by blood, marriage, or legal guardianship"), .review, 100375⟩,
  -- Individual Therapy. Psychotherapeutic services provided to a member.
  ⟨.statement, "", .yes, .no, "Individual Therapy. Psychotherapeutic services provided to a member.", [], (.fact "Individual Therapy. Psychotherapeutic services provided to a member."), .nonoperative, 100376⟩,
  -- Intensive Outpatient Program (IOP).
  ⟨.statement, "", .yes, .no, "Intensive Outpatient Program (IOP).", [], (.fact "Intensive Outpatient Program (IOP)."), .nonoperative, 100377⟩,
  -- A mental health treatment service that provides time- limited, multidisciplinary, multimodal structured treatment in an outpatient setting for members requiring a clinical intensity that exceeds outpatient treatment.
  ⟨.statement, "", .yes, .no, "A mental health treatment service that provides time- limited, multidisciplinary, multimodal structured treatment in an outpatient setting for members requiring a clinical intensity that exceeds outpatient treatment.", [], (.fact "A mental health treatment service that provides time- limited, multidisciplinary, multimodal structured treatment in an outpatient setting for members requiring a clinical intensity that exceeds outpatient treatment."), .nonoperative, 100378⟩,
  -- Service includes individual, group, and family therapy as well as case management services.
  ⟨.inclusion, "Service", .yes, .no, "individual, group, and family therapy as well as case management services", [], (.fact "individual, group, and family therapy as well as case management services"), .review, 100379⟩,
  -- Medication for Addiction Treatment (MAT).
  ⟨.statement, "", .yes, .no, "Medication for Addiction Treatment (MAT).", [], (.fact "Medication for Addiction Treatment (MAT)."), .nonoperative, 100380⟩,
  -- Use of a medication approved by the federal Food and Drug Administration (FDA) for the treatment of a substance use disorder.
  ⟨.statement, "", .yes, .no, "Use of a medication approved by the federal Food and Drug Administration (FDA) for the treatment of a substance use disorder.", [], (.fact "Use of a medication approved by the federal Food and Drug Administration (FDA) for the treatment of a substance use disorder."), .nonoperative, 100381⟩,
  -- Medication for Opioid Use Disorder (MOUD).
  ⟨.statement, "", .yes, .no, "Medication for Opioid Use Disorder (MOUD).", [], (.fact "Medication for Opioid Use Disorder (MOUD)."), .nonoperative, 100382⟩,
  -- Use of a medication approved by the FDA for the treatment of opioid use disorder.
  ⟨.statement, "", .yes, .no, "Use of a medication approved by the FDA for the treatment of opioid use disorder.", [], (.fact "Use of a medication approved by the FDA for the treatment of opioid use disorder."), .nonoperative, 100383⟩,
  -- Medication Visit. A member visit specifically for the prescription, review, and monitoring of medication by a psychiatrist, psychiatric clinical nurse specialist, advanced practice registered nurse, or physician assistant, or administration of prescribed intramuscular medication by a physician, nurse, or physician assistant.
  ⟨.definition, "Medication Visit", .yes, .no, "A member visit specifically for the prescription, review, and monitoring of medication by a psychiatrist, psychiatric clinical nurse specialist, advanced practice registered nurse, or physician assistant, or administration of prescribed intramuscular medication by a physician, nurse, or physician assistant", [], (.fact "A member visit specifically for the prescription, review, and monitoring of medication by a psychiatrist, psychiatric clinical nurse specialist, advanced practice registered nurse, or physician assistant, or administration of prescribed intramuscular medication by a physician, nurse, or physician assistant"), .review, 100384⟩
]
def art7158p2 : Array Rule := #[
  -- Mental Health Center (Center). An entity that delivers a comprehensive group of diagnostic and psychotherapeutic treatment services to members seeking treatment for mental health disorders, which may include co-occurring substance use disorder, and their families, by an interdisciplinary team under the medical direction of a psychiatrist.
  ⟨.permission, "Mental Health Center (Center). An entity", (.fact "that delivers a comprehensive group of diagnostic and psychotherapeutic treatment services to members seeking treatment for mental health disorders, which"), .no, "include co-occurring substance use disorder, and their families, by an interdisciplinary team under the medical direction of a psychiatrist", [], (.fact "include co-occurring substance use disorder, and their families, by an interdisciplinary team under the medical direction of a psychiatrist"), .review, 100385⟩,
  -- Mental Health Disorder. Any disorder pertaining to mental health as defined by the current edition of the Diagnostic and Statistical Manual of Mental Disorders.
  ⟨.definition, "Mental Health Disorder", .yes, .no, "Any disorder pertaining to mental health as defined by the current edition of the Diagnostic and Statistical Manual of Mental Disorders", [], (.fact "Any disorder pertaining to mental health as defined by the current edition of the Diagnostic and Statistical Manual of Mental Disorders"), .review, 100386⟩,
  -- Multiple Family Group Therapy. The treatment of more than one family unit, at the same time in the same visit, by one or more authorized staff members.
  ⟨.definition, "Multiple Family Group Therapy", .yes, .no, "The treatment of more than one family unit, at the same time in the same visit, by one or more authorized staff members", [], (.fact "The treatment of more than one family unit, at the same time in the same visit, by one or more authorized staff members"), .review, 100387⟩,
  -- There must more than one family member present per family unit and at least one of the family members per family unit must be an identified patient of the center.
  ⟨.duty, "There", .yes, .no, "more than one family member present per family unit and at least one of the family members per family unit must be an identified patient of the center", [], (.fact "more than one family member present per family unit and at least one of the family members per family unit must be an identified patient of the center"), .review, 100388⟩,
  -- Neuropsychological Assessment. A battery of performance-based assessments administered by an eligible provider that assesses cognitive functioning and developmental delays, in order to examine the cognitive consequences of brain damage, brain disease, physical, and mental illness, and other conditions that may impact cognitive functioning and achievement of developmental milestones.
  ⟨.permission, "Neuropsychological Assessment. A battery of performance-based assessments administered by an eligible provider", (.fact "that assesses cognitive functioning and developmental delays, in order to examine the cognitive consequences of brain damage, brain disease, physical, and mental illness, and other conditions that"), .no, "impact cognitive functioning and achievement of developmental milestones", [], (.fact "impact cognitive functioning and achievement of developmental milestones"), .review, 100389⟩,
  -- A neuropsychological assessment may include tests of intelligence, attention and concentration, learning and memory, processing speed, visual spatial perception, language skills, visual motor and fine motor skills, sensory perception, executive functioning, and emotional functioning.
  ⟨.permission, "A neuropsychological assessment", .yes, .no, "include tests of intelligence, attention and concentration, learning and memory, processing speed, visual spatial perception, language skills, visual motor and fine motor skills, sensory perception, executive functioning, and emotional functioning", [], (.fact "include tests of intelligence, attention and concentration, learning and memory, processing speed, visual spatial perception, language skills, visual motor and fine motor skills, sensory perception, executive functioning, and emotional functioning"), .review, 100390⟩,
  -- Outreach Program. Mental health and substance use disorder treatment services being delivered by a clinical or paraprofessional staff member of the center off the premises of the mental health center or any of its satellite clinics, including, but not limited to, services in members’ homes or other community environments.
  ⟨.statement, "", .yes, .no, "Outreach Program. Mental health and substance use disorder treatment services being delivered by a clinical or paraprofessional staff member of the center off the premises of the mental health center or any of its satellite clinics, including, but not limited to, services in members’ homes or other community environments.", [], (.fact "Outreach Program. Mental health and substance use disorder treatment services being delivered by a clinical or paraprofessional staff member of the center off the premises of the mental health center or any of its satellite clinics, including, but not limited to, services in members’ homes or other community environments."), .nonoperative, 100391⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 100392⟩,
  -- Program Regulations 4-4 Provider Manual Series (130 CMR 429.000) Transmittal Letter Date Mental Health Center Manual MHC-53 9/1/2025 Parent Clinic.
  ⟨.statement, "", .yes, .no, "Program Regulations 4-4 Provider Manual Series (130 CMR 429.000) Transmittal Letter Date Mental Health Center Manual MHC-53 9/1/2025 Parent Clinic.", [], (.fact "Program Regulations 4-4 Provider Manual Series (130 CMR 429.000) Transmittal Letter Date Mental Health Center Manual MHC-53 9/1/2025 Parent Clinic."), .nonoperative, 100393⟩,
  -- The central location of the mental health center, at which most of the administrative, organizational, and clinical services are performed.
  ⟨.statement, "", .yes, .no, "The central location of the mental health center, at which most of the administrative, organizational, and clinical services are performed.", [], (.fact "The central location of the mental health center, at which most of the administrative, organizational, and clinical services are performed."), .nonoperative, 100394⟩,
  -- Peer Recovery Coach. An individual in addiction recovery who brings lived experience and has completed specialized training to provide nonclinical peer recovery support to members in or seeking recovery.
  ⟨.definition, "Peer Recovery Coach", .yes, .no, "An individual in addiction recovery who brings lived experience and has completed specialized training to provide nonclinical peer recovery support to members in or seeking recovery", [], (.fact "An individual in addiction recovery who brings lived experience and has completed specialized training to provide nonclinical peer recovery support to members in or seeking recovery"), .review, 100395⟩,
  -- Peer recovery coaches serve as mentors to build hope, explore recovery pathways, and achieve self-directed life goals.
  ⟨.statement, "", .yes, .no, "Peer recovery coaches serve as mentors to build hope, explore recovery pathways, and achieve self-directed life goals.", [], (.fact "Peer recovery coaches serve as mentors to build hope, explore recovery pathways, and achieve self-directed life goals."), .nonoperative, 100396⟩,
  -- Peer recovery coaches also help members navigate systems, overcome barriers, build recovery capital, establish community connections, and link to supportive resources.
  ⟨.statement, "", .yes, .no, "Peer recovery coaches also help members navigate systems, overcome barriers, build recovery capital, establish community connections, and link to supportive resources.", [], (.fact "Peer recovery coaches also help members navigate systems, overcome barriers, build recovery capital, establish community connections, and link to supportive resources."), .nonoperative, 100397⟩,
  -- Peer recovery coaches must meet requirements in 130 CMR 418.000: Substance Use Disorder Treatment Services.
  ⟨.duty, "Peer recovery coaches", .yes, .no, "meet requirements in 130 CMR 418.000: Substance Use Disorder Treatment Services", [], (.fact "meet requirements in 130 CMR 418.000: Substance Use Disorder Treatment Services"), .review, 100398⟩,
  -- Pharmacotherapy. Therapeutic treatment with pharmaceutical drugs.
  ⟨.statement, "", .yes, .no, "Pharmacotherapy. Therapeutic treatment with pharmaceutical drugs.", [], (.fact "Pharmacotherapy. Therapeutic treatment with pharmaceutical drugs."), .nonoperative, 100399⟩,
  -- Physician. An individual licensed by the Massachusetts Board of Registration in Medicine in accordance with M.G.L. c. 112, § 2.
  ⟨.definition, "Physician", .yes, .no, "An individual licensed by the Massachusetts Board of Registration in Medicine in accordance with M.G.L. c. 112, § 2", [], (.fact "An individual licensed by the Massachusetts Board of Registration in Medicine in accordance with M.G.L. c. 112, § 2"), .review, 100400⟩,
  -- Preventive Behavioral Health Services.
  ⟨.statement, "", .yes, .no, "Preventive Behavioral Health Services.", [], (.fact "Preventive Behavioral Health Services."), .nonoperative, 100401⟩,
  -- Short-term group interventions, recommended by a physician or other licensed practitioner, practicing within their scope of licensure, that cultivate coping skills and strategies for symptoms of depression, anxiety, and other social/emotional concerns, to prevent the development of behavioral health disorders for children and adolescents younger than 21 years of age.
  ⟨.statement, "", .yes, .no, "Short-term group interventions, recommended by a physician or other licensed practitioner, practicing within their scope of licensure, that cultivate coping skills and strategies for symptoms of depression, anxiety, and other social/emotional concerns, to prevent the development of behavioral health disorders for children and adolescents younger than 21 years of age.", [], (.fact "Short-term group interventions, recommended by a physician or other licensed practitioner, practicing within their scope of licensure, that cultivate coping skills and strategies for symptoms of depression, anxiety, and other social/emotional concerns, to prevent the development of behavioral health disorders for children and adolescents younger than 21 years of age."), .nonoperative, 100402⟩,
  -- Psychological Assessment. The use of standardized test instruments and procedures to evaluate aspects of a member’s functioning.
  ⟨.definition, "Psychological Assessment", .yes, .no, "The use of standardized test instruments and procedures to evaluate aspects of a member’s functioning", [], (.fact "The use of standardized test instruments and procedures to evaluate aspects of a member’s functioning"), .review, 100403⟩,
  -- Psychological assessment includes intelligence, neuropsychological and developmental, and personality assessments.
  ⟨.inclusion, "Psychological assessment", .yes, .no, "intelligence, neuropsychological and developmental, and personality assessments", [], (.fact "intelligence, neuropsychological and developmental, and personality assessments"), .review, 100404⟩,
  -- Test instruments used for psychological assessment must be published, valid, and in general use as defined by listing in the Mental Measurements Yearbook or successor publication, or by conformity to the Standards for Educational and Psychological Testing of the American Psychological Association.
  ⟨.duty, "Test instruments used for psychological assessment", .yes, .no, "be published, valid, and in general use as defined by listing in the Mental Measurements Yearbook or successor publication, or by conformity to the Standards for Educational and Psychological Testing of the American Psychological Association", [], (.fact "be published, valid, and in general use as defined by listing in the Mental Measurements Yearbook or successor publication, or by conformity to the Standards for Educational and Psychological Testing of the American Psychological Association"), .review, 100405⟩,
  -- Quality Management Program. A systematic and ongoing process for monitoring, evaluating, and improving the quality and appropriateness of services provided to members, with focused attention on addressing cultural, ethnic, and language differences.
  ⟨.definition, "Quality Management Program", .yes, .no, "A systematic and ongoing process for monitoring, evaluating, and improving the quality and appropriateness of services provided to members, with focused attention on addressing cultural, ethnic, and language differences", [], (.fact "A systematic and ongoing process for monitoring, evaluating, and improving the quality and appropriateness of services provided to members, with focused attention on addressing cultural, ethnic, and language differences"), .review, 100406⟩,
  -- Recovery Support Navigator. A paraprofessional specialist who receives specialized training in the essentials of substance use disorder and evidence-based techniques, such as motivational interviewing, and who supports members in accessing and navigating the substance use disorder treatment system through activities that can include care coordination, case management, and motivational support.
  ⟨.definition, "Recovery Support Navigator", .yes, .no, "A paraprofessional specialist who receives specialized training in the essentials of substance use disorder and evidence-based techniques, such as motivational interviewing, and who supports members in accessing and navigating the substance use disorder treatment system through activities that can include care coordination, case management, and motivational support", [], (.fact "A paraprofessional specialist who receives specialized training in the essentials of substance use disorder and evidence-based techniques, such as motivational interviewing, and who supports members in accessing and navigating the substance use disorder treatment system through activities that can include care coordination, case management, and motivational support"), .review, 100407⟩,
  -- Recovery support navigators must meet requirements in 130 CMR 418.000: Substance Use Disorder Treatment Services.
  ⟨.duty, "Recovery support navigators", .yes, .no, "meet requirements in 130 CMR 418.000: Substance Use Disorder Treatment Services", [], (.fact "meet requirements in 130 CMR 418.000: Substance Use Disorder Treatment Services"), .review, 100408⟩
]
def art7158p3 : Array Rule := #[
  -- Release of Information (ROI). A document that allows a patient to authorize and revoke what information they want to release from their patient record, who it can be released to, how long it can be released for, and under what statutes and guidelines it is released.
  ⟨.definition, "Release of Information (ROI)", .yes, .no, "A document that allows a patient to authorize and revoke what information they want to release from their patient record, who it can be released to, how long it can be released for, and under what statutes and guidelines it is released", [], (.fact "A document that allows a patient to authorize and revoke what information they want to release from their patient record, who it can be released to, how long it can be released for, and under what statutes and guidelines it is released"), .review, 100409⟩,
  -- Satellite Clinic. A clinic at a different location from the parent center that operates under the license of and falls under the fiscal, administrative, and personnel management of the parent center.
  ⟨.definition, "Satellite Clinic", .yes, .no, "A clinic at a different location from the parent center that operates under the license of and falls under the fiscal, administrative, and personnel management of the parent center", [], (.fact "A clinic at a different location from the parent center that operates under the license of and falls under the fiscal, administrative, and personnel management of the parent center"), .review, 100410⟩,
  -- Structured Outpatient Addiction Program (SOAP): ASAM Level Intensive Outpatient Services.
  ⟨.statement, "", .yes, .no, "Structured Outpatient Addiction Program (SOAP): ASAM Level Intensive Outpatient Services.", [], (.fact "Structured Outpatient Addiction Program (SOAP): ASAM Level Intensive Outpatient Services."), .nonoperative, 100411⟩,
  -- A substance use disorder treatment service that provides short-term, multidisciplinary, clinically Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "A substance use disorder treatment service that provides short-term, multidisciplinary, clinically Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "A substance use disorder treatment service that provides short-term, multidisciplinary, clinically Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 100412⟩,
  -- Program Regulations 4-5 Provider Manual Series (130 CMR 429.000) Transmittal Letter Date Mental Health Center Manual MHC-53 9/1/2025 intensive structured treatment to address the subacute needs of members with substance use disorders and/or co-occurring disorders.
  ⟨.statement, "", .yes, .no, "Program Regulations 4-5 Provider Manual Series (130 CMR 429.000) Transmittal Letter Date Mental Health Center Manual MHC-53 9/1/2025 intensive structured treatment to address the subacute needs of members with substance use disorders and/or co-occurring disorders.", [], (.fact "Program Regulations 4-5 Provider Manual Series (130 CMR 429.000) Transmittal Letter Date Mental Health Center Manual MHC-53 9/1/2025 intensive structured treatment to address the subacute needs of members with substance use disorders and/or co-occurring disorders."), .nonoperative, 100413⟩,
  -- These services may be used as a transition service in the continuum of care toward lower intensity outpatient services or accessed directly.
  ⟨.permission, "These services", .yes, .no, "be used as a transition service in the continuum of care toward lower intensity outpatient services or accessed directly", [], (.fact "be used as a transition service in the continuum of care toward lower intensity outpatient services or accessed directly"), .review, 100414⟩,
  -- SOAP services must meet requirements in 130 CMR 418.000: Substance Use Disorder Treatment Services.
  ⟨.duty, "SOAP services", .yes, .no, "meet requirements in 130 CMR 418.000: Substance Use Disorder Treatment Services", [], (.fact "meet requirements in 130 CMR 418.000: Substance Use Disorder Treatment Services"), .review, 100415⟩,
  -- Substance Use Disorder. Any disorder pertaining to substance use as defined by the current edition of the Diagnostic and Statistical Manual of Mental Disorders.
  ⟨.definition, "Substance Use Disorder", .yes, .no, "Any disorder pertaining to substance use as defined by the current edition of the Diagnostic and Statistical Manual of Mental Disorders", [], (.fact "Any disorder pertaining to substance use as defined by the current edition of the Diagnostic and Statistical Manual of Mental Disorders"), .review, 100416⟩,
  -- Supervised Clinical Experience. A clinician’s experience providing diagnostic and treatment services to individuals, families, and groups of individuals under the direct and continuous supervision of a qualified independently licensed professional as set forth in 130 CMR 429.423, who is employed by the same agency as the supervisee.
  ⟨.definition, "Supervised Clinical Experience", .yes, .no, "A clinician’s experience providing diagnostic and treatment services to individuals, families, and groups of individuals under the direct and continuous supervision of a qualified independently licensed professional as set forth in 130 CMR 429.423, who is employed by the same agency as the supervisee", [], (.fact "A clinician’s experience providing diagnostic and treatment services to individuals, families, and groups of individuals under the direct and continuous supervision of a qualified independently licensed professional as set forth in 130 CMR 429.423, who is employed by the same agency as the supervisee"), .review, 100417⟩,
  -- Telehealth. The use of synchronous or asynchronous audio, video, electronic media, or other telecommunications technology, including, but not limited to interactive audio-video technology;
  ⟨.definition, "Telehealth", .yes, .no, "The use of synchronous or asynchronous audio, video, electronic media, or other telecommunications technology, including, but not limited to interactive audio-video technology", [], (.fact "The use of synchronous or asynchronous audio, video, electronic media, or other telecommunications technology, including, but not limited to interactive audio-video technology"), .review, 100418⟩,
  -- remote patient monitoring devices;
  ⟨.statement, "", .yes, .no, "remote patient monitoring devices;", [], (.fact "remote patient monitoring devices;"), .nonoperative, 100419⟩,
  -- audio-only telephone; and online adaptive interviews, for the purpose of evaluating, diagnosing, consulting, prescribing, treating, or monitoring of a member’s physical health, oral health, mental health, or substance use disorder condition.
  ⟨.purpose, "audio-only telephone; and online adaptive interviews, for the", .yes, .no, "evaluating, diagnosing, consulting, prescribing, treating, or monitoring of a member’s physical health, oral health, mental health, or substance use disorder condition", [], (.fact "evaluating, diagnosing, consulting, prescribing, treating, or monitoring of a member’s physical health, oral health, mental health, or substance use disorder condition"), .review, 100420⟩,
  -- Urgent Behavioral Health Needs. Needs characterized by changes in behavior or thinking, role dysfunction, emerging intent of self-injury, or threats to others.
  ⟨.purpose, "Urgent Behavioral Health Needs. Needs characterized by changes in behavior or thinking, role dysfunction, emerging", .yes, .no, "self-injury, or threats to others", [], (.fact "self-injury, or threats to others"), .review, 100421⟩,
  -- Urgent behavioral health needs do not rise to the level of immediate risk of harm to self or others.
  ⟨.statement, "", .yes, .no, "Urgent behavioral health needs do not rise to the level of immediate risk of harm to self or others.", [], (.fact "Urgent behavioral health needs do not rise to the level of immediate risk of harm to self or others."), .nonoperative, 100422⟩
]
def art7158 : Article := ⟨7158,"130 CMR 429.402",((art7158p0 ++ art7158p1) ++ (art7158p2 ++ art7158p3))⟩

-- 130 CMR 429.403 https://www.mass.gov/regulations/130-CMR-429000-mental-health-center-services
def art7159p0 : Array Rule := #[
  -- (A) MassHealth Members. MassHealth covers mental health center services only when provided to eligible MassHealth members, subject to the restrictions and limitations described in the MassHealth agency’s regulations.
  ⟨.scope, "MassHealth Members. MassHealth", (.fact "when provided to eligible MassHealth members, subject to the restrictions and limitations described in the MassHealth agency’s regulations"), .no, "mental health center services only", [], (.fact "mental health center services only"), .review, 100423⟩,
  -- Covered services for each MassHealth coverage type are set forth in 130 CMR 450.105: Coverage Types.
  ⟨.statement, "", .yes, .no, "Covered services for each MassHealth coverage type are set forth in 130 CMR 450.105: Coverage Types.", [], (.fact "Covered services for each MassHealth coverage type are set forth in 130 CMR 450.105: Coverage Types."), .nonoperative, 100424⟩,
  -- (B) Members of the Emergency Aid to the Elderly, Disabled and Children Program.
  ⟨.statement, "", .yes, .no, "(B) Members of the Emergency Aid to the Elderly, Disabled and Children Program.", [], (.fact "(B) Members of the Emergency Aid to the Elderly, Disabled and Children Program."), .nonoperative, 100425⟩,
  -- For information on covered services for recipients of the Emergency Aid to the Elderly, Disabled and Children Program, see 130 CMR 450.106: Emergency Aid to the Elderly, Disabled and Children Program.
  ⟨.statement, "", .yes, .no, "For information on covered services for recipients of the Emergency Aid to the Elderly, Disabled and Children Program, see 130 CMR 450.106: Emergency Aid to the Elderly, Disabled and Children Program.", [], (.fact "For information on covered services for recipients of the Emergency Aid to the Elderly, Disabled and Children Program, see 130 CMR 450.106: Emergency Aid to the Elderly, Disabled and Children Program."), .nonoperative, 100426⟩,
  -- (C) For information on verifying member eligibility and coverage type, see 130 CMR 450.107: Eligible Members and the MassHealth Card.
  ⟨.statement, "", .yes, .no, "(C) For information on verifying member eligibility and coverage type, see 130 CMR 450.107: Eligible Members and the MassHealth Card.", [], (.fact "(C) For information on verifying member eligibility and coverage type, see 130 CMR 450.107: Eligible Members and the MassHealth Card."), .nonoperative, 100427⟩,
  -- (D) For limitations on mental health disorder and substance use disorder services provided to members enrolled with a MassHealth managed care provider, see 130 CMR 450.105: Coverage Types and 130 CMR 450.124: Behavioral Health Services.
  ⟨.statement, "", .yes, .no, "(D) For limitations on mental health disorder and substance use disorder services provided to members enrolled with a MassHealth managed care provider, see 130 CMR 450.105: Coverage Types and 130 CMR 450.124: Behavioral Health Services.", [], (.fact "(D) For limitations on mental health disorder and substance use disorder services provided to members enrolled with a MassHealth managed care provider, see 130 CMR 450.105: Coverage Types and 130 CMR 450.124: Behavioral Health Services."), .nonoperative, 100428⟩
]
def art7159 : Article := ⟨7159,"130 CMR 429.403",art7159p0⟩

-- 130 CMR 429.404 https://www.mass.gov/regulations/130-CMR-429000-mental-health-center-services
def art7160p0 : Array Rule := #[
  -- (A) In State. Each center operated by a freestanding clinic or a satellite clinic is eligible to participate only if the center is
  ⟨.right, "In State. Each center operated by a freestanding clinic or a satellite clinic", (.fact "only if the center is"), .no, "to participate", [], (.fact "to participate"), .review, 100429⟩,
  -- (1) enrolled as a Medicare provider;
  ⟨.statement, "", .yes, .no, "(1) enrolled as a Medicare provider;", [], (.fact "(1) enrolled as a Medicare provider;"), .nonoperative, 100430⟩,
  -- (2) enrolled and actively participating with the MassHealth agency as a billing provider as evidenced by the issuance of a Provider Identification and Service Location (PIDSL) number for the provision of mental health center services at that location;
  ⟨.statement, "", .yes, .no, "(2) enrolled and actively participating with the MassHealth agency as a billing provider as evidenced by the issuance of a Provider Identification and Service Location (PIDSL) number for the provision of mental health center services at that location;", [], (.fact "(2) enrolled and actively participating with the MassHealth agency as a billing provider as evidenced by the issuance of a Provider Identification and Service Location (PIDSL) number for the provision of mental health center services at that location;"), .nonoperative, 100431⟩,
  -- and Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "and Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "and Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 100432⟩,
  -- Program Regulations 4-6 Provider Manual Series (130 CMR 429.000) Transmittal Letter Date Mental Health Center Manual MHC-53 9/1/2025
  ⟨.statement, "", .yes, .no, "Program Regulations 4-6 Provider Manual Series (130 CMR 429.000) Transmittal Letter Date Mental Health Center Manual MHC-53 9/1/2025", [], (.fact "Program Regulations 4-6 Provider Manual Series (130 CMR 429.000) Transmittal Letter Date Mental Health Center Manual MHC-53 9/1/2025"), .nonoperative, 100433⟩,
  -- (3) licensed by the Massachusetts Department of Public Health (DPH).
  ⟨.statement, "", .yes, .no, "(3) licensed by the Massachusetts Department of Public Health (DPH).", [], (.fact "(3) licensed by the Massachusetts Department of Public Health (DPH)."), .nonoperative, 100434⟩,
  -- The MassHealth agency may waive the clinic licensure requirement for centers that are
  ⟨.permission, "The MassHealth agency", .yes, .no, "waive the clinic licensure requirement for centers that are", [], (.fact "waive the clinic licensure requirement for centers that are"), .draft, 100435⟩,
  -- (a) operated by a local department of public health;
  ⟨.statement, "", .yes, .no, "(a) operated by a local department of public health;", [], (.fact "(a) operated by a local department of public health;"), .nonoperative, 100436⟩,
  -- and (b) comply with 130 CMR 429.404(A)(2).
  ⟨.statement, "", .yes, .no, "and (b) comply with 130 CMR 429.404(A)(2).", [], (.fact "and (b) comply with 130 CMR 429.404(A)(2)."), .nonoperative, 100437⟩,
  -- (B) Out of State. Each out-of-state center operated by a freestanding clinic or satellite clinic is eligible to participate only if the center
  ⟨.statement, "", .yes, .no, "(B) Out of State. Each out-of-state center operated by a freestanding clinic or satellite clinic is eligible to participate only if the center", [], (.fact "(B) Out of State. Each out-of-state center operated by a freestanding clinic or satellite clinic is eligible to participate only if the center"), .nonoperative, 100438⟩,
  -- (1) meets the following criteria: (a) if the center is required by its own state's law to be licensed, each center must be licensed by the appropriate state agency under whose jurisdiction it operates;
  ⟨.duty, "meets the following criteria: (a) each center", (.fact "if the center is required by its own state's law to be licensed"), .no, "be licensed by the appropriate state agency under whose jurisdiction it operates", [], (.fact "be licensed by the appropriate state agency under whose jurisdiction it operates"), .review, 100439⟩,
  -- (b) each center must participate in its own state's medical assistance program or its equivalent;
  ⟨.duty, "each center", .yes, .no, "participate in its own state's medical assistance program or its equivalent", [], (.fact "participate in its own state's medical assistance program or its equivalent"), .review, 100440⟩,
  -- and (c) each center must have a rate of reimbursement established by the appropriate rate setting regulatory body of its state.
  ⟨.duty, "and (c) each center", .yes, .no, "have a rate of reimbursement established by the appropriate rate setting regulatory body of its state", [], (.fact "have a rate of reimbursement established by the appropriate rate setting regulatory body of its state"), .review, 100441⟩,
  -- (2) is a Medicare-participating provider;
  ⟨.statement, "", .yes, .no, "(2) is a Medicare-participating provider;", [], (.fact "(2) is a Medicare-participating provider;"), .nonoperative, 100442⟩,
  -- (3) is enrolled by the MassHealth agency as a provider of mental health center services at that location;
  ⟨.statement, "", .yes, .no, "(3) is enrolled by the MassHealth agency as a provider of mental health center services at that location;", [], (.fact "(3) is enrolled by the MassHealth agency as a provider of mental health center services at that location;"), .nonoperative, 100443⟩,
  -- and (4) obtains a MassHealth PIDSL number.
  ⟨.statement, "", .yes, .no, "and (4) obtains a MassHealth PIDSL number.", [], (.fact "and (4) obtains a MassHealth PIDSL number."), .nonoperative, 100444⟩,
  -- (C) Behavioral Health Urgent Care Provider Eligibility.
  ⟨.statement, "", .yes, .no, "(C) Behavioral Health Urgent Care Provider Eligibility.", [], (.fact "(C) Behavioral Health Urgent Care Provider Eligibility."), .nonoperative, 100445⟩,
  -- To be designated as a behavioral health urgent care (BHUC) provider, a center must meet the eligibility requirements in 130 CMR 429.404(A) and the following criteria:
  ⟨.duty, "To be designated as a behavioral health urgent care (BHUC) provider, a center", .yes, .no, "meet the eligibility requirements in 130 CMR 429.404(A) and the following criteria", [], (.fact "meet the eligibility requirements in 130 CMR 429.404(A) and the following criteria"), .review, 100446⟩,
  -- (1) Comply with the regulations in 130 CMR 429.000;
  ⟨.statement, "", .yes, .no, "(1) Comply with the regulations in 130 CMR 429.000;", [], (.fact "(1) Comply with the regulations in 130 CMR 429.000;"), .nonoperative, 100447⟩,
  -- (2) Attest at a time and in a form determined by the MassHealth agency to being able to meet the following requirements:
  ⟨.statement, "", .yes, .no, "(2) Attest at a time and in a form determined by the MassHealth agency to being able to meet the following requirements:", [], (.fact "(2) Attest at a time and in a form determined by the MassHealth agency to being able to meet the following requirements:"), .nonoperative, 100448⟩,
  -- (a) Appointments. 1. Appointments for diagnostic evaluation services for new clients are available on the same or next day of clinic operation, when clinically indicated based on initial intake;
  ⟨.statement, "", .yes, .no, "(a) Appointments. 1. Appointments for diagnostic evaluation services for new clients are available on the same or next day of clinic operation, when clinically indicated based on initial intake;", [], (.fact "(a) Appointments. 1. Appointments for diagnostic evaluation services for new clients are available on the same or next day of clinic operation, when clinically indicated based on initial intake;"), .nonoperative, 100449⟩,
  -- 2. Appointments for all existing clients with an urgent behavioral health need are available on the same or next day of clinic operation;
  ⟨.statement, "", .yes, .no, "2. Appointments for all existing clients with an urgent behavioral health need are available on the same or next day of clinic operation;", [], (.fact "2. Appointments for all existing clients with an urgent behavioral health need are available on the same or next day of clinic operation;"), .nonoperative, 100450⟩,
  -- 3. Urgent psychopharmacology appointments and Medication for Addiction Treatment (MAT) evaluations are available within 72 hours of an initial diagnostic evaluation and based on a psychosocial assessment;
  ⟨.statement, "", .yes, .no, "3. Urgent psychopharmacology appointments and Medication for Addiction Treatment (MAT) evaluations are available within 72 hours of an initial diagnostic evaluation and based on a psychosocial assessment;", [], (.fact "3. Urgent psychopharmacology appointments and Medication for Addiction Treatment (MAT) evaluations are available within 72 hours of an initial diagnostic evaluation and based on a psychosocial assessment;"), .nonoperative, 100451⟩,
  -- and 4. All other treatment appointments including follow-up appointments are available within 14 days.
  ⟨.statement, "", .yes, .no, "and 4. All other treatment appointments including follow-up appointments are available within 14 days.", [], (.fact "and 4. All other treatment appointments including follow-up appointments are available within 14 days."), .nonoperative, 100452⟩
]
def art7160p1 : Array Rule := #[
  -- (b) Hours. Meet the requirements in 130 CMR 429.434(D).
  ⟨.statement, "", .yes, .no, "(b) Hours. Meet the requirements in 130 CMR 429.434(D).", [], (.fact "(b) Hours. Meet the requirements in 130 CMR 429.434(D)."), .nonoperative, 100453⟩,
  -- (c) Language Capabilities. Maintain the ability to use two-way video communication for translation services, and/or have multilingual staff that align with the language needs of the communities served.
  ⟨.statement, "", .yes, .no, "(c) Language Capabilities. Maintain the ability to use two-way video communication for translation services, and/or have multilingual staff that align with the language needs of the communities served.", [], (.fact "(c) Language Capabilities. Maintain the ability to use two-way video communication for translation services, and/or have multilingual staff that align with the language needs of the communities served."), .nonoperative, 100454⟩,
  -- (3) Multiple Clinics. The BHUC provider requirements must be met at the clinic location level.
  ⟨.duty, "Multiple Clinics. The BHUC provider requirements", .yes, .no, "be met at the clinic location level", [], (.fact "be met at the clinic location level"), .review, 100455⟩,
  -- (D) Each center operated by a freestanding clinic or satellite clinic must meet the requirements in 130 CMR 429.000 to be enrolled by the MassHealth agency.
  ⟨.duty, "Each center operated by a freestanding clinic or satellite clinic", .yes, .no, "meet the requirements in 130 CMR 429.000 to be enrolled by the MassHealth agency", [], (.fact "meet the requirements in 130 CMR 429.000 to be enrolled by the MassHealth agency"), .review, 100456⟩,
  -- (E) Payment for services described in 130 CMR 429.000 will be made only to mental health centers participating in MassHealth on the date of service.
  ⟨.procedure, "Payment for services described in 130 CMR 429.000", .yes, .no, "be made only to mental health centers participating in MassHealth on the date of service", [], (.fact "be made only to mental health centers participating in MassHealth on the date of service"), .review, 100457⟩,
  -- Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.
  ⟨.statement, "", .yes, .no, "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4.", [], (.fact "Commonwealth of Massachusetts Subchapter Number and Title Page MassHealth 4."), .nonoperative, 100458⟩,
  -- Program Regulations 4-7 Provider Manual Series (130 CMR 429.000) Transmittal Letter Date Mental Health Center Manual MHC-53 9/1/2025
  ⟨.statement, "", .yes, .no, "Program Regulations 4-7 Provider Manual Series (130 CMR 429.000) Transmittal Letter Date Mental Health Center Manual MHC-53 9/1/2025", [], (.fact "Program Regulations 4-7 Provider Manual Series (130 CMR 429.000) Transmittal Letter Date Mental Health Center Manual MHC-53 9/1/2025"), .nonoperative, 100459⟩
]
def art7160 : Article := ⟨7160,"130 CMR 429.404",(art7160p0 ++ art7160p1)⟩

-- Check artificial fact patterns against the actual declarations above.
#eval Bench.checkAll #[art7058, art7059, art7060, art7061, art7062, art7063, art7064, art7065, art7066, art7067, art7068, art7069, art7070, art7071, art7072, art7073, art7074, art7075, art7076, art7077, art7078, art7079, art7080, art7081, art7082, art7083, art7084, art7085, art7086, art7087, art7088, art7089, art7090, art7091, art7092, art7093, art7094, art7095, art7096, art7097, art7098, art7099, art7100, art7101, art7102, art7103, art7104, art7105, art7106, art7107, art7108, art7109, art7110, art7111, art7112, art7113, art7114, art7115, art7116, art7117, art7118, art7119, art7120, art7121, art7122, art7123, art7124, art7125, art7126, art7127, art7128, art7129, art7130, art7131, art7132, art7133, art7134, art7135, art7136, art7137, art7138, art7139, art7140, art7141, art7142, art7143, art7144, art7145, art7146, art7147, art7148, art7149, art7150, art7151, art7152, art7153, art7154, art7155, art7156, art7157, art7158, art7159, art7160]

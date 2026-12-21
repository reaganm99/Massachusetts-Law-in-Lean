import Bench
open MADepth
namespace MADepth.Library
set_option maxRecDepth 8000
set_option maxHeartbeats 5000000

-- 106 CMR 366.620 https://www.mass.gov/regulations/106-CMR-36600-supplemental-nutrition-assistance-program-additional-certification-functions
def art4935p0 : Array Rule := #[
  -- Due to emergency conditions, it is possible that more than one family will occupy a dwelling.
  ⟨.procedure, "Due to emergency conditions, it is possible", (.fact "that more than one family"), .no, "occupy a dwelling", [], (.fact "occupy a dwelling"), .review, 62695⟩,
  -- Therefore, applicant groups or individuals sharing living quarters may be certified as separate households.
  ⟨.permission, "Therefore, applicant groups or individuals sharing living quarters", .yes, .no, "be certified as separate households", [], (.fact "be certified as separate households"), .review, 62696⟩,
  -- The following eligibility requirements must be met for certification of households under the provisions of the Commonwealth of Massachusetts Disaster SNAP Plan.
  ⟨.duty, "The following eligibility requirements", .yes, .no, "be met for certification of households under the provisions of the Commonwealth of Massachusetts Disaster SNAP Plan", [], (.fact "be met for certification of households under the provisions of the Commonwealth of Massachusetts Disaster SNAP Plan"), .review, 62697⟩,
  -- No other eligibility requirements will be imposed.
  ⟨.procedure, "No other eligibility requirements", .yes, .no, "be imposed", [], (.fact "be imposed"), .review, 62698⟩,
  -- 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE
  ⟨.statement, "", .yes, .no, "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE", [], (.fact "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE"), .nonoperative, 62699⟩,
  -- (A) Eligibility Requirements. (1) The household will be eligible for the Commonwealth of Massachusetts Disaster SNAP Plan benefits only once during the time period authorized by FNS.
  ⟨.procedure, "Eligibility Requirements. (1) The household", .yes, .no, "be eligible for the Commonwealth of Massachusetts Disaster SNAP Plan benefits only once during the time period authorized by FNS", [], (.fact "be eligible for the Commonwealth of Massachusetts Disaster SNAP Plan benefits only once during the time period authorized by FNS"), .review, 62700⟩,
  -- If a new period is authorized by FNS, the household must reapply.
  ⟨.duty, "the household", (.fact "If a new period is authorized by FNS"), .no, "reapply", [], (.fact "reapply"), .review, 62701⟩,
  -- No disaster SNAP benefits shall be authorized or issued after the expiration of the authorized period.
  ⟨.ban, "disaster SNAP benefits", .yes, .no, "be authorized or issued after the expiration of the authorized period", [], (.fact "be authorized or issued after the expiration of the authorized period"), .review, 62702⟩,
  -- (a) Ongoing households in the Supplemental Nutrition Assistance Program, even when the household received its SNAP benefits during the month in which the disaster occurs, shall not be precluded a second issuance in accordance with these procedures.
  ⟨.ban, "Ongoing households in the Supplemental Nutrition Assistance Program, even", (.fact "when the household received its SNAP benefits during the month in which the disaster occurs"), .no, "be precluded a second issuance in accordance with these procedures", [], (.fact "be precluded a second issuance in accordance with these procedures"), .review, 62703⟩,
  -- A second issuance shall be made if it appears that due to the disaster the household is unable to make the previously authorized purchase or has lost stocks of food acquired through the use of its benefits and meets all other eligibility requirements.
  ⟨.duty, "A second issuance", (.fact "if it appears that due to the disaster the household is unable to make the previously authorized purchase or has lost stocks of food acquired through the use of its benefits and meets all other eligibility requirements"), .no, "be made", [], (.fact "be made"), .review, 62704⟩,
  -- (b) Applicants shall have their application for benefits processed in accordance with 106 CMR 366.620(A)(1)(b)1. through 5.: 1.
  ⟨.duty, "Applicants", .yes, .no, "have their application for benefits processed in accordance with 106 CMR 366.620(A)(1)(b)1. through 5.: 1", [], (.fact "have their application for benefits processed in accordance with 106 CMR 366.620(A)(1)(b)1. through 5.: 1"), .review, 62705⟩,
  -- Identity is the only required verification;
  ⟨.statement, "", .yes, .no, "Identity is the only required verification;", [], (.fact "Identity is the only required verification;"), .nonoperative, 62706⟩,
  -- 2. Household income, anticipated or received during the benefit period as well as all accessible liquid assets, less a deduction for disaster-related expenses, shall not exceed the disaster gross income limits.
  ⟨.ban, "2. Household income, anticipated or received during the benefit period as well as all accessible liquid assets, less a deduction for disaster-related expenses", .yes, .no, "exceed the disaster gross income limits", [], (.fact "exceed the disaster gross income limits"), .review, 62707⟩,
  -- The formula for determining the disaster gross income limits is as follows: the maximum net the current the current shelter monthly income standard deduction limit for the deduction (See 106 CMR appropriate + (See 106 CMR + 364.400: Determining) household size 364.400: Determining Deductions) (See 106 CMR Deductions) 364.975: Standards for Special Circumstances Involving an Elderly and Disabled Individual) 3.
  ⟨.statement, "", .yes, .no, "The formula for determining the disaster gross income limits is as follows: the maximum net the current the current shelter monthly income standard deduction limit for the deduction (See 106 CMR appropriate + (See 106 CMR + 364.400: Determining) household size 364.400: Determining Deductions) (See 106 CMR Deductions) 364.975: Standards for Special Circumstances Involving an Elderly and Disabled Individual) 3.", [], (.fact "The formula for determining the disaster gross income limits is as follows: the maximum net the current the current shelter monthly income standard deduction limit for the deduction (See 106 CMR appropriate + (See 106 CMR + 364.400: Determining) household size 364.400: Determining Deductions) (See 106 CMR Deductions) 364.975: Standards for Special Circumstances Involving an Elderly and Disabled Individual) 3."), .nonoperative, 62708⟩,
  -- All other verifications as specified in 106 CMR 361.610: Verification Requirements at Initial Certification must be provided if available.
  ⟨.duty, "All other verifications as specified in 106 CMR 361.610: Verification Requirements at Initial Certification", (.fact "if available"), .no, "be provided", [], (.fact "be provided"), .review, 62709⟩,
  -- 4. The household resides either temporarily or permanently within the geographical limits of the disaster area as specified by FNS.
  ⟨.statement, "", .yes, .no, "4. The household resides either temporarily or permanently within the geographical limits of the disaster area as specified by FNS.", [], (.fact "4. The household resides either temporarily or permanently within the geographical limits of the disaster area as specified by FNS."), .nonoperative, 62710⟩,
  -- 5. The household is in need of SNAP assistance because of a reduction in or inaccessibility of income or cash.
  ⟨.statement, "", .yes, .no, "5. The household is in need of SNAP assistance because of a reduction in or inaccessibility of income or cash.", [], (.fact "5. The household is in need of SNAP assistance because of a reduction in or inaccessibility of income or cash."), .nonoperative, 62711⟩,
  -- (B) Certification Procedures. (1) The household must complete and have the head of household, or spouse, or authorized representative sign the disaster benefit application prescribed by the Department.
  ⟨.duty, "Certification Procedures. (1) The household", .yes, .no, "complete and have the head of household, or spouse, or authorized representative sign the disaster benefit application prescribed by the Department", [], (.fact "complete and have the head of household, or spouse, or authorized representative sign the disaster benefit application prescribed by the Department"), .review, 62712⟩,
  -- This application form also serves as a request for the maximum SNAP benefit for the household's size.
  ⟨.statement, "", .yes, .no, "This application form also serves as a request for the maximum SNAP benefit for the household's size.", [], (.fact "This application form also serves as a request for the maximum SNAP benefit for the household's size."), .nonoperative, 62713⟩,
  -- (2) The Department will review the application to determine if the applicant's statements meet the eligibility requirements of the Commonwealth of Massachusetts Disaster SNAP Plan.
  ⟨.procedure, "The Department", (.fact "if the applicant's statements meet the eligibility requirements of the Commonwealth of Massachusetts Disaster SNAP Plan"), .no, "review the application to determine", [], (.fact "review the application to determine"), .review, 62714⟩,
  -- (3) If the household fails to meet the disaster eligibility requirements, it must be given Notice of Denial and be advised that it may apply for SNAP assistance in accordance with ongoing Program requirements.
  ⟨.duty, "it", (.fact "If the household fails to meet the disaster eligibility requirements"), .no, "be given Notice of Denial and be advised that it may apply for SNAP assistance in accordance with ongoing Program requirements", [], (.fact "be given Notice of Denial and be advised that it may apply for SNAP assistance in accordance with ongoing Program requirements"), .review, 62715⟩,
  -- (4) If the household is determined to be eligible, the Department must provide:
  ⟨.duty, "the Department", (.fact "If the household is determined to be eligible"), .no, "provide", [], (.fact "provide"), .review, 62716⟩,
  -- (a) an Electronic Benefit Transfer (EBT) Card;
  ⟨.statement, "", .yes, .no, "(a) an Electronic Benefit Transfer (EBT) Card;", [], (.fact "(a) an Electronic Benefit Transfer (EBT) Card;"), .nonoperative, 62717⟩,
  -- (b) disaster SNAP benefits for the maximum allotment for the household size for the period authorized by FNS;
  ⟨.statement, "", .yes, .no, "(b) disaster SNAP benefits for the maximum allotment for the household size for the period authorized by FNS;", [], (.fact "(b) disaster SNAP benefits for the maximum allotment for the household size for the period authorized by FNS;"), .nonoperative, 62718⟩
]
def art4935p1 : Array Rule := #[
  -- and (c) a Notice of Approval which informs the household where SNAP benefits may be used and that the benefit is only for the specified period.
  ⟨.permission, "and (c) a Notice of Approval", (.both (.fact "where SNAP benefits") (.fact "which informs the household")), .no, "be used and that the benefit is only for the specified period", [], (.fact "be used and that the benefit is only for the specified period"), .review, 62719⟩,
  -- Further benefits can be given only as the result of an approval of a new application for a later time period.
  ⟨.statement, "", .yes, .no, "Further benefits can be given only as the result of an approval of a new application for a later time period.", [], (.fact "Further benefits can be given only as the result of an approval of a new application for a later time period."), .nonoperative, 62720⟩,
  -- (If FNS extends the disaster period, the household will have to make a new application for further benefits.) 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE
  ⟨.procedure, "( the household", (.fact "If FNS extends the disaster period"), .no, "have to make a new application for further benefits.) 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE", [], (.fact "have to make a new application for further benefits.) 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE"), .review, 62721⟩
]
def art4935 : Article := ⟨4935,"106 CMR 366.620",(art4935p0 ++ art4935p1)⟩

-- 106 CMR 366.900 https://www.mass.gov/regulations/106-CMR-36600-supplemental-nutrition-assistance-program-additional-certification-functions
def art4936p0 : Array Rule := #[
  -- To facilitate the application process for SSI applicants/recipients, the United States Department of Agriculture granted waivers to certain standard policy items.
  ⟨.statement, "", .yes, .no, "To facilitate the application process for SSI applicants/recipients, the United States Department of Agriculture granted waivers to certain standard policy items.", [], (.fact "To facilitate the application process for SSI applicants/recipients, the United States Department of Agriculture granted waivers to certain standard policy items."), .nonoperative, 62722⟩,
  -- The revised policy items, resulting from these waivers, apply only to one-person SNAP households who receive SSI benefits and differ depending on whether the household is a Commonwealth of Massachusetts Combined Application Project (Bay State CAP) household or a regular SNAP household.
  ⟨.statement, "", .yes, .no, "The revised policy items, resulting from these waivers, apply only to one-person SNAP households who receive SSI benefits and differ depending on whether the household is a Commonwealth of Massachusetts Combined Application Project (Bay State CAP) household or a regular SNAP household.", [], (.fact "The revised policy items, resulting from these waivers, apply only to one-person SNAP households who receive SSI benefits and differ depending on whether the household is a Commonwealth of Massachusetts Combined Application Project (Bay State CAP) household or a regular SNAP household."), .nonoperative, 62723⟩,
  -- The waivers apply only to the policy items addressed in 106 CMR 366.910 and 366.920.
  ⟨.statement, "", .yes, .no, "The waivers apply only to the policy items addressed in 106 CMR 366.910 and 366.920.", [], (.fact "The waivers apply only to the policy items addressed in 106 CMR 366.910 and 366.920."), .nonoperative, 62724⟩
]
def art4936 : Article := ⟨4936,"106 CMR 366.900",art4936p0⟩

-- 106 CMR 366.910 https://www.mass.gov/regulations/106-CMR-36600-supplemental-nutrition-assistance-program-additional-certification-functions
def art4937p0 : Array Rule := #[
  -- The Commonwealth of Massachusetts Combined Application Project (Bay State CAP) was developed through the cooperative effort of the Department of Transitional Assistance (DTA), the Social Security Administration (SSA), and the U.S.
  ⟨.statement, "", .yes, .no, "The Commonwealth of Massachusetts Combined Application Project (Bay State CAP) was developed through the cooperative effort of the Department of Transitional Assistance (DTA), the Social Security Administration (SSA), and the U.S.", [], (.fact "The Commonwealth of Massachusetts Combined Application Project (Bay State CAP) was developed through the cooperative effort of the Department of Transitional Assistance (DTA), the Social Security Administration (SSA), and the U.S."), .nonoperative, 62725⟩,
  -- Department of Agriculture (USDA). Under Bay State CAP, information about SSI applicants and recipients gathered by SSA staff during the interview for an SSI application or redetermination is electronically transmitted to DTA through the State Data Exchange (SDX) system.
  ⟨.statement, "", .yes, .no, "Department of Agriculture (USDA). Under Bay State CAP, information about SSI applicants and recipients gathered by SSA staff during the interview for an SSI application or redetermination is electronically transmitted to DTA through the State Data Exchange (SDX) system.", [], (.fact "Department of Agriculture (USDA). Under Bay State CAP, information about SSI applicants and recipients gathered by SSA staff during the interview for an SSI application or redetermination is electronically transmitted to DTA through the State Data Exchange (SDX) system."), .nonoperative, 62726⟩,
  -- SDX information is then used by DTA to issue Bay State CAP food assistance benefits for the applicant/recipient once SSI is approved or redetermined.
  ⟨.statement, "", .yes, .no, "SDX information is then used by DTA to issue Bay State CAP food assistance benefits for the applicant/recipient once SSI is approved or redetermined.", [], (.fact "SDX information is then used by DTA to issue Bay State CAP food assistance benefits for the applicant/recipient once SSI is approved or redetermined."), .nonoperative, 62727⟩,
  -- Bay State CAP does not eliminate SSA's obligation to take a regular SNAP application, in accordance with 7 USC 2020(i).
  ⟨.statement, "", .yes, .no, "Bay State CAP does not eliminate SSA's obligation to take a regular SNAP application, in accordance with 7 USC 2020(i).", [], (.fact "Bay State CAP does not eliminate SSA's obligation to take a regular SNAP application, in accordance with 7 USC 2020(i)."), .nonoperative, 62728⟩,
  -- (A) Bay State CAP Eligibility Criteria.
  ⟨.statement, "", .yes, .no, "(A) Bay State CAP Eligibility Criteria.", [], (.fact "(A) Bay State CAP Eligibility Criteria."), .nonoperative, 62729⟩,
  -- To be eligible for Bay State CAP benefits, the following conditions must be met by the applicant.
  ⟨.duty, "To be eligible for Bay State CAP benefits, the following conditions", .yes, .no, "be met by the applicant", [], (.fact "be met by the applicant"), .review, 62730⟩,
  -- He or she: (1) must apply for food assistance benefits at SSA;
  ⟨.construction, "He or she: (1)", .yes, .no, "apply for food assistance benefits at SSA", [], (.fact "apply for food assistance benefits at SSA"), .review, 62731⟩,
  -- (2) must be receiving SSI; (3) must not be permanently disqualified from receiving SNAP benefits;
  ⟨.duty, "", .yes, .no, "be receiving SSI; (3) must not be permanently disqualified from receiving SNAP benefits", [], (.fact "be receiving SSI; (3) must not be permanently disqualified from receiving SNAP benefits"), .review, 62732⟩,
  -- (4) must be unmarried (single, divorced or separated);
  ⟨.duty, "", .yes, .no, "be unmarried (single, divorced or separated)", [], (.fact "be unmarried (single, divorced or separated)"), .review, 62733⟩,
  -- (5) must have declared he or she purchases and prepares food separately from other individuals living in the same household;
  ⟨.duty, "", .yes, .no, "have declared he or she purchases and prepares food separately from other individuals living in the same household", [], (.fact "have declared he or she purchases and prepares food separately from other individuals living in the same household"), .review, 62734⟩,
  -- (6) must be 18 years of age or older;
  ⟨.duty, "", .yes, .no, "be 18 years of age or older", [], (.fact "be 18 years of age or older"), .review, 62735⟩,
  -- (7) must be a U.S. citizen or an eligible noncitizen in accordance with SNAP rules at 106 CMR 362.220: Noncitizens;
  ⟨.construction, "", .yes, .no, "be a U.S. citizen or an eligible noncitizen in accordance with SNAP rules at 106 CMR 362.220: Noncitizens", [], (.fact "be a U.S. citizen or an eligible noncitizen in accordance with SNAP rules at 106 CMR 362.220: Noncitizens"), .review, 62736⟩,
  -- and (8) must not have earnings, in accordance with SSA rules.
  ⟨.ban, "and (8)", .yes, .no, "have earnings, in accordance with SSA rules", [], (.fact "have earnings, in accordance with SSA rules"), .review, 62737⟩,
  -- (B) The Bay State CAP Food Assistance Application.
  ⟨.statement, "", .yes, .no, "(B) The Bay State CAP Food Assistance Application.", [], (.fact "(B) The Bay State CAP Food Assistance Application."), .nonoperative, 62738⟩,
  -- (1) Bay State CAP application can be made only through SSA.
  ⟨.statement, "", .yes, .no, "(1) Bay State CAP application can be made only through SSA.", [], (.fact "(1) Bay State CAP application can be made only through SSA."), .nonoperative, 62739⟩,
  -- (2) The application interview for SSI benefits serves as the application interview for Bay State CAP benefits.
  ⟨.statement, "", .yes, .no, "(2) The application interview for SSI benefits serves as the application interview for Bay State CAP benefits.", [], (.fact "(2) The application interview for SSI benefits serves as the application interview for Bay State CAP benefits."), .nonoperative, 62740⟩,
  -- (3) The SSA worker will ask three food assistance questions as part of the SSI application:
  ⟨.procedure, "The SSA worker", .yes, .no, "ask three food assistance questions as part of the SSI application", [], (.fact "ask three food assistance questions as part of the SSI application"), .review, 62741⟩,
  -- (a) Do you wish to participate in the Supplemental Nutrition Assistance Program?
  ⟨.statement, "", .yes, .no, "(a) Do you wish to participate in the Supplemental Nutrition Assistance Program?", [], (.fact "(a) Do you wish to participate in the Supplemental Nutrition Assistance Program?"), .nonoperative, 62742⟩,
  -- (b) Do you purchase and prepare separately?
  ⟨.statement, "", .yes, .no, "(b) Do you purchase and prepare separately?", [], (.fact "(b) Do you purchase and prepare separately?"), .nonoperative, 62743⟩,
  -- (c) Are your housing expenses (rent/mortgage) equal to or greater than $453.00 per month?
  ⟨.statement, "", .yes, .no, "(c) Are your housing expenses (rent/mortgage) equal to or greater than $453.00 per month?", [], (.fact "(c) Are your housing expenses (rent/mortgage) equal to or greater than $453.00 per month?"), .nonoperative, 62744⟩,
  -- (4) The SSI applicant is not required to visit a DTA office or have a telephone interview.
  ⟨.statement, "", .yes, .no, "(4) The SSI applicant is not required to visit a DTA office or have a telephone interview.", [], (.fact "(4) The SSI applicant is not required to visit a DTA office or have a telephone interview."), .nonoperative, 62745⟩,
  -- (C) Verification Requirements. The SSI applicant does not have to verify additional information to complete the application process for Bay State CAP food assistance benefits.
  ⟨.statement, "", .yes, .no, "(C) Verification Requirements. The SSI applicant does not have to verify additional information to complete the application process for Bay State CAP food assistance benefits.", [], (.fact "(C) Verification Requirements. The SSI applicant does not have to verify additional information to complete the application process for Bay State CAP food assistance benefits."), .nonoperative, 62746⟩,
  -- All information necessary to process the Bay State CAP household is created from SDX data and any existing data on the DTA computer system.
  ⟨.statement, "", .yes, .no, "All information necessary to process the Bay State CAP household is created from SDX data and any existing data on the DTA computer system.", [], (.fact "All information necessary to process the Bay State CAP household is created from SDX data and any existing data on the DTA computer system."), .nonoperative, 62747⟩,
  -- All demographic and income information on the Bay State CAP household is updated using SDX data.
  ⟨.statement, "", .yes, .no, "All demographic and income information on the Bay State CAP household is updated using SDX data.", [], (.fact "All demographic and income information on the Bay State CAP household is updated using SDX data."), .nonoperative, 62748⟩
]
def art4937p1 : Array Rule := #[
  -- (D Expedited Issuance. (1) Bay State CAP households are not eligible for expedited benefits.
  ⟨.exclusion, "(D Expedited Issuance. (1) Bay State CAP households", .yes, .no, "for expedited benefits", [], (.fact "for expedited benefits"), .review, 62749⟩,
  -- (2) The SSA worker will screen for expedited service and assist the applicant/recipient in completing the regular SNAP application if the applicant/recipient appears to qualify for expedited service.
  ⟨.procedure, "The SSA worker", (.fact "if the applicant/recipient appears to qualify for expedited service"), .no, "screen for expedited service and assist the applicant/recipient in completing the regular SNAP application", [], (.fact "screen for expedited service and assist the applicant/recipient in completing the regular SNAP application"), .review, 62750⟩,
  -- The SSA worker will fax the regular SNAP application to the Department.
  ⟨.procedure, "The SSA worker", .yes, .no, "fax the regular SNAP application to the Department", [], (.fact "fax the regular SNAP application to the Department"), .review, 62751⟩,
  -- (E) Establishment of the Bay State CAP Household.
  ⟨.statement, "", .yes, .no, "(E) Establishment of the Bay State CAP Household.", [], (.fact "(E) Establishment of the Bay State CAP Household."), .nonoperative, 62752⟩,
  -- For newly approved SSI recipients reported by SSA as requesting Bay State CAP benefits and who meet the Bay State CAP eligibility criteria, DTA will take the following actions: 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE
  ⟨.procedure, "For newly approved SSI recipients reported by SSA as requesting Bay State CAP benefits and", (.fact "who meet the Bay State CAP eligibility criteria, DTA"), .no, "take the following actions: 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE", [], (.fact "take the following actions: 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE"), .review, 62753⟩,
  -- (1) Create a Bay State CAP household;
  ⟨.statement, "", .yes, .no, "(1) Create a Bay State CAP household;", [], (.fact "(1) Create a Bay State CAP household;"), .nonoperative, 62754⟩,
  -- (2) Calculate the monthly Bay State CAP benefit amount;
  ⟨.statement, "", .yes, .no, "(2) Calculate the monthly Bay State CAP benefit amount;", [], (.fact "(2) Calculate the monthly Bay State CAP benefit amount;"), .nonoperative, 62755⟩,
  -- (3) Certify the household for 36 months;
  ⟨.statement, "", .yes, .no, "(3) Certify the household for 36 months;", [], (.fact "(3) Certify the household for 36 months;"), .nonoperative, 62756⟩,
  -- (4) Issue the initial Bay State CAP benefit amount the month following receipt of the SSA approval information;
  ⟨.statement, "", .yes, .no, "(4) Issue the initial Bay State CAP benefit amount the month following receipt of the SSA approval information;", [], (.fact "(4) Issue the initial Bay State CAP benefit amount the month following receipt of the SSA approval information;"), .nonoperative, 62757⟩,
  -- and (5) Send a Bay State CAP approval notice.
  ⟨.statement, "", .yes, .no, "and (5) Send a Bay State CAP approval notice.", [], (.fact "and (5) Send a Bay State CAP approval notice."), .nonoperative, 62758⟩,
  -- (F) Bay State CAP Benefit Calculation.
  ⟨.statement, "", .yes, .no, "(F) Bay State CAP Benefit Calculation.", [], (.fact "(F) Bay State CAP Benefit Calculation."), .nonoperative, 62759⟩,
  -- The SSI income of the recipient, as well as any other unearned income, as reported on the SDX, will be used to calculate the monthly Bay State CAP benefit amount.
  ⟨.procedure, "The SSI income of the recipient, as well as any other unearned income, as reported on the SDX", .yes, .no, "be used to calculate the monthly Bay State CAP benefit amount", [], (.fact "be used to calculate the monthly Bay State CAP benefit amount"), .review, 62760⟩,
  -- (1) Bay State CAP households receive the standard deduction for one person.
  ⟨.statement, "", .yes, .no, "(1) Bay State CAP households receive the standard deduction for one person.", [], (.fact "(1) Bay State CAP households receive the standard deduction for one person."), .nonoperative, 62761⟩,
  -- (2) The shelter deduction for each Bay State CAP household is calculated as follows:
  ⟨.procedure, "The shelter deduction for each Bay State CAP household", .yes, .no, "follows", [], (.fact "follows"), .review, 62762⟩,
  -- (a) During the SSI interview, households claiming monthly shelter expenses equal to or greater than the high shelter standard will receive the high shelter standard.
  ⟨.procedure, "households claiming monthly shelter expenses equal to or greater than the high shelter standard", (.fact "During the SSI interview"), .no, "receive the high shelter standard", [], (.fact "receive the high shelter standard"), .review, 62763⟩,
  -- This amount is determined using a methodology approved by the USDA.
  ⟨.statement, "", .yes, .no, "This amount is determined using a methodology approved by the USDA.", [], (.fact "This amount is determined using a methodology approved by the USDA."), .nonoperative, 62764⟩,
  -- The high shelter standard is posted at www.mass.gov/dta.
  ⟨.statement, "", .yes, .no, "The high shelter standard is posted at www.mass.gov/dta.", [], (.fact "The high shelter standard is posted at www.mass.gov/dta."), .nonoperative, 62765⟩,
  -- Paper copies are available upon request.
  ⟨.statement, "", .yes, .no, "Paper copies are available upon request.", [], (.fact "Paper copies are available upon request."), .nonoperative, 62766⟩,
  -- (b) During the SSI interview, households claiming monthly shelter expenses less than the high shelter standard will receive the low shelter standard.
  ⟨.procedure, "households claiming monthly shelter expenses less than the high shelter standard", (.fact "During the SSI interview"), .no, "receive the low shelter standard", [], (.fact "receive the low shelter standard"), .review, 62767⟩,
  -- This amount is determined using a methodology approved by the USDA.
  ⟨.statement, "", .yes, .no, "This amount is determined using a methodology approved by the USDA.", [], (.fact "This amount is determined using a methodology approved by the USDA."), .nonoperative, 62768⟩,
  -- The low shelter standard is posted at www.mass.gov/dta.
  ⟨.statement, "", .yes, .no, "The low shelter standard is posted at www.mass.gov/dta.", [], (.fact "The low shelter standard is posted at www.mass.gov/dta."), .nonoperative, 62769⟩,
  -- Paper copies are available upon request.
  ⟨.statement, "", .yes, .no, "Paper copies are available upon request.", [], (.fact "Paper copies are available upon request."), .nonoperative, 62770⟩,
  -- (c) All Bay State CAP AUs will receive the Bay State CAP Standard Utility Allowance.
  ⟨.procedure, "All Bay State CAP AUs", .yes, .no, "receive the Bay State CAP Standard Utility Allowance", [], (.fact "receive the Bay State CAP Standard Utility Allowance"), .review, 62771⟩,
  -- This amount is determined using a methodology approved by the USDA.
  ⟨.statement, "", .yes, .no, "This amount is determined using a methodology approved by the USDA.", [], (.fact "This amount is determined using a methodology approved by the USDA."), .nonoperative, 62772⟩
]
def art4937p2 : Array Rule := #[
  -- The Bay State CAP SUA is posted at www.mass.gov/dta.
  ⟨.statement, "", .yes, .no, "The Bay State CAP SUA is posted at www.mass.gov/dta.", [], (.fact "The Bay State CAP SUA is posted at www.mass.gov/dta."), .nonoperative, 62773⟩,
  -- Paper copies are available upon request.
  ⟨.statement, "", .yes, .no, "Paper copies are available upon request.", [], (.fact "Paper copies are available upon request."), .nonoperative, 62774⟩,
  -- (d) One half of the household's adjusted gross income will be subtracted from the sum of the appropriate standard shelter expense and the Bay State CAP SUA.
  ⟨.procedure, "One half of the household's adjusted gross income", .yes, .no, "be subtracted from the sum of the appropriate standard shelter expense and the Bay State CAP SUA", [], (.fact "be subtracted from the sum of the appropriate standard shelter expense and the Bay State CAP SUA"), .review, 62775⟩,
  -- The difference is the shelter deduction for the household.
  ⟨.statement, "", .yes, .no, "The difference is the shelter deduction for the household.", [], (.fact "The difference is the shelter deduction for the household."), .nonoperative, 62776⟩,
  -- (3) The shelter deduction will be subtracted from the household's adjusted gross income to determine the monthly net income.
  ⟨.procedure, "The shelter deduction", .yes, .no, "be subtracted from the household's adjusted gross income to determine the monthly net income", [], (.fact "be subtracted from the household's adjusted gross income to determine the monthly net income"), .review, 62777⟩,
  -- (4) The net monthly income will be used to determine the Bay State CAP benefit amount in accordance with 106 CMR 364.600: Determining the Benefit Level.
  ⟨.procedure, "The net monthly income", .yes, .no, "be used to determine the Bay State CAP benefit amount in accordance with 106 CMR 364.600: Determining the Benefit Level", [], (.fact "be used to determine the Bay State CAP benefit amount in accordance with 106 CMR 364.600: Determining the Benefit Level"), .review, 62778⟩,
  -- (G) Bay State CAP Reporting Requirements.
  ⟨.statement, "", .yes, .no, "(G) Bay State CAP Reporting Requirements.", [], (.fact "(G) Bay State CAP Reporting Requirements."), .nonoperative, 62779⟩,
  -- (1) Bay State CAP households will be told to report the following household expenses to DTA:
  ⟨.procedure, "Bay State CAP households", .yes, .no, "be told to report the following household expenses to DTA", [], (.fact "be told to report the following household expenses to DTA"), .review, 62780⟩,
  -- (a) Increases in shelter costs (rent/mortgage);
  ⟨.statement, "", .yes, .no, "(a) Increases in shelter costs (rent/mortgage);", [], (.fact "(a) Increases in shelter costs (rent/mortgage);"), .nonoperative, 62781⟩,
  -- (b) Payment of utilities separate from shelter costs;
  ⟨.statement, "", .yes, .no, "(b) Payment of utilities separate from shelter costs;", [], (.fact "(b) Payment of utilities separate from shelter costs;"), .nonoperative, 62782⟩,
  -- (c) Medical expenses over $35.00 per month;
  ⟨.statement, "", .yes, .no, "(c) Medical expenses over $35.00 per month;", [], (.fact "(c) Medical expenses over $35.00 per month;"), .nonoperative, 62783⟩,
  -- (d) Dependent care costs; and (e) Child Support payments for a nonhousehold member.
  ⟨.statement, "", .yes, .no, "(d) Dependent care costs; and (e) Child Support payments for a nonhousehold member.", [], (.fact "(d) Dependent care costs; and (e) Child Support payments for a nonhousehold member."), .nonoperative, 62784⟩,
  -- (2) Other changes in circumstances must be reported to SSA in accordance with SSA rules.
  ⟨.duty, "Other changes in circumstances", .yes, .no, "be reported to SSA in accordance with SSA rules", [], (.fact "be reported to SSA in accordance with SSA rules"), .review, 62785⟩,
  -- (H) DTA Action on Reported Household Expense Information.
  ⟨.statement, "", .yes, .no, "(H) DTA Action on Reported Household Expense Information.", [], (.fact "(H) DTA Action on Reported Household Expense Information."), .nonoperative, 62786⟩,
  -- The Department will act on reported household expenses when:
  ⟨.procedure, "The Department", (.fact "when"), .no, "act on reported household expenses", [], (.fact "act on reported household expenses"), .review, 62787⟩,
  -- (1) the information impacts the Bay State CAP food assistance benefit amount;
  ⟨.statement, "", .yes, .no, "(1) the information impacts the Bay State CAP food assistance benefit amount;", [], (.fact "(1) the information impacts the Bay State CAP food assistance benefit amount;"), .nonoperative, 62788⟩,
  -- or (2) the information would result in a higher regular SNAP benefit amount.
  ⟨.statement, "", .yes, .no, "or (2) the information would result in a higher regular SNAP benefit amount.", [], (.fact "or (2) the information would result in a higher regular SNAP benefit amount."), .nonoperative, 62789⟩,
  -- (I) DTA Action on SSA Reported Information.
  ⟨.statement, "", .yes, .no, "(I) DTA Action on SSA Reported Information.", [], (.fact "(I) DTA Action on SSA Reported Information."), .nonoperative, 62790⟩,
  -- (1) Changes to the following SDX demographic data will result in the Bay State CAP household being updated on DTA's computer system.
  ⟨.procedure, "Changes to the following SDX demographic data", .yes, .no, "result in the Bay State CAP household being updated on DTA's computer system", [], (.fact "result in the Bay State CAP household being updated on DTA's computer system"), .review, 62791⟩,
  -- Demographic data includes name, SSN, address, gender, race and language.
  ⟨.inclusion, "Demographic data", .yes, .no, "name, SSN, address, gender, race and language", [], (.fact "name, SSN, address, gender, race and language"), .review, 62792⟩,
  -- (2) Changes to the following SDX data will result in a request for benefit recalculation and may result in a food assistance benefit amount change, as follows:
  ⟨.permission, "Changes to the following SDX data will result in a request for benefit recalculation and", .yes, .no, "result in a food assistance benefit amount change, as follows", [], (.fact "result in a food assistance benefit amount change, as follows"), .review, 62793⟩,
  -- (a) A change from the High Shelter Standard to Low Shelter Standard;
  ⟨.statement, "", .yes, .no, "(a) A change from the High Shelter Standard to Low Shelter Standard;", [], (.fact "(a) A change from the High Shelter Standard to Low Shelter Standard;"), .nonoperative, 62794⟩,
  -- (b) A change from the Low Shelter Standard to High Shelter Standard;
  ⟨.statement, "", .yes, .no, "(b) A change from the Low Shelter Standard to High Shelter Standard;", [], (.fact "(b) A change from the Low Shelter Standard to High Shelter Standard;"), .nonoperative, 62795⟩,
  -- or (c) A change in an SDX Unearned Income Amount.
  ⟨.statement, "", .yes, .no, "or (c) A change in an SDX Unearned Income Amount.", [], (.fact "or (c) A change in an SDX Unearned Income Amount."), .nonoperative, 62796⟩
]
def art4937p3 : Array Rule := #[
  -- (3) The following SDX information will result in a switch from Bay State CAP benefits to regular SNAP benefits for three months:
  ⟨.procedure, "The following SDX information", .yes, .no, "result in a switch from Bay State CAP benefits to regular SNAP benefits for three months", [], (.fact "result in a switch from Bay State CAP benefits to regular SNAP benefits for three months"), .review, 62797⟩,
  -- (a) The individual requested Bay State CAP benefits to stop;
  ⟨.statement, "", .yes, .no, "(a) The individual requested Bay State CAP benefits to stop;", [], (.fact "(a) The individual requested Bay State CAP benefits to stop;"), .nonoperative, 62798⟩,
  -- (b) SSI benefits have stopped for a reason not listed in 106 CMR 366.910(I)(4);
  ⟨.statement, "", .yes, .no, "(b) SSI benefits have stopped for a reason not listed in 106 CMR 366.910(I)(4);", [], (.fact "(b) SSI benefits have stopped for a reason not listed in 106 CMR 366.910(I)(4);"), .nonoperative, 62799⟩,
  -- 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE
  ⟨.statement, "", .yes, .no, "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE", [], (.fact "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE"), .nonoperative, 62800⟩,
  -- (c) The Federal Living Arrangement Code is no longer A;
  ⟨.statement, "", .yes, .no, "(c) The Federal Living Arrangement Code is no longer A;", [], (.fact "(c) The Federal Living Arrangement Code is no longer A;"), .nonoperative, 62801⟩,
  -- (d) The State Living Arrangement Code is no longer A or B;
  ⟨.statement, "", .yes, .no, "(d) The State Living Arrangement Code is no longer A or B;", [], (.fact "(d) The State Living Arrangement Code is no longer A or B;"), .nonoperative, 62802⟩,
  -- (e) The individual is married; (f) The individual is younger than 18 years old;
  ⟨.statement, "", .yes, .no, "(e) The individual is married; (f) The individual is younger than 18 years old;", [], (.fact "(e) The individual is married; (f) The individual is younger than 18 years old;"), .nonoperative, 62803⟩,
  -- and/or (g) The individual has had earnings for three months.
  ⟨.statement, "", .yes, .no, "and/or (g) The individual has had earnings for three months.", [], (.fact "and/or (g) The individual has had earnings for three months."), .nonoperative, 62804⟩,
  -- (4) The following SDX information showing the following changes will result in the closing of the Bay State CAP case:
  ⟨.procedure, "The following SDX information showing the following changes", .yes, .no, "result in the closing of the Bay State CAP case", [], (.fact "result in the closing of the Bay State CAP case"), .review, 62805⟩,
  -- (a) the individual is an ineligible noncitizen;
  ⟨.statement, "", .yes, .no, "(a) the individual is an ineligible noncitizen;", [], (.fact "(a) the individual is an ineligible noncitizen;"), .nonoperative, 62806⟩,
  -- (b) the individual is a resident of a Public or Private Institution;
  ⟨.statement, "", .yes, .no, "(b) the individual is a resident of a Public or Private Institution;", [], (.fact "(b) the individual is a resident of a Public or Private Institution;"), .nonoperative, 62807⟩,
  -- (c) the individual is no longer a Massachusetts resident;
  ⟨.statement, "", .yes, .no, "(c) the individual is no longer a Massachusetts resident;", [], (.fact "(c) the individual is no longer a Massachusetts resident;"), .nonoperative, 62808⟩,
  -- (d) the individual is deceased; (e) the individual's whereabouts are unknown;
  ⟨.statement, "", .yes, .no, "(d) the individual is deceased; (e) the individual's whereabouts are unknown;", [], (.fact "(d) the individual is deceased; (e) the individual's whereabouts are unknown;"), .nonoperative, 62809⟩,
  -- (f) the individual did not cooperate with a fraud investigation;
  ⟨.statement, "", .yes, .no, "(f) the individual did not cooperate with a fraud investigation;", [], (.fact "(f) the individual did not cooperate with a fraud investigation;"), .nonoperative, 62810⟩,
  -- (g) the individual is receiving assistance in another state;
  ⟨.statement, "", .yes, .no, "(g) the individual is receiving assistance in another state;", [], (.fact "(g) the individual is receiving assistance in another state;"), .nonoperative, 62811⟩,
  -- or (h) the individual is a fleeing felon.
  ⟨.statement, "", .yes, .no, "or (h) the individual is a fleeing felon.", [], (.fact "or (h) the individual is a fleeing felon."), .nonoperative, 62812⟩,
  -- (J) Recertification of Bay State CAP Benefits.
  ⟨.statement, "", .yes, .no, "(J) Recertification of Bay State CAP Benefits.", [], (.fact "(J) Recertification of Bay State CAP Benefits."), .nonoperative, 62813⟩,
  -- (1) SSA will ask the food assistance questions during the SSI redetermination interview.
  ⟨.procedure, "SSA", .yes, .no, "ask the food assistance questions during the SSI redetermination interview", [], (.fact "ask the food assistance questions during the SSI redetermination interview"), .review, 62814⟩,
  -- SSA transmits the redetermination information to DTA through the SDX file.
  ⟨.statement, "", .yes, .no, "SSA transmits the redetermination information to DTA through the SDX file.", [], (.fact "SSA transmits the redetermination information to DTA through the SDX file."), .nonoperative, 62815⟩,
  -- (a) Timely Recertification. If the SSI redetermination occurs during the Bay State CAP certification period, the household will be recertified for Bay State CAP purposes.
  ⟨.procedure, "Timely Recertification. the household", (.fact "If the SSI redetermination occurs during the Bay State CAP certification period"), .no, "be recertified for Bay State CAP purposes", [], (.fact "be recertified for Bay State CAP purposes"), .review, 62816⟩,
  -- A new 36-month certification period will be assigned and DTA will continue the Bay State CAP benefits using the information received through the SDX file.
  ⟨.procedure, "A new 36-month certification period", .yes, .no, "be assigned and DTA will continue the Bay State CAP benefits using the information received through the SDX file", [], (.fact "be assigned and DTA will continue the Bay State CAP benefits using the information received through the SDX file"), .review, 62817⟩,
  -- There will be no interruption in benefits.
  ⟨.procedure, "There", .yes, .no, "be no interruption in benefits", [], (.fact "be no interruption in benefits"), .review, 62818⟩,
  -- (b) Untimely Recertification. If the SSI redetermination occurs after the Bay State CAP certification period expires, the household will be recertified for Bay State CAP purposes.
  ⟨.procedure, "Untimely Recertification. the household", (.fact "If the SSI redetermination occurs after the Bay State CAP certification period expires"), .no, "be recertified for Bay State CAP purposes", [], (.fact "be recertified for Bay State CAP purposes"), .review, 62819⟩,
  -- A new 36-month certification period will be assigned and DTA will begin issuing Bay State CAP benefits the month after the redetermination information is received.
  ⟨.procedure, "A new 36-month certification period", .yes, .no, "be assigned and DTA will begin issuing Bay State CAP benefits the month after the redetermination information is received", [], (.fact "be assigned and DTA will begin issuing Bay State CAP benefits the month after the redetermination information is received"), .review, 62820⟩
]
def art4937p4 : Array Rule := #[
  -- (2) If an SSI case is not scheduled to be redetermined during the Bay State CAP certification period, DTA will mail out a redetermination package 45 days before the end of the certification period with a notice informing the household that benefits are due to end unless the household reapplies.
  ⟨.procedure, "DTA", (.fact "If an SSI case is not scheduled to be redetermined during the Bay State CAP certification period"), (.fact "unless the household reapplies"), "mail out a redetermination package 45 days before the end of the certification period with a notice informing the household that benefits are due to end", [], (.fact "mail out a redetermination package 45 days before the end of the certification period with a notice informing the household that benefits are due to end"), .review, 62821⟩,
  -- DTA will process the redetermination forms.
  ⟨.procedure, "DTA", .yes, .no, "process the redetermination forms", [], (.fact "process the redetermination forms"), .review, 62822⟩,
  -- Any obligation attributed to SSA in 106 CMR 366.910(J)(2) is included for informational purposes only.
  ⟨.statement, "", .yes, .no, "Any obligation attributed to SSA in 106 CMR 366.910(J)(2) is included for informational purposes only.", [], (.fact "Any obligation attributed to SSA in 106 CMR 366.910(J)(2) is included for informational purposes only."), .nonoperative, 62823⟩,
  -- Appeal rights regarding SSI eligibility or benefit level must be pursued through SSA.
  ⟨.duty, "Appeal rights regarding SSI eligibility or benefit level", .yes, .no, "be pursued through SSA", [], (.fact "be pursued through SSA"), .review, 62824⟩,
  -- Appeal rights regarding Bay State CAP eligibility or benefit level must be pursued through DTA.
  ⟨.duty, "Appeal rights regarding Bay State CAP eligibility or benefit level", .yes, .no, "be pursued through DTA", [], (.fact "be pursued through DTA"), .review, 62825⟩
]
def art4937 : Article := ⟨4937,"106 CMR 366.910",((art4937p0 ++ art4937p1) ++ (art4937p2 ++ (art4937p3 ++ art4937p4)))⟩

-- 106 CMR 366.920 https://www.mass.gov/regulations/106-CMR-36600-supplemental-nutrition-assistance-program-additional-certification-functions
def art4938p0 : Array Rule := #[
  -- In accordance with 7 USC 2020(i) and SSA policy, SSA will take a regular SNAP application for pure SSI households who do not meet the Bay State CAP criteria or who meet Bay State CAP criteria but are subject to a disability determination that will take longer than 30 days to process.
  ⟨.procedure, "In accordance with 7 USC 2020(i) and SSA policy, SSA", (.fact "subject to a disability determination that will take longer than 30 days to process"), .no, "take a regular SNAP application for pure SSI households who do not meet the Bay State CAP criteria or who meet Bay State CAP criteria but are", [], (.fact "take a regular SNAP application for pure SSI households who do not meet the Bay State CAP criteria or who meet Bay State CAP criteria but are"), .review, 62826⟩,
  -- The SSA claims representative will also screen for expedited service.
  ⟨.procedure, "The SSA claims representative", .yes, .no, "also screen for expedited service", [], (.fact "also screen for expedited service"), .review, 62827⟩,
  -- SSI applicants/recipients who qualify for expedited service may complete a SNAP application at SSA, the Department or online for regular SNAP benefits.
  ⟨.permission, "SSI applicants/recipients", (.fact "who qualify for expedited service"), .no, "complete a SNAP application at SSA, the Department or online for regular SNAP benefits", [], (.fact "complete a SNAP application at SSA, the Department or online for regular SNAP benefits"), .review, 62828⟩,
  -- Any obligation attributed to SSA in 106 CMR 366.920 is included for informational purposes only.
  ⟨.statement, "", .yes, .no, "Any obligation attributed to SSA in 106 CMR 366.920 is included for informational purposes only.", [], (.fact "Any obligation attributed to SSA in 106 CMR 366.920 is included for informational purposes only."), .nonoperative, 62829⟩,
  -- Appeal rights regarding SSI eligibility or benefit level must be pursued through SSA.
  ⟨.duty, "Appeal rights regarding SSI eligibility or benefit level", .yes, .no, "be pursued through SSA", [], (.fact "be pursued through SSA"), .review, 62830⟩,
  -- The following procedures shall apply for regular SSI/SNAP households served by the Department.
  ⟨.construction, "The following procedures", .yes, .no, "apply for regular SSI/SNAP households served by the Department", [], (.fact "apply for regular SSI/SNAP households served by the Department"), .review, 62831⟩,
  -- (A) Filing an Application. Assistance in completing SNAP applications will be available at SSA or the Department.
  ⟨.procedure, "Filing an Application. Assistance in completing SNAP applications", .yes, .no, "be available at SSA or the Department", [], (.fact "be available at SSA or the Department"), .review, 62832⟩,
  -- (B) Date of Application. If the application is filed at an SSA office, then the date of application shall be the date the identifiable SNAP application is faxed by SSA to the appropriate Transitional Assistance Office (TAO).
  ⟨.construction, "Date of Application. then the date of application", (.fact "If the application is filed at an SSA office"), .no, "be the date the identifiable SNAP application is faxed by SSA to the appropriate Transitional Assistance Office (TAO)", [], (.fact "be the date the identifiable SNAP application is faxed by SSA to the appropriate Transitional Assistance Office (TAO)"), .review, 62833⟩,
  -- 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE If an application is filed at a TAO or online, the date of application shall be the date the identifiable SNAP application is received by the Department through the online application, the DTA Document Processing Center or at a Department local office.
  ⟨.construction, "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE the date of application", (.fact "If an application is filed at a TAO or online"), .no, "be the date the identifiable SNAP application is received by the Department through the online application, the DTA Document Processing Center or at a Department local office", [], (.fact "be the date the identifiable SNAP application is received by the Department through the online application, the DTA Document Processing Center or at a Department local office"), .review, 62834⟩,
  -- (See 106 CMR 361.120: Date of Application.)
  ⟨.statement, "", .yes, .no, "(See 106 CMR 361.120: Date of Application.)", [], (.fact "(See 106 CMR 361.120: Date of Application.)"), .nonoperative, 62835⟩,
  -- (C) Interviewing Households. At initial certification, if a pure SSI household files an application at an SSA office that is then forwarded to the Department, the households shall not be required to see a Department representative or be subject to an additional interview, in accordance with 106 CMR 361.190: Handling Applications for Pure SSI Households.
  ⟨.ban, "Interviewing Households. At initial certification, the households", (.both (.fact "if a pure SSI household files an application at an SSA office that is then forwarded to the Department") (.fact "subject to an additional interview, in accordance with 106 CMR 361.190: Handling Applications for Pure SSI Households")), .no, "be required to see a Department representative or be", [], (.fact "be required to see a Department representative or be"), .review, 62836⟩,
  -- At initial certification and recertification, if the application is filed at a TAO or online, the household must have a face-to-face or telephone interview, in accordance with 106 CMR 361.500: Interviewing Households.
  ⟨.duty, "At initial certification and recertification, the household", (.fact "if the application is filed at a TAO or online"), .no, "have a face-to-face or telephone interview, in accordance with 106 CMR 361.500: Interviewing Households", [], (.fact "have a face-to-face or telephone interview, in accordance with 106 CMR 361.500: Interviewing Households"), .review, 62837⟩,
  -- (D) Verification at Initial Certification.
  ⟨.statement, "", .yes, .no, "(D) Verification at Initial Certification.", [], (.fact "(D) Verification at Initial Certification."), .nonoperative, 62838⟩,
  -- (1) If the application is filed at an SSA office, SSA will indicate what required verifications are on file at the SSA office.
  ⟨.procedure, "", (.fact "If the application"), .no, "an SSA office, SSA will indicate what required verifications are on file at the SSA office", [], (.fact "an SSA office, SSA will indicate what required verifications are on file at the SSA office"), .review, 62839⟩,
  -- Unless the application is incomplete, mandatory verification is missing, or certain information on the application is questionable, no other verification shall be requested.
  ⟨.duty, "mandatory verification is missing, or certain information on the application is questionable, no other verification", .yes, (.fact "Unless the application is incomplete"), "be requested", [], (.fact "be requested"), .review, 62840⟩,
  -- (2) If an application is filed at a TAO, available SDX data will be used to verify the assets, identity, residency, social security number and unearned income of the SSI recipient.
  ⟨.procedure, "", (.fact "If an application"), .no, "a TAO, available SDX data will be used to verify the assets, identity, residency, social security number and unearned income of the SSI recipient", [], (.fact "a TAO, available SDX data will be used to verify the assets, identity, residency, social security number and unearned income of the SSI recipient"), .review, 62841⟩,
  -- Additional verification of these eligibility factors will be required only if the information supplied by the SSI recipient contradicts SDX data.
  ⟨.procedure, "Additional verification of these eligibility factors", (.fact "only if the information supplied by the SSI recipient contradicts SDX data"), .no, "be required", [], (.fact "be required"), .review, 62842⟩,
  -- (3) Deductible expenses claimed by the applicant shall be verified in accordance with Department requirements.
  ⟨.duty, "Deductible expenses claimed by the applicant", .yes, .no, "be verified in accordance with Department requirements", [], (.fact "be verified in accordance with Department requirements"), .review, 62843⟩,
  -- (4) Noncitizen Status. Noncitizen Status will be verified through SDX.
  ⟨.procedure, "Noncitizen Status. Noncitizen Status", .yes, .no, "be verified through SDX", [], (.fact "be verified through SDX"), .review, 62844⟩,
  -- The applicant must meet an eligible noncitizen status in accordance with 106 CMR 362.220(B).
  ⟨.duty, "The applicant", .yes, .no, "meet an eligible noncitizen status in accordance with 106 CMR 362.220(B)", [], (.fact "meet an eligible noncitizen status in accordance with 106 CMR 362.220(B)"), .review, 62845⟩,
  -- The applicant will be denied if the noncitizen status on SDX is an ineligible status.
  ⟨.procedure, "The applicant", (.fact "if the noncitizen status on SDX is an ineligible status"), .no, "be denied", [], (.fact "be denied"), .review, 62846⟩,
  -- Additional verification of noncitizen status will be required if the SDX information is questionable.
  ⟨.procedure, "Additional verification of noncitizen status", (.fact "if the SDX information is questionable"), .no, "be required", [], (.fact "be required"), .review, 62847⟩,
  -- (5) Anticipating Income. At application or recertification, income listed on the SDX file shall be treated as the income anticipated to be received during the certification period.
  ⟨.duty, "Anticipating Income. At application or recertification, income listed on the SDX file", .yes, .no, "be treated as the income anticipated to be received during the certification period", [], (.fact "be treated as the income anticipated to be received during the certification period"), .review, 62848⟩,
  -- (6) Certification Periods. These households may be certified for up to 24 months.
  ⟨.permission, "Certification Periods. These households", .yes, .no, "be certified for up to 24 months", [], (.fact "be certified for up to 24 months"), .review, 62849⟩
]
def art4938p1 : Array Rule := #[
  -- The recertification will be conducted by mail with telephone follow-up, if necessary.
  ⟨.procedure, "The recertification", (.fact "if necessary"), .no, "be conducted by mail with telephone follow-up", [], (.fact "be conducted by mail with telephone follow-up"), .review, 62850⟩,
  -- Unemployable SSI households with stable income will be assigned certification periods of not less than six months.
  ⟨.procedure, "Unemployable SSI households with stable income", .yes, .no, "be assigned certification periods of not less than six months", [⟨"not less than six months",.ge,6,1,"month"⟩], (.fact "be assigned certification periods of not less than six months"), .review, 62851⟩,
  -- If all household members are elderly or disabled, the household can be assigned a certification period of up to 24 months.
  ⟨.statement, "", .yes, .no, "If all household members are elderly or disabled, the household can be assigned a certification period of up to 24 months.", [], (.fact "If all household members are elderly or disabled, the household can be assigned a certification period of up to 24 months."), .nonoperative, 62852⟩,
  -- (7) Asset Eligibility Initial Certification.
  ⟨.statement, "", .yes, .no, "(7) Asset Eligibility Initial Certification.", [], (.fact "(7) Asset Eligibility Initial Certification."), .nonoperative, 62853⟩,
  -- SSI recipients shall be regarded as asset eligible at initial certification.
  ⟨.duty, "SSI recipients", .yes, .no, "be regarded as asset eligible at initial certification", [], (.fact "be regarded as asset eligible at initial certification"), .review, 62854⟩,
  -- (8) Documentary Evidence. SDX data serves as documentary evidence of the income, assets, identity, residency, social security number, and noncitizen status of the SSI recipient.
  ⟨.statement, "", .yes, .no, "(8) Documentary Evidence. SDX data serves as documentary evidence of the income, assets, identity, residency, social security number, and noncitizen status of the SSI recipient.", [], (.fact "(8) Documentary Evidence. SDX data serves as documentary evidence of the income, assets, identity, residency, social security number, and noncitizen status of the SSI recipient."), .nonoperative, 62855⟩,
  -- REGULATORY AUTHORITY 106 CMR 366.000: M.G.L. c. 18, § 10.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 106 CMR 366.000: M.G.L. c. 18, § 10.", [], (.fact "REGULATORY AUTHORITY 106 CMR 366.000: M.G.L. c. 18, § 10."), .nonoperative, 62856⟩
]
def art4938 : Article := ⟨4938,"106 CMR 366.920",(art4938p0 ++ art4938p1)⟩

-- 106 CMR 367.025 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4939p0 : Array Rule := #[
  -- The Department shall provide a fair hearing to any household that is dissatisfied with any Department action or inaction that affects participation in the Supplemental Nutrition Assistance Program.
  ⟨.duty, "The Department", .yes, .no, "provide a fair hearing to any household that is dissatisfied with any Department action or inaction that affects participation in the Supplemental Nutrition Assistance Program", [], (.fact "provide a fair hearing to any household that is dissatisfied with any Department action or inaction that affects participation in the Supplemental Nutrition Assistance Program"), .review, 62857⟩,
  -- (MA REG. # 1329, Dated 12-30-16) 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE
  ⟨.statement, "", .yes, .no, "(MA REG. # 1329, Dated 12-30-16) 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE", [], (.fact "(MA REG. # 1329, Dated 12-30-16) 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE"), .nonoperative, 62858⟩
]
def art4939 : Article := ⟨4939,"106 CMR 367.025",art4939p0⟩

-- 106 CMR 367.050 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4940p0 : Array Rule := #[
  -- At the time of application, each household shall be informed in writing of its right to a hearing, how to request a hearing, that its case may be presented by a household member or an authorized representative, such as a legal counsel, a relative, a friend or other spokesperson, and that the household may bring an interpreter to the hearing.
  ⟨.duty, "At the time of application, each household", .yes, .no, "be informed in writing of its right to a hearing, how to request a hearing, that its case may be presented by a household member or an authorized representative, such as a legal counsel, a relative, a friend or other spokesperson, and that the household may bring an interpreter to the hearing", [], (.fact "be informed in writing of its right to a hearing, how to request a hearing, that its case may be presented by a household member or an authorized representative, such as a legal counsel, a relative, a friend or other spokesperson, and that the household may bring an interpreter to the hearing"), .review, 62859⟩,
  -- Each household shall also be informed that in cases in which the head of the household is not fluent in English, the Department will provide an interpreter if the household requests one at least one week before the hearing and that the hearing may be postponed for this purpose.
  ⟨.duty, "Each household", (.fact "if the household requests one at least one week before the hearing and that the hearing may be postponed for this purpose"), .no, "also be informed that in cases in which the head of the household is not fluent in English, the Department will provide an interpreter", [⟨"at least one week",.ge,1,1,"week"⟩], (.fact "also be informed that in cases in which the head of the household is not fluent in English, the Department will provide an interpreter"), .review, 62860⟩,
  -- Any time the household expresses to the Department that it disagrees with a Department action, it shall be reminded of the right to request a fair hearing.
  ⟨.duty, "Any time the household expresses to the Department", (.fact "that it disagrees with a Department action, it"), .no, "be reminded of the right to request a fair hearing", [], (.fact "be reminded of the right to request a fair hearing"), .review, 62861⟩,
  -- If there is an individual or organization available that provides free legal representation, the household shall also be informed of the availability of that service.
  ⟨.duty, "the household", (.fact "If there is an individual or organization available that provides free legal representation"), .no, "also be informed of the availability of that service", [], (.fact "also be informed of the availability of that service"), .review, 62862⟩,
  -- A copy of the hearing procedures shall be made available to any interested party upon request.
  ⟨.duty, "A copy of the hearing procedures", (.fact "upon request"), .no, "be made available to any interested party", [], (.fact "be made available to any interested party"), .review, 62863⟩
]
def art4940 : Article := ⟨4940,"106 CMR 367.050",art4940p0⟩

-- 106 CMR 367.075 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4941p0 : Array Rule := #[
  -- The Department may respond to a series of individual requests for hearings by conducting a single group hearing.
  ⟨.permission, "The Department", .yes, .no, "respond to a series of individual requests for hearings by conducting a single group hearing", [], (.fact "respond to a series of individual requests for hearings by conducting a single group hearing"), .draft, 62864⟩,
  -- The Department may consolidate only cases where the sole issue is one of state and/or federal law, regulations or policy and when individual issues of fact are not disputed.
  ⟨.permission, "The Department", (.both (.fact "where the sole issue is one of state and/or federal law, regulations or policy") (.fact "when individual issues of fact are not disputed")), .no, "consolidate only cases", [], (.fact "consolidate only cases"), .review, 62865⟩,
  -- In all group hearings, the regulations governing individual hearings shall be followed.
  ⟨.duty, "In all group hearings, the regulations governing individual hearings", .yes, .no, "be followed", [], (.fact "be followed"), .review, 62866⟩,
  -- Each individual household shall be permitted to present its own case or have the case presented by a representative.
  ⟨.duty, "Each individual household", .yes, .no, "be permitted to present its own case or have the case presented by a representative", [], (.fact "be permitted to present its own case or have the case presented by a representative"), .review, 62867⟩
]
def art4941 : Article := ⟨4941,"106 CMR 367.075",art4941p0⟩

-- 106 CMR 367.100 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4942p0 : Array Rule := #[
  -- A household shall be allowed to request a hearing on any action by the Department, or on loss of benefits which occurred in the prior 90 days.
  ⟨.duty, "A household", .yes, .no, "be allowed to request a hearing on any action by the Department, or on loss of benefits which occurred in the prior 90 days", [], (.fact "be allowed to request a hearing on any action by the Department, or on loss of benefits which occurred in the prior 90 days"), .review, 62868⟩,
  -- Action by the Department includes a denial of a request for restoration of any benefits lost more than 90 days but less than one year prior to the request.
  ⟨.inclusion, "Action by the Department", .yes, .no, "a denial of a request for restoration of any benefits lost more than 90 days but less than one year prior to the request", [⟨"more than 90 days",.gt,90,1,"day"⟩, ⟨"less than one year",.lt,1,1,"year"⟩], (.fact "a denial of a request for restoration of any benefits lost more than 90 days but less than one year prior to the request"), .review, 62869⟩,
  -- In addition, at any time within a certification period a household may request a fair hearing to dispute its current level of benefits.
  ⟨.permission, "In addition, at any time within a certification period a household", .yes, .no, "request a fair hearing to dispute its current level of benefits", [], (.fact "request a fair hearing to dispute its current level of benefits"), .draft, 62870⟩
]
def art4942 : Article := ⟨4942,"106 CMR 367.100",art4942p0⟩

-- 106 CMR 367.125 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4943p0 : Array Rule := #[
  -- A request for a hearing is defined as a clear expression, oral or written, by the household or its representative to the effect that it wishes to appeal a decision or that an opportunity to present its case to a higher authority is desired.
  ⟨.definition, "A request for a hearing", .yes, .no, "a clear expression, oral or written, by the household or its representative to the effect that it wishes to appeal a decision or that an opportunity to present its case to a higher authority is desired", [], (.fact "a clear expression, oral or written, by the household or its representative to the effect that it wishes to appeal a decision or that an opportunity to present its case to a higher authority is desired"), .review, 62871⟩,
  -- If it is unclear from the household request what action it wishes to appeal, the Department may ask that the household clarify its request.
  ⟨.permission, "the Department", (.fact "If it is unclear from the household request what action it wishes to appeal"), .no, "ask that the household clarify its request", [], (.fact "ask that the household clarify its request"), .draft, 62872⟩,
  -- The freedom to make a request for a hearing shall not be limited or interfered with in any way.
  ⟨.ban, "The freedom to make a request for a hearing", .yes, .no, "be limited or interfered with in any way", [], (.fact "be limited or interfered with in any way"), .review, 62873⟩
]
def art4943 : Article := ⟨4943,"106 CMR 367.125",art4943p0⟩

-- 106 CMR 367.150 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4944p0 : Array Rule := #[
  -- In response to a client request, the Department shall:
  ⟨.duty, "In response to a client request, the Department", .yes, .no, "In response to a client request, the Department shall:", [], (.fact "In response to a client request, the Department shall:"), .review, 62874⟩,
  -- (A) assist the household in filing an appeal.
  ⟨.statement, "", .yes, .no, "(A) assist the household in filing an appeal.", [], (.fact "(A) assist the household in filing an appeal."), .nonoperative, 62875⟩,
  -- If a household makes an oral request for a hearing, the case manager will provide the household with an appeal form and help completing the form, if requested;
  ⟨.procedure, "the case manager", (.both (.fact "If a household makes an oral request for a hearing") (.fact "if requested")), .no, "provide the household with an appeal form and help completing the form", [], (.fact "provide the household with an appeal form and help completing the form"), .review, 62876⟩,
  -- (B) advise the household of any available legal services which can provide representation at the hearing;
  ⟨.statement, "", .yes, .no, "(B) advise the household of any available legal services which can provide representation at the hearing;", [], (.fact "(B) advise the household of any available legal services which can provide representation at the hearing;"), .nonoperative, 62877⟩,
  -- (C) make available a free copy of materials necessary for a household or its representative to determine whether to file an appeal or to prepare for the hearing;
  ⟨.statement, "", .yes, .no, "(C) make available a free copy of materials necessary for a household or its representative to determine whether to file an appeal or to prepare for the hearing;", [], (.fact "(C) make available a free copy of materials necessary for a household or its representative to determine whether to file an appeal or to prepare for the hearing;"), .nonoperative, 62878⟩,
  -- (D) provide an interpreter to explain the hearing procedures.
  ⟨.statement, "", .yes, .no, "(D) provide an interpreter to explain the hearing procedures.", [], (.fact "(D) provide an interpreter to explain the hearing procedures."), .nonoperative, 62879⟩,
  -- This includes explaining the right to an interpreter at the hearing, the procedures for requesting an interpreter.
  ⟨.inclusion, "This", .yes, .no, "explaining the right to an interpreter at the hearing, the procedures for requesting an interpreter", [], (.fact "explaining the right to an interpreter at the hearing, the procedures for requesting an interpreter"), .review, 62880⟩,
  -- The Department is required to provide bilingual staff or interpreters in accordance with FNS regulations;
  ⟨.duty, "The Department", .yes, .no, "provide bilingual staff or interpreters in accordance with FNS regulations", [], (.fact "provide bilingual staff or interpreters in accordance with FNS regulations"), .review, 62881⟩,
  -- (E) provide an interpreter at the hearing for an appellant who is not fluent in English if the appellant requests an interpreter at least one week before the hearing is scheduled or rescheduled;
  ⟨.statement, "", .yes, .no, "(E) provide an interpreter at the hearing for an appellant who is not fluent in English if the appellant requests an interpreter at least one week before the hearing is scheduled or rescheduled;", [⟨"at least one week",.ge,1,1,"week"⟩], (.fact "(E) provide an interpreter at the hearing for an appellant who is not fluent in English if the appellant requests an interpreter at least one week before the hearing is scheduled or rescheduled;"), .nonoperative, 62882⟩,
  -- and (F) provide any interested party with a copy of the rules of procedures governing Fair Hearings.
  ⟨.statement, "", .yes, .no, "and (F) provide any interested party with a copy of the rules of procedures governing Fair Hearings.", [], (.fact "and (F) provide any interested party with a copy of the rules of procedures governing Fair Hearings."), .nonoperative, 62883⟩,
  -- 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE
  ⟨.statement, "", .yes, .no, "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE", [], (.fact "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE"), .nonoperative, 62884⟩
]
def art4944 : Article := ⟨4944,"106 CMR 367.150",art4944p0⟩

-- 106 CMR 367.175 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4945p0 : Array Rule := #[
  -- The Division of Hearings shall deny or dismiss a request for a hearing when:
  ⟨.duty, "The Division of Hearings", (.fact "when"), .no, "deny or dismiss a request for a hearing", [], (.fact "deny or dismiss a request for a hearing"), .review, 62885⟩,
  -- (A) the request is not received within the time frame provided in 106 CMR 367.100;
  ⟨.statement, "", .yes, .no, "(A) the request is not received within the time frame provided in 106 CMR 367.100;", [], (.fact "(A) the request is not received within the time frame provided in 106 CMR 367.100;"), .nonoperative, 62886⟩,
  -- (B) the request is withdrawn either orally or in writing by the household or its representative.
  ⟨.statement, "", .yes, .no, "(B) the request is withdrawn either orally or in writing by the household or its representative.", [], (.fact "(B) the request is withdrawn either orally or in writing by the household or its representative."), .nonoperative, 62887⟩,
  -- If an appellant orally withdraws an appeal, the Department will follow the procedures provided in 7 CFR § 273.15(j)(2);
  ⟨.procedure, "the Department", (.fact "If an appellant orally withdraws an appeal"), .no, "follow the procedures provided in 7 CFR § 273.15(j)(2)", [], (.fact "follow the procedures provided in 7 CFR § 273.15(j)(2)"), .review, 62888⟩,
  -- or (C) the household or its representative fails, without good cause, to appear at the scheduled hearing.
  ⟨.statement, "", .yes, .no, "or (C) the household or its representative fails, without good cause, to appear at the scheduled hearing.", [], (.fact "or (C) the household or its representative fails, without good cause, to appear at the scheduled hearing."), .nonoperative, 62889⟩
]
def art4945 : Article := ⟨4945,"106 CMR 367.175",art4945p0⟩

-- 106 CMR 367.200 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4946p0 : Array Rule := #[
  -- The household may request, and is entitled to receive, a postponement of the scheduled hearing.
  ⟨.permission, "The household", .yes, .no, "request, and is entitled to receive, a postponement of the scheduled hearing", [], (.fact "request, and is entitled to receive, a postponement of the scheduled hearing"), .review, 62890⟩,
  -- The postponement shall not exceed 30 days and the time limit for action on the decision (as provided in 106 CMR 367.450) may be extended for as many days as the hearing is postponed.
  ⟨.ban, "The postponement", .yes, .no, "exceed 30 days and the time limit for action on the decision (as provided in 106 CMR 367.450) may be extended for as many days as the hearing is postponed", [⟨"shall not exceed 30 days",.le,30,1,"day"⟩], (.fact "exceed 30 days and the time limit for action on the decision (as provided in 106 CMR 367.450) may be extended for as many days as the hearing is postponed"), .review, 62891⟩,
  -- For example, if a hearing is postponed by the household for ten days, notification of the hearing decision will be required within 70 days from the date of the request for a hearing.
  ⟨.procedure, "For example, notification of the hearing decision", (.fact "if a hearing is postponed by the household for ten days"), .no, "be required within 70 days from the date of the request for a hearing", [⟨"within 70 days",.le,70,1,"day"⟩], (.fact "be required within 70 days from the date of the request for a hearing"), .review, 62892⟩
]
def art4946 : Article := ⟨4946,"106 CMR 367.200",art4946p0⟩

-- 106 CMR 367.225 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4947p0 : Array Rule := #[
  -- (A) The Department shall offer agency conferences to households who wish to dispute a denial of expedited service or any adverse action taken by the Department.
  ⟨.duty, "The Department", .yes, .no, "offer agency conferences to households who wish to dispute a denial of expedited service or any adverse action taken by the Department", [], (.fact "offer agency conferences to households who wish to dispute a denial of expedited service or any adverse action taken by the Department"), .review, 62893⟩,
  -- The Department shall advise households that use of an agency conference is optional and that it shall in no way delay or replace the fair hearing process.
  ⟨.duty, "The Department", .yes, .no, "advise households that use of an agency conference is optional and that it shall in no way delay or replace the fair hearing process", [], (.fact "advise households that use of an agency conference is optional and that it shall in no way delay or replace the fair hearing process"), .review, 62894⟩,
  -- The agency conference shall be attended by an eligibility supervisor and/or the local office director or designee, and by the household and/or its representative.
  ⟨.duty, "The agency conference", .yes, .no, "be attended by an eligibility supervisor and/or the local office director or designee, and by the household and/or its representative", [], (.fact "be attended by an eligibility supervisor and/or the local office director or designee, and by the household and/or its representative"), .review, 62895⟩,
  -- Failure of the client to attend the agency conference shall not be cause to reduce or terminate benefits.
  ⟨.ban, "Failure of the client to attend the agency conference", .yes, .no, "be cause to reduce or terminate benefits", [], (.fact "be cause to reduce or terminate benefits"), .review, 62896⟩,
  -- An agency conference may lead to an informal resolution of the dispute.
  ⟨.permission, "An agency conference", .yes, .no, "lead to an informal resolution of the dispute", [], (.fact "lead to an informal resolution of the dispute"), .draft, 62897⟩,
  -- However, a fair hearing must be held unless the household withdraws its appeal orally or in writing.
  ⟨.duty, "However, a fair hearing", .yes, (.fact "unless the household withdraws its appeal orally or in writing"), "be held", [], (.fact "be held"), .review, 62898⟩,
  -- (B) An agency conference for households disputing a denial of expedited service shall be scheduled within two working days, unless the household requests that it be scheduled later.
  ⟨.duty, "An agency conference for households disputing a denial of expedited service", .yes, (.fact "unless the household requests that it be scheduled later"), "be scheduled within two working days", [⟨"within two working days",.le,2,1,"working day"⟩], (.both (.fact "be scheduled") (.quantity "elapsed | within two working days" ⟨"within two working days",.le,2,1,"working day"⟩)), .review, 62899⟩
]
def art4947 : Article := ⟨4947,"106 CMR 367.225",art4947p0⟩

-- 106 CMR 367.250 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4948p0 : Array Rule := #[
  -- The Department shall expedite hearing requests from households who plan to move from Massachusetts before the hearing decision would normally be reached.
  ⟨.duty, "The Department", .yes, .no, "expedite hearing requests from households who plan to move from Massachusetts before the hearing decision would normally be reached", [], (.fact "expedite hearing requests from households who plan to move from Massachusetts before the hearing decision would normally be reached"), .draft, 62900⟩,
  -- Hearing requests from these households shall be processed faster than others if necessary to enable them to receive a decision and a restoration of benefits, if the decision is in their favor, before they leave the area.
  ⟨.duty, "Hearing requests from these households", (.fact "if necessary to enable them to receive a decision and a restoration of benefits, if the decision is in their favor, before they leave the area"), .no, "be processed faster than others", [], (.fact "be processed faster than others"), .review, 62901⟩
]
def art4948 : Article := ⟨4948,"106 CMR 367.250",art4948p0⟩

-- 106 CMR 367.275 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4949p0 : Array Rule := #[
  -- If a household requests a fair hearing within the period provided in 106 CMR 343.250: Continuation of Benefits Pending Appeal, and its certification period has not expired, the household's participation in the program shall continue on the basis authorized immediately before the Notice of Adverse Action unless the household specifically waives continuation of benefits.
  ⟨.duty, "and its certification period has not expired, the household's participation in the program", (.fact "If a household requests a fair hearing within the period provided in 106 CMR 343.250: Continuation of Benefits Pending Appeal"), (.fact "unless the household specifically waives continuation of benefits"), "continue on the basis authorized immediately before the Notice of Adverse Action", [], (.fact "continue on the basis authorized immediately before the Notice of Adverse Action"), .review, 62902⟩,
  -- The appeal form shall contain space for the household to indicate whether or not continued benefits are requested.
  ⟨.duty, "The appeal form", .yes, .no, "contain space for the household to indicate whether or not continued benefits are requested", [], (.fact "contain space for the household to indicate whether or not continued benefits are requested"), .review, 62903⟩,
  -- If the form does not positively indicate that the household has waived continuation of benefits, the Department shall assume that such continuation is desired and the benefits shall be issued accordingly.
  ⟨.duty, "the Department", (.fact "If the form does not positively indicate that the household has waived continuation of benefits"), .no, "assume that such continuation is desired and the benefits shall be issued accordingly", [], (.fact "assume that such continuation is desired and the benefits shall be issued accordingly"), .review, 62904⟩,
  -- If the Department action is upheld by the hearing decision, a claim against the household shall be established for all overissuances.
  ⟨.duty, "a claim against the household", (.fact "If the Department action is upheld by the hearing decision"), .no, "be established for all overissuances", [], (.fact "be established for all overissuances"), .review, 62905⟩,
  -- If a hearing request is not made within the time period provided in 106 CMR 343.250, benefits shall be reduced or terminated as provided in the notice.
  ⟨.duty, "benefits", (.fact "If a hearing request is not made within the time period provided in 106 CMR 343.250"), .no, "be reduced or terminated as provided in the notice", [], (.fact "be reduced or terminated as provided in the notice"), .review, 62906⟩,
  -- However, if the household establishes that its failure to make a timely request was for good cause, as defined by 106 CMR 343.320(D)(1) and
  ⟨.purpose, "However", (.fact "if the household"), .no, "that its failure to make a timely request was for good cause, as defined by 106 CMR 343.320(D)(1) and", [], (.fact "that its failure to make a timely request was for good cause, as defined by 106 CMR 343.320(D)(1) and"), .review, 62907⟩,
  -- (2), the Department shall reinstate the benefits to the prior level until a decision is made.
  ⟨.duty, "the Department", .yes, .no, "reinstate the benefits to the prior level until a decision is made", [], (.fact "reinstate the benefits to the prior level until a decision is made"), .draft, 62908⟩,
  -- When benefits are reduced or terminated due to a mass change, participation at the prior level shall be reinstated only if the issue being contested is that SNAP eligibility or benefits were improperly calculated or that federal law or regulations are being misapplied or misinterpreted by the Department.
  ⟨.duty, "participation at the prior level", (.both (.fact "When benefits are reduced or terminated due to a mass change") (.fact "only if the issue being contested is that SNAP eligibility or benefits were improperly calculated or that federal law or regulations are being misapplied or misinterpreted by the Department")), .no, "be reinstated", [], (.fact "be reinstated"), .review, 62909⟩,
  -- 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE
  ⟨.statement, "", .yes, .no, "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE", [], (.fact "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE"), .nonoperative, 62910⟩
]
def art4949 : Article := ⟨4949,"106 CMR 367.275",art4949p0⟩

-- 106 CMR 367.300 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4950p0 : Array Rule := #[
  -- Once continued or reinstated, benefits shall not be reduced or terminated before the official hearing decision is issued, unless one of the following occurs:
  ⟨.ban, "Once continued or reinstated, benefits", .yes, (.fact "unless one of the following occurs"), "be reduced or terminated before the official hearing decision is issued", [], (.fact "be reduced or terminated before the official hearing decision is issued"), .review, 62911⟩,
  -- (A) Issue of Federal Law or Regulation.
  ⟨.statement, "", .yes, .no, "(A) Issue of Federal Law or Regulation.", [], (.fact "(A) Issue of Federal Law or Regulation."), .nonoperative, 62912⟩,
  -- The hearing official makes a preliminary determination, in writing at the hearing, that the only issue is one of federal law or regulation and that the household claim that the Department improperly calculated the benefits or misinterpreted or misapplied such law or regulation is invalid;
  ⟨.statement, "", .yes, .no, "The hearing official makes a preliminary determination, in writing at the hearing, that the only issue is one of federal law or regulation and that the household claim that the Department improperly calculated the benefits or misinterpreted or misapplied such law or regulation is invalid;", [], (.fact "The hearing official makes a preliminary determination, in writing at the hearing, that the only issue is one of federal law or regulation and that the household claim that the Department improperly calculated the benefits or misinterpreted or misapplied such law or regulation is invalid;"), .nonoperative, 62913⟩,
  -- (B) Change in Household Eligibility or Benefit Level.
  ⟨.statement, "", .yes, .no, "(B) Change in Household Eligibility or Benefit Level.", [], (.fact "(B) Change in Household Eligibility or Benefit Level."), .nonoperative, 62914⟩,
  -- A change affecting the household's eligibility or benefit amount occurs while the hearing decision is pending and the household fails to request a hearing after the subsequent Notice of Adverse Action;
  ⟨.statement, "", .yes, .no, "A change affecting the household's eligibility or benefit amount occurs while the hearing decision is pending and the household fails to request a hearing after the subsequent Notice of Adverse Action;", [], (.fact "A change affecting the household's eligibility or benefit amount occurs while the hearing decision is pending and the household fails to request a hearing after the subsequent Notice of Adverse Action;"), .nonoperative, 62915⟩,
  -- (C) Mass Change. A mass change affecting the household's eligibility or basis of issuance occurs while the hearing decision is pending;
  ⟨.statement, "", .yes, .no, "(C) Mass Change. A mass change affecting the household's eligibility or basis of issuance occurs while the hearing decision is pending;", [], (.fact "(C) Mass Change. A mass change affecting the household's eligibility or basis of issuance occurs while the hearing decision is pending;"), .nonoperative, 62916⟩,
  -- or (D) Certification Period Expires.
  ⟨.statement, "", .yes, .no, "or (D) Certification Period Expires.", [], (.fact "or (D) Certification Period Expires."), .nonoperative, 62917⟩,
  -- The household's certification period expires.
  ⟨.statement, "", .yes, .no, "The household's certification period expires.", [], (.fact "The household's certification period expires."), .nonoperative, 62918⟩
]
def art4950 : Article := ⟨4950,"106 CMR 367.300",art4950p0⟩

-- 106 CMR 367.325 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4951p0 : Array Rule := #[
  -- The time, date, and place of the hearing shall be arranged so that the hearing is accessible to the household.
  ⟨.duty, "The time, date, and place of the hearing", .yes, .no, "be arranged so that the hearing is accessible to the household", [], (.fact "be arranged so that the hearing is accessible to the household"), .review, 62919⟩,
  -- To allow adequate preparation, advance written notice of the hearing shall be provided to all parties involved at least one week prior to the hearing.
  ⟨.duty, "To allow adequate preparation, advance written notice of the hearing", .yes, .no, "be provided to all parties involved at least one week prior to the hearing", [⟨"at least one week",.ge,1,1,"week"⟩], (.fact "be provided to all parties involved at least one week prior to the hearing"), .review, 62920⟩,
  -- However, the household or its representative may request to expedite the hearing.
  ⟨.permission, "However, the household or its representative", .yes, .no, "request to expedite the hearing", [], (.fact "request to expedite the hearing"), .draft, 62921⟩,
  -- The notice shall include the following:
  ⟨.inclusion, "The notice", .yes, .no, "the following", [], (.fact "the following"), .review, 62922⟩,
  -- (A) Contact Person in the Division of Hearings.
  ⟨.statement, "", .yes, .no, "(A) Contact Person in the Division of Hearings.", [], (.fact "(A) Contact Person in the Division of Hearings."), .nonoperative, 62923⟩,
  -- The name, address, and phone number of the person to notify in the event that it is not possible for the household or its representative to attend the scheduled hearing;
  ⟨.statement, "", .yes, .no, "The name, address, and phone number of the person to notify in the event that it is not possible for the household or its representative to attend the scheduled hearing;", [], (.fact "The name, address, and phone number of the person to notify in the event that it is not possible for the household or its representative to attend the scheduled hearing;"), .nonoperative, 62924⟩,
  -- (B) Dismissal of Appeal for Failure to Appear.
  ⟨.statement, "", .yes, .no, "(B) Dismissal of Appeal for Failure to Appear.", [], (.fact "(B) Dismissal of Appeal for Failure to Appear."), .nonoperative, 62925⟩,
  -- A statement that the Department will dismiss the hearing request if the household or its representative fails to appear for the hearing without good cause;
  ⟨.procedure, "A statement", (.both (.fact "if the household or its representative fails to appear for the hearing without good cause") (.fact "that the Department")), .no, "dismiss the hearing request", [], (.fact "dismiss the hearing request"), .review, 62926⟩,
  -- (C) Fair Hearing Procedures. An explanation of Department hearing procedures and any other information which will provide an understanding of the proceedings and contribute to the effective presentation of the household's case;
  ⟨.procedure, "Fair Hearing Procedures. An explanation of Department hearing procedures and any other information", (.fact "which"), .no, "provide an understanding of the proceedings and contribute to the effective presentation of the household's case", [], (.fact "provide an understanding of the proceedings and contribute to the effective presentation of the household's case"), .review, 62927⟩,
  -- (D) The Right to Examine the Case File.
  ⟨.statement, "", .yes, .no, "(D) The Right to Examine the Case File.", [], (.fact "(D) The Right to Examine the Case File."), .nonoperative, 62928⟩,
  -- A statement that the household or representative may examine the case file prior to the hearing;
  ⟨.permission, "A statement", (.fact "that the household or representative"), .no, "examine the case file prior to the hearing", [], (.fact "examine the case file prior to the hearing"), .review, 62929⟩,
  -- (E) The Right to Request an Interpreter.
  ⟨.statement, "", .yes, .no, "(E) The Right to Request an Interpreter.", [], (.fact "(E) The Right to Request an Interpreter."), .nonoperative, 62930⟩,
  -- A statement, in English, Spanish, and other languages spoken by a significant minority population, emphasizing the importance of understanding what is said at the hearing and of being able to communicate at the hearing, and the right to bring an interpreter or to request a Department-provided interpreter if he or she is not fluent in English;
  ⟨.statement, "", .yes, .no, "A statement, in English, Spanish, and other languages spoken by a significant minority population, emphasizing the importance of understanding what is said at the hearing and of being able to communicate at the hearing, and the right to bring an interpreter or to request a Department-provided interpreter if he or she is not fluent in English;", [], (.fact "A statement, in English, Spanish, and other languages spoken by a significant minority population, emphasizing the importance of understanding what is said at the hearing and of being able to communicate at the hearing, and the right to bring an interpreter or to request a Department-provided interpreter if he or she is not fluent in English;"), .nonoperative, 62931⟩,
  -- and (F) Procedure and Time Limit for Requesting an Interpreter.
  ⟨.statement, "", .yes, .no, "and (F) Procedure and Time Limit for Requesting an Interpreter.", [], (.fact "and (F) Procedure and Time Limit for Requesting an Interpreter."), .nonoperative, 62932⟩,
  -- An explanation of the procedure and time limit for requesting a Department-provided interpreter and of the right to at least one postponement in order to request or bring an interpreter.
  ⟨.statement, "", .yes, .no, "An explanation of the procedure and time limit for requesting a Department-provided interpreter and of the right to at least one postponement in order to request or bring an interpreter.", [], (.fact "An explanation of the procedure and time limit for requesting a Department-provided interpreter and of the right to at least one postponement in order to request or bring an interpreter."), .nonoperative, 62933⟩
]
def art4951 : Article := ⟨4951,"106 CMR 367.325",art4951p0⟩

-- 106 CMR 367.350 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4952p0 : Array Rule := #[
  -- The hearing shall be attended by a representative of the Department and by the household and/or its representative.
  ⟨.duty, "The hearing", .yes, .no, "be attended by a representative of the Department and by the household and/or its representative", [], (.fact "be attended by a representative of the Department and by the household and/or its representative"), .review, 62934⟩,
  -- The hearing may also be attended by friends or relatives of the household if the household so chooses.
  ⟨.permission, "The hearing", (.fact "if the household so chooses"), .no, "also be attended by friends or relatives of the household", [], (.fact "also be attended by friends or relatives of the household"), .review, 62935⟩,
  -- The hearing official shall have the authority to limit the number of persons in attendance at the hearing if space is limited.
  ⟨.duty, "The hearing official", (.fact "if space is limited"), .no, "have the authority to limit the number of persons in attendance at the hearing", [], (.fact "have the authority to limit the number of persons in attendance at the hearing"), .draft, 62936⟩,
  -- 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE
  ⟨.statement, "", .yes, .no, "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE", [], (.fact "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE"), .nonoperative, 62937⟩
]
def art4952 : Article := ⟨4952,"106 CMR 367.350",art4952p0⟩

-- 106 CMR 367.375 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4953p0 : Array Rule := #[
  -- (A) The person designated by the Department to preside over the hearing shall be the hearing official.
  ⟨.construction, "The person designated by the Department to preside over the hearing", .yes, .no, "be the hearing official", [], (.fact "be the hearing official"), .review, 62938⟩,
  -- The hearing official shall be an impartial party who does not have any personal stake or involvement in the case and who was not directly involved in the initial determination of the action which is being contested.
  ⟨.construction, "The hearing official", .yes, .no, "be an impartial party who does not have any personal stake or involvement in the case and who was not directly involved in the initial determination of the action which is being contested", [], (.fact "be an impartial party who does not have any personal stake or involvement in the case and who was not directly involved in the initial determination of the action which is being contested"), .review, 62939⟩,
  -- (B) The hearing official shall have the following powers and duties:
  ⟨.duty, "The hearing official", .yes, .no, "have the following powers and duties", [], (.fact "have the following powers and duties"), .review, 62940⟩,
  -- (1) Administer Oath. The hearing official shall administer oaths;
  ⟨.duty, "Administer Oath. The hearing official", .yes, .no, "administer oaths", [], (.fact "administer oaths"), .review, 62941⟩,
  -- (2) Ensure Consideration of Issues.
  ⟨.statement, "", .yes, .no, "(2) Ensure Consideration of Issues.", [], (.fact "(2) Ensure Consideration of Issues."), .nonoperative, 62942⟩,
  -- The hearing official shall ensure that all relevant issues are considered;
  ⟨.duty, "The hearing official", .yes, .no, "ensure that all relevant issues are considered", [], (.fact "ensure that all relevant issues are considered"), .review, 62943⟩,
  -- (3) Record Evidence. The hearing official shall request, receive and make part of the record all evidence determined necessary to decide the issues being raised;
  ⟨.duty, "Record Evidence. The hearing official", .yes, .no, "request, receive and make part of the record all evidence determined necessary to decide the issues being raised", [], (.fact "request, receive and make part of the record all evidence determined necessary to decide the issues being raised"), .review, 62944⟩,
  -- (4) Regulate the Conduct of the Hearing.
  ⟨.scope, "", .yes, .no, "the Conduct of the Hearing", [], (.fact "the Conduct of the Hearing"), .review, 62945⟩,
  -- The hearing official shall regulate the conduct and course of the hearing consistent with due process to ensure an orderly hearing;
  ⟨.duty, "The hearing official", .yes, .no, "regulate the conduct and course of the hearing consistent with due process to ensure an orderly hearing", [], (.fact "regulate the conduct and course of the hearing consistent with due process to ensure an orderly hearing"), .review, 62946⟩,
  -- (5) Inform Appellants of Right to Interpreter.
  ⟨.statement, "", .yes, .no, "(5) Inform Appellants of Right to Interpreter.", [], (.fact "(5) Inform Appellants of Right to Interpreter."), .nonoperative, 62947⟩,
  -- The hearing official shall inform appellants who are not fluent in English of the right to a full and accurate interpretation by their own interpreter, or by a Department-provided interpreter.
  ⟨.duty, "The hearing official", .yes, .no, "inform appellants who are not fluent in English of the right to a full and accurate interpretation by their own interpreter, or by a Department-provided interpreter", [], (.fact "inform appellants who are not fluent in English of the right to a full and accurate interpretation by their own interpreter, or by a Department-provided interpreter"), .review, 62948⟩,
  -- The hearing official shall conduct the bilingual hearing in accordance with the guidelines found in the Manual for Transitional Assistance Referees.
  ⟨.duty, "The hearing official", .yes, .no, "conduct the bilingual hearing in accordance with the guidelines found in the Manual for Transitional Assistance Referees", [], (.fact "conduct the bilingual hearing in accordance with the guidelines found in the Manual for Transitional Assistance Referees"), .draft, 62949⟩,
  -- The purpose of these guidelines is to enable non-English speaking appellants to understand and to participate in the entire hearing as fully as if the appellant were fluent in English.
  ⟨.purpose, "The", (.fact "if the appellant were fluent in English"), .no, "these guidelines is to enable non-English speaking appellants to understand and to participate in the entire hearing as fully as", [], (.fact "these guidelines is to enable non-English speaking appellants to understand and to participate in the entire hearing as fully as"), .review, 62950⟩,
  -- To achieve this end, all statements made by parties present for the hearing, including questions, answers, and comments of the appellant, hearing official, witnesses, and any other persons participating in the hearing, shall be fully translated into both languages without alteration of such statements, such as by changing from the first person to the third person;
  ⟨.duty, "To achieve this end, all statements made by parties present for the hearing, including questions, answers, and comments of the appellant, hearing official, witnesses, and any other persons participating in the hearing", .yes, .no, "be fully translated into both languages without alteration of such statements, such as by changing from the first person to the third person", [], (.fact "be fully translated into both languages without alteration of such statements, such as by changing from the first person to the third person"), .review, 62951⟩,
  -- (6) Order Medical or Professional Evaluations.
  ⟨.statement, "", .yes, .no, "(6) Order Medical or Professional Evaluations.", [], (.fact "(6) Order Medical or Professional Evaluations."), .nonoperative, 62952⟩,
  -- The hearing official shall order, where relevant and useful, an independent medical assessment or professional evaluation from a source agreed upon by the household and the Department.
  ⟨.duty, "The hearing official", (.fact "where relevant and useful, an independent medical assessment or professional evaluation from a source agreed upon by the household and the Department"), .no, "order", [], (.fact "order"), .review, 62953⟩,
  -- The Department will pay for the medical evaluation.
  ⟨.procedure, "The Department", .yes, .no, "pay for the medical evaluation", [], (.fact "pay for the medical evaluation"), .review, 62954⟩,
  -- In any case in which the appellant hires a signature expert and is responsible to pay a fee, the Department will pay a reasonable fee if the appellant prevails either at the administrative hearing or in a court appeal from the administrative hearing;
  ⟨.procedure, "In any case in", (.both (.fact "if the appellant prevails either at the administrative hearing or in a court appeal from the administrative hearing") (.fact "which the appellant hires a signature expert and is responsible to pay a fee, the Department")), .no, "pay a reasonable fee", [], (.fact "pay a reasonable fee"), .review, 62955⟩,
  -- and (7) Render a Hearing Decision.
  ⟨.statement, "", .yes, .no, "and (7) Render a Hearing Decision.", [], (.fact "and (7) Render a Hearing Decision."), .nonoperative, 62956⟩,
  -- The hearing official shall provide a record and render a hearing decision in the name of the Department.
  ⟨.duty, "The hearing official", .yes, .no, "provide a record and render a hearing decision in the name of the Department", [], (.fact "provide a record and render a hearing decision in the name of the Department"), .review, 62957⟩
]
def art4953 : Article := ⟨4953,"106 CMR 367.375",art4953p0⟩

-- 106 CMR 367.400 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4954p0 : Array Rule := #[
  -- The household may not be familiar with the rules of order and it may be necessary to make partticular efforts to arrive at the facts of the case in a way that makes the household feel most at ease.
  ⟨.ban, "The household", .yes, .no, "be familiar with the rules of order and it may be necessary to make partticular efforts to arrive at the facts of the case in a way that makes the household feel most at ease", [], (.fact "be familiar with the rules of order and it may be necessary to make partticular efforts to arrive at the facts of the case in a way that makes the household feel most at ease"), .review, 62958⟩,
  -- The household or its representative must be given adequate opportunity to:
  ⟨.duty, "The household or its representative", .yes, .no, "be given adequate opportunity to", [], (.fact "be given adequate opportunity to"), .review, 62959⟩,
  -- (A) Examine all documents and records to be used at the hearing at a reasonable time before the date of the hearing as well as during the hearing.
  ⟨.statement, "", .yes, .no, "(A) Examine all documents and records to be used at the hearing at a reasonable time before the date of the hearing as well as during the hearing.", [], (.fact "(A) Examine all documents and records to be used at the hearing at a reasonable time before the date of the hearing as well as during the hearing."), .nonoperative, 62960⟩,
  -- The contents of the case file used by the Department to make an eligibility decision shall be made available, provided that confidential information, such as the names of individuals who have disclosed information about the household without its knowledge or the nature or status of pending criminal prosecutions, is protected from release.
  ⟨.duty, "The contents of the case file used by the Department to make an eligibility decision", (.fact "provided that confidential information, such as the names of individuals who have disclosed information about the household without its knowledge or the nature or status of pending criminal prosecutions, is protected from release"), .no, "be made available", [], (.fact "be made available"), .review, 62961⟩,
  -- The Department shall provide the appellant a free copy of portions of the case file that are relevant to the hearing upon request.
  ⟨.duty, "The Department", (.fact "upon request"), .no, "provide the appellant a free copy of portions of the case file that are relevant to the hearing", [], (.fact "provide the appellant a free copy of portions of the case file that are relevant to the hearing"), .draft, 62962⟩,
  -- Confidential information protected from release and other documents or records which the household will not otherwise have an opportunity to contest or challenge shall not be introduced at the hearing or affect the hearing official's decision;
  ⟨.ban, "Confidential information protected from release and other documents or records", (.fact "which the household will not otherwise have an opportunity to contest or challenge"), .no, "be introduced at the hearing or affect the hearing official's decision", [], (.fact "be introduced at the hearing or affect the hearing official's decision"), .review, 62963⟩,
  -- (B) Present the case or have it presented by a legal counsel or other person;
  ⟨.statement, "", .yes, .no, "(B) Present the case or have it presented by a legal counsel or other person;", [], (.fact "(B) Present the case or have it presented by a legal counsel or other person;"), .nonoperative, 62964⟩,
  -- (C) Bring witnesses; (D) Advance arguments without undue interference;
  ⟨.statement, "", .yes, .no, "(C) Bring witnesses; (D) Advance arguments without undue interference;", [], (.fact "(C) Bring witnesses; (D) Advance arguments without undue interference;"), .nonoperative, 62965⟩,
  -- (E) Question or refute any testimony or evidence, including an opportunity to confront and cross-examine adverse witnesses;
  ⟨.statement, "", .yes, .no, "(E) Question or refute any testimony or evidence, including an opportunity to confront and cross-examine adverse witnesses;", [], (.fact "(E) Question or refute any testimony or evidence, including an opportunity to confront and cross-examine adverse witnesses;"), .nonoperative, 62966⟩,
  -- (F) Submit evidence to establish all relevant facts and circumstances in the case;
  ⟨.statement, "", .yes, .no, "(F) Submit evidence to establish all relevant facts and circumstances in the case;", [], (.fact "(F) Submit evidence to establish all relevant facts and circumstances in the case;"), .nonoperative, 62967⟩,
  -- and 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE
  ⟨.statement, "", .yes, .no, "and 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE", [], (.fact "and 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE"), .nonoperative, 62968⟩,
  -- (G) Have the hearing conducted through an interpreter in accordance with 106 CMR 367.375.
  ⟨.statement, "", .yes, .no, "(G) Have the hearing conducted through an interpreter in accordance with 106 CMR 367.375.", [], (.fact "(G) Have the hearing conducted through an interpreter in accordance with 106 CMR 367.375."), .nonoperative, 62969⟩
]
def art4954 : Article := ⟨4954,"106 CMR 367.400",art4954p0⟩

-- 106 CMR 367.425 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4955p0 : Array Rule := #[
  -- (A) Decisions of the hearing official shall comply with Department policy and be based on the hearing record.
  ⟨.duty, "Decisions of the hearing official", .yes, .no, "comply with Department policy and be based on the hearing record", [], (.fact "comply with Department policy and be based on the hearing record"), .review, 62970⟩,
  -- The verbatim transcript or recording of testimony and exhibits, or an official report containing the substance of what transpired at the hearing, together with all papers and requests filed in the proceeding, shall be retained in accordance with Department policy and shall constitute the exclusive record for the final decision of the hearing official.
  ⟨.duty, "The verbatim transcript or recording of testimony and exhibits, or an official report containing the substance of what transpired at the hearing, together with all papers and requests filed in the proceeding", .yes, .no, "be retained in accordance with Department policy and shall constitute the exclusive record for the final decision of the hearing official", [], (.both (.fact "be retained in accordance with Department policy") (.fact "constitute the exclusive record for the final decision of the hearing official")), .review, 62971⟩,
  -- The record will be available for copying and inspection by the household or its representative during normal office hours.
  ⟨.procedure, "The record", .yes, .no, "be available for copying and inspection by the household or its representative during normal office hours", [], (.fact "be available for copying and inspection by the household or its representative during normal office hours"), .review, 62972⟩,
  -- (B) A decision by the hearing official shall be binding on the Department and shall summarize the facts of the case, specify the reasons for the decision, and identify the supporting evidence and the pertinent Department policy.
  ⟨.duty, "A decision by the hearing official", .yes, .no, "be binding on the Department and shall summarize the facts of the case, specify the reasons for the decision, and identify the supporting evidence and the pertinent Department policy", [], (.both (.fact "be binding on the Department") (.fact "summarize the facts of the case, specify the reasons for the decision, and identify the supporting evidence and the pertinent Department policy")), .review, 62973⟩,
  -- The decision shall become a part of the hearing record.
  ⟨.duty, "The decision", .yes, .no, "become a part of the hearing record", [], (.fact "become a part of the hearing record"), .draft, 62974⟩,
  -- (C) The household shall be sent a copy of the decision, be advised of the right to judicial review where the Department action is upheld, and be advised that the household's benefits will be issued or terminated as decided by the hearing official.
  ⟨.duty, "The household", (.fact "where the Department action is upheld, and be advised that the household's benefits will be issued or terminated as decided by the hearing official"), .no, "be sent a copy of the decision, be advised of the right to judicial review", [], (.fact "be sent a copy of the decision, be advised of the right to judicial review"), .review, 62975⟩
]
def art4955 : Article := ⟨4955,"106 CMR 367.425",art4955p0⟩

-- 106 CMR 367.450 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4956p0 : Array Rule := #[
  -- Within 60 days of receipt of a request for a fair hearing, the Department shall conduct the hearing, arrive at a decision, and notify the household of the decision.
  ⟨.duty, "the Department", (.fact "Within 60 days of receipt of a request for a fair hearing"), .no, "conduct the hearing, arrive at a decision, and notify the household of the decision", [⟨"Within 60 days",.le,60,1,"day"⟩], (.fact "conduct the hearing, arrive at a decision, and notify the household of the decision"), .review, 62976⟩,
  -- (A) Decision in Favor of the Household.
  ⟨.statement, "", .yes, .no, "(A) Decision in Favor of the Household.", [], (.fact "(A) Decision in Favor of the Household."), .nonoperative, 62977⟩,
  -- When the hearing official determines that a household has been improperly denied program benefits or has been issued a lesser allotment than was due, lost benefits shall be provided in accordance with 106 CMR 366.500: Households Living with Non-household Members.
  ⟨.duty, "lost benefits", (.fact "When the hearing official determines that a household has been improperly denied program benefits or has been issued a lesser allotment than was due"), .no, "be provided in accordance with 106 CMR 366.500: Households Living with Non-household Members", [], (.fact "be provided in accordance with 106 CMR 366.500: Households Living with Non-household Members"), .review, 62978⟩,
  -- Decisions which result in an increase in household benefits shall be reflected in the monthly allotment within ten days of the receipt of the decision.
  ⟨.duty, "Decisions", (.fact "which result in an increase in household benefits"), .no, "be reflected in the monthly allotment within ten days of the receipt of the decision", [⟨"within ten days",.le,10,1,"day"⟩], (.both (.fact "be reflected in the monthly allotment") (.quantity "elapsed | within ten days of the receipt of the decision" ⟨"within ten days",.le,10,1,"day"⟩)), .review, 62979⟩,
  -- The Department may take longer than the ten days if the decision will be effective in the normal issuance cycle, as long as the issuance will occur within 60 days from the household's request for the hearing.
  ⟨.permission, "The Department", (.fact "if the decision will be effective in the normal issuance cycle, as long as the issuance will occur within 60 days from the household's request for the hearing"), .no, "take longer than the ten days", [⟨"within 60 days",.le,60,1,"day"⟩], (.fact "take longer than the ten days"), .draft, 62980⟩,
  -- The Department shall restore benefits to households who are leaving the State before the departure if possible.
  ⟨.duty, "The Department", (.fact "if possible"), .no, "restore benefits to households who are leaving the State before the departure", [], (.fact "restore benefits to households who are leaving the State before the departure"), .draft, 62981⟩,
  -- If benefits are not restored before departure, the Department shall restore the benefits and send a copy of the hearing decision to the household.
  ⟨.duty, "the Department", (.fact "If benefits are not restored before departure"), .no, "restore the benefits and send a copy of the hearing decision to the household", [], (.fact "restore the benefits and send a copy of the hearing decision to the household"), .review, 62982⟩,
  -- (B) Decision Against the Household.
  ⟨.statement, "", .yes, .no, "(B) Decision Against the Household.", [], (.fact "(B) Decision Against the Household."), .nonoperative, 62983⟩,
  -- Decisions which result in a decrease in the household benefits shall be reflected in the next scheduled issuance after the fair hearing decision is issued.
  ⟨.duty, "Decisions", (.fact "which result in a decrease in the household benefits"), .no, "be reflected in the next scheduled issuance after the fair hearing decision is issued", [], (.fact "be reflected in the next scheduled issuance after the fair hearing decision is issued"), .review, 62984⟩,
  -- When the hearing official upholds the Department action, a claim against the household for any overissuance shall be prepared in accordance with Department policy.
  ⟨.duty, "a claim against the household for any overissuance", (.fact "When the hearing official upholds the Department action"), .no, "be prepared in accordance with Department policy", [], (.fact "be prepared in accordance with Department policy"), .review, 62985⟩
]
def art4956 : Article := ⟨4956,"106 CMR 367.450",art4956p0⟩

-- 106 CMR 367.475 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4957p0 : Array Rule := #[
  -- When the hearing official upholds the Department action, the household shall be notified of the right to seek judicial review of the decision.
  ⟨.duty, "the household", (.fact "When the hearing official upholds the Department action"), .no, "be notified of the right to seek judicial review of the decision", [], (.fact "be notified of the right to seek judicial review of the decision"), .review, 62986⟩
]
def art4957 : Article := ⟨4957,"106 CMR 367.475",art4957p0⟩

-- 106 CMR 367.485 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4958p0 : Array Rule := #[
  -- All Department hearing records and decisions shall be available for public inspection and copying, subject to disclosure safeguards provided in 106 CMR 360.400: Disclosure of Confidential Information and provided that identifying names and addresses of household members and other members of the public are kept confidential.
  ⟨.duty, "All Department hearing records and decisions", (.fact "subject to disclosure safeguards provided in 106 CMR 360.400: Disclosure of Confidential Information and provided that identifying names and addresses of household members and other members of the public are kept confidential"), .no, "be available for public inspection and copying", [], (.fact "be available for public inspection and copying"), .review, 62987⟩
]
def art4958 : Article := ⟨4958,"106 CMR 367.485",art4958p0⟩

-- 106 CMR 367.490 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4959p0 : Array Rule := #[
  -- The Department shall establish a claim for overissuance against any household that has received more SNAP benefits than it was entitled to receive.
  ⟨.duty, "The Department", .yes, .no, "establish a claim for overissuance against any household that has received more SNAP benefits than it was entitled to receive", [], (.fact "establish a claim for overissuance against any household that has received more SNAP benefits than it was entitled to receive"), .draft, 62988⟩,
  -- The Department must establish a claim for overissuance against any household that contains an adult member who was also an adult member of another household that received more SNAP benefits than it was entitled to receive.
  ⟨.duty, "The Department", .yes, .no, "establish a claim for overissuance against any household that contains an adult member who was also an adult member of another household that received more SNAP benefits than it was entitled to receive", [], (.fact "establish a claim for overissuance against any household that contains an adult member who was also an adult member of another household that received more SNAP benefits than it was entitled to receive"), .draft, 62989⟩,
  -- All adult household members shall be jointly and severally liable for the value of any overissuance of benefits to the household.
  ⟨.duty, "All adult household members", .yes, .no, "be jointly and severally liable for the value of any overissuance of benefits to the household", [], (.fact "be jointly and severally liable for the value of any overissuance of benefits to the household"), .review, 62990⟩,
  -- 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE A claim shall be established for an unintentional program violation, in accordance with 106 CMR 367.495.
  ⟨.duty, "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE A claim", .yes, .no, "be established for an unintentional program violation, in accordance with 106 CMR 367.495", [], (.fact "be established for an unintentional program violation, in accordance with 106 CMR 367.495"), .review, 62991⟩,
  -- A claim shall also be established for an intentional program violation in accordance with 106 CMR 367.500.
  ⟨.duty, "A claim", .yes, .no, "also be established for an intentional program violation in accordance with 106 CMR 367.500", [], (.fact "also be established for an intentional program violation in accordance with 106 CMR 367.500"), .review, 62992⟩
]
def art4959 : Article := ⟨4959,"106 CMR 367.490",art4959p0⟩

-- 106 CMR 367.495 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4960p0 : Array Rule := #[
  -- A claim for overissuance is considered an unintentional program violation claim if it was not caused intentionally, as defined in 106 CMR 367.525.
  ⟨.definition, "A claim for overissuance is considered an unintentional program violation claim", (.fact "if it was not caused intentionally"), .no, "106 CMR 367.525", [], (.fact "106 CMR 367.525"), .review, 62993⟩,
  -- All claims established shall be collected in accordance with 106 CMR 364.870: Unintentional Program Violation Claim Demand Letter (Request for Repayment).
  ⟨.duty, "All claims established", .yes, .no, "be collected in accordance with 106 CMR 364.870: Unintentional Program Violation Claim Demand Letter (Request for Repayment)", [], (.fact "be collected in accordance with 106 CMR 364.870: Unintentional Program Violation Claim Demand Letter (Request for Repayment)"), .review, 62994⟩,
  -- An overissuance claim of an unintentional program violation may be established due to either an inadvertent household error or an agency error that occurred no more than six years prior to the month in which the overissuance was discovered.
  ⟨.permission, "An overissuance claim of an unintentional program violation", .yes, .no, "be established due to either an inadvertent household error or an agency error that occurred no more than six years prior to the month in which the overissuance was discovered", [⟨"no more than six years",.le,6,1,"year"⟩], (.fact "be established due to either an inadvertent household error or an agency error that occurred no more than six years prior to the month in which the overissuance was discovered"), .review, 62995⟩,
  -- (A) Inadvertent Household Error. A claim shall be considered to be an inadvertent household error claim if the overissuance was caused by a misunderstanding or unintended error on the part of the household.
  ⟨.construction, "Inadvertent Household Error. A claim", (.fact "if the overissuance was caused by a misunderstanding or unintended error on the part of the household"), .no, "be considered to be an inadvertent household error claim", [], (.fact "be considered to be an inadvertent household error claim"), .review, 62996⟩,
  -- Inadvertent household error includes, but is not limited to, instances in which the household:
  ⟨.inclusion, "Inadvertent household error", .yes, .no, "but is not limited to, instances in which the household", [], (.fact "but is not limited to, instances in which the household"), .review, 62997⟩,
  -- (1) unintentionally failed to provide correct or complete information;
  ⟨.statement, "", .yes, .no, "(1) unintentionally failed to provide correct or complete information;", [], (.fact "(1) unintentionally failed to provide correct or complete information;"), .nonoperative, 62998⟩,
  -- (2) unintentionally failed to report a change in circumstances;
  ⟨.statement, "", .yes, .no, "(2) unintentionally failed to report a change in circumstances;", [], (.fact "(2) unintentionally failed to report a change in circumstances;"), .nonoperative, 62999⟩,
  -- (3) received benefits to which it was not entitled;
  ⟨.statement, "", .yes, .no, "(3) received benefits to which it was not entitled;", [], (.fact "(3) received benefits to which it was not entitled;"), .nonoperative, 63000⟩,
  -- or (4) received more benefits than it was entitled to receive, pending a Fair Hearing decision.
  ⟨.statement, "", .yes, .no, "or (4) received more benefits than it was entitled to receive, pending a Fair Hearing decision.", [], (.fact "or (4) received more benefits than it was entitled to receive, pending a Fair Hearing decision."), .nonoperative, 63001⟩,
  -- (B) Agency Error. A claim shall be considered to be an agency error if the overissuance was caused by a Department action or failure to act.
  ⟨.construction, "Agency Error. A claim", (.fact "if the overissuance was caused by a Department action or failure to act"), .no, "be considered to be an agency error", [], (.fact "be considered to be an agency error"), .review, 63002⟩,
  -- Department errors which result in a claim include, but are not limited to, instances where the Department:
  ⟨.inclusion, "Department errors", (.both (.fact "where the Department") (.fact "which result in a claim")), .no, "but are not limited to, instances", [], (.fact "but are not limited to, instances"), .review, 63003⟩,
  -- (1) failed to take prompt action on a reported change;
  ⟨.statement, "", .yes, .no, "(1) failed to take prompt action on a reported change;", [], (.fact "(1) failed to take prompt action on a reported change;"), .nonoperative, 63004⟩,
  -- (2) incorrectly computed the benefit level;
  ⟨.statement, "", .yes, .no, "(2) incorrectly computed the benefit level;", [], (.fact "(2) incorrectly computed the benefit level;"), .nonoperative, 63005⟩,
  -- (3) incorrectly issued duplicate SNAP benefits which the household did not request but subsequently transacted;
  ⟨.statement, "", .yes, .no, "(3) incorrectly issued duplicate SNAP benefits which the household did not request but subsequently transacted;", [], (.fact "(3) incorrectly issued duplicate SNAP benefits which the household did not request but subsequently transacted;"), .nonoperative, 63006⟩,
  -- (4) continued to provide benefits after the household's certification period had expired without redetermining eligibility or benefit level;
  ⟨.statement, "", .yes, .no, "(4) continued to provide benefits after the household's certification period had expired without redetermining eligibility or benefit level;", [], (.fact "(4) continued to provide benefits after the household's certification period had expired without redetermining eligibility or benefit level;"), .nonoperative, 63007⟩,
  -- or (5) failed to reduce the benefit level when the public assistance grant changed.
  ⟨.statement, "", .yes, .no, "or (5) failed to reduce the benefit level when the public assistance grant changed.", [], (.fact "or (5) failed to reduce the benefit level when the public assistance grant changed."), .nonoperative, 63008⟩,
  -- (C) Non-claim Situations. A claim for overissuance shall not be established when an overissuance has solely occurred as a result of the Department's failure to ensure that the household signed the application form or completed a work registration form.
  ⟨.ban, "Non-claim Situations. A claim for overissuance", (.fact "when an overissuance has solely occurred as a result of the Department's failure to ensure that the household signed the application form or completed a work registration form"), .no, "be established", [], (.fact "be established"), .review, 63009⟩,
  -- (D) Calculating the Amount of an Unintentional Program Violation Claim.
  ⟨.statement, "", .yes, .no, "(D) Calculating the Amount of an Unintentional Program Violation Claim.", [], (.fact "(D) Calculating the Amount of an Unintentional Program Violation Claim."), .nonoperative, 63010⟩,
  -- The amount of an overissuance claim due to an unintentional program violation is determined by calculating the difference between the amount of benefits actually received and the amount the household was entitled to receive during the time period at issue.
  ⟨.procedure, "The amount of an overissuance claim due to an unintentional program violation", .yes, .no, "calculating the difference between the amount of benefits actually received and the amount the household was entitled to receive during the time period at issue", [], (.fact "calculating the difference between the amount of benefits actually received and the amount the household was entitled to receive during the time period at issue"), .review, 63011⟩,
  -- If the household received excess benefits because it unintentionally failed to report a change in circumstances, the first month of overissuance shall be the month the change would have been effective had it been acted upon on time.
  ⟨.construction, "the first month of overissuance", (.both (.fact "If the household received excess benefits because it unintentionally failed to report a change in circumstances") (.fact "upon on time")), .no, "be the month the change would have been effective had it been acted", [], (.fact "be the month the change would have been effective had it been acted"), .review, 63012⟩,
  -- If the Department did not act timely on a reported change, the first month of overissuance shall be the first month the change would have been effective if it were reported on time.
  ⟨.construction, "the first month of overissuance", (.both (.fact "If the Department did not act timely on a reported change") (.fact "if it were reported on time")), .no, "be the first month the change would have been effective", [], (.fact "be the first month the change would have been effective"), .review, 63013⟩,
  -- In no event shall the Department determine the month the change would have been made effective to be more than two months from the month in which the change occurred.
  ⟨.duty, "In no event", .yes, .no, "the Department determine the month the change would have been made effective to be more than two months from the month in which the change occurred", [⟨"more than two months",.gt,2,1,"month"⟩], (.fact "the Department determine the month the change would have been made effective to be more than two months from the month in which the change occurred"), .draft, 63014⟩,
  -- If a notice of adverse action was required, but not provided, for the purpose of calculating the claim, the Department shall assume the maximum advance notice period would have expired without the household's requesting a fair hearing.
  ⟨.duty, "but not provided, for the purpose of calculating the claim, the Department", (.fact "If a notice of adverse action was required"), .no, "assume the maximum advance notice period would have expired without the household's requesting a fair hearing", [], (.fact "assume the maximum advance notice period would have expired without the household's requesting a fair hearing"), .review, 63015⟩,
  -- (E) Collecting Claims for Unintentional Program Violation.
  ⟨.statement, "", .yes, .no, "(E) Collecting Claims for Unintentional Program Violation.", [], (.fact "(E) Collecting Claims for Unintentional Program Violation."), .nonoperative, 63016⟩
]
def art4960p1 : Array Rule := #[
  -- (1) Inadvertent Household Error. The Department shall initiate the collection of a claim due to an inadvertent household error by sending the household a claim demand letter and a repayment agreement, unless the household has already repaid the claim or the Department has documentation showing that no member of the household can be located.
  ⟨.duty, "Inadvertent Household Error. The Department", .yes, (.fact "unless the household has already repaid the claim or the Department has documentation showing that no member of the household can be located"), "initiate the collection of a claim due to an inadvertent household error by sending the household a claim demand letter and a repayment agreement", [], (.fact "initiate the collection of a claim due to an inadvertent household error by sending the household a claim demand letter and a repayment agreement"), .review, 63017⟩,
  -- The claim demand letter shall contain the information provided in 106 CMR 364.870(A) through (E).
  ⟨.duty, "The claim demand letter", .yes, .no, "contain the information provided in 106 CMR 364.870(A) through (E)", [], (.fact "contain the information provided in 106 CMR 364.870(A) through (E)"), .review, 63018⟩,
  -- 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE The repayment agreement shall contain the information provided in 106 CMR 367.825(C)(1) through (4), (6), (7) and (9).
  ⟨.duty, "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE The repayment agreement", .yes, .no, "contain the information provided in 106 CMR 367.825(C)(1) through (4), (6), (7) and (9)", [], (.fact "contain the information provided in 106 CMR 367.825(C)(1) through (4), (6), (7) and (9)"), .review, 63019⟩,
  -- The agreement shall also state that failure to return a completed and signed copy of the agreement within 20 days shall result in automatic benefit reduction.
  ⟨.duty, "The agreement", .yes, .no, "also state that failure to return a completed and signed copy of the agreement within 20 days shall result in automatic benefit reduction", [⟨"within 20 days",.le,20,1,"day"⟩], (.fact "also state that failure to return a completed and signed copy of the agreement within 20 days shall result in automatic benefit reduction"), .review, 63020⟩,
  -- Renegotiation of the repayment agreement may be requested by the household member or the Department whenever there is a substantial change in circumstances.
  ⟨.permission, "Renegotiation of the repayment agreement", (.fact "whenever there is a substantial change in circumstances"), .no, "be requested by the household member or the Department", [], (.fact "be requested by the household member or the Department"), .review, 63021⟩,
  -- At no time shall an agreement be made which would recover less per month than could be collected through automatic benefit reduction.
  ⟨.duty, "At no time", .yes, .no, "an agreement be made which would recover less per month than could be collected through automatic benefit reduction", [], (.fact "an agreement be made which would recover less per month than could be collected through automatic benefit reduction"), .draft, 63022⟩,
  -- Any lost benefits shall be offset against a claim for overissuance.
  ⟨.duty, "Any lost benefits", .yes, .no, "be offset against a claim for overissuance", [], (.fact "be offset against a claim for overissuance"), .review, 63023⟩,
  -- (2) Agency Error. The Department shall initiate the collection of a claim due to agency error by sending a claim demand letter and a repayment agreement, unless the household has already repaid the claim or the Department has documentation showing that no member of the household can be located.
  ⟨.duty, "Agency Error. The Department", .yes, (.fact "unless the household has already repaid the claim or the Department has documentation showing that no member of the household can be located"), "initiate the collection of a claim due to agency error by sending a claim demand letter and a repayment agreement", [], (.fact "initiate the collection of a claim due to agency error by sending a claim demand letter and a repayment agreement"), .review, 63024⟩,
  -- The claim demand letter shall contain the information provided in 106 CMR 364.870(A) through (E).
  ⟨.duty, "The claim demand letter", .yes, .no, "contain the information provided in 106 CMR 364.870(A) through (E)", [], (.fact "contain the information provided in 106 CMR 364.870(A) through (E)"), .review, 63025⟩,
  -- The repayment agreement shall contain the information provided in 106 CMR 367.825(C)(1), (2), (4), (6) and (7).
  ⟨.duty, "The repayment agreement", .yes, .no, "contain the information provided in 106 CMR 367.825(C)(1), (2), (4), (6) and (7)", [], (.fact "contain the information provided in 106 CMR 367.825(C)(1), (2), (4), (6) and (7)"), .review, 63026⟩,
  -- If the household fails to respond to the demand letter, additional demand letters may be sent.
  ⟨.permission, "additional demand letters", (.fact "If the household fails to respond to the demand letter"), .no, "be sent", [], (.fact "be sent"), .review, 63027⟩,
  -- The Department may also pursue other collection actions against a household that fails to respond to a demand letter.
  ⟨.permission, "The Department", .yes, .no, "also pursue other collection actions against a household that fails to respond to a demand letter", [], (.fact "also pursue other collection actions against a household that fails to respond to a demand letter"), .draft, 63028⟩,
  -- (F) Compromising Claims. If the amount of the claim cannot be paid in full within three years without creating a financial hardship for the household, the Department may compromise the claim by reducing it to an amount that will allow the household to pay the claim within three years.
  ⟨.ban, "Compromising Claims", (.fact "If the amount of the claim"), .no, "be paid in full within three years without creating a financial hardship for the household, the Department may compromise the claim by reducing it to an amount that will allow the household to pay the claim within three years", [⟨"within three years",.le,3,1,"year"⟩], (.fact "be paid in full within three years without creating a financial hardship for the household, the Department may compromise the claim by reducing it to an amount that will allow the household to pay the claim within three years"), .review, 63029⟩,
  -- The Department shall not compromise below the amount which could be collected through automatic benefit reduction ($10 or 10%, whichever is greater).
  ⟨.ban, "The Department", .yes, .no, "compromise below the amount which could be collected through automatic benefit reduction ($10 or 10%, whichever is greater)", [], (.fact "compromise below the amount which could be collected through automatic benefit reduction ($10 or 10%, whichever is greater)"), .review, 63030⟩,
  -- (G) Failure to Make Payments. If a household has signed a repayment agreement for an overissuance due to inadvertent household error, and then fails to meet the payment schedule, the Department shall notify the household that unless payment is made or the agreement is renegotiated due to a change in circumstances, the next scheduled allotment shall be reduced by the greater of 10% of the allotment or $10.
  ⟨.duty, "Failure to Make Payments. and then fails to meet the payment schedule, the Department", (.fact "If a household has signed a repayment agreement for an overissuance due to inadvertent household error"), (.fact "unless payment is made or the agreement is renegotiated due to a change in circumstances, the next scheduled allotment shall be reduced by the greater of 10% of the allotment or $10"), "notify the household that", [], (.fact "notify the household that"), .review, 63031⟩,
  -- If a household requests renegotiation of its repayment agreement but the Department does not find that the household's circumstances have changed enough to warrant renegotiation, allotment reduction shall be initiated or continued, without further notice unless payment is made.
  ⟨.duty, "allotment reduction", (.fact "If a household requests renegotiation of its repayment agreement but the Department does not find that the household's circumstances have changed enough to warrant renegotiation"), (.fact "unless payment is made"), "be initiated or continued, without further notice", [], (.fact "be initiated or continued, without further notice"), .review, 63032⟩,
  -- (H) Suspending Collection. An unintentional program violation claim may be suspended if no collection action has been taken because the claim is collected through offset, or the claim is less than $125 or the minimum recovery threshold established by the Department, whichever is higher, unless the household is currently receiving SNAP benefits.
  ⟨.permission, "Suspending Collection. An unintentional program violation claim", (.fact "if no collection action has been taken because the claim is collected through offset, or the claim is less than $125 or the minimum recovery threshold established by the Department, whichever is higher, unless the household is currently receiving SNAP benefits"), .no, "be suspended", [], (.fact "be suspended"), .review, 63033⟩,
  -- If the claim is for an inadvertent household error, the household is no longer participating and at least one claim demand letter has been sent, further collection may be suspended, at the Department's discretion, when:
  ⟨.permission, "the household is no longer participating and at least one claim demand letter has been sent, further collection", (.both (.fact "If the claim is for an inadvertent household error") (.fact "when")), .no, "be suspended, at the Department's discretion", [], (.fact "be suspended, at the Department's discretion"), .review, 63034⟩,
  -- (1) the household cannot now be located;
  ⟨.ban, "the household", .yes, .no, "now be located", [], (.fact "now be located"), .review, 63035⟩,
  -- or (2) the cost of further collection action is likely to exceed the amount that can be recovered.
  ⟨.statement, "", .yes, .no, "or (2) the cost of further collection action is likely to exceed the amount that can be recovered.", [], (.fact "or (2) the cost of further collection action is likely to exceed the amount that can be recovered."), .nonoperative, 63036⟩,
  -- (I) Terminating Collection. A claim shall be determined uncollectible after three years in a suspended status.
  ⟨.duty, "Terminating Collection. A claim", .yes, .no, "be determined uncollectible after three years in a suspended status", [], (.fact "be determined uncollectible after three years in a suspended status"), .review, 63037⟩,
  -- (J) Postponing Collection. Collection shall be postponed when the household is being referred for possible prosecution at an Administrative Disqualification Hearing, or a court of appropriate jurisdiction, on the same or related issues.
  ⟨.duty, "Postponing Collection. Collection", (.fact "when the household is being referred for possible prosecution at an Administrative Disqualification Hearing, or a court of appropriate jurisdiction, on the same or related issues"), .no, "be postponed", [], (.fact "be postponed"), .review, 63038⟩,
  -- Postponement shall also occur if a legal representative prosecuting the household advises in writing that collection action will prejudice the case.
  ⟨.duty, "Postponement", (.fact "if a legal representative prosecuting the household advises in writing that collection action will prejudice the case"), .no, "also occur", [], (.fact "also occur"), .draft, 63039⟩,
  -- 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE
  ⟨.statement, "", .yes, .no, "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE", [], (.fact "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE"), .nonoperative, 63040⟩
]
def art4960p2 : Array Rule := #[
  -- (K) Changes in Household Composition.
  ⟨.statement, "", .yes, .no, "(K) Changes in Household Composition.", [], (.fact "(K) Changes in Household Composition."), .nonoperative, 63041⟩,
  -- Collection action shall be initiated against any or all of the adult members of a household at the time an overissuance occurred.
  ⟨.duty, "Collection action", .yes, .no, "be initiated against any or all of the adult members of a household at the time an overissuance occurred", [], (.fact "be initiated against any or all of the adult members of a household at the time an overissuance occurred"), .review, 63042⟩,
  -- Therefore, if a change in household composition occurs, the Department may pursue collection action against any household that has a member who was an adult member of the household that received the overissuance.
  ⟨.permission, "Therefore, the Department", (.fact "if a change in household composition occurs"), .no, "pursue collection action against any household that has a member who was an adult member of the household that received the overissuance", [], (.fact "pursue collection action against any household that has a member who was an adult member of the household that received the overissuance"), .review, 63043⟩,
  -- The Department may also offset the amount of the claim against restored benefits owed to any household that contains a member who was an adult member of the original household at the time the overissuance occurred.
  ⟨.permission, "The Department", .yes, .no, "also offset the amount of the claim against restored benefits owed to any household that contains a member who was an adult member of the original household at the time the overissuance occurred", [], (.fact "also offset the amount of the claim against restored benefits owed to any household that contains a member who was an adult member of the original household at the time the overissuance occurred"), .draft, 63044⟩,
  -- The Department may not, under any circumstances, collect more than the amount of the claim.
  ⟨.ban, "The Department", .yes, .no, "under any circumstances, collect more than the amount of the claim", [], (.fact "under any circumstances, collect more than the amount of the claim"), .draft, 63045⟩,
  -- In pursuing claims, the Department may use any of the appropriate methods of collecting payments.
  ⟨.permission, "In pursuing claims, the Department", .yes, .no, "use any of the appropriate methods of collecting payments", [], (.fact "use any of the appropriate methods of collecting payments"), .draft, 63046⟩
]
def art4960 : Article := ⟨4960,"106 CMR 367.495",(art4960p0 ++ (art4960p1 ++ art4960p2))⟩

-- 106 CMR 367.500 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4961p0 : Array Rule := #[
  -- A claim for overissuance shall be pursued as an intentional program violation claim if an Administrative Disqualification Hearing, or a court of appropriate jurisdiction, has found that a household member committed an intentional program violation, or if the individual has filed a signed waiver of his or her right to an Administrative Disqualification Hearing or entered into a consent agreement with the court.
  ⟨.duty, "A claim for overissuance", (.either (.fact "if an Administrative Disqualification Hearing, or a court of appropriate jurisdiction, has found that a household member committed an intentional program violation,") (.fact "if the individual has filed a signed waiver of his or her right to an Administrative Disqualification Hearing or entered into a consent agreement with the court")), .no, "be pursued as an intentional program violation claim", [], (.fact "be pursued as an intentional program violation claim"), .review, 63047⟩,
  -- All claims established under the Food Stamp Act and future claims shall be collected in accordance with 106 CMR 367.500.
  ⟨.duty, "All claims established under the Food Stamp Act and future claims", .yes, .no, "be collected in accordance with 106 CMR 367.500", [], (.fact "be collected in accordance with 106 CMR 367.500"), .review, 63048⟩,
  -- (A) Calculating the Amount of an Intentional Program Violation Claim.
  ⟨.statement, "", .yes, .no, "(A) Calculating the Amount of an Intentional Program Violation Claim.", [], (.fact "(A) Calculating the Amount of an Intentional Program Violation Claim."), .nonoperative, 63049⟩,
  -- The amount of an overissuance claim due to an intentional program violation is determined by calculating the difference between the amount actually received and the amount the household should have received during the time period at issue.
  ⟨.procedure, "The amount of an overissuance claim due to an intentional program violation", .yes, .no, "calculating the difference between the amount actually received and the amount the household should have received during the time period at issue", [], (.fact "calculating the difference between the amount actually received and the amount the household should have received during the time period at issue"), .review, 63050⟩,
  -- When determining the amount of benefits the household should have received, the Department shall not apply the 20% earned income deduction to that portion of earned income which the household intentionally failed to report.
  ⟨.exceptionRule, "the Department", (.fact "When determining the amount of benefits the household should have received"), .no, "the 20% earned income deduction to that portion of earned income which the household intentionally failed to report", [], (.fact "the 20% earned income deduction to that portion of earned income which the household intentionally failed to report"), .draft, 63051⟩,
  -- The Department shall not include any portion of an overissuance that occurred in a month more than six years from the date the overissuance was discovered.
  ⟨.ban, "The Department", .yes, .no, "include any portion of an overissuance that occurred in a month more than six years from the date the overissuance was discovered", [], (.fact "include any portion of an overissuance that occurred in a month more than six years from the date the overissuance was discovered"), .draft, 63052⟩,
  -- If the household member is determined to have committed an intentional program violation by knowingly, willfully, and with deceitful intent failing to report a change in its household circumstances, the first month benefits were overissued shall be the first month the change would have been made effective had it been reported on time.
  ⟨.construction, "willfully, and with deceitful intent failing to report a change in its household circumstances, the first month benefits were overissued", (.fact "If the household member is determined to have committed an intentional program violation by knowingly"), .no, "be the first month the change would have been made effective had it been reported on time", [], (.fact "be the first month the change would have been made effective had it been reported on time"), .review, 63053⟩,
  -- (B) Collection of Intentional Program Violation Claim.
  ⟨.statement, "", .yes, .no, "(B) Collection of Intentional Program Violation Claim.", [], (.fact "(B) Collection of Intentional Program Violation Claim."), .nonoperative, 63054⟩,
  -- (1) If the household member is found to have committed an intentional program violation at either an Administrative Disqualification Hearing or by a court of appropriate jurisdiction, or if the individual has entered into a consent agreement with the court or filed a signed waiver in accordance with 106 CMR 367.660, the Department shall send an IPV claim demand letter and a repayment agreement letter in accordance with 106 CMR 367.825 unless:
  ⟨.duty, "or the Department", (.both (.fact "If the household member is found to have committed an intentional program violation at either an Administrative Disqualification Hearing or by a court of appropriate jurisdiction") (.fact "if the individual has entered into a consent agreement with the court or filed a signed waiver in accordance with 106 CMR 367.660")), (.fact "unless"), "send an IPV claim demand letter and a repayment agreement letter in accordance with 106 CMR 367.825", [], (.fact "send an IPV claim demand letter and a repayment agreement letter in accordance with 106 CMR 367.825"), .review, 63055⟩,
  -- (a) the household has already repaid the claim;
  ⟨.statement, "", .yes, .no, "(a) the household has already repaid the claim;", [], (.fact "(a) the household has already repaid the claim;"), .nonoperative, 63056⟩,
  -- (b) the Department has documentation which shows that no member of the household can be located;
  ⟨.statement, "", .yes, .no, "(b) the Department has documentation which shows that no member of the household can be located;", [], (.fact "(b) the Department has documentation which shows that no member of the household can be located;"), .nonoperative, 63057⟩,
  -- or (c) the legal representative prosecuting a member of the household for intentional program violation advises in writing that collection action will prejudice the case.
  ⟨.procedure, "or (c) the legal representative prosecuting a member of the household for intentional program violation advises in writing", (.fact "that collection action"), .no, "prejudice the case", [], (.fact "prejudice the case"), .review, 63058⟩,
  -- (2) If the intentional program violation claim has not been repaid and a completed and acceptable signed repayment agreement letter has not been received by the Department within ten days of the date it was mailed, collection action shall be initiated by automatically reducing the household's benefit allotment each month.
  ⟨.duty, "collection action", (.fact "If the intentional program violation claim has not been repaid and a completed and acceptable signed repayment agreement letter has not been received by the Department within ten days of the date it was mailed"), .no, "be initiated by automatically reducing the household's benefit allotment each month", [⟨"within ten days",.le,10,1,"day"⟩], (.fact "be initiated by automatically reducing the household's benefit allotment each month"), .review, 63059⟩,
  -- Any time benefits are automatically reduced due to an IPV, the allotment shall be reduced by 20% of the household's entitlement before sanctions, or $20, whichever is greater.
  ⟨.duty, "Any time benefits are automatically reduced due to an IPV, the allotment", .yes, .no, "be reduced by 20% of the household's entitlement before sanctions, or $20, whichever is greater", [], (.fact "be reduced by 20% of the household's entitlement before sanctions, or $20, whichever is greater"), .review, 63060⟩,
  -- Automatic benefit reduction shall continue until the claim is repaid.
  ⟨.duty, "Automatic benefit reduction", .yes, .no, "continue until the claim is repaid", [], (.fact "continue until the claim is repaid"), .draft, 63061⟩,
  -- The acceptance of a completed and signed repayment agreement or renegotiation, in accordance with 106 CMR 367.500(B)(6), may change the method of repayment.
  ⟨.permission, "The acceptance of a completed and signed repayment agreement or renegotiation, in accordance with 106 CMR 367.500(B)(6)", .yes, .no, "change the method of repayment", [], (.fact "change the method of repayment"), .review, 63062⟩,
  -- The repayment agreement shall also state that failure at any time to honor the terms of a returned agreement shall result in benefit reduction to last until the terms are honored or the claim is repaid.
  ⟨.duty, "The repayment agreement", .yes, .no, "also state that failure at any time to honor the terms of a returned agreement shall result in benefit reduction to last until the terms are honored or the claim is repaid", [], (.fact "also state that failure at any time to honor the terms of a returned agreement shall result in benefit reduction to last until the terms are honored or the claim is repaid"), .review, 63063⟩,
  -- In addition to the demand letter, contact with the household shall be made when appropriate.
  ⟨.duty, "In addition to the demand letter, contact with the household", (.fact "when appropriate"), .no, "be made", [], (.fact "be made"), .review, 63064⟩,
  -- (3) If the household agrees to pay the claim, collection shall be in accordance with 106 CMR 367.000.
  ⟨.duty, "collection", (.fact "If the household agrees to pay the claim"), .no, "be in accordance with 106 CMR 367.000", [], (.fact "be in accordance with 106 CMR 367.000"), .review, 63065⟩,
  -- (4) The Department may lower a household's allotment below the minimum level in order to collect an intentional program violation claim.
  ⟨.permission, "The Department", .yes, .no, "lower a household's allotment below the minimum level in order to collect an intentional program violation claim", [], (.fact "lower a household's allotment below the minimum level in order to collect an intentional program violation claim"), .draft, 63066⟩,
  -- 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE
  ⟨.statement, "", .yes, .no, "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE", [], (.fact "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE"), .nonoperative, 63067⟩,
  -- (5) If the household can be located but is not participating in SNAP, the Department shall attempt to collect the claim, and defer benefit reduction until the household resumes participation in the program.
  ⟨.duty, "the Department", (.fact "If the household can be located but is not participating in SNAP"), .no, "attempt to collect the claim, and defer benefit reduction until the household resumes participation in the program", [], (.fact "attempt to collect the claim, and defer benefit reduction until the household resumes participation in the program"), .review, 63068⟩,
  -- (6) Renegotiation of the repayment agreement may be requested by the household or the Department any time there is a substantial change in circumstances.
  ⟨.permission, "Renegotiation of the repayment agreement", .yes, .no, "be requested by the household or the Department any time there is a substantial change in circumstances", [], (.fact "be requested by the household or the Department any time there is a substantial change in circumstances"), .review, 63069⟩,
  -- At no time shall an agreement be made to collect less per month than could be collected through automatic benefit reduction.
  ⟨.duty, "At no time", .yes, .no, "an agreement be made to collect less per month than could be collected through automatic benefit reduction", [], (.fact "an agreement be made to collect less per month than could be collected through automatic benefit reduction"), .draft, 63070⟩
]
def art4961p1 : Array Rule := #[
  -- (C) Suspending Collection of a Claim Due to an Intentional Program Violation.
  ⟨.statement, "", .yes, .no, "(C) Suspending Collection of a Claim Due to an Intentional Program Violation.", [], (.fact "(C) Suspending Collection of a Claim Due to an Intentional Program Violation."), .nonoperative, 63071⟩,
  -- Collection action shall be suspended at any time the household is no longer participating in SNAP and there is documentation that:
  ⟨.duty, "Collection action", .yes, .no, "be suspended at any time the household is no longer participating in SNAP and there is documentation that", [], (.fact "be suspended at any time the household is no longer participating in SNAP and there is documentation that"), .review, 63072⟩,
  -- (1) the cost of further collection action is likely to exceed the amount that can be recovered and the Department has sent at least one demand letter for claims under $100, at least two demand letters for claims between $100 and $400 and at least three demand letters for claims of more than $400;
  ⟨.statement, "", .yes, .no, "(1) the cost of further collection action is likely to exceed the amount that can be recovered and the Department has sent at least one demand letter for claims under $100, at least two demand letters for claims between $100 and $400 and at least three demand letters for claims of more than $400;", [⟨"more than $400",.gt,400,1,"dollar"⟩], (.fact "(1) the cost of further collection action is likely to exceed the amount that can be recovered and the Department has sent at least one demand letter for claims under $100, at least two demand letters for claims between $100 and $400 and at least three demand letters for claims of more than $400;"), .nonoperative, 63073⟩,
  -- or (2) neither the household which contains the individual who committed the IPV, nor any individual responsible for the overissuance can be located.
  ⟨.statement, "", .yes, .no, "or (2) neither the household which contains the individual who committed the IPV, nor any individual responsible for the overissuance can be located.", [], (.fact "or (2) neither the household which contains the individual who committed the IPV, nor any individual responsible for the overissuance can be located."), .nonoperative, 63074⟩,
  -- (D) Terminating Collections. A claim shall be determined uncollectible after three years in a suspended status.
  ⟨.duty, "Terminating Collections. A claim", .yes, .no, "be determined uncollectible after three years in a suspended status", [], (.fact "be determined uncollectible after three years in a suspended status"), .review, 63075⟩,
  -- (E) Changes in Household Composition.
  ⟨.statement, "", .yes, .no, "(E) Changes in Household Composition.", [], (.fact "(E) Changes in Household Composition."), .nonoperative, 63076⟩,
  -- If the household composition has changed since the overissuance occurred, collection action shall be initiated against any or all of the adult members of a household at the time an overissuance occurred.
  ⟨.duty, "collection action", (.fact "If the household composition has changed since the overissuance occurred"), .no, "be initiated against any or all of the adult members of a household at the time an overissuance occurred", [], (.fact "be initiated against any or all of the adult members of a household at the time an overissuance occurred"), .review, 63077⟩,
  -- If a change in household composition occurs, the Department may pursue collection action against any household that has a member who was an adult member of the household that received the overissuance.
  ⟨.permission, "the Department", (.fact "If a change in household composition occurs"), .no, "pursue collection action against any household that has a member who was an adult member of the household that received the overissuance", [], (.fact "pursue collection action against any household that has a member who was an adult member of the household that received the overissuance"), .draft, 63078⟩,
  -- The Department may also offset the amount of the claim against restored benefits owed to any household that contains a member who was an adult member of the original household at the time the overissuance occurred.
  ⟨.permission, "The Department", .yes, .no, "also offset the amount of the claim against restored benefits owed to any household that contains a member who was an adult member of the original household at the time the overissuance occurred", [], (.fact "also offset the amount of the claim against restored benefits owed to any household that contains a member who was an adult member of the original household at the time the overissuance occurred"), .draft, 63079⟩,
  -- The Department may not, under any circumstances, collect more than the amount of the claim.
  ⟨.ban, "The Department", .yes, .no, "under any circumstances, collect more than the amount of the claim", [], (.fact "under any circumstances, collect more than the amount of the claim"), .draft, 63080⟩,
  -- In pursuing claims, the Department may use any of the appropriate methods of collecting payments.
  ⟨.permission, "In pursuing claims, the Department", .yes, .no, "use any of the appropriate methods of collecting payments", [], (.fact "use any of the appropriate methods of collecting payments"), .draft, 63081⟩
]
def art4961 : Article := ⟨4961,"106 CMR 367.500",(art4961p0 ++ art4961p1)⟩

-- 106 CMR 367.510 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4962p0 : Array Rule := #[
  -- Payments on unintentional or intentional program violation claims shall be collected in one of the following ways, by:
  ⟨.duty, "Payments on unintentional or intentional program violation claims", .yes, .no, "be collected in one of the following ways, by", [], (.fact "be collected in one of the following ways, by"), .review, 63082⟩,
  -- (A) Benefit reduction; (B) Withholding amounts from unemployment compensation;
  ⟨.statement, "", .yes, .no, "(A) Benefit reduction; (B) Withholding amounts from unemployment compensation;", [], (.fact "(A) Benefit reduction; (B) Withholding amounts from unemployment compensation;"), .nonoperative, 63083⟩,
  -- (C) Federal payment offset; (D) Federal salary offset;
  ⟨.statement, "", .yes, .no, "(C) Federal payment offset; (D) Federal salary offset;", [], (.fact "(C) Federal payment offset; (D) Federal salary offset;"), .nonoperative, 63084⟩,
  -- or (E) Any other reasonable means.
  ⟨.definition, "or (E) Any other reasonable", .yes, .no, "or (E) Any other reasonable means.", [], (.fact "or (E) Any other reasonable means."), .review, 63085⟩,
  -- The amount of regular installment payments or wage assignment payments shall not be less than the amount that could be collected by automatic benefit reduction (10% or $10, whichever is greater, for an unintentional program violation;
  ⟨.ban, "The amount of regular installment payments or wage assignment payments", .yes, .no, "be less than the amount that could be collected by automatic benefit reduction (10% or $10, whichever is greater, for an unintentional program violation", [], (.fact "be less than the amount that could be collected by automatic benefit reduction (10% or $10, whichever is greater, for an unintentional program violation"), .review, 63086⟩,
  -- 20% or $20, whichever is greater, for an intentional program violation).
  ⟨.statement, "", .yes, .no, "20% or $20, whichever is greater, for an intentional program violation).", [], (.fact "20% or $20, whichever is greater, for an intentional program violation)."), .nonoperative, 63087⟩,
  -- The amount of the claim shall be offset by any lost benefits which are owed to a household until the time the claim is terminated.
  ⟨.duty, "The amount of the claim", .yes, .no, "be offset by any lost benefits which are owed to a household until the time the claim is terminated", [], (.fact "be offset by any lost benefits which are owed to a household until the time the claim is terminated"), .review, 63088⟩,
  -- Civil court action may be initiated to obtain payment of the claim.
  ⟨.permission, "Civil court action", .yes, .no, "be initiated to obtain payment of the claim", [], (.fact "be initiated to obtain payment of the claim"), .review, 63089⟩,
  -- The Department may adjust the claim by reducing it to an amount that will allow the household to pay the claim within three years if the full amount of the claim cannot be paid in full during this period without creating a financial hardship for the household.
  ⟨.permission, "The Department", (.fact "if the full amount of the claim cannot be paid in full during this period without creating a financial hardship for the household"), .no, "adjust the claim by reducing it to an amount that will allow the household to pay the claim within three years", [⟨"within three years",.le,3,1,"year"⟩], (.fact "adjust the claim by reducing it to an amount that will allow the household to pay the claim within three years"), .review, 63090⟩,
  -- The Department shall not compromise below the amount which could be collected by automatic benefit reduction (10% or $10, whichever is greater, for an unintentional program violation;
  ⟨.ban, "The Department", .yes, .no, "compromise below the amount which could be collected by automatic benefit reduction (10% or $10, whichever is greater, for an unintentional program violation", [], (.fact "compromise below the amount which could be collected by automatic benefit reduction (10% or $10, whichever is greater, for an unintentional program violation"), .review, 63091⟩,
  -- 20% or $20, whichever is greater, for an intentional program violation).
  ⟨.statement, "", .yes, .no, "20% or $20, whichever is greater, for an intentional program violation).", [], (.fact "20% or $20, whichever is greater, for an intentional program violation)."), .nonoperative, 63092⟩,
  -- 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE Benefit reduction shall be the collection method if repayment terms are not agreed upon.
  ⟨.construction, "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE Benefit reduction", (.fact "if repayment terms are not agreed upon"), .no, "be the collection method", [], (.fact "be the collection method"), .review, 63093⟩,
  -- Repayment shall begin no later than 30 days from the date the repayment agreement is mailed.
  ⟨.duty, "Repayment", .yes, .no, "begin no later than 30 days from the date the repayment agreement is mailed", [⟨"no later than 30 days",.le,30,1,"day"⟩], (.both (.fact "begin") (.quantity "elapsed | no later than 30 days from the date the repayment agreement is mailed" ⟨"no later than 30 days",.le,30,1,"day"⟩)), .review, 63094⟩,
  -- Wage assignment shall be the collection method for employed former clients who are delinquent.
  ⟨.construction, "Wage assignment", .yes, .no, "be the collection method for employed former clients who are delinquent", [], (.fact "be the collection method for employed former clients who are delinquent"), .review, 63095⟩,
  -- The Treasury Offset Program (TOP) allows the Department to collect a overpayments by intercepting payments due to a former client from any agency in the federal government.
  ⟨.statement, "", .yes, .no, "The Treasury Offset Program (TOP) allows the Department to collect a overpayments by intercepting payments due to a former client from any agency in the federal government.", [], (.fact "The Treasury Offset Program (TOP) allows the Department to collect a overpayments by intercepting payments due to a former client from any agency in the federal government."), .nonoperative, 63096⟩
]
def art4962 : Article := ⟨4962,"106 CMR 367.510",art4962p0⟩

-- 106 CMR 367.515 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4963p0 : Array Rule := #[
  -- The Department shall act on behalf of and as FNS in any bankruptcy proceedings against bankrupt households owing SNAP claims.
  ⟨.duty, "The Department", .yes, .no, "act on behalf of and as FNS in any bankruptcy proceedings against bankrupt households owing SNAP claims", [], (.fact "act on behalf of and as FNS in any bankruptcy proceedings against bankrupt households owing SNAP claims"), .review, 63097⟩,
  -- The Department shall possess any rights, priorities, interests, liens or privileges, and shall participate in any distributions of assets, to the same extent as FNS.
  ⟨.duty, "The Department", .yes, .no, "possess any rights, priorities, interests, liens or privileges, and shall participate in any distributions of assets, to the same extent as FNS", [], (.both (.fact "possess any rights, priorities, interests, liens or privileges,") (.fact "participate in any distributions of assets, to the same extent as FNS")), .review, 63098⟩,
  -- Acting as FNS, the Department shall have the power and authority to file objections to discharge, proofs of claims, exceptions to discharge petitions for revocation of discharge, and any other documents, motions or objections which FNS might have filed.
  ⟨.duty, "Acting as FNS, the Department", .yes, .no, "have the power and authority to file objections to discharge, proofs of claims, exceptions to discharge petitions for revocation of discharge, and any other documents, motions or objections which FNS might have filed", [], (.fact "have the power and authority to file objections to discharge, proofs of claims, exceptions to discharge petitions for revocation of discharge, and any other documents, motions or objections which FNS might have filed"), .review, 63099⟩
]
def art4963 : Article := ⟨4963,"106 CMR 367.515",art4963p0⟩

-- 106 CMR 367.520 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4964p0 : Array Rule := #[
  -- An ADH shall conducted in order to determine if an intentional program violation (IPV) has been committed.
  ⟨.duty, "An ADH", (.fact "if an intentional program violation (IPV) has been committed"), .no, "conducted in order to determine", [], (.fact "conducted in order to determine"), .draft, 63100⟩,
  -- An ADH shall be initiated by the Department if evidence exists to indicate an IPV was committed.
  ⟨.duty, "An ADH", (.fact "if evidence exists to indicate an IPV was committed"), .no, "be initiated by the Department", [], (.fact "be initiated by the Department"), .review, 63101⟩
]
def art4964 : Article := ⟨4964,"106 CMR 367.520",art4964p0⟩

-- 106 CMR 367.525 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4965p0 : Array Rule := #[
  -- For purposes of determining at an ADH whether or not an IPV was committed, an IPV is any action taken by an individual for the purpose of establishing or maintaining SNAP eligibility or for increasing or preventing a reduction in the allotment amount which is committed knowingly, willfully, and/or with deceitful intent.
  ⟨.purpose, "For purposes of determining at an ADH whether or not an IPV was committed, an IPV is any action taken by an individual for the", .yes, .no, "establishing or maintaining SNAP eligibility or for increasing or preventing a reduction in the allotment amount which is committed knowingly, willfully, and/or with deceitful intent", [], (.fact "establishing or maintaining SNAP eligibility or for increasing or preventing a reduction in the allotment amount which is committed knowingly, willfully, and/or with deceitful intent"), .review, 63102⟩,
  -- Examples of IPVs include, but are not limited to:
  ⟨.inclusion, "Examples of IPVs", .yes, .no, "but are not limited to", [], (.fact "but are not limited to"), .review, 63103⟩,
  -- (A) Making a false statement(s) to the Department, either orally or in writing, to obtain or maintain SNAP benefits to which the household is not entitled;
  ⟨.exclusion, "Making a false statement(s) to the Department, either orally or in writing, to obtain or maintain SNAP benefits to", (.fact "which the household"), .no, "(A) Making a false statement(s) to the Department, either orally or in writing, to obtain or maintain SNAP benefits to which the household is not entitled;", [], (.fact "(A) Making a false statement(s) to the Department, either orally or in writing, to obtain or maintain SNAP benefits to which the household is not entitled;"), .review, 63104⟩,
  -- (B) Concealing information to obtain or maintain SNAP benefits to which the household is not entitled;
  ⟨.statement, "", .yes, .no, "(B) Concealing information to obtain or maintain SNAP benefits to which the household is not entitled;", [], (.fact "(B) Concealing information to obtain or maintain SNAP benefits to which the household is not entitled;"), .nonoperative, 63105⟩,
  -- (C) Making a false or misleading statement(s) or misrepresentation(s) to conceal or withhold facts to obtain or maintain SNAP benefits to which the household is not entitled;
  ⟨.exclusion, "Making a false or misleading statement(s) or misrepresentation(s) to conceal or withhold facts to obtain or maintain SNAP benefits to", (.fact "which the household"), .no, "(C) Making a false or misleading statement(s) or misrepresentation(s) to conceal or withhold facts to obtain or maintain SNAP benefits to which the household is not entitled;", [], (.fact "(C) Making a false or misleading statement(s) or misrepresentation(s) to conceal or withhold facts to obtain or maintain SNAP benefits to which the household is not entitled;"), .review, 63106⟩,
  -- (D) Altering or transacting SNAP benefits to obtain benefits to which the household is not entitled;
  ⟨.statement, "", .yes, .no, "(D) Altering or transacting SNAP benefits to obtain benefits to which the household is not entitled;", [], (.fact "(D) Altering or transacting SNAP benefits to obtain benefits to which the household is not entitled;"), .nonoperative, 63107⟩,
  -- (E) Using SNAP benefits to buy nonfood items such as alcohol or tobacco;
  ⟨.statement, "", .yes, .no, "(E) Using SNAP benefits to buy nonfood items such as alcohol or tobacco;", [], (.fact "(E) Using SNAP benefits to buy nonfood items such as alcohol or tobacco;"), .nonoperative, 63108⟩,
  -- (F) Using or possessing improperly obtained SNAP benefits;
  ⟨.statement, "", .yes, .no, "(F) Using or possessing improperly obtained SNAP benefits;", [], (.fact "(F) Using or possessing improperly obtained SNAP benefits;"), .nonoperative, 63109⟩,
  -- (G) Trading or trafficking (buying or selling) SNAP benefits;
  ⟨.statement, "", .yes, .no, "(G) Trading or trafficking (buying or selling) SNAP benefits;", [], (.fact "(G) Trading or trafficking (buying or selling) SNAP benefits;"), .nonoperative, 63110⟩,
  -- or (H) Intentionally committing any act which violates the state regulations.
  ⟨.statement, "", .yes, .no, "or (H) Intentionally committing any act which violates the state regulations.", [], (.fact "or (H) Intentionally committing any act which violates the state regulations."), .nonoperative, 63111⟩
]
def art4965 : Article := ⟨4965,"106 CMR 367.525",art4965p0⟩

-- 106 CMR 367.550 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4966p0 : Array Rule := #[
  -- The Department shall inform households in writing of the disqualification penalties for committing an IPV at each application.
  ⟨.duty, "The Department", .yes, .no, "inform households in writing of the disqualification penalties for committing an IPV at each application", [], (.fact "inform households in writing of the disqualification penalties for committing an IPV at each application"), .draft, 63112⟩,
  -- The penalties shall be written in clear, prominent and boldface lettering on the application form or as a separate notification.
  ⟨.duty, "The penalties", .yes, .no, "be written in clear, prominent and boldface lettering on the application form or as a separate notification", [], (.fact "be written in clear, prominent and boldface lettering on the application form or as a separate notification"), .review, 63113⟩,
  -- The Department shall provide the written penalty warning in English, Spanish, and other languages spoken by a significant minority population.
  ⟨.duty, "The Department", .yes, .no, "provide the written penalty warning in English, Spanish, and other languages spoken by a significant minority population", [], (.fact "provide the written penalty warning in English, Spanish, and other languages spoken by a significant minority population"), .review, 63114⟩,
  -- 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE
  ⟨.statement, "", .yes, .no, "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE", [], (.fact "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE"), .nonoperative, 63115⟩
]
def art4966 : Article := ⟨4966,"106 CMR 367.550",art4966p0⟩

-- 106 CMR 367.600 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4967p0 : Array Rule := #[
  -- The provisions of 106 CMR 367.350, 367.375, 367.400, 367.425(A) and 367.520 through 367.825 are applicable to ADHs.
  ⟨.scope, "The provisions of 106 CMR 367.350, 367.375, 367.400, 367.425(A) and 367.520 through 367.825", .yes, .no, "to ADHs", [], (.fact "to ADHs"), .review, 63116⟩,
  -- The hearing official shall advise the household member or his or her representative that he or she may refuse to answer questions during the ADH.
  ⟨.duty, "The hearing official", .yes, .no, "advise the household member or his or her representative that he or she may refuse to answer questions during the ADH", [], (.fact "advise the household member or his or her representative that he or she may refuse to answer questions during the ADH"), .review, 63117⟩
]
def art4967 : Article := ⟨4967,"106 CMR 367.600",art4967p0⟩

-- 106 CMR 367.625 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4968p0 : Array Rule := #[
  -- The Department shall provide written notice to the household member suspected of an IPV at least 30 days in advance of the hearing.
  ⟨.duty, "The Department", .yes, .no, "provide written notice to the household member suspected of an IPV at least 30 days in advance of the hearing", [⟨"at least 30 days",.ge,30,1,"day"⟩], (.fact "provide written notice to the household member suspected of an IPV at least 30 days in advance of the hearing"), .review, 63118⟩,
  -- The household member or representative is entitled to one postponement of up to 30 days provided the request for postponement is made at least ten days in advance of the hearing.
  ⟨.right, "The household member or representative", .yes, .no, "one postponement of up to 30 days provided the request for postponement is made at least ten days in advance of the hearing", [⟨"at least ten days",.ge,10,1,"day"⟩], (.fact "one postponement of up to 30 days provided the request for postponement is made at least ten days in advance of the hearing"), .review, 63119⟩,
  -- Within 90 days of the date the household member is notified, the Division of Hearings shall conduct the hearing and the hearing official shall render a written decision.
  ⟨.duty, "the Division of Hearings", (.fact "Within 90 days of the date the household member is notified"), .no, "conduct the hearing and the hearing official shall render a written decision", [⟨"Within 90 days",.le,90,1,"day"⟩], (.fact "conduct the hearing and the hearing official shall render a written decision"), .review, 63120⟩,
  -- The Department must implement the decision effective beginning the first possible month following the date the household is sent written notification of the decision.
  ⟨.duty, "The Department", .yes, .no, "implement the decision effective beginning the first possible month following the date the household is sent written notification of the decision", [], (.fact "implement the decision effective beginning the first possible month following the date the household is sent written notification of the decision"), .review, 63121⟩,
  -- If the hearing is postponed, the 90-day time limit shall be extended for as many days as the hearing is postponed.
  ⟨.duty, "the 90-day time limit", (.fact "If the hearing is postponed"), .no, "be extended for as many days as the hearing is postponed", [], (.fact "be extended for as many days as the hearing is postponed"), .review, 63122⟩
]
def art4968 : Article := ⟨4968,"106 CMR 367.625",art4968p0⟩

-- 106 CMR 367.650 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4969p0 : Array Rule := #[
  -- To determine the amount of any overissuance claim, the Department may combine a fair hearing and an ADH if the factual issues arise out of the same or related circumstances.
  ⟨.permission, "To determine the amount of any overissuance claim, the Department", (.fact "if the factual issues arise out of the same or related circumstances"), .no, "combine a fair hearing and an ADH", [], (.fact "combine a fair hearing and an ADH"), .review, 63123⟩,
  -- The household member shall receive prior notice that the hearings will be consolidated and that the claim amount shall be determined as a result.
  ⟨.duty, "The household member", .yes, .no, "receive prior notice that the hearings will be consolidated and that the claim amount shall be determined as a result", [], (.fact "receive prior notice that the hearings will be consolidated and that the claim amount shall be determined as a result"), .review, 63124⟩,
  -- The member shall also be informed that due to the consolidation, he or she shall not have the right to a subsequent fair hearing to dispute the claim amount.
  ⟨.duty, "The member", .yes, .no, "also be informed that due to the consolidation, he or she shall not have the right to a subsequent fair hearing to dispute the claim amount", [], (.fact "also be informed that due to the consolidation, he or she shall not have the right to a subsequent fair hearing to dispute the claim amount"), .review, 63125⟩,
  -- The timeliness standards of 106 CMR 367.625 shall be in effect.
  ⟨.duty, "The timeliness standards of 106 CMR 367.625", .yes, .no, "be in effect", [], (.fact "be in effect"), .review, 63126⟩
]
def art4969 : Article := ⟨4969,"106 CMR 367.650",art4969p0⟩

-- 106 CMR 367.660 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4970p0 : Array Rule := #[
  -- The individual may waive the ADH by signing a waiver form.
  ⟨.permission, "The individual", .yes, .no, "waive the ADH by signing a waiver form", [], (.fact "waive the ADH by signing a waiver form"), .draft, 63127⟩,
  -- The individual suspected of an IPV, and the head of the SNAP household, if different, may complete, sign and return the waiver form to the Department.
  ⟨.permission, "The individual suspected of an IPV, and the head of the SNAP household", (.fact "if different"), .no, "complete, sign and return the waiver form to the Department", [], (.fact "complete, sign and return the waiver form to the Department"), .review, 63128⟩,
  -- By completing, signing and returning the waiver form, the individual and the household agree to all penalties and requirements, including repayment, incumbent upon a household containing a member who is found guilty of an IPV at an ADH.
  ⟨.statement, "", .yes, .no, "By completing, signing and returning the waiver form, the individual and the household agree to all penalties and requirements, including repayment, incumbent upon a household containing a member who is found guilty of an IPV at an ADH.", [], (.fact "By completing, signing and returning the waiver form, the individual and the household agree to all penalties and requirements, including repayment, incumbent upon a household containing a member who is found guilty of an IPV at an ADH."), .nonoperative, 63129⟩,
  -- The waiver form shall include: (A) a statement that signing the form will result in automatic disqualification and recoupment;
  ⟨.inclusion, "The waiver form", .yes, .no, "(A) a statement that signing the form will result in automatic disqualification and recoupment", [], (.fact "(A) a statement that signing the form will result in automatic disqualification and recoupment"), .review, 63130⟩,
  -- (B) the opportunity for the individual accused of an IPV to admit or not to admit the charges cited in the ADH advance notice;
  ⟨.statement, "", .yes, .no, "(B) the opportunity for the individual accused of an IPV to admit or not to admit the charges cited in the ADH advance notice;", [], (.fact "(B) the opportunity for the individual accused of an IPV to admit or not to admit the charges cited in the ADH advance notice;"), .nonoperative, 63131⟩,
  -- (C) a statement that neither the household nor the individual has the right to a subsequent fair hearing on the same issue(s), nor on the amount of the claim;
  ⟨.right, "a statement", (.fact "that neither the household nor the individual"), .no, "a subsequent fair hearing on the same issue(s), nor on the amount of the claim", [], (.fact "a subsequent fair hearing on the same issue(s), nor on the amount of the claim"), .review, 63132⟩,
  -- (D) a statement that the remaining household members will be held responsible for the claim even if the household composition changes or the household stops participating in the program;
  ⟨.procedure, "a statement", (.both (.fact "if the household composition changes or the household stops participating in the program") (.fact "that the remaining household members")), .no, "be held responsible for the claim even", [], (.fact "be held responsible for the claim even"), .review, 63133⟩,
  -- (E) the name and telephone number of someone who can be of assistance if the accused should wish to discuss the charges, or the implications of the waiver;
  ⟨.procedure, "the name and telephone number of someone", (.both (.fact "if the accused") (.fact "who can be of assistance")), .no, "wish to discuss the charges, or the implications of the waiver", [], (.fact "wish to discuss the charges, or the implications of the waiver"), .review, 63134⟩,
  -- (F) a place for the individual and the head of household or authorized representative to sign the form;
  ⟨.statement, "", .yes, .no, "(F) a place for the individual and the head of household or authorized representative to sign the form;", [], (.fact "(F) a place for the individual and the head of household or authorized representative to sign the form;"), .nonoperative, 63135⟩,
  -- (G) a statement that failure to sign and return this form within the period specified by the Department will result in the holding of an ADH;
  ⟨.procedure, "a statement", (.fact "that failure to sign and return this form within the period specified by the Department"), .no, "result in the holding of an ADH", [], (.fact "result in the holding of an ADH"), .review, 63136⟩,
  -- (H) the charge(s) against the household member;
  ⟨.statement, "", .yes, .no, "(H) the charge(s) against the household member;", [], (.fact "(H) the charge(s) against the household member;"), .nonoperative, 63137⟩,
  -- (I) a summary of evidence and how and where it can be examined;
  ⟨.statement, "", .yes, .no, "(I) a summary of evidence and how and where it can be examined;", [], (.fact "(I) a summary of evidence and how and where it can be examined;"), .nonoperative, 63138⟩,
  -- (J) a listing of the household member's rights as described in 106 CMR 367.400;
  ⟨.statement, "", .yes, .no, "(J) a listing of the household member's rights as described in 106 CMR 367.400;", [], (.fact "(J) a listing of the household member's rights as described in 106 CMR 367.400;"), .nonoperative, 63139⟩,
  -- 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE
  ⟨.statement, "", .yes, .no, "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE", [], (.fact "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE"), .nonoperative, 63140⟩,
  -- (K) a copy of the Department's ADH hearing procedures;
  ⟨.statement, "", .yes, .no, "(K) a copy of the Department's ADH hearing procedures;", [], (.fact "(K) a copy of the Department's ADH hearing procedures;"), .nonoperative, 63141⟩,
  -- and (L) a statement that failure to return this waiver shall in no way have a negative impact on the result of the ADH.
  ⟨.duty, "and (L) a statement", (.fact "that failure to return this waiver"), .no, "in no way have a negative impact on the result of the ADH", [], (.fact "in no way have a negative impact on the result of the ADH"), .review, 63142⟩
]
def art4970 : Article := ⟨4970,"106 CMR 367.660",art4970p0⟩

-- 106 CMR 367.675 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4971p0 : Array Rule := #[
  -- The Department shall provide advance notice of an ADH in accordance with 106 CMR 367.625.
  ⟨.duty, "The Department", .yes, .no, "provide advance notice of an ADH in accordance with 106 CMR 367.625", [], (.fact "provide advance notice of an ADH in accordance with 106 CMR 367.625"), .review, 63143⟩,
  -- No notice shall be sent and no ADH shall be held unless it is determined that the client received the penalty warning in the appropriate language prior to the date of the suspected IPV.
  ⟨.ban, "notice", .yes, (.fact "unless it is determined that the client received the penalty warning in the appropriate language prior to the date of the suspected IPV"), "be sent and no ADH shall be held", [], (.fact "be sent and no ADH shall be held"), .review, 63144⟩,
  -- This notice shall be sent by First Class Mail and shall contain:
  ⟨.duty, "This notice", .yes, .no, "be sent by First Class Mail and shall contain", [], (.both (.fact "be sent by First Class Mail") (.fact "contain")), .review, 63145⟩,
  -- (A) the date, time, and place of the hearing;
  ⟨.statement, "", .yes, .no, "(A) the date, time, and place of the hearing;", [], (.fact "(A) the date, time, and place of the hearing;"), .nonoperative, 63146⟩,
  -- (B) the charge(s) against the household member;
  ⟨.statement, "", .yes, .no, "(B) the charge(s) against the household member;", [], (.fact "(B) the charge(s) against the household member;"), .nonoperative, 63147⟩,
  -- (C) a summary of the evidence, and how and where it can be examined;
  ⟨.statement, "", .yes, .no, "(C) a summary of the evidence, and how and where it can be examined;", [], (.fact "(C) a summary of the evidence, and how and where it can be examined;"), .nonoperative, 63148⟩,
  -- (D) a warning that the decision will be based solely on information provided by the Department if the household member fails to appear at the hearing;
  ⟨.procedure, "a warning", (.both (.fact "if the household member fails to appear at the hearing") (.fact "that the decision")), .no, "be based solely on information provided by the Department", [], (.fact "be based solely on information provided by the Department"), .review, 63149⟩,
  -- (E) a warning that a finding that an IPV was committed will result in a 12-month period of disqualification for the first finding;
  ⟨.procedure, "a warning", (.fact "that a finding that an IPV was committed"), .no, "result in a 12-month period of disqualification for the first finding", [], (.fact "result in a 12-month period of disqualification for the first finding"), .review, 63150⟩,
  -- a 24-month period of disqualification for the second finding;
  ⟨.statement, "", .yes, .no, "a 24-month period of disqualification for the second finding;", [], (.fact "a 24-month period of disqualification for the second finding;"), .nonoperative, 63151⟩,
  -- and permanent disqualification for the third finding;
  ⟨.statement, "", .yes, .no, "and permanent disqualification for the third finding;", [], (.fact "and permanent disqualification for the third finding;"), .nonoperative, 63152⟩,
  -- (F) a listing of the household member's rights provided in 106 CMR 367.400;
  ⟨.statement, "", .yes, .no, "(F) a listing of the household member's rights provided in 106 CMR 367.400;", [], (.fact "(F) a listing of the household member's rights provided in 106 CMR 367.400;"), .nonoperative, 63153⟩,
  -- (G) a copy of the Department's hearing procedures;
  ⟨.statement, "", .yes, .no, "(G) a copy of the Department's hearing procedures;", [], (.fact "(G) a copy of the Department's hearing procedures;"), .nonoperative, 63154⟩,
  -- (H) a statement that the household member may call the local office to obtain the name and telephone number of someone who can provide free legal advice;
  ⟨.permission, "a statement", (.fact "that the household member"), .no, "call the local office to obtain the name and telephone number of someone who can provide free legal advice", [], (.fact "call the local office to obtain the name and telephone number of someone who can provide free legal advice"), .review, 63155⟩,
  -- and (I) a statement that the household member or authorized representative has ten days from the date of the scheduled hearing to present good cause for failure to appear, in order to receive a new hearing.
  ⟨.statement, "", .yes, .no, "and (I) a statement that the household member or authorized representative has ten days from the date of the scheduled hearing to present good cause for failure to appear, in order to receive a new hearing.", [], (.fact "and (I) a statement that the household member or authorized representative has ten days from the date of the scheduled hearing to present good cause for failure to appear, in order to receive a new hearing."), .nonoperative, 63156⟩
]
def art4971 : Article := ⟨4971,"106 CMR 367.675",art4971p0⟩

-- 106 CMR 367.700 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4972p0 : Array Rule := #[
  -- The time and place of the ADH shall be accessible to the household member suspected of an IPV.
  ⟨.duty, "The time and place of the ADH", .yes, .no, "be accessible to the household member suspected of an IPV", [], (.fact "be accessible to the household member suspected of an IPV"), .review, 63157⟩,
  -- If the household member or his or her representative fails to appear at the hearings without good cause, the hearing shall be conducted and if not present, the hearing official is required to carefully consider the evidence and determine if an IPV was committed based on clear and convincing evidence.
  ⟨.duty, "the hearing", (.both (.fact "If the household member or his or her representative fails to appear at the hearings without good cause") (.fact "if not present, the hearing official is required to carefully consider the evidence and determine if an IPV was committed based on clear and convincing evidence")), .no, "be conducted and", [], (.fact "be conducted and"), .review, 63158⟩,
  -- If the household member is found to have committed an IPV but the Director of the Division of Hearings for the Department later determines that the household member or representative failed to appear with good cause, in accordance with 106 CMR 343.320(D), the previous decision shall no longer be valid and the Department shall conduct a new hearing.
  ⟨.duty, "in accordance with 106 CMR 343.320(D), the previous decision", (.fact "If the household member is found to have committed an IPV but the Director of the Division of Hearings for the Department later determines that the household member or representative failed to appear with good cause"), .no, "no longer be valid and the Department shall conduct a new hearing", [], (.fact "no longer be valid and the Department shall conduct a new hearing"), .review, 63159⟩,
  -- The household member has ten days from the date of the scheduled hearing to present reasons indicating good cause for failure to appear.
  ⟨.statement, "", .yes, .no, "The household member has ten days from the date of the scheduled hearing to present reasons indicating good cause for failure to appear.", [], (.fact "The household member has ten days from the date of the scheduled hearing to present reasons indicating good cause for failure to appear."), .nonoperative, 63160⟩
]
def art4972 : Article := ⟨4972,"106 CMR 367.700",art4972p0⟩

-- 106 CMR 367.725 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4973p0 : Array Rule := #[
  -- The Department shall determine the eligibility and benefit level for a household awaiting an ADH decision by considering all factors except those concerning the IPV or related recoupment.
  ⟨.duty, "The Department", .yes, (.fact "except those concerning the IPV or related recoupment"), "determine the eligibility and benefit level for a household awaiting an ADH decision by considering all factors", [], (.fact "determine the eligibility and benefit level for a household awaiting an ADH decision by considering all factors"), .review, 63161⟩,
  -- Changed circumstances, the expiration of the certification period, and all other program rules shall be treated in the usual manner.
  ⟨.duty, "Changed circumstances, the expiration of the certification period, and all other program rules", .yes, .no, "be treated in the usual manner", [], (.fact "be treated in the usual manner"), .review, 63162⟩
]
def art4973 : Article := ⟨4973,"106 CMR 367.725",art4973p0⟩

-- 106 CMR 367.750 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4974p0 : Array Rule := #[
  -- The hearing official shall base the determination of an IPV on clear and convincing evidence which demonstrates that the household member willfully, knowingly, and with deceitful intent committed an IPV.
  ⟨.duty, "The hearing official", .yes, .no, "base the determination of an IPV on clear and convincing evidence which demonstrates that the household member willfully, knowingly, and with deceitful intent committed an IPV", [], (.fact "base the determination of an IPV on clear and convincing evidence which demonstrates that the household member willfully, knowingly, and with deceitful intent committed an IPV"), .review, 63163⟩,
  -- 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE
  ⟨.statement, "", .yes, .no, "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE", [], (.fact "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE"), .nonoperative, 63164⟩
]
def art4974 : Article := ⟨4974,"106 CMR 367.750",art4974p0⟩

-- 106 CMR 367.800 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4975p0 : Array Rule := #[
  -- (A) Disqualification for Intentional Program Violations.
  ⟨.statement, "", .yes, .no, "(A) Disqualification for Intentional Program Violations.", [], (.fact "(A) Disqualification for Intentional Program Violations."), .nonoperative, 63165⟩,
  -- (1) Individuals found to have committed a SNAP IPV at an ADH shall be ineligible for SNAP benefits for a period of one year for the first finding, two years for the second finding and permanently for the third finding.
  ⟨.duty, "Individuals found to have committed a SNAP IPV at an ADH", .yes, .no, "be ineligible for SNAP benefits for a period of one year for the first finding, two years for the second finding and permanently for the third finding", [], (.fact "be ineligible for SNAP benefits for a period of one year for the first finding, two years for the second finding and permanently for the third finding"), .review, 63166⟩,
  -- (2) Individuals found to have committed a cash program IPV at an ADH, in the absence of a SNAP IPV under 106 CMR 367.800(A)(1), shall be ineligible for SNAP benefits for the period required under the cash program rules.
  ⟨.duty, "Individuals found to have committed a cash program IPV at an ADH, in the absence of a SNAP IPV under 106 CMR 367.800(A)(1)", .yes, .no, "be ineligible for SNAP benefits for the period required under the cash program rules", [], (.fact "be ineligible for SNAP benefits for the period required under the cash program rules"), .review, 63167⟩,
  -- (B) Disqualification for Receipt of Multiple SNAP Benefits.
  ⟨.statement, "", .yes, .no, "(B) Disqualification for Receipt of Multiple SNAP Benefits.", [], (.fact "(B) Disqualification for Receipt of Multiple SNAP Benefits."), .nonoperative, 63168⟩,
  -- Individuals found by the Department or convicted by a federal, state or local court of having made a fraudulent statement or representation with respect to identity or place of residence to receive multiple benefits simultaneously under SNAP shall be ineligible for SNAP benefits for ten years.
  ⟨.duty, "Individuals found by the Department or convicted by a federal, state or local court of having made a fraudulent statement or representation with respect to identity or place of residence to receive multiple benefits simultaneously under SNAP", .yes, .no, "be ineligible for SNAP benefits for ten years", [], (.fact "be ineligible for SNAP benefits for ten years"), .review, 63169⟩,
  -- (C) Disqualification for Trading SNAP Benefits.
  ⟨.statement, "", .yes, .no, "(C) Disqualification for Trading SNAP Benefits.", [], (.fact "(C) Disqualification for Trading SNAP Benefits."), .nonoperative, 63170⟩,
  -- (1) Individuals found guilty by a federal, state or local court of trading (buying or selling) SNAP benefits for a controlled substance shall be ineligible for SNAP benefits for a period of two years for the first finding, and permanently for the second finding.
  ⟨.duty, "Individuals found guilty by a federal, state or local court of trading (buying or selling) SNAP benefits for a controlled substance", .yes, .no, "be ineligible for SNAP benefits for a period of two years for the first finding, and permanently for the second finding", [], (.fact "be ineligible for SNAP benefits for a period of two years for the first finding, and permanently for the second finding"), .review, 63171⟩,
  -- (2) Individuals found guilty by a federal, state or local court of trading (buying or selling) SNAP benefits for firearms, ammunition or explosives shall be ineligible for SNAP benefits permanently.
  ⟨.duty, "Individuals found guilty by a federal, state or local court of trading (buying or selling) SNAP benefits for firearms, ammunition or explosives", .yes, .no, "be ineligible for SNAP benefits permanently", [], (.fact "be ineligible for SNAP benefits permanently"), .review, 63172⟩,
  -- (3) Individuals found guilty by a federal, state or local court of trading (buying or selling) SNAP benefits having a value of $500 or more shall be ineligible for SNAP benefits permanently.
  ⟨.duty, "Individuals found guilty by a federal, state or local court of trading (buying or selling) SNAP benefits having a value of $500 or more", .yes, .no, "be ineligible for SNAP benefits permanently", [], (.fact "be ineligible for SNAP benefits permanently"), .review, 63173⟩,
  -- (D) Disqualification of Fleeing Felons.
  ⟨.statement, "", .yes, .no, "(D) Disqualification of Fleeing Felons.", [], (.fact "(D) Disqualification of Fleeing Felons."), .nonoperative, 63174⟩,
  -- Fleeing felon status is verified with the presentation of an outstanding felony arrest warrant by a law enforcement official for any of the the following categories from the National Crime Information Center Uniform Offense Classification Codes:
  ⟨.statement, "", .yes, .no, "Fleeing felon status is verified with the presentation of an outstanding felony arrest warrant by a law enforcement official for any of the the following categories from the National Crime Information Center Uniform Offense Classification Codes:", [], (.fact "Fleeing felon status is verified with the presentation of an outstanding felony arrest warrant by a law enforcement official for any of the the following categories from the National Crime Information Center Uniform Offense Classification Codes:"), .nonoperative, 63175⟩,
  -- (1) Escape (4901); (2) Flight to Avoid (4902);
  ⟨.statement, "", .yes, .no, "(1) Escape (4901); (2) Flight to Avoid (4902);", [], (.fact "(1) Escape (4901); (2) Flight to Avoid (4902);"), .nonoperative, 63176⟩,
  -- or (3) Flight-escape (4999). The presentation of a felony arrest warrant to a State agency by a law enforcement officer establishes that the law enforcement agency is "actively seeking" the individual.
  ⟨.purpose, "or (3) Flight-escape (4999). The presentation of a felony arrest warrant to a State agency by a law enforcement officer", .yes, .no, "that the law enforcement agency is \"actively seeking\" the individual", [], (.fact "that the law enforcement agency is \"actively seeking\" the individual"), .review, 63177⟩,
  -- Individuals who are fleeing to avoid prosecution, custody or confinement after conviction of a felony under the laws of the place from which the individual is fleeing or is violating a condition of probation or parole shall be ineligible for SNAP benefits.
  ⟨.duty, "Individuals", (.fact "who are fleeing to avoid prosecution, custody or confinement after conviction of a felony under the laws of the place from which the individual is fleeing or is violating a condition of probation or parole"), .no, "be ineligible for SNAP benefits", [], (.fact "be ineligible for SNAP benefits"), .review, 63178⟩,
  -- (E) Disqualification for Voluntary Quit.
  ⟨.statement, "", .yes, .no, "(E) Disqualification for Voluntary Quit.", [], (.fact "(E) Disqualification for Voluntary Quit."), .nonoperative, 63179⟩,
  -- For applicant households, when a client subject to the SNAP work requirements at 106 CMR 362.310: SNAP Employment and Training Program is unemployed and has voluntarily quit a job without good cause within the 60 days before application, the entire household is ineligible for SNAP benefits for a period of three months for the first finding, six months for the second finding and 12 months for the third finding.
  ⟨.exclusion, "For applicant households, the entire household", (.fact "when a client subject to the SNAP work requirements at 106 CMR 362.310: SNAP Employment and Training Program is unemployed and has voluntarily quit a job without good cause within the 60 days before application"), .no, "for SNAP benefits for a period of three months for the first finding, six months for the second finding and 12 months for the third finding", [], (.fact "for SNAP benefits for a period of three months for the first finding, six months for the second finding and 12 months for the third finding"), .review, 63180⟩,
  -- For ongoing households, when a client subject to the SNAP work requirements is unemployed and has voluntarily quit a job without good cause, the individual shall be ineligible for SNAP benefits for a period of three months for the first finding, six months for the second finding and 12 months for the third finding.
  ⟨.duty, "For ongoing households, the individual", (.fact "when a client subject to the SNAP work requirements is unemployed and has voluntarily quit a job without good cause"), .no, "be ineligible for SNAP benefits for a period of three months for the first finding, six months for the second finding and 12 months for the third finding", [], (.fact "be ineligible for SNAP benefits for a period of three months for the first finding, six months for the second finding and 12 months for the third finding"), .review, 63181⟩,
  -- The entire household shall be ineligible for SNAP benefits for a period of six months if the head of household voluntarily quits a job while participating in the program.
  ⟨.duty, "The entire household", (.fact "if the head of household voluntarily quits a job while participating in the program"), .no, "be ineligible for SNAP benefits for a period of six months", [], (.fact "be ineligible for SNAP benefits for a period of six months"), .review, 63182⟩,
  -- Persons who have been disqualified for quitting a job without good cause will carry their sanction with them if they join a new household.
  ⟨.procedure, "Persons", (.both (.fact "if they join a new household") (.fact "who have been disqualified for quitting a job without good cause")), .no, "carry their sanction with them", [], (.fact "carry their sanction with them"), .review, 63183⟩,
  -- (F) With the exception of the Disqualification for Failure to Comply with a Work Requirement, the Department shall disqualify the individual only, not the entire household.
  ⟨.duty, "With the exception of the Disqualification for Failure to Comply with a Work Requirement, the Department", .yes, .no, "disqualify the individual only, not the entire household", [], (.fact "disqualify the individual only, not the entire household"), .review, 63184⟩,
  -- Once disqualification begins it shall continue uninterrupted, regardless of current eligibility.
  ⟨.duty, "Once disqualification begins it", .yes, .no, "continue uninterrupted, regardless of current eligibility", [], (.fact "continue uninterrupted, regardless of current eligibility"), .draft, 63185⟩,
  -- Repayment shall also continue regardless of current eligibility.
  ⟨.duty, "Repayment", .yes, .no, "also continue regardless of current eligibility", [], (.fact "also continue regardless of current eligibility"), .draft, 63186⟩,
  -- Households cannot be considered categorically eligible if they contain one or more disqualified members in accordance with 106 CMR 365.180: Categorically Eligible Assistance Units.
  ⟨.construction, "Households", (.fact "if they contain one or more disqualified members in accordance with 106 CMR 365.180: Categorically Eligible Assistance Units"), .no, "be considered categorically eligible", [], (.fact "be considered categorically eligible"), .review, 63187⟩,
  -- 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE In the case of IPVs, the period of disqualification shall begin with the first possible month following the date written notification of the ADH decision is received by the household.
  ⟨.duty, "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE In the case of IPVs, the period of disqualification", .yes, .no, "begin with the first possible month following the date written notification of the ADH decision is received by the household", [], (.fact "begin with the first possible month following the date written notification of the ADH decision is received by the household"), .review, 63188⟩
]
def art4975p1 : Array Rule := #[
  -- If the individual waives his or her rights to an ADH in accordance with 106 CMR 367.660 or signs a consent agreement with the court, the length of the disqualification period shall be determined by counting each waiver or agreement as one finding that an IPV was committed.
  ⟨.duty, "the length of the disqualification period", (.fact "If the individual waives his or her rights to an ADH in accordance with 106 CMR 367.660 or signs a consent agreement with the court"), .no, "be determined by counting each waiver or agreement as one finding that an IPV was committed", [], (.fact "be determined by counting each waiver or agreement as one finding that an IPV was committed"), .review, 63189⟩,
  -- In the case of a court conviction, the period of disqualification shall begin with the first possible month after the date of notification to the Department of the court conviction.
  ⟨.duty, "the period of disqualification", (.fact "In the case of a court conviction"), .no, "begin with the first possible month after the date of notification to the Department of the court conviction", [], (.fact "begin with the first possible month after the date of notification to the Department of the court conviction"), .review, 63190⟩,
  -- A household's benefit level shall not be increased as a result of an IPV disqualification.
  ⟨.ban, "A household's benefit level", .yes, .no, "be increased as a result of an IPV disqualification", [], (.fact "be increased as a result of an IPV disqualification"), .review, 63191⟩,
  -- The length of the disqualification for any IPV claim or court conviction established before December 30, 2016 shall be treated in accordance with the standards in effect at the time the IPV claim or court conviction was established, unless otherwise stated.
  ⟨.duty, "The length of the disqualification for any IPV claim or court conviction established before December 30, 2016", .yes, (.fact "unless otherwise stated"), "be treated in accordance with the standards in effect at the time the IPV claim or court conviction was established", [], (.fact "be treated in accordance with the standards in effect at the time the IPV claim or court conviction was established"), .review, 63192⟩
]
def art4975 : Article := ⟨4975,"106 CMR 367.800",(art4975p0 ++ art4975p1)⟩

-- 106 CMR 367.825 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4976p0 : Array Rule := #[
  -- (A) If the hearing official determines the household member(s) did not commit an IPV, the Department shall inform that member(s) in writing of such finding.
  ⟨.duty, "the Department", (.fact "If the hearing official determines the household member(s) did not commit an IPV"), .no, "inform that member(s) in writing of such finding", [], (.fact "inform that member(s) in writing of such finding"), .review, 63193⟩,
  -- The notice shall contain the date the ADH was held, the case number and the findings of the hearing official.
  ⟨.duty, "The notice", .yes, .no, "contain the date the ADH was held, the case number and the findings of the hearing official", [], (.fact "contain the date the ADH was held, the case number and the findings of the hearing official"), .review, 63194⟩,
  -- (B) If the hearing official determines the household member(s) committed an IPV, the Department shall inform the member(s) in writing of the decision, the reason for the decision, and that he or she will be disqualified from the program for the appropriate time period.
  ⟨.duty, "the Department", (.fact "If the hearing official determines the household member(s) committed an IPV"), .no, "inform the member(s) in writing of the decision, the reason for the decision, and that he or she will be disqualified from the program for the appropriate time period", [], (.fact "inform the member(s) in writing of the decision, the reason for the decision, and that he or she will be disqualified from the program for the appropriate time period"), .review, 63195⟩,
  -- The notification shall contain the following information:
  ⟨.duty, "The notification", .yes, .no, "contain the following information", [], (.fact "contain the following information"), .review, 63196⟩,
  -- (1) The case name and number, the amount of the claim, date of decision, the number of months of disqualification, and notification that if the member is no longer participating the disqualification will be deferred until he or she reapplies and is determined to be eligible.
  ⟨.procedure, "The case name and number, the amount of the claim, date of decision, the number of months of disqualification, and notification", (.both (.fact "if the member is no longer participating the disqualification") (.fact "that")), .no, "be deferred until he or she reapplies and is determined to be eligible", [], (.fact "be deferred until he or she reapplies and is determined to be eligible"), .review, 63197⟩,
  -- (2) A separate notice to the remaining household member(s), if any, of the adjusted benefit level or notice that the household must reapply because the certification period has expired.
  ⟨.duty, "A separate notice to the remaining household member(s), of the adjusted benefit level or notice", (.both (.fact "if any") (.fact "that the household")), .no, "reapply because the certification period has expired", [], (.fact "reapply because the certification period has expired"), .review, 63198⟩,
  -- The notification will also contain information regarding the household's right to a fair hearing regarding the new benefit level unless the hearing has already been consolidated with an ADH or a waiver or consent agreement has been filed.
  ⟨.procedure, "The notification", .yes, (.fact "unless the hearing has already been consolidated with an ADH or a waiver or consent agreement has been filed"), "also contain information regarding the household's right to a fair hearing regarding the new benefit level", [], (.fact "also contain information regarding the household's right to a fair hearing regarding the new benefit level"), .review, 63199⟩,
  -- (C) A repayment agreement shall also be sent.
  ⟨.duty, "A repayment agreement", .yes, .no, "also be sent", [], (.fact "also be sent"), .draft, 63200⟩,
  -- This agreement shall contain: (1) the amount owed the Department;
  ⟨.duty, "This agreement", .yes, .no, "contain: (1) the amount owed the Department", [], (.fact "contain: (1) the amount owed the Department"), .review, 63201⟩,
  -- (2) the types and terms of each repayment option;
  ⟨.statement, "", .yes, .no, "(2) the types and terms of each repayment option;", [], (.fact "(2) the types and terms of each repayment option;"), .nonoperative, 63202⟩,
  -- (3) the date repayment must begin;
  ⟨.duty, "the date repayment", .yes, .no, "begin", [], (.fact "begin"), .review, 63203⟩,
  -- (4) a statement that the Department or the household may request renegotiation of the repayment option if there is a change in circumstances;
  ⟨.permission, "a statement", (.both (.fact "if there is a change in circumstances") (.fact "that the Department or the household")), .no, "request renegotiation of the repayment option", [], (.fact "request renegotiation of the repayment option"), .review, 63204⟩,
  -- (5) a statement that the failure to return a completed and signed copy of an agreement acceptable to the Department within 30 days shall result in automatic benefit reduction at a rate of 20% of the household's entitlement or $20, whichever is greater.
  ⟨.duty, "a statement", (.fact "that the failure to return a completed and signed copy of an agreement acceptable to the Department within 30 days"), .no, "result in automatic benefit reduction at a rate of 20% of the household's entitlement or $20, whichever is greater", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "result in automatic benefit reduction at a rate of 20% of the household's entitlement or $20, whichever is greater"), .review, 63205⟩,
  -- The agreement shall also include a statement that benefit reduction shall last until the agreement is filed or the claim is repaid and that benefit reduction will be reimposed at any time if any terms of the agreement are not honored;
  ⟨.duty, "The agreement", (.fact "if any terms of the agreement are not honored"), .no, "also include a statement that benefit reduction shall last until the agreement is filed or the claim is repaid and that benefit reduction will be reimposed at any time", [], (.fact "also include a statement that benefit reduction shall last until the agreement is filed or the claim is repaid and that benefit reduction will be reimposed at any time"), .review, 63206⟩,
  -- (6) an accounting of any amount offset;
  ⟨.statement, "", .yes, .no, "(6) an accounting of any amount offset;", [], (.fact "(6) an accounting of any amount offset;"), .nonoperative, 63207⟩,
  -- (7) a statement that recoupment shall begin as soon as possible after the agreement is filed;
  ⟨.duty, "a statement", (.fact "that recoupment"), .no, "begin as soon as possible after the agreement is filed", [], (.fact "begin as soon as possible after the agreement is filed"), .review, 63208⟩,
  -- (8) the date the disqualification period will begin;
  ⟨.procedure, "the date the disqualification period", .yes, .no, "begin", [], (.fact "begin"), .review, 63209⟩,
  -- and (9) a statement that no agreement shall be made which will allow a smaller payment than could be collected through automatic benefit reduction.
  ⟨.duty, "and (9) a statement", (.fact "that no agreement"), .no, "be made which will allow a smaller payment than could be collected through automatic benefit reduction", [], (.fact "be made which will allow a smaller payment than could be collected through automatic benefit reduction"), .review, 63210⟩
]
def art4976 : Article := ⟨4976,"106 CMR 367.825",art4976p0⟩

-- 106 CMR 367.840 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4977p0 : Array Rule := #[
  -- Any SNAP disqualification from another state due to an IPV will be upheld in Massachusetts as if the decision originated in Massachusetts.
  ⟨.procedure, "Any SNAP disqualification from another state due to an IPV", (.fact "if the decision originated in Massachusetts"), .no, "be upheld in Massachusetts as", [], (.fact "be upheld in Massachusetts as"), .review, 63211⟩
]
def art4977 : Article := ⟨4977,"106 CMR 367.840",art4977p0⟩

-- 106 CMR 367.850 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4978p0 : Array Rule := #[
  -- A case of an alleged intentional program violation may be taken to a court of appropriate jurisdiction for civil or criminal prosecution.
  ⟨.permission, "A case of an alleged intentional program violation", .yes, .no, "be taken to a court of appropriate jurisdiction for civil or criminal prosecution", [], (.fact "be taken to a court of appropriate jurisdiction for civil or criminal prosecution"), .review, 63212⟩,
  -- 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE
  ⟨.statement, "", .yes, .no, "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE", [], (.fact "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE"), .nonoperative, 63213⟩
]
def art4978 : Article := ⟨4978,"106 CMR 367.850",art4978p0⟩

-- 106 CMR 367.900 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4979p0 : Array Rule := #[
  -- The Department shall disqualify an individual(s) found guilty of an IPV by the court, in accordance with 106 CMR 367.800, unless otherwise ordered by the court.
  ⟨.duty, "The Department", .yes, (.fact "unless otherwise ordered by the court"), "disqualify an individual(s) found guilty of an IPV by the court, in accordance with 106 CMR 367.800", [], (.fact "disqualify an individual(s) found guilty of an IPV by the court, in accordance with 106 CMR 367.800"), .review, 63214⟩,
  -- The Department shall begin the disqualification period with the first possible month after the date the disqualification was ordered.
  ⟨.duty, "The Department", .yes, .no, "begin the disqualification period with the first possible month after the date the disqualification was ordered", [], (.fact "begin the disqualification period with the first possible month after the date the disqualification was ordered"), .draft, 63215⟩
]
def art4979 : Article := ⟨4979,"106 CMR 367.900",art4979p0⟩

-- 106 CMR 367.925 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4980p0 : Array Rule := #[
  -- If the court finds the member guilty of an IPV, a written notice of the decision shall be sent to the client before the period of disqualification, whenever possible, in accordance with 106 CMR 367.825(B) and (C).
  ⟨.duty, "a written notice of the decision", (.both (.fact "If the court finds the member guilty of an IPV") (.fact "whenever possible, in accordance with 106 CMR 367.825(B) and (C)")), .no, "be sent to the client before the period of disqualification", [], (.fact "be sent to the client before the period of disqualification"), .review, 63216⟩,
  -- This notice shall inform the member of the decision and shall be in accordance with 106 CMR 367.825(B) and (C).
  ⟨.duty, "This notice", .yes, .no, "inform the member of the decision and shall be in accordance with 106 CMR 367.825(B) and (C)", [], (.both (.fact "inform the member of the decision") (.fact "be in accordance with 106 CMR 367.825(B) and (C)")), .review, 63217⟩,
  -- Disqualification shall begin within 45 days of the court order, unless such time frame is contrary to the court order.
  ⟨.duty, "Disqualification", .yes, (.fact "unless such time frame is contrary to the court order"), "begin within 45 days of the court order", [⟨"within 45 days",.le,45,1,"day"⟩], (.both (.fact "begin") (.quantity "elapsed | within 45 days of the court order" ⟨"within 45 days",.le,45,1,"day"⟩)), .review, 63218⟩
]
def art4980 : Article := ⟨4980,"106 CMR 367.925",art4980p0⟩

-- 106 CMR 367.950 https://www.mass.gov/regulations/106-CMR-36700-supplemental-nutrition-assistance-program-snap-violations-hearings-and-claims
def art4981p0 : Array Rule := #[
  -- In cases where an IPV decision is overturned or reversed by a court of appropriate jurisdiction, the Department shall reinstate the individual in the program if the household is eligible.
  ⟨.duty, "In cases the Department", (.both (.fact "where an IPV decision is overturned or reversed by a court of appropriate jurisdiction") (.fact "if the household is eligible")), .no, "reinstate the individual in the program", [], (.fact "reinstate the individual in the program"), .review, 63219⟩,
  -- The Department shall restore any benefits that were lost as a result of the disqualification.
  ⟨.duty, "The Department", .yes, .no, "restore any benefits that were lost as a result of the disqualification", [], (.fact "restore any benefits that were lost as a result of the disqualification"), .draft, 63220⟩,
  -- REGULATORY AUTHORITY 106 CMR 367.000: M.G.L. c. 18, § 10.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 106 CMR 367.000: M.G.L. c. 18, § 10.", [], (.fact "REGULATORY AUTHORITY 106 CMR 367.000: M.G.L. c. 18, § 10."), .nonoperative, 63221⟩
]
def art4981 : Article := ⟨4981,"106 CMR 367.950",art4981p0⟩

-- 106 CMR 701.050 https://www.mass.gov/regulations/106-CMR-70100-transitional-cash-assistance-programs-general-policies
def art4982p0 : Array Rule := #[
  -- The policies described in this chapter are the basis for the administration and function of both the Transitional Aid to Families with Dependent Children (TAFDC) and Emergency Aid to the Elderly, Disabled and Children (EAEDC) programs;
  ⟨.statement, "", .yes, .no, "The policies described in this chapter are the basis for the administration and function of both the Transitional Aid to Families with Dependent Children (TAFDC) and Emergency Aid to the Elderly, Disabled and Children (EAEDC) programs;", [], (.fact "The policies described in this chapter are the basis for the administration and function of both the Transitional Aid to Families with Dependent Children (TAFDC) and Emergency Aid to the Elderly, Disabled and Children (EAEDC) programs;"), .nonoperative, 63222⟩,
  -- specific eligibility policies for TAFDC and EAEDC are found in 106 CMR 703.000: Nonfinancial Eligibility and 704.000: Financial Eligibility.
  ⟨.statement, "", .yes, .no, "specific eligibility policies for TAFDC and EAEDC are found in 106 CMR 703.000: Nonfinancial Eligibility and 704.000: Financial Eligibility.", [], (.fact "specific eligibility policies for TAFDC and EAEDC are found in 106 CMR 703.000: Nonfinancial Eligibility and 704.000: Financial Eligibility."), .nonoperative, 63223⟩
]
def art4982 : Article := ⟨4982,"106 CMR 701.050",art4982p0⟩

-- 106 CMR 701.100 https://www.mass.gov/regulations/106-CMR-70100-transitional-cash-assistance-programs-general-policies
def art4983p0 : Array Rule := #[
  -- The programs administered by the Department include:
  ⟨.inclusion, "The programs administered by the Department", .yes, .no, "The programs administered by the Department include:", [], (.fact "The programs administered by the Department include:"), .review, 63224⟩,
  -- (A) Transitional Aid to Families with Dependent Children (TAFDC);
  ⟨.statement, "", .yes, .no, "(A) Transitional Aid to Families with Dependent Children (TAFDC);", [], (.fact "(A) Transitional Aid to Families with Dependent Children (TAFDC);"), .nonoperative, 63225⟩,
  -- (B) State Supplement Program (SSP) to the Supplemental Security Income (SSI) program;
  ⟨.statement, "", .yes, .no, "(B) State Supplement Program (SSP) to the Supplemental Security Income (SSI) program;", [], (.fact "(B) State Supplement Program (SSP) to the Supplemental Security Income (SSI) program;"), .nonoperative, 63226⟩,
  -- (C) Emergency Aid to the Elderly, Disabled and Children (EAEDC);
  ⟨.statement, "", .yes, .no, "(C) Emergency Aid to the Elderly, Disabled and Children (EAEDC);", [], (.fact "(C) Emergency Aid to the Elderly, Disabled and Children (EAEDC);"), .nonoperative, 63227⟩,
  -- and (D) Supplemental Nutrition Assistance Program (SNAP).
  ⟨.statement, "", .yes, .no, "and (D) Supplemental Nutrition Assistance Program (SNAP).", [], (.fact "and (D) Supplemental Nutrition Assistance Program (SNAP)."), .nonoperative, 63228⟩,
  -- The administrative and eligibility requirements of these programs are provided in the appropriate Department regulations.
  ⟨.statement, "", .yes, .no, "The administrative and eligibility requirements of these programs are provided in the appropriate Department regulations.", [], (.fact "The administrative and eligibility requirements of these programs are provided in the appropriate Department regulations."), .nonoperative, 63229⟩,
  -- Benefits of other programs that may be available to clients, such as SNAP benefits, are found in 106 CMR 705.000: Related Benefits.
  ⟨.permission, "Benefits of other programs", (.fact "that"), .no, "be available to clients, such as SNAP benefits, are found in 106 CMR 705.000: Related Benefits", [], (.fact "be available to clients, such as SNAP benefits, are found in 106 CMR 705.000: Related Benefits"), .review, 63230⟩,
  -- (Mass. Register #1465 3/18/22) 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE
  ⟨.statement, "", .yes, .no, "(Mass. Register #1465 3/18/22) 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE", [], (.fact "(Mass. Register #1465 3/18/22) 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE"), .nonoperative, 63231⟩
]
def art4983 : Article := ⟨4983,"106 CMR 701.100",art4983p0⟩

-- 106 CMR 701.110 https://www.mass.gov/regulations/106-CMR-70100-transitional-cash-assistance-programs-general-policies
def art4984p0 : Array Rule := #[
  -- (A) TAFDC and EAEDC-family clients may receive MassHealth and SNAP benefits while on TAFDC or EAEDC.
  ⟨.permission, "TAFDC and EAEDC-family clients", .yes, .no, "receive MassHealth and SNAP benefits while on TAFDC or EAEDC", [], (.fact "receive MassHealth and SNAP benefits while on TAFDC or EAEDC"), .review, 63232⟩,
  -- Any individual who is a TAFDC client is not concurrently eligible for EAEDC, Supplemental Security Income (SSI), State Supplement Program (SSP) to the Supplemental Security Income or State Veterans Services Benefits (VSB).
  ⟨.statement, "", .yes, .no, "Any individual who is a TAFDC client is not concurrently eligible for EAEDC, Supplemental Security Income (SSI), State Supplement Program (SSP) to the Supplemental Security Income or State Veterans Services Benefits (VSB).", [], (.fact "Any individual who is a TAFDC client is not concurrently eligible for EAEDC, Supplemental Security Income (SSI), State Supplement Program (SSP) to the Supplemental Security Income or State Veterans Services Benefits (VSB)."), .nonoperative, 63233⟩,
  -- Any individual who is an EAEDC client is not concurrently eligible for TAFDC, SSI, SSP or SVSB.
  ⟨.statement, "", .yes, .no, "Any individual who is an EAEDC client is not concurrently eligible for TAFDC, SSI, SSP or SVSB.", [], (.fact "Any individual who is an EAEDC client is not concurrently eligible for TAFDC, SSI, SSP or SVSB."), .nonoperative, 63234⟩,
  -- (B) An individual is ineligible for TAFDC if he or she:
  ⟨.exclusion, "An individual", (.fact "if he or she"), .no, "for TAFDC", [], (.fact "for TAFDC"), .review, 63235⟩,
  -- (1) is fleeing to avoid prosecution, custody or confinement after conviction, under the laws of the place from which the individual flees, for a crime or an attempt to commit a crime, on or after September 26, 1996, which is a felony under the laws of the place from which the individual flees, or which, in the state of New Jersey, is a high misdemeanor under the laws of such state;
  ⟨.statement, "", .yes, .no, "(1) is fleeing to avoid prosecution, custody or confinement after conviction, under the laws of the place from which the individual flees, for a crime or an attempt to commit a crime, on or after September 26, 1996, which is a felony under the laws of the place from which the individual flees, or which, in the state of New Jersey, is a high misdemeanor under the laws of such state;", [], (.fact "(1) is fleeing to avoid prosecution, custody or confinement after conviction, under the laws of the place from which the individual flees, for a crime or an attempt to commit a crime, on or after September 26, 1996, which is a felony under the laws of the place from which the individual flees, or which, in the state of New Jersey, is a high misdemeanor under the laws of such state;"), .nonoperative, 63236⟩,
  -- or (2) is violating a condition of probation or parole imposed on or after September 26, 1996 under federal or state law.
  ⟨.statement, "", .yes, .no, "or (2) is violating a condition of probation or parole imposed on or after September 26, 1996 under federal or state law.", [], (.fact "or (2) is violating a condition of probation or parole imposed on or after September 26, 1996 under federal or state law."), .nonoperative, 63237⟩,
  -- (C) An individual is ineligible for TAFDC and EAEDC if he or she has an outstanding default or arrest warrant against him or her issued by any court of the Commonwealth of Massachusetts.
  ⟨.exclusion, "An individual", (.fact "if he or she has an outstanding default or arrest warrant against him or her issued by any court of the Commonwealth of Massachusetts"), .no, "for TAFDC and EAEDC", [], (.fact "for TAFDC and EAEDC"), .review, 63238⟩
]
def art4984 : Article := ⟨4984,"106 CMR 701.110",art4984p0⟩

-- 106 CMR 701.200 https://www.mass.gov/regulations/106-CMR-70100-transitional-cash-assistance-programs-general-policies
def art4985p0 : Array Rule := #[
  -- The Transitional Aid to Families with Dependent Children (TAFDC) program provides financial assistance and employment-related services to families with dependent children.
  ⟨.statement, "", .yes, .no, "The Transitional Aid to Families with Dependent Children (TAFDC) program provides financial assistance and employment-related services to families with dependent children.", [], (.fact "The Transitional Aid to Families with Dependent Children (TAFDC) program provides financial assistance and employment-related services to families with dependent children."), .nonoperative, 63239⟩,
  -- The TAFDC program is subject to appropriation and is administered by the Department in accordance with M.G.L. c. 118 and other relevant statutes and the rules, regulations and policies.
  ⟨.scope, "The TAFDC program", .yes, .no, "appropriation and is administered by the Department in accordance with M.G.L. c. 118 and other relevant statutes and the rules, regulations and policies", [], (.fact "appropriation and is administered by the Department in accordance with M.G.L. c. 118 and other relevant statutes and the rules, regulations and policies"), .review, 63240⟩,
  -- TAFDC regulations implement St. 1995, c. 5.
  ⟨.statement, "", .yes, .no, "TAFDC regulations implement St. 1995, c. 5.", [], (.fact "TAFDC regulations implement St. 1995, c. 5."), .nonoperative, 63241⟩,
  -- TAFDC seeks to integrate clients into the work force and break the cycle of poverty.
  ⟨.statement, "", .yes, .no, "TAFDC seeks to integrate clients into the work force and break the cycle of poverty.", [], (.fact "TAFDC seeks to integrate clients into the work force and break the cycle of poverty."), .nonoperative, 63242⟩,
  -- The major program objectives include:
  ⟨.inclusion, "The major program objectives", .yes, .no, "The major program objectives include:", [], (.fact "The major program objectives include:"), .review, 63243⟩,
  -- (1) requiring work and individual responsibility;
  ⟨.statement, "", .yes, .no, "(1) requiring work and individual responsibility;", [], (.fact "(1) requiring work and individual responsibility;"), .nonoperative, 63244⟩,
  -- (2) making public assistance transitional in nature by assisting families in crisis without allowing welfare to become a way of life;
  ⟨.statement, "", .yes, .no, "(2) making public assistance transitional in nature by assisting families in crisis without allowing welfare to become a way of life;", [], (.fact "(2) making public assistance transitional in nature by assisting families in crisis without allowing welfare to become a way of life;"), .nonoperative, 63245⟩,
  -- (3) maintaining and strengthening family life;
  ⟨.statement, "", .yes, .no, "(3) maintaining and strengthening family life;", [], (.fact "(3) maintaining and strengthening family life;"), .nonoperative, 63246⟩,
  -- and (4) encouraging teenage parents to live with their families or in supportive living situations and obtain basic educational achievements.
  ⟨.statement, "", .yes, .no, "and (4) encouraging teenage parents to live with their families or in supportive living situations and obtain basic educational achievements.", [], (.fact "and (4) encouraging teenage parents to live with their families or in supportive living situations and obtain basic educational achievements."), .nonoperative, 63247⟩,
  -- The Emergency Aid to the Elderly, Disabled and Children (EAEDC) Program provides financial assistance to qualified elderly and disabled persons, participants in MRC programs, and certain families who meet the program requirements.
  ⟨.statement, "", .yes, .no, "The Emergency Aid to the Elderly, Disabled and Children (EAEDC) Program provides financial assistance to qualified elderly and disabled persons, participants in MRC programs, and certain families who meet the program requirements.", [], (.fact "The Emergency Aid to the Elderly, Disabled and Children (EAEDC) Program provides financial assistance to qualified elderly and disabled persons, participants in MRC programs, and certain families who meet the program requirements."), .nonoperative, 63248⟩,
  -- EAEDC is subject to appropriation and is administered by the Department in accordance with M.G.L. c. 117A and other relevant statutes and the rules, regulations and policies.
  ⟨.scope, "EAEDC", .yes, .no, "appropriation and is administered by the Department in accordance with M.G.L. c. 117A and other relevant statutes and the rules, regulations and policies", [], (.fact "appropriation and is administered by the Department in accordance with M.G.L. c. 117A and other relevant statutes and the rules, regulations and policies"), .review, 63249⟩,
  -- The authoritative text of the regulations is published by the Secretary of State of the Commonwealth of Massachusetts.
  ⟨.statement, "", .yes, .no, "The authoritative text of the regulations is published by the Secretary of State of the Commonwealth of Massachusetts.", [], (.fact "The authoritative text of the regulations is published by the Secretary of State of the Commonwealth of Massachusetts."), .nonoperative, 63250⟩,
  -- Copies of the regulations are available to the public at the Department's area offices.
  ⟨.statement, "", .yes, .no, "Copies of the regulations are available to the public at the Department's area offices.", [], (.fact "Copies of the regulations are available to the public at the Department's area offices."), .nonoperative, 63251⟩
]
def art4985 : Article := ⟨4985,"106 CMR 701.200",art4985p0⟩

-- 106 CMR 701.210 https://www.mass.gov/regulations/106-CMR-70100-transitional-cash-assistance-programs-general-policies
def art4986p0 : Array Rule := #[
  -- Benefits provided by the Department are available to eligible applicants and clients on a statewide basis.
  ⟨.statement, "", .yes, .no, "Benefits provided by the Department are available to eligible applicants and clients on a statewide basis.", [], (.fact "Benefits provided by the Department are available to eligible applicants and clients on a statewide basis."), .nonoperative, 63252⟩,
  -- The standards for calculating financial eligibility and the amount of assistance are established on an objective and equitable basis.
  ⟨.procedure, "The standards for calculating financial eligibility and the amount of assistance", .yes, .no, "an objective and equitable basis", [], (.fact "an objective and equitable basis"), .review, 63253⟩
]
def art4986 : Article := ⟨4986,"106 CMR 701.210",art4986p0⟩

-- 106 CMR 701.220 https://www.mass.gov/regulations/106-CMR-70100-transitional-cash-assistance-programs-general-policies
def art4987p0 : Array Rule := #[
  -- Clients receive benefits through the Department.
  ⟨.statement, "", .yes, .no, "Clients receive benefits through the Department.", [], (.fact "Clients receive benefits through the Department."), .nonoperative, 63254⟩,
  -- It is the Department's responsibility to:
  ⟨.statement, "", .yes, .no, "It is the Department's responsibility to:", [], (.fact "It is the Department's responsibility to:"), .nonoperative, 63255⟩,
  -- (A) Tell applicants and clients of the requirements and benefits of the program;
  ⟨.statement, "", .yes, .no, "(A) Tell applicants and clients of the requirements and benefits of the program;", [], (.fact "(A) Tell applicants and clients of the requirements and benefits of the program;"), .nonoperative, 63256⟩,
  -- (B) Tell applicants and clients of their rights and responsibilities;
  ⟨.statement, "", .yes, .no, "(B) Tell applicants and clients of their rights and responsibilities;", [], (.fact "(B) Tell applicants and clients of their rights and responsibilities;"), .nonoperative, 63257⟩,
  -- (C) Respect the rights of applicants and clients;
  ⟨.statement, "", .yes, .no, "(C) Respect the rights of applicants and clients;", [], (.fact "(C) Respect the rights of applicants and clients;"), .nonoperative, 63258⟩,
  -- (D) Determine eligibility and amount of the grant;
  ⟨.statement, "", .yes, .no, "(D) Determine eligibility and amount of the grant;", [], (.fact "(D) Determine eligibility and amount of the grant;"), .nonoperative, 63259⟩,
  -- 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE
  ⟨.statement, "", .yes, .no, "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE", [], (.fact "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE"), .nonoperative, 63260⟩,
  -- (E) Inform applicants who are denied benefits of the availability of other Department programs for which they may be eligible;
  ⟨.permission, "Inform applicants", (.fact "who are denied benefits of the availability of other Department programs for which they"), .no, "be eligible", [], (.fact "be eligible"), .review, 63261⟩,
  -- (F) Make necessary referrals for related benefits and services;
  ⟨.statement, "", .yes, .no, "(F) Make necessary referrals for related benefits and services;", [], (.fact "(F) Make necessary referrals for related benefits and services;"), .nonoperative, 63262⟩,
  -- and (G) Perform administrative activities required.
  ⟨.statement, "", .yes, .no, "and (G) Perform administrative activities required.", [], (.fact "and (G) Perform administrative activities required."), .nonoperative, 63263⟩
]
def art4987 : Article := ⟨4987,"106 CMR 701.220",art4987p0⟩

-- 106 CMR 701.225 https://www.mass.gov/regulations/106-CMR-70100-transitional-cash-assistance-programs-general-policies
def art4988p0 : Array Rule := #[
  -- A client must not use cash assistance funds held on an electronic benefit card for the purchase of alcoholic beverages as defined in M.G.L. c. 138, § 1;
  ⟨.ban, "A client", .yes, .no, "use cash assistance funds held on an electronic benefit card for the purchase of alcoholic beverages as defined in M.G.L. c. 138, § 1", [], (.fact "use cash assistance funds held on an electronic benefit card for the purchase of alcoholic beverages as defined in M.G.L. c. 138, § 1"), .review, 63264⟩,
  -- lottery tickets or tobacco products as defined in M.G.L. c. 64C, § 1;
  ⟨.statement, "", .yes, .no, "lottery tickets or tobacco products as defined in M.G.L. c. 64C, § 1;", [], (.fact "lottery tickets or tobacco products as defined in M.G.L. c. 64C, § 1;"), .nonoperative, 63265⟩,
  -- visual material or performances intended to create or simulate sexual conduct or sexual excitement as defined in M.G.L. c. 272, § 31;
  ⟨.definition, "visual material or performances intended to create or simulate sexual conduct or sexual excitement", .yes, .no, "M.G.L. c. 272, § 31", [], (.fact "M.G.L. c. 272, § 31"), .review, 63266⟩,
  -- firearms and ammunition as defined in M.G.L. c. 140, § 121;
  ⟨.definition, "firearms and ammunition", .yes, .no, "M.G.L. c. 140, § 121", [], (.fact "M.G.L. c. 140, § 121"), .review, 63267⟩,
  -- tattoos or body piercings; jewelry;
  ⟨.statement, "", .yes, .no, "tattoos or body piercings; jewelry;", [], (.fact "tattoos or body piercings; jewelry;"), .nonoperative, 63268⟩,
  -- televisions, stereos, video games or consoles at rent-to-own stores;
  ⟨.statement, "", .yes, .no, "televisions, stereos, video games or consoles at rent-to-own stores;", [], (.fact "televisions, stereos, video games or consoles at rent-to-own stores;"), .nonoperative, 63269⟩,
  -- vacation services; gambling as defined in M.G.L. c. 23K, § 2;
  ⟨.definition, "vacation services; gambling", .yes, .no, "M.G.L. c. 23K, § 2", [], (.fact "M.G.L. c. 23K, § 2"), .review, 63270⟩,
  -- and/or for the payment to the commonwealth or any political subdivision thereof for fees, fines, bail or bail bonds ordered by a court.
  ⟨.statement, "", .yes, .no, "and/or for the payment to the commonwealth or any political subdivision thereof for fees, fines, bail or bail bonds ordered by a court.", [], (.fact "and/or for the payment to the commonwealth or any political subdivision thereof for fees, fines, bail or bail bonds ordered by a court."), .nonoperative, 63271⟩,
  -- Any cash assistance client found to have knowingly used cash assistance benefits in violation of 106 CMR 701.225 shall be required to reimburse the Department for the full amount of such use and may be subject to disqualification from the cash assistance programs.
  ⟨.duty, "Any cash assistance client found to have knowingly used cash assistance benefits in violation of 106 CMR 701.225", (.fact "subject to disqualification from the cash assistance programs"), .no, "be required to reimburse the Department for the full amount of such use and may be", [], (.fact "be required to reimburse the Department for the full amount of such use and may be"), .review, 63272⟩
]
def art4988 : Article := ⟨4988,"106 CMR 701.225",art4988p0⟩

-- 106 CMR 701.230 https://www.mass.gov/regulations/106-CMR-70100-transitional-cash-assistance-programs-general-policies
def art4989p0 : Array Rule := #[
  -- (A) Requirements. (1) A Social Security Number (SSN) must be given for each applicant for TAFDC or EAEDC, unless good cause exists in accordance with 106 CMR 701.230(C).
  ⟨.duty, "Requirements. (1) A Social Security Number (SSN)", .yes, (.fact "unless good cause exists in accordance with 106 CMR 701.230(C)"), "be given for each applicant for TAFDC or EAEDC", [], (.fact "be given for each applicant for TAFDC or EAEDC"), .review, 63273⟩,
  -- (2) If an SSN cannot be given for each applicant applying for TAFDC or EAEDC, the applicant must provide to the Department written verification from SSA stating that the SSN cannot be provided, but that person:
  ⟨.ban, "", (.fact "If an SSN"), .no, "be given for each applicant applying for TAFDC or EAEDC, the applicant must provide to the Department written verification from SSA stating that the SSN cannot be provided, but that person", [], (.fact "be given for each applicant applying for TAFDC or EAEDC, the applicant must provide to the Department written verification from SSA stating that the SSN cannot be provided, but that person"), .review, 63274⟩,
  -- (a) has applied for an SSN; or (b) has asked that an already-existing SSN be validated.
  ⟨.statement, "", .yes, .no, "(a) has applied for an SSN; or (b) has asked that an already-existing SSN be validated.", [], (.fact "(a) has applied for an SSN; or (b) has asked that an already-existing SSN be validated."), .nonoperative, 63275⟩,
  -- (3) TAFDC or EAEDC may not be denied, delayed or decreased while waiting for the issuance or verification of an SSN if the applicant or client has met the requirements specified in 106 CMR 701.230(A) and (B).
  ⟨.ban, "TAFDC or EAEDC", (.fact "if the applicant or client has met the requirements specified in 106 CMR 701.230(A) and (B)"), .no, "be denied, delayed or decreased while waiting for the issuance or verification of an SSN", [], (.fact "be denied, delayed or decreased while waiting for the issuance or verification of an SSN"), .review, 63276⟩,
  -- (4) Each applicant for TAFDC or EAEDC who does not meet the SSN requirement must be excluded from the assistance unit.
  ⟨.duty, "Each applicant for TAFDC or EAEDC", (.fact "who does not meet the SSN requirement"), .no, "be excluded from the assistance unit", [], (.fact "be excluded from the assistance unit"), .review, 63277⟩,
  -- An otherwise eligible applicant or client excluded from the assistance unit for not meeting the SSN requirements becomes eligible upon meeting these requirements.
  ⟨.statement, "", .yes, .no, "An otherwise eligible applicant or client excluded from the assistance unit for not meeting the SSN requirements becomes eligible upon meeting these requirements.", [], (.fact "An otherwise eligible applicant or client excluded from the assistance unit for not meeting the SSN requirements becomes eligible upon meeting these requirements."), .nonoperative, 63278⟩,
  -- (5) A temporary identification number shall be provided for an applicant or client who is rd an expectant mother in the 33 week of pregnancy as a single grantee or a child younger than four months old.
  ⟨.duty, "A temporary identification number", .yes, .no, "be provided for an applicant or client who is rd an expectant mother in the 33 week of pregnancy as a single grantee or a child younger than four months old", [], (.fact "be provided for an applicant or client who is rd an expectant mother in the 33 week of pregnancy as a single grantee or a child younger than four months old"), .review, 63279⟩,
  -- This number shall be valid for not more than three months.
  ⟨.construction, "This number", .yes, .no, "be valid for not more than three months", [⟨"not more than three months",.le,3,1,"month"⟩], (.fact "be valid for not more than three months"), .review, 63280⟩,
  -- Failure to provide a valid SSN within three months shall result in the termination of the client's benefits until a valid SSN is provided and verified by the Department.
  ⟨.duty, "Failure to provide a valid SSN within three months", .yes, .no, "result in the termination of the client's benefits until a valid SSN is provided and verified by the Department", [⟨"within three months",.le,3,1,"month"⟩], (.fact "result in the termination of the client's benefits until a valid SSN is provided and verified by the Department"), .review, 63281⟩,
  -- 106 CMR 701.230(A)(5) shall not apply to clients who are present in the United States under one of the eligible noncitizen statuses as described in 106 CMR 703.430(A): Eligible TAFDC Noncitizen Status or 703.440(A): Eligible Noncitizen EAEDC Status or a victim of domestic violence who has a pending petition for legal status under the federal Violence Against Women Act.
  ⟨.exceptionRule, "106 CMR 701.230(A)(5)", .yes, .no, "to clients who are present in the United States under one of the eligible noncitizen statuses as described in 106 CMR 703.430(A): Eligible TAFDC Noncitizen Status or 703.440(A): Eligible Noncitizen EAEDC Status or a victim of domestic violence who has a pending petition for legal status under the federal Violence Against Women Act", [], (.fact "to clients who are present in the United States under one of the eligible noncitizen statuses as described in 106 CMR 703.430(A): Eligible TAFDC Noncitizen Status or 703.440(A): Eligible Noncitizen EAEDC Status or a victim of domestic violence who has a pending petition for legal status under the federal Violence Against Women Act"), .review, 63282⟩,
  -- (B) Verification. (1) The Department verifies the SSN of each applicant for TAFDC or EAEDC by computer match with SSA.
  ⟨.statement, "", .yes, .no, "(B) Verification. (1) The Department verifies the SSN of each applicant for TAFDC or EAEDC by computer match with SSA.", [], (.fact "(B) Verification. (1) The Department verifies the SSN of each applicant for TAFDC or EAEDC by computer match with SSA."), .nonoperative, 63283⟩,
  -- (2) Any applicant or client who cannot give an SSN, who cannot have an SSN verified by Social Security Administration (SSA) computer match or has more than one SSN is verified by SSA computer match, must provide a written statement from SSA, verifying that he or she has applied for an SSN, has applied to have an already-existing number validated, or has made every effort to supply SSA with the information necessary to apply for an SSN, or to apply to have an already-existing number validated.
  ⟨.ban, "Any applicant or client", (.fact "who"), .no, "give an SSN, who cannot have an SSN verified by Social Security Administration (SSA) computer match or has more than one SSN is verified by SSA computer match, must provide a written statement from SSA, verifying that he or she has applied for an SSN, has applied to have an already-existing number validated, or has made every effort to supply SSA with the information necessary to apply for an SSN, or to apply to have an already-existing number validated", [], (.fact "give an SSN, who cannot have an SSN verified by Social Security Administration (SSA) computer match or has more than one SSN is verified by SSA computer match, must provide a written statement from SSA, verifying that he or she has applied for an SSN, has applied to have an already-existing number validated, or has made every effort to supply SSA with the information necessary to apply for an SSN, or to apply to have an already-existing number validated"), .review, 63284⟩,
  -- Once the SSN has been issued or validated, the Department will verify the SSN by computer match with SSA.
  ⟨.procedure, "Once the SSN has been issued or validated, the Department", .yes, .no, "verify the SSN by computer match with SSA", [], (.fact "verify the SSN by computer match with SSA"), .review, 63285⟩,
  -- 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE
  ⟨.statement, "", .yes, .no, "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE", [], (.fact "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE"), .nonoperative, 63286⟩,
  -- (C) Determining Good Cause. (1) Good cause for failure to comply with 106 CMR 701.230(A) exists when there is evidence or collateral information that the applicant or client has made every effort to provide SSA the necessary information to apply for an SSN or to apply to have an already-existing SSN validated.
  ⟨.scope, "Determining Good Cause. (1) Good cause for failure to comply with 106 CMR 701.230(A) exists", (.fact "when there is evidence or collateral information that the applicant or client has made every effort to provide SSA the necessary information to apply for an SSN or to"), .no, "have an already-existing SSN validated", [], (.fact "have an already-existing SSN validated"), .review, 63287⟩,
  -- Good cause must be verified monthly until the SSN is provided and verified by computer match with SSA in accordance with 106 CMR 701.230(A)(3).
  ⟨.duty, "Good cause", .yes, .no, "be verified monthly until the SSN is provided and verified by computer match with SSA in accordance with 106 CMR 701.230(A)(3)", [], (.fact "be verified monthly until the SSN is provided and verified by computer match with SSA in accordance with 106 CMR 701.230(A)(3)"), .review, 63288⟩,
  -- (2) Good cause for failure to comply with 106 CMR 701.230(A) exists when a noncitizen indicates an unwillingness or inability to provide, or apply for, an SSN due to immigration status in accordance with 106 CMR 703.430: TAFDC Noncitizen Status.
  ⟨.statement, "", .yes, .no, "(2) Good cause for failure to comply with 106 CMR 701.230(A) exists when a noncitizen indicates an unwillingness or inability to provide, or apply for, an SSN due to immigration status in accordance with 106 CMR 703.430: TAFDC Noncitizen Status.", [], (.fact "(2) Good cause for failure to comply with 106 CMR 701.230(A) exists when a noncitizen indicates an unwillingness or inability to provide, or apply for, an SSN due to immigration status in accordance with 106 CMR 703.430: TAFDC Noncitizen Status."), .nonoperative, 63289⟩,
  -- The noncitizen however, must be excluded from the assistance unit.
  ⟨.duty, "The noncitizen however", .yes, .no, "be excluded from the assistance unit", [], (.fact "be excluded from the assistance unit"), .review, 63290⟩,
  -- (D) Right to Know Uses of Social Security Numbers.
  ⟨.statement, "", .yes, .no, "(D) Right to Know Uses of Social Security Numbers.", [], (.fact "(D) Right to Know Uses of Social Security Numbers."), .nonoperative, 63291⟩,
  -- The applicant or client has the right to know how the Department will use his or her SSN and the SSNs of all members of the assistance unit.
  ⟨.right, "The applicant or client", .yes, .no, "know how the Department will use his or her SSN and the SSNs of all members of the assistance unit", [], (.fact "know how the Department will use his or her SSN and the SSNs of all members of the assistance unit"), .review, 63292⟩,
  -- At the time the applicant is given the application form and at reevaluation, he or she will also be given written notice on a form prescribed by the Department explaining the following:
  ⟨.procedure, "At the time the applicant is given the application form and at reevaluation, he or she", .yes, .no, "also be given written notice on a form prescribed by the Department explaining the following", [], (.fact "also be given written notice on a form prescribed by the Department explaining the following"), .review, 63293⟩,
  -- (1) The Department will use the SSN to prevent duplicate participation, to facilitate mass changes in benefits and to determine the accuracy of the information given by the applicant or client;
  ⟨.procedure, "The Department", .yes, .no, "use the SSN to prevent duplicate participation, to facilitate mass changes in benefits and to determine the accuracy of the information given by the applicant or client", [], (.fact "use the SSN to prevent duplicate participation, to facilitate mass changes in benefits and to determine the accuracy of the information given by the applicant or client"), .review, 63294⟩,
  -- (2) SSNs will be computer cross-checked with SSNs appearing in other personal data files;
  ⟨.procedure, "SSNs", .yes, .no, "be computer cross-checked with SSNs appearing in other personal data files", [], (.fact "be computer cross-checked with SSNs appearing in other personal data files"), .review, 63295⟩,
  -- and (3) The Department will regularly use the SSN to obtain and use wage and benefit information from other sources for verifying eligibility for TAFDC or EAEDC and the grant amount.
  ⟨.procedure, "and (3) The Department", .yes, .no, "regularly use the SSN to obtain and use wage and benefit information from other sources for verifying eligibility for TAFDC or EAEDC and the grant amount", [], (.fact "regularly use the SSN to obtain and use wage and benefit information from other sources for verifying eligibility for TAFDC or EAEDC and the grant amount"), .review, 63296⟩
]
def art4989p1 : Array Rule := #[
  -- These sources include, but are not limited to, any federal or state agency, providers under contract with the Department, welfare departments in other states and banks and other financial institutions.
  ⟨.inclusion, "These sources", .yes, .no, "but are not limited to, any federal or state agency, providers under contract with the Department, welfare departments in other states and banks and other financial institutions", [], (.fact "but are not limited to, any federal or state agency, providers under contract with the Department, welfare departments in other states and banks and other financial institutions"), .review, 63297⟩,
  -- The Department need not get prior approval of the applicant or client to use the information from the sources and for the reasons stated in 106 CMR 701.230(D).
  ⟨.statement, "", .yes, .no, "The Department need not get prior approval of the applicant or client to use the information from the sources and for the reasons stated in 106 CMR 701.230(D).", [], (.fact "The Department need not get prior approval of the applicant or client to use the information from the sources and for the reasons stated in 106 CMR 701.230(D)."), .nonoperative, 63298⟩
]
def art4989 : Article := ⟨4989,"106 CMR 701.230",(art4989p0 ++ art4989p1)⟩

-- 106 CMR 701.300 https://www.mass.gov/regulations/106-CMR-70100-transitional-cash-assistance-programs-general-policies
def art4990p0 : Array Rule := #[
  -- The policies of the TAFDC and EAEDC Programs must be run in accordance with the rights guaranteed to applicants and clients by Massachusetts and federal law, regulations, the policies of the Department and general principles of privacy and personal dignity.
  ⟨.duty, "The policies of the TAFDC and EAEDC Programs", .yes, .no, "be run in accordance with the rights guaranteed to applicants and clients by Massachusetts and federal law, regulations, the policies of the Department and general principles of privacy and personal dignity", [], (.fact "be run in accordance with the rights guaranteed to applicants and clients by Massachusetts and federal law, regulations, the policies of the Department and general principles of privacy and personal dignity"), .review, 63299⟩,
  -- Applicants and clients must be treated with consideration and respect and must be able to discuss their requests for services with a worker in privacy.
  ⟨.duty, "Applicants and clients", .yes, .no, "be treated with consideration and respect and must be able to discuss their requests for services with a worker in privacy", [], (.both (.fact "be treated with consideration and respect") (.fact "be able to discuss their requests for services with a worker in privacy")), .review, 63300⟩
]
def art4990 : Article := ⟨4990,"106 CMR 701.300",art4990p0⟩

-- 106 CMR 701.310 https://www.mass.gov/regulations/106-CMR-70100-transitional-cash-assistance-programs-general-policies
def art4991p0 : Array Rule := #[
  -- All activities conducted by the Department must be carried out in accordance with Title VI of the Civil Rights Act of 1964 (42 U.S.C. § 2000d, et seq.), Section 504 of the Rehabilitation Act of 1973, as amended (29 U.S.C. § 794), the Americans with Disabilities Act of 1990, as amended, the Age Discrimination Act of 1975, as amended (42 U.S.C. § 6101, et seq.), and the Massachusetts Constitution.
  ⟨.duty, "All activities conducted by the Department", .yes, .no, "be carried out in accordance with Title VI of the Civil Rights Act of 1964 (42 U.S.C. § 2000d, et seq.), Section 504 of the Rehabilitation Act of 1973, as amended (29 U.S.C. § 794), the Americans with Disabilities Act of 1990, as amended, the Age Discrimination Act of 1975, as amended (42 U.S.C. § 6101, et seq.), and the Massachusetts Constitution", [], (.fact "be carried out in accordance with Title VI of the Civil Rights Act of 1964 (42 U.S.C. § 2000d, et seq.), Section 504 of the Rehabilitation Act of 1973, as amended (29 U.S.C. § 794), the Americans with Disabilities Act of 1990, as amended, the Age Discrimination Act of 1975, as amended (42 U.S.C. § 6101, et seq.), and the Massachusetts Constitution"), .review, 63301⟩,
  -- The Department of Transitional Assistance does not discriminate on the basis of race, color, sex, national origin, disability, sexual orientation, genetic information, military status or age in admission or access to, or treatment or employment in, its programs or activities.
  ⟨.statement, "", .yes, .no, "The Department of Transitional Assistance does not discriminate on the basis of race, color, sex, national origin, disability, sexual orientation, genetic information, military status or age in admission or access to, or treatment or employment in, its programs or activities.", [], (.fact "The Department of Transitional Assistance does not discriminate on the basis of race, color, sex, national origin, disability, sexual orientation, genetic information, military status or age in admission or access to, or treatment or employment in, its programs or activities."), .nonoperative, 63302⟩,
  -- The Director of Equal Opportunity has been designated to help coordinate the Department's effort to comply with anti-discrimination laws.
  ⟨.statement, "", .yes, .no, "The Director of Equal Opportunity has been designated to help coordinate the Department's effort to comply with anti-discrimination laws.", [], (.fact "The Director of Equal Opportunity has been designated to help coordinate the Department's effort to comply with anti-discrimination laws."), .nonoperative, 63303⟩,
  -- For further information about the regulations and the Department's grievance procedures for resolution of discrimination complaints, contact the Director of Equal Opportunity, Department of Transitional Assistance, 600 Washington Street, Boston, MA 02111.
  ⟨.statement, "", .yes, .no, "For further information about the regulations and the Department's grievance procedures for resolution of discrimination complaints, contact the Director of Equal Opportunity, Department of Transitional Assistance, 600 Washington Street, Boston, MA 02111.", [], (.fact "For further information about the regulations and the Department's grievance procedures for resolution of discrimination complaints, contact the Director of Equal Opportunity, Department of Transitional Assistance, 600 Washington Street, Boston, MA 02111."), .nonoperative, 63304⟩,
  -- Benefits under the TAFDC and EAEDC Programs must be given to all applicants and clients on an equal basis.
  ⟨.duty, "Benefits under the TAFDC and EAEDC Programs", .yes, .no, "be given to all applicants and clients on an equal basis", [], (.fact "be given to all applicants and clients on an equal basis"), .review, 63305⟩,
  -- All applicants and clients must be treated in the same manner in determining whether they meet eligibility requirements, in calculating the amount of the grant, and in providing related benefits and referrals for services.
  ⟨.duty, "All applicants and clients", .yes, .no, "be treated in the same manner in determining whether they meet eligibility requirements, in calculating the amount of the grant, and in providing related benefits and referrals for services", [], (.fact "be treated in the same manner in determining whether they meet eligibility requirements, in calculating the amount of the grant, and in providing related benefits and referrals for services"), .review, 63306⟩
]
def art4991 : Article := ⟨4991,"106 CMR 701.310",art4991p0⟩

-- 106 CMR 701.320 https://www.mass.gov/regulations/106-CMR-70100-transitional-cash-assistance-programs-general-policies
def art4992p0 : Array Rule := #[
  -- The confidentiality of information in the case record is protected in accordance with 106 CMR.
  ⟨.statement, "", .yes, .no, "The confidentiality of information in the case record is protected in accordance with 106 CMR.", [], (.fact "The confidentiality of information in the case record is protected in accordance with 106 CMR."), .nonoperative, 63307⟩,
  -- 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE Information in case records may be disclosed for certain purposes which do not violate this right to confidentiality.
  ⟨.permission, "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE Information in case records", .yes, .no, "be disclosed for certain purposes which do not violate this right to confidentiality", [], (.fact "be disclosed for certain purposes which do not violate this right to confidentiality"), .review, 63308⟩
]
def art4992 : Article := ⟨4992,"106 CMR 701.320",art4992p0⟩

-- 106 CMR 701.330 https://www.mass.gov/regulations/106-CMR-70100-transitional-cash-assistance-programs-general-policies
def art4993p0 : Array Rule := #[
  -- The applicant or client or his or her designated representative has the right to look at his or her own case record and to challenge information in it.
  ⟨.right, "The applicant or client or his or her designated representative", .yes, .no, "look at his or her own case record and to challenge information in it", [], (.fact "look at his or her own case record and to challenge information in it"), .review, 63309⟩,
  -- The Department may correct inaccurate information in the case record pursuant to 106 CMR.
  ⟨.permission, "The Department", .yes, .no, "correct inaccurate information in the case record pursuant to 106 CMR", [], (.fact "correct inaccurate information in the case record pursuant to 106 CMR"), .review, 63310⟩
]
def art4993 : Article := ⟨4993,"106 CMR 701.330",art4993p0⟩

-- 106 CMR 701.340 https://www.mass.gov/regulations/106-CMR-70100-transitional-cash-assistance-programs-general-policies
def art4994p0 : Array Rule := #[
  -- The applicant or client has the right to a fair hearing in accordance with 106 CMR 343.000: Fair Hearing Rules.
  ⟨.right, "The applicant or client", .yes, .no, "a fair hearing in accordance with 106 CMR 343.000: Fair Hearing Rules", [], (.fact "a fair hearing in accordance with 106 CMR 343.000: Fair Hearing Rules"), .review, 63311⟩
]
def art4994 : Article := ⟨4994,"106 CMR 701.340",art4994p0⟩

-- 106 CMR 701.350 https://www.mass.gov/regulations/106-CMR-70100-transitional-cash-assistance-programs-general-policies
def art4995p0 : Array Rule := #[
  -- The applicant or client has a right to be helped or accompanied by a representative of his or her choosing in contacts with the Department.
  ⟨.right, "The applicant or client", .yes, .no, "be helped or accompanied by a representative of his or her choosing in contacts with the Department", [], (.fact "be helped or accompanied by a representative of his or her choosing in contacts with the Department"), .review, 63312⟩
]
def art4995 : Article := ⟨4995,"106 CMR 701.350",art4995p0⟩

-- 106 CMR 701.360 https://www.mass.gov/regulations/106-CMR-70100-transitional-cash-assistance-programs-general-policies
def art4996p0 : Array Rule := #[
  -- An applicant or client has the right to interpreter services when English is not his or her primary language or when he or she uses American Sign Language (ASL).
  ⟨.right, "An applicant or client", (.either (.fact "when English is not his or her primary language") (.fact "when he or she uses American Sign Language (ASL)")), .no, "interpreter services", [], (.fact "interpreter services"), .review, 63313⟩,
  -- The Department shall: (A) inform applicants and clients of this right;
  ⟨.duty, "The Department", .yes, .no, "(A) inform applicants and clients of this right", [], (.fact "(A) inform applicants and clients of this right"), .review, 63314⟩,
  -- and (B) provide interpreter services when needed, unless the applicant or client prefers to bring his or her own interpreter in accordance with Department policies.
  ⟨.statement, "", .yes, .no, "and (B) provide interpreter services when needed, unless the applicant or client prefers to bring his or her own interpreter in accordance with Department policies.", [], (.fact "and (B) provide interpreter services when needed, unless the applicant or client prefers to bring his or her own interpreter in accordance with Department policies."), .nonoperative, 63315⟩
]
def art4996 : Article := ⟨4996,"106 CMR 701.360",art4996p0⟩

-- 106 CMR 701.370 https://www.mass.gov/regulations/106-CMR-70100-transitional-cash-assistance-programs-general-policies
def art4997p0 : Array Rule := #[
  -- An authorized payee is a person named by the grantee to act on their behalf in transacting cash benefits from EBT.
  ⟨.statement, "", .yes, .no, "An authorized payee is a person named by the grantee to act on their behalf in transacting cash benefits from EBT.", [], (.fact "An authorized payee is a person named by the grantee to act on their behalf in transacting cash benefits from EBT."), .nonoperative, 63316⟩,
  -- Cash benefits through EBT must be available to the grantee or authorized payee.
  ⟨.duty, "Cash benefits through EBT", .yes, .no, "be available to the grantee or authorized payee", [], (.fact "be available to the grantee or authorized payee"), .review, 63317⟩,
  -- The grantee may change the authorized payee at any time.
  ⟨.permission, "The grantee", .yes, .no, "change the authorized payee at any time", [], (.fact "change the authorized payee at any time"), .draft, 63318⟩,
  -- The grantee may have only one authorized payee at a time.
  ⟨.permission, "The grantee", .yes, .no, "have only one authorized payee at a time", [], (.fact "have only one authorized payee at a time"), .review, 63319⟩,
  -- Designation of the authorized payee shall be on a form prescribed by the Department.
  ⟨.duty, "Designation of the authorized payee", .yes, .no, "be on a form prescribed by the Department", [], (.fact "be on a form prescribed by the Department"), .review, 63320⟩
]
def art4997 : Article := ⟨4997,"106 CMR 701.370",art4997p0⟩

-- 106 CMR 701.380 https://www.mass.gov/regulations/106-CMR-70100-transitional-cash-assistance-programs-general-policies
def art4998p0 : Array Rule := #[
  -- (A) Good Cause Reasons. There are certain TCAP program requirements that must be met.
  ⟨.duty, "Good Cause Reasons. There are certain TCAP program requirements", (.fact "that"), .no, "be met", [], (.fact "be met"), .review, 63321⟩,
  -- They include but are not limited to: TAFDC Employment Services Program (ESP) participation, TAFDC time limit extensions, TAFDC Work Program, EAEDC Temporary Employment for Massachusetts' Parents (TEMP) participation, and eligibility review appointments.
  ⟨.inclusion, "They", .yes, .no, "but are not limited to: TAFDC Employment Services Program (ESP) participation, TAFDC time limit extensions, TAFDC Work Program, EAEDC Temporary Employment for Massachusetts' Parents (TEMP) participation, and eligibility review appointments", [], (.fact "but are not limited to: TAFDC Employment Services Program (ESP) participation, TAFDC time limit extensions, TAFDC Work Program, EAEDC Temporary Employment for Massachusetts' Parents (TEMP) participation, and eligibility review appointments"), .review, 63322⟩,
  -- Clients may claim good cause for failure to meet Department requirements above as well as for failure or refusal to accept a bona fide offer of employment, or for a reduction in earnings from employment because of absences or terminating employment.
  ⟨.permission, "Clients", .yes, .no, "claim good cause for failure to meet Department requirements above as well as for failure or refusal to accept a bona fide offer of employment, or for a reduction in earnings from employment because of absences or terminating employment", [], (.fact "claim good cause for failure to meet Department requirements above as well as for failure or refusal to accept a bona fide offer of employment, or for a reduction in earnings from employment because of absences or terminating employment"), .review, 63323⟩,
  -- Clients may claim good cause for failure to meet TCAP program requirements due to one or more of the following situations:
  ⟨.permission, "Clients", .yes, .no, "claim good cause for failure to meet TCAP program requirements due to one or more of the following situations", [], (.fact "claim good cause for failure to meet TCAP program requirements due to one or more of the following situations"), .review, 63324⟩,
  -- (1) Appropriate state-standard child care is totally unavailable, or unavailable during the applicant's or client's hours of training or employment, including commuting time, or arrangements for child care have ended, been interrupted or not yet been made due to no fault or delay of the applicant or client.
  ⟨.statement, "", .yes, .no, "(1) Appropriate state-standard child care is totally unavailable, or unavailable during the applicant's or client's hours of training or employment, including commuting time, or arrangements for child care have ended, been interrupted or not yet been made due to no fault or delay of the applicant or client.", [], (.fact "(1) Appropriate state-standard child care is totally unavailable, or unavailable during the applicant's or client's hours of training or employment, including commuting time, or arrangements for child care have ended, been interrupted or not yet been made due to no fault or delay of the applicant or client."), .nonoperative, 63325⟩,
  -- State-standard child care is child care which is licensed or is exempt from licensure.
  ⟨.exceptionRule, "State-standard child care is child care", (.fact "which is licensed or"), .no, "licensure", [], (.fact "licensure"), .review, 63326⟩,
  -- Factors considered in determining whether child care is appropriate will include recommendations of the Department of Early Education and Care or what a reasonable and responsible parent would consider in deciding whether a child care slot is appropriate, including the time needed to travel to and from the child care provider and the applicant's or client's home, work or other activities;
  ⟨.procedure, "Factors considered in determining whether child care is appropriate", .yes, .no, "include recommendations of the Department of Early Education and Care or what a reasonable and responsible parent would consider in deciding whether a child care slot is appropriate, including the time needed to travel to and from the child care provider and the applicant's or client's home, work or other activities", [], (.fact "include recommendations of the Department of Early Education and Care or what a reasonable and responsible parent would consider in deciding whether a child care slot is appropriate, including the time needed to travel to and from the child care provider and the applicant's or client's home, work or other activities"), .review, 63327⟩,
  -- 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE
  ⟨.statement, "", .yes, .no, "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE", [], (.fact "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE"), .nonoperative, 63328⟩,
  -- (2) A family crisis or emergency situation or other compelling circumstance, that is beyond the control of the applicant or client that:
  ⟨.statement, "", .yes, .no, "(2) A family crisis or emergency situation or other compelling circumstance, that is beyond the control of the applicant or client that:", [], (.fact "(2) A family crisis or emergency situation or other compelling circumstance, that is beyond the control of the applicant or client that:"), .nonoperative, 63329⟩,
  -- (a) demands the applicant's or client's immediate attention;
  ⟨.statement, "", .yes, .no, "(a) demands the applicant's or client's immediate attention;", [], (.fact "(a) demands the applicant's or client's immediate attention;"), .nonoperative, 63330⟩,
  -- and (b) can only be attended to by the applicant or client during the hours of his or her employment or scheduled Department requirement.
  ⟨.statement, "", .yes, .no, "and (b) can only be attended to by the applicant or client during the hours of his or her employment or scheduled Department requirement.", [], (.fact "and (b) can only be attended to by the applicant or client during the hours of his or her employment or scheduled Department requirement."), .nonoperative, 63331⟩,
  -- A family crisis or emergency situation may include illness, injury, health conditions, hospitalizations or exacerbation of chronic illnesses that temporarily prevent participation, regardless of the applicant's or client's disability exemption status;
  ⟨.permission, "A family crisis or emergency situation", .yes, .no, "include illness, injury, health conditions, hospitalizations or exacerbation of chronic illnesses that temporarily prevent participation, regardless of the applicant's or client's disability exemption status", [], (.fact "include illness, injury, health conditions, hospitalizations or exacerbation of chronic illnesses that temporarily prevent participation, regardless of the applicant's or client's disability exemption status"), .review, 63332⟩,
  -- (3) Refusal of an offer of employment that is at a wage level below the applicable federal or state minimum wage laws;
  ⟨.statement, "", .yes, .no, "(3) Refusal of an offer of employment that is at a wage level below the applicable federal or state minimum wage laws;", [], (.fact "(3) Refusal of an offer of employment that is at a wage level below the applicable federal or state minimum wage laws;"), .nonoperative, 63333⟩,
  -- (4) Refusal of employment, an offer of employment, or an activity because the employer or provider of the activity discriminates in terms of age, sex, sexual orientation, race, religion, ethnic origin, or physical or mental disability;
  ⟨.statement, "", .yes, .no, "(4) Refusal of employment, an offer of employment, or an activity because the employer or provider of the activity discriminates in terms of age, sex, sexual orientation, race, religion, ethnic origin, or physical or mental disability;", [], (.fact "(4) Refusal of employment, an offer of employment, or an activity because the employer or provider of the activity discriminates in terms of age, sex, sexual orientation, race, religion, ethnic origin, or physical or mental disability;"), .nonoperative, 63334⟩,
  -- (5) Refusal of employment because of conditions that violate applicable health and safety standards;
  ⟨.statement, "", .yes, .no, "(5) Refusal of employment because of conditions that violate applicable health and safety standards;", [], (.fact "(5) Refusal of employment because of conditions that violate applicable health and safety standards;"), .nonoperative, 63335⟩,
  -- or (6) Refusal of employment that is available only due to a strike or lockout.
  ⟨.statement, "", .yes, .no, "or (6) Refusal of employment that is available only due to a strike or lockout.", [], (.fact "or (6) Refusal of employment that is available only due to a strike or lockout."), .nonoperative, 63336⟩,
  -- (7) The TAFDC client, who has requested a disability exemption and who is not eligible for presumptive disability benefits due to a previous denial, has a health condition or illness which prevents him or her from complying with the work program requirement, the requirements of a TAFDC Employment Development Plan (EDP), or work activities related to receiving a time limit extension.
  ⟨.exclusion, "The TAFDC client", (.fact "who has requested a disability exemption and who"), .no, "for presumptive disability benefits due to a previous denial, has a health condition or illness which prevents him or her from complying with the work program requirement, the requirements of a TAFDC Employment Development Plan (EDP), or work activities related to receiving a time limit extension", [], (.fact "for presumptive disability benefits due to a previous denial, has a health condition or illness which prevents him or her from complying with the work program requirement, the requirements of a TAFDC Employment Development Plan (EDP), or work activities related to receiving a time limit extension"), .review, 63337⟩,
  -- (8) For TAFDC Work Program and EDP purposes only, the hourly requirements were not met because:
  ⟨.statement, "", .yes, .no, "(8) For TAFDC Work Program and EDP purposes only, the hourly requirements were not met because:", [], (.fact "(8) For TAFDC Work Program and EDP purposes only, the hourly requirements were not met because:"), .nonoperative, 63338⟩,
  -- (a) The applicant or client does not have affordable and reliable transportation;
  ⟨.statement, "", .yes, .no, "(a) The applicant or client does not have affordable and reliable transportation;", [], (.fact "(a) The applicant or client does not have affordable and reliable transportation;"), .nonoperative, 63339⟩,
  -- (b) The applicant or client is participating in housing search in an emergency shelter;
  ⟨.statement, "", .yes, .no, "(b) The applicant or client is participating in housing search in an emergency shelter;", [], (.fact "(b) The applicant or client is participating in housing search in an emergency shelter;"), .nonoperative, 63340⟩,
  -- or (c) The applicant or client does not have an available and appropriate Department- identified Community Service site.
  ⟨.statement, "", .yes, .no, "or (c) The applicant or client does not have an available and appropriate Department- identified Community Service site.", [], (.fact "or (c) The applicant or client does not have an available and appropriate Department- identified Community Service site."), .nonoperative, 63341⟩,
  -- The Department has the primary responsibility to locate a Community Service site for the applicant or client.
  ⟨.statement, "", .yes, .no, "The Department has the primary responsibility to locate a Community Service site for the applicant or client.", [], (.fact "The Department has the primary responsibility to locate a Community Service site for the applicant or client."), .nonoperative, 63342⟩,
  -- (9) Clients whose verified temporary health issue is expected to last between 30 and 90 days will be granted good cause for failure to meet the work program requirement in accordance with 106 CMR 703.150: TAFDC Work Program.
  ⟨.procedure, "Clients", (.fact "whose verified temporary health issue is expected to last between 30 and 90 days"), .no, "good cause for failure to meet the work program requirement in accordance with 106 CMR 703.150: TAFDC Work Program", [], (.fact "good cause for failure to meet the work program requirement in accordance with 106 CMR 703.150: TAFDC Work Program"), .review, 63343⟩,
  -- (B) Good Cause Verifications. Verification of good cause is required.
  ⟨.statement, "", .yes, .no, "(B) Good Cause Verifications. Verification of good cause is required.", [], (.fact "(B) Good Cause Verifications. Verification of good cause is required."), .nonoperative, 63344⟩
]
def art4998p1 : Array Rule := #[
  -- (1) Lack of available and appropriate state-standard child care is verified by a written, dated and signed statement from an appropriate official of the Department of Early Education and Care, stating that such services are unavailable during the hours of the applicant's or client's employment or training.
  ⟨.statement, "", .yes, .no, "(1) Lack of available and appropriate state-standard child care is verified by a written, dated and signed statement from an appropriate official of the Department of Early Education and Care, stating that such services are unavailable during the hours of the applicant's or client's employment or training.", [], (.fact "(1) Lack of available and appropriate state-standard child care is verified by a written, dated and signed statement from an appropriate official of the Department of Early Education and Care, stating that such services are unavailable during the hours of the applicant's or client's employment or training."), .nonoperative, 63345⟩,
  -- If there is a breakdown of care not provided through a designated agency, a statement from the child care provider, or, if not available, a written, dated and signed statement from the applicant or client must be submitted.
  ⟨.duty, "a statement from the child care provider, or, a written, dated and signed statement from the applicant or client", (.both (.fact "If there is a breakdown of care not provided through a designated agency") (.fact "if not available")), .no, "be submitted", [], (.fact "be submitted"), .review, 63346⟩,
  -- (2) The occurrence of a family crisis, emergency situation or other compelling circumstances is verified by a written, dated and signed statement from the applicant or client describing the family crisis, emergency situation or other compelling circumstances and a collateral contact with another individual or organization involved in such situation.
  ⟨.statement, "", .yes, .no, "(2) The occurrence of a family crisis, emergency situation or other compelling circumstances is verified by a written, dated and signed statement from the applicant or client describing the family crisis, emergency situation or other compelling circumstances and a collateral contact with another individual or organization involved in such situation.", [], (.fact "(2) The occurrence of a family crisis, emergency situation or other compelling circumstances is verified by a written, dated and signed statement from the applicant or client describing the family crisis, emergency situation or other compelling circumstances and a collateral contact with another individual or organization involved in such situation."), .nonoperative, 63347⟩,
  -- To the extent possible, the collateral contact shall not be a family member.
  ⟨.construction, "To the extent possible, the collateral contact", .yes, .no, "be a family member", [], (.fact "be a family member"), .review, 63348⟩,
  -- (3) Employment, or an offer of employment, below the applicable federal or state minimum wage laws shall be verified by a written, dated and signed statement from the applicant or client and, if appropriate, by a collateral contact with the employer made by the Department.
  ⟨.duty, "Employment, or an offer of employment, below the applicable federal or state minimum wage laws", (.fact "if appropriate, by a collateral contact with the employer made by the Department"), .no, "be verified by a written, dated and signed statement from the applicant or client and", [], (.fact "be verified by a written, dated and signed statement from the applicant or client and"), .review, 63349⟩,
  -- (4) Employment, offer of employment or activity for employment whose employer discriminates on the basis of age, sex, sexual orientation, race, religion, ethnic origin, or disability shall be verified by a written, dated and signed statement from the applicant or client and, if appropriate, by a collateral contact with the employer made by the Department.
  ⟨.duty, "Employment, offer of employment or activity for employment", (.both (.fact "if appropriate, by a collateral contact with the employer made by the Department") (.fact "whose employer discriminates on the basis of age, sex, sexual orientation, race, religion, ethnic origin, or disability")), .no, "be verified by a written, dated and signed statement from the applicant or client and", [], (.fact "be verified by a written, dated and signed statement from the applicant or client and"), .review, 63350⟩,
  -- (5) Conditions that violate health and safety standards shall be verified by a written, dated and signed statement from the appropriate local, state or federal enforcement agency or board.
  ⟨.duty, "Conditions", (.fact "that violate health and safety standards"), .no, "be verified by a written, dated and signed statement from the appropriate local, state or federal enforcement agency or board", [], (.fact "be verified by a written, dated and signed statement from the appropriate local, state or federal enforcement agency or board"), .review, 63351⟩,
  -- (6) A strike or lockout shall be verified by a written, dated and signed statement from the collective bargaining representative or the employer.
  ⟨.duty, "A strike or lockout", .yes, .no, "be verified by a written, dated and signed statement from the collective bargaining representative or the employer", [], (.fact "be verified by a written, dated and signed statement from the collective bargaining representative or the employer"), .review, 63352⟩,
  -- 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE
  ⟨.statement, "", .yes, .no, "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE", [], (.fact "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE"), .nonoperative, 63353⟩,
  -- (7) The good cause reason described in 106 CMR 701.380(A)(7) may only be verified by a competent medical authority on a form prescribed by the Department which certifies that the applicant or client has a health condition or illness that will last longer than 90 days that prevents him or her from meeting the work program requirement, requirements of a TAFDC EDP or work activities related to qualifying for a TAFDC time limit extension.
  ⟨.permission, "The good cause reason described in 106 CMR 701.380(A)(7)", .yes, .no, "only be verified by a competent medical authority on a form prescribed by the Department which certifies that the applicant or client has a health condition or illness that will last longer than 90 days that prevents him or her from meeting the work program requirement, requirements of a TAFDC EDP or work activities related to qualifying for a TAFDC time limit extension", [], (.fact "only be verified by a competent medical authority on a form prescribed by the Department which certifies that the applicant or client has a health condition or illness that will last longer than 90 days that prevents him or her from meeting the work program requirement, requirements of a TAFDC EDP or work activities related to qualifying for a TAFDC time limit extension"), .review, 63354⟩,
  -- The form will indicate the length of the good cause period.
  ⟨.procedure, "The form", .yes, .no, "indicate the length of the good cause period", [], (.fact "indicate the length of the good cause period"), .review, 63355⟩,
  -- The good cause period, however, will end once the final disability determination is made by the agency or organization providing disability evaluation services.
  ⟨.procedure, "The good cause period, however", .yes, .no, "end once the final disability determination is made by the agency or organization providing disability evaluation services", [], (.fact "end once the final disability determination is made by the agency or organization providing disability evaluation services"), .review, 63356⟩,
  -- Verification by self-declaration is not acceptable.
  ⟨.statement, "", .yes, .no, "Verification by self-declaration is not acceptable.", [], (.fact "Verification by self-declaration is not acceptable."), .nonoperative, 63357⟩,
  -- (8) The good cause reason described in 106 CMR 701.380(A)(8)(a) shall be verified by supporting documents, and, if necessary, a signed self-declaration.
  ⟨.duty, "The good cause reason described in 106 CMR 701.380(A)(8)(a)", (.fact "if necessary, a signed self-declaration"), .no, "be verified by supporting documents, and", [], (.fact "be verified by supporting documents, and"), .review, 63358⟩,
  -- (9) The good cause reason described in 106 CMR 701.380(A)(8)(b) shall be verified by a written, dated and signed statement from the Housing Assistance Program (HAP) agency.
  ⟨.duty, "The good cause reason described in 106 CMR 701.380(A)(8)(b)", .yes, .no, "be verified by a written, dated and signed statement from the Housing Assistance Program (HAP) agency", [], (.fact "be verified by a written, dated and signed statement from the Housing Assistance Program (HAP) agency"), .review, 63359⟩,
  -- (10) The good cause reason described in 106 CMR 701.380(A)(8)(c) shall be verified by the Department.
  ⟨.duty, "The good cause reason described in 106 CMR 701.380(A)(8)(c)", .yes, .no, "be verified by the Department", [], (.fact "be verified by the Department"), .review, 63360⟩,
  -- (11) The good cause reason described in 106 CMR 701.380(A)(9) that prevents the client from meeting his or her work program requirement shall be verified by a competent medical authority's statement that indicates the duration of the period that the client cannot meet the work program requirement.
  ⟨.duty, "The good cause reason described in 106 CMR 701.380(A)(9)", (.fact "that prevents the client from meeting his or her work program requirement"), .no, "be verified by a competent medical authority's statement that indicates the duration of the period that the client cannot meet the work program requirement", [], (.fact "be verified by a competent medical authority's statement that indicates the duration of the period that the client cannot meet the work program requirement"), .review, 63361⟩,
  -- The statement must be on the competent medical authority's letterhead and signed by the competent medical authority or on a form prescribed by the Department.
  ⟨.duty, "The statement", .yes, .no, "be on the competent medical authority's letterhead and signed by the competent medical authority or on a form prescribed by the Department", [], (.fact "be on the competent medical authority's letterhead and signed by the competent medical authority or on a form prescribed by the Department"), .review, 63362⟩
]
def art4998 : Article := ⟨4998,"106 CMR 701.380",(art4998p0 ++ art4998p1)⟩

-- 106 CMR 701.390 https://www.mass.gov/regulations/106-CMR-70100-transitional-cash-assistance-programs-general-policies
def art4999p0 : Array Rule := #[
  -- (A) Definitions. (1) Disability under the ADA is defined as:
  ⟨.definition, "Definitions. (1) Disability under the ADA", .yes, .no, "(A) Definitions. (1) Disability under the ADA is defined as:", [], (.fact "(A) Definitions. (1) Disability under the ADA is defined as:"), .review, 63363⟩,
  -- (a) a physical or mental impairment which substantially limits one or more major life activities of an individual;
  ⟨.statement, "", .yes, .no, "(a) a physical or mental impairment which substantially limits one or more major life activities of an individual;", [], (.fact "(a) a physical or mental impairment which substantially limits one or more major life activities of an individual;"), .nonoperative, 63364⟩,
  -- (b) a record of having such impairment;
  ⟨.statement, "", .yes, .no, "(b) a record of having such impairment;", [], (.fact "(b) a record of having such impairment;"), .nonoperative, 63365⟩,
  -- or (c) being regarded as having such impairment.
  ⟨.statement, "", .yes, .no, "or (c) being regarded as having such impairment.", [], (.fact "or (c) being regarded as having such impairment."), .nonoperative, 63366⟩,
  -- Disability does not include psychoactive substance abuse disorder resulting from current illegal use of drugs.
  ⟨.exclusion, "Disability", .yes, .no, "psychoactive substance abuse disorder resulting from current illegal use of drugs", [], (.fact "psychoactive substance abuse disorder resulting from current illegal use of drugs"), .review, 63367⟩,
  -- (2) A qualified individual with a disability is an individual who meets the essential eligibility requirements for the receipt of services or participation in programs or activities provided by the Department with or without:
  ⟨.statement, "", .yes, .no, "(2) A qualified individual with a disability is an individual who meets the essential eligibility requirements for the receipt of services or participation in programs or activities provided by the Department with or without:", [], (.fact "(2) A qualified individual with a disability is an individual who meets the essential eligibility requirements for the receipt of services or participation in programs or activities provided by the Department with or without:"), .nonoperative, 63368⟩,
  -- (a) reasonable modifications to rules, policies, or practices;
  ⟨.statement, "", .yes, .no, "(a) reasonable modifications to rules, policies, or practices;", [], (.fact "(a) reasonable modifications to rules, policies, or practices;"), .nonoperative, 63369⟩,
  -- (b) the removal of architectural, communication, or transportation barriers;
  ⟨.statement, "", .yes, .no, "(b) the removal of architectural, communication, or transportation barriers;", [], (.fact "(b) the removal of architectural, communication, or transportation barriers;"), .nonoperative, 63370⟩,
  -- and/or (c) the provision of auxiliary aids and services.
  ⟨.statement, "", .yes, .no, "and/or (c) the provision of auxiliary aids and services.", [], (.fact "and/or (c) the provision of auxiliary aids and services."), .nonoperative, 63371⟩,
  -- An individual who poses a direct threat to the health and safety of others is not a qualified individual.
  ⟨.statement, "", .yes, .no, "An individual who poses a direct threat to the health and safety of others is not a qualified individual.", [], (.fact "An individual who poses a direct threat to the health and safety of others is not a qualified individual."), .nonoperative, 63372⟩,
  -- An individual who is currently engaging in the illegal use of drugs when the Department acts on the a basis of such use is not a qualified individual.
  ⟨.statement, "", .yes, .no, "An individual who is currently engaging in the illegal use of drugs when the Department acts on the a basis of such use is not a qualified individual.", [], (.fact "An individual who is currently engaging in the illegal use of drugs when the Department acts on the a basis of such use is not a qualified individual."), .nonoperative, 63373⟩,
  -- (3) Physical or Mental Impairment means:
  ⟨.definition, "Physical or Mental Impairment", .yes, .no, "(3) Physical or Mental Impairment means:", [], (.fact "(3) Physical or Mental Impairment means:"), .review, 63374⟩,
  -- (a) any physiological disorder or condition, cosmetic disfigurement, or anatomical loss affecting one or more of the following body systems: Neurological, musculoskeletal, special sense organs, respiratory (including speech organs), cardiovascular, reproductive, digestive, genitourinary, hemic and lymphatic, skin and endocrine;
  ⟨.statement, "", .yes, .no, "(a) any physiological disorder or condition, cosmetic disfigurement, or anatomical loss affecting one or more of the following body systems: Neurological, musculoskeletal, special sense organs, respiratory (including speech organs), cardiovascular, reproductive, digestive, genitourinary, hemic and lymphatic, skin and endocrine;", [], (.fact "(a) any physiological disorder or condition, cosmetic disfigurement, or anatomical loss affecting one or more of the following body systems: Neurological, musculoskeletal, special sense organs, respiratory (including speech organs), cardiovascular, reproductive, digestive, genitourinary, hemic and lymphatic, skin and endocrine;"), .nonoperative, 63375⟩,
  -- and (b) Any mental or psychological disorder such as mental retardation, organic brain syndrome, emotional, or mental illness and specific learning disabilities.
  ⟨.statement, "", .yes, .no, "and (b) Any mental or psychological disorder such as mental retardation, organic brain syndrome, emotional, or mental illness and specific learning disabilities.", [], (.fact "and (b) Any mental or psychological disorder such as mental retardation, organic brain syndrome, emotional, or mental illness and specific learning disabilities."), .nonoperative, 63376⟩,
  -- (4) Major life activities include functions such as caring for one's self, performing manual tasks, walking, seeing, hearing, speaking, breathing, learning and working.
  ⟨.inclusion, "Major life activities", .yes, .no, "functions such as caring for one's self, performing manual tasks, walking, seeing, hearing, speaking, breathing, learning and working", [], (.fact "functions such as caring for one's self, performing manual tasks, walking, seeing, hearing, speaking, breathing, learning and working"), .review, 63377⟩,
  -- (B) No qualified individual with a disability shall, on the basis of disability, be excluded from participation in or be denied the benefits of the services, programs, or activities of the Department, or be subjected to discrimination by the Department.
  ⟨.ban, "qualified individual with a disability", .yes, .no, "on the basis of disability, be excluded from participation in or be denied the benefits of the services, programs, or activities of the Department, or be subjected to discrimination by the Department", [], (.fact "on the basis of disability, be excluded from participation in or be denied the benefits of the services, programs, or activities of the Department, or be subjected to discrimination by the Department"), .review, 63378⟩,
  -- (C) The Department, in providing any aid, benefit, or service, may not, directly or through contractual, licensing, or other arrangements on the basis of disability:
  ⟨.ban, "The Department, in providing any aid, benefit, or service", .yes, .no, "directly or through contractual, licensing, or other arrangements on the basis of disability", [], (.fact "directly or through contractual, licensing, or other arrangements on the basis of disability"), .review, 63379⟩,
  -- (1) Deny a qualified individual with a disability the opportunity to participate in or benefit from the aid, benefit, or service;
  ⟨.statement, "", .yes, .no, "(1) Deny a qualified individual with a disability the opportunity to participate in or benefit from the aid, benefit, or service;", [], (.fact "(1) Deny a qualified individual with a disability the opportunity to participate in or benefit from the aid, benefit, or service;"), .nonoperative, 63380⟩,
  -- (2) Afford a qualified individual with a disability an opportunity to participate in or benefit from the aid, benefit, or service that is not equal to that afforded others;
  ⟨.statement, "", .yes, .no, "(2) Afford a qualified individual with a disability an opportunity to participate in or benefit from the aid, benefit, or service that is not equal to that afforded others;", [], (.fact "(2) Afford a qualified individual with a disability an opportunity to participate in or benefit from the aid, benefit, or service that is not equal to that afforded others;"), .nonoperative, 63381⟩,
  -- 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE
  ⟨.statement, "", .yes, .no, "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE", [], (.fact "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE"), .nonoperative, 63382⟩,
  -- (3) Provide a qualified individual with a disability with an aid, benefit, or service that is not as effective in affording equal opportunity to obtain the same result, to gain the same benefit, or to reach the same level of achievement as that provided to others;
  ⟨.statement, "", .yes, .no, "(3) Provide a qualified individual with a disability with an aid, benefit, or service that is not as effective in affording equal opportunity to obtain the same result, to gain the same benefit, or to reach the same level of achievement as that provided to others;", [], (.fact "(3) Provide a qualified individual with a disability with an aid, benefit, or service that is not as effective in affording equal opportunity to obtain the same result, to gain the same benefit, or to reach the same level of achievement as that provided to others;"), .nonoperative, 63383⟩,
  -- (4) Provide different or separate aids, benefits, or services to individuals with disabilities than is provided to others unless such action is necessary to provide qualified individuals with disabilities with aids, benefits, or services that are as effective as those provided to others;
  ⟨.statement, "", .yes, .no, "(4) Provide different or separate aids, benefits, or services to individuals with disabilities than is provided to others unless such action is necessary to provide qualified individuals with disabilities with aids, benefits, or services that are as effective as those provided to others;", [], (.fact "(4) Provide different or separate aids, benefits, or services to individuals with disabilities than is provided to others unless such action is necessary to provide qualified individuals with disabilities with aids, benefits, or services that are as effective as those provided to others;"), .nonoperative, 63384⟩,
  -- and (5) Otherwise limit a qualified individual with a disability in the enjoyment of any right, privilege, advantage or opportunity enjoyed by others receiving the aid, benefit or service.
  ⟨.statement, "", .yes, .no, "and (5) Otherwise limit a qualified individual with a disability in the enjoyment of any right, privilege, advantage or opportunity enjoyed by others receiving the aid, benefit or service.", [], (.fact "and (5) Otherwise limit a qualified individual with a disability in the enjoyment of any right, privilege, advantage or opportunity enjoyed by others receiving the aid, benefit or service."), .nonoperative, 63385⟩,
  -- (D) The Department shall make reasonable modifications in policies, practices, or procedures when the modifications are necessary to avoid discrimination on the basis of disability, unless the Department can demonstrate that making the modifications would fundamentally alter the nature of the service, program, or activity.
  ⟨.duty, "The Department", (.fact "when the modifications are necessary to avoid discrimination on the basis of disability, unless the Department can demonstrate that making the modifications would fundamentally alter the nature of the service, program, or activity"), .no, "make reasonable modifications in policies, practices, or procedures", [], (.fact "make reasonable modifications in policies, practices, or procedures"), .review, 63386⟩
]
def art4999 : Article := ⟨4999,"106 CMR 701.390",art4999p0⟩

-- 106 CMR 701.395 https://www.mass.gov/regulations/106-CMR-70100-transitional-cash-assistance-programs-general-policies
def art5000p0 : Array Rule := #[
  -- When an EDP is created or revised, except when the revision is related only to providing support services, when eligibility reviews are conducted and when transition plans or extension agreements are developed, clients 16 years of age or older shall be given the opportunity for a free screening for learning disabilities.
  ⟨.duty, "clients 16 years of age or older", (.both (.fact "When an EDP is created or revised") (.both (.fact "when eligibility reviews are conducted") (.fact "when transition plans or extension agreements are developed"))), (.fact "except when the revision is related only to providing support services"), "be given the opportunity for a free screening for learning disabilities", [], (.fact "be given the opportunity for a free screening for learning disabilities"), .review, 63387⟩,
  -- This opportunity should be made either orally or in writing.
  ⟨.procedure, "This opportunity", .yes, .no, "be made either orally or in writing", [], (.fact "be made either orally or in writing"), .review, 63388⟩,
  -- Individuals who are not ESP participants may also participate in a screening.
  ⟨.permission, "Individuals", (.fact "who are not ESP participants"), .no, "also participate in a screening", [], (.fact "also participate in a screening"), .review, 63389⟩,
  -- Participation in the screening and assessment process is strictly voluntary.
  ⟨.statement, "", .yes, .no, "Participation in the screening and assessment process is strictly voluntary.", [], (.fact "Participation in the screening and assessment process is strictly voluntary."), .nonoperative, 63390⟩,
  -- (A) If the screening shows that the individual has a potential learning disability and the individual wishes to, or is required to, participate in an Employment Services Program (ESP) component, the Department will offer the individual an opportunity for an assessment.
  ⟨.duty, "or", (.fact "If the screening shows that the individual has a potential learning disability and the individual wishes to"), .no, "participate in an Employment Services Program (ESP) component, the Department will offer the individual an opportunity for an assessment", [], (.fact "participate in an Employment Services Program (ESP) component, the Department will offer the individual an opportunity for an assessment"), .review, 63391⟩,
  -- If this offer is accepted, the individual will be referred to the appropriate provider.
  ⟨.procedure, "the individual", (.fact "If this offer is accepted"), .no, "be referred to the appropriate provider", [], (.fact "be referred to the appropriate provider"), .review, 63392⟩,
  -- An individual who does not wish to participate in an ESP program and wishes an assessment must be referred to the Massachusetts Rehabilitation Commission (MRC).
  ⟨.duty, "An individual", (.fact "who does not wish to participate in an ESP program and wishes an assessment"), .no, "be referred to the Massachusetts Rehabilitation Commission (MRC)", [], (.fact "be referred to the Massachusetts Rehabilitation Commission (MRC)"), .review, 63393⟩,
  -- (B) While waiting for the completion of the assessment, DTA will help clients participate in their current activity or in starting a new ESP activity.
  ⟨.procedure, "While waiting for the completion of the assessment, DTA", .yes, .no, "help clients participate in their current activity or in starting a new ESP activity", [], (.fact "help clients participate in their current activity or in starting a new ESP activity"), .review, 63394⟩,
  -- (C)(1) If a client is sanctioned (or is notified of the Department's intention to sanction) for failure to comply with an EDP or the work requirement regarding participation in an ESP activity and the client:
  ⟨.statement, "", .yes, .no, "(C)(1) If a client is sanctioned (or is notified of the Department's intention to sanction) for failure to comply with an EDP or the work requirement regarding participation in an ESP activity and the client:", [], (.fact "(C)(1) If a client is sanctioned (or is notified of the Department's intention to sanction) for failure to comply with an EDP or the work requirement regarding participation in an ESP activity and the client:"), .nonoperative, 63395⟩,
  -- (a) claims that his or her learning disability caused the failure;
  ⟨.statement, "", .yes, .no, "(a) claims that his or her learning disability caused the failure;", [], (.fact "(a) claims that his or her learning disability caused the failure;"), .nonoperative, 63396⟩,
  -- (b) participates in the screening and a potential learning disability is indicated;
  ⟨.statement, "", .yes, .no, "(b) participates in the screening and a potential learning disability is indicated;", [], (.fact "(b) participates in the screening and a potential learning disability is indicated;"), .nonoperative, 63397⟩,
  -- and (c) agrees to participate in and complete a learning disability assessment, the sanction will not occur while waiting for the assessment outcome.
  ⟨.procedure, "and (c)", .yes, .no, "participate in and complete a learning disability assessment, the sanction will not occur while waiting for the assessment outcome", [], (.fact "participate in and complete a learning disability assessment, the sanction will not occur while waiting for the assessment outcome"), .review, 63398⟩,
  -- The Department will notify the client of this action in writing.
  ⟨.procedure, "The Department", .yes, .no, "the client of this action in writing", [], (.fact "the client of this action in writing"), .review, 63399⟩,
  -- If the individual is determined to have a learning disability that requires a reasonable accommodation to participate in ESP, the pending sanction will be removed.
  ⟨.procedure, "the pending sanction", (.fact "If the individual is determined to have a learning disability that requires a reasonable accommodation to participate in ESP"), .no, "be removed", [], (.fact "be removed"), .review, 63400⟩,
  -- (2) If any of the conditions of 106 CMR 701.395(C)(1) are not met or:
  ⟨.statement, "", .yes, .no, "(2) If any of the conditions of 106 CMR 701.395(C)(1) are not met or:", [], (.fact "(2) If any of the conditions of 106 CMR 701.395(C)(1) are not met or:"), .nonoperative, 63401⟩,
  -- (a) the individual does not cooperate with the assessment process;
  ⟨.statement, "", .yes, .no, "(a) the individual does not cooperate with the assessment process;", [], (.fact "(a) the individual does not cooperate with the assessment process;"), .nonoperative, 63402⟩,
  -- (b) the individual refuses to participate in an ESP program when effective accommodations are possible and have or will be made;
  ⟨.procedure, "the individual refuses to participate in an ESP program", (.fact "when effective accommodations are possible and have or"), .no, "be made", [], (.fact "be made"), .review, 63403⟩,
  -- (c) the assessment results find that there is no learning disability or one that requires accommodation in the above ESP program;
  ⟨.statement, "", .yes, .no, "(c) the assessment results find that there is no learning disability or one that requires accommodation in the above ESP program;", [], (.fact "(c) the assessment results find that there is no learning disability or one that requires accommodation in the above ESP program;"), .nonoperative, 63404⟩,
  -- then the sanction can occur subject to DTA appeal rights as described in 106 CMR 343.000: Fair Hearing Rules.
  ⟨.statement, "", .yes, .no, "then the sanction can occur subject to DTA appeal rights as described in 106 CMR 343.000: Fair Hearing Rules.", [], (.fact "then the sanction can occur subject to DTA appeal rights as described in 106 CMR 343.000: Fair Hearing Rules."), .nonoperative, 63405⟩,
  -- (3) If effective accommodations for the sanctioned individual (or an individual who has received a notice of DTA's intent to sanction) can be implemented, DTA may require the individual to work with his or her current program or start a new program prior to the completion of the assessment process.
  ⟨.permission, "DTA", (.fact "If effective accommodations for the sanctioned individual (or an individual who has received a notice of DTA's intent to sanction) can be implemented"), .no, "require the individual to work with his or her current program or start a new program prior to the completion of the assessment process", [], (.fact "require the individual to work with his or her current program or start a new program prior to the completion of the assessment process"), .review, 63406⟩,
  -- The Department will take into consideration the client's placement preference and whether the new placement provides similar services that the participant had previously selected.
  ⟨.procedure, "The Department", .yes, .no, "take into consideration the client's placement preference and whether the new placement provides similar services that the participant had previously selected", [], (.fact "take into consideration the client's placement preference and whether the new placement provides similar services that the participant had previously selected"), .review, 63407⟩,
  -- 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE
  ⟨.statement, "", .yes, .no, "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE", [], (.fact "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE"), .nonoperative, 63408⟩,
  -- (D) If a client who has a learning disability has received an extension under 106 CMR 703.130: TAFDC Extension of Benefits Beyond the 24-month Period to complete an education or training program in which he or she is enrolled prior to reaching the time limit, the client may ask for and get an additional extensions if he or she needs more time to complete the program because of a learning disability under the ADA accommodation process.
  ⟨.permission, "the client", (.both (.fact "If a client who has a learning disability has received an extension under 106 CMR 703.130: TAFDC Extension of Benefits Beyond the 24-month Period to complete an education or training program in which he or she is enrolled prior to reaching the time limit") (.fact "if he or she needs more time to complete the program because of a learning disability under the ADA accommodation process")), .no, "ask for and get an additional extensions", [], (.fact "ask for and get an additional extensions"), .review, 63409⟩,
  -- (E) Program participants will be informed orally and in writing that if they provide DTA with documents that show a diagnosis of a learning disability, and that provide adequate information to determine appropriate reasonable accommodations, DTA will accept these documents as a basis for determining whether they are entitled to ADA reasonable accommodations and/or modification to DTA policies, practices and procedures.
  ⟨.right, "Program participants will be informed orally and in writing", (.both (.fact "if they provide DTA with documents that show a diagnosis of a learning disability") (.fact "that and that provide adequate information to determine appropriate reasonable accommodations, DTA will accept these documents as a basis for determining whether they")), .no, "ADA reasonable accommodations and/or modification to DTA policies, practices and procedures", [], (.fact "ADA reasonable accommodations and/or modification to DTA policies, practices and procedures"), .review, 63410⟩
]
def art5000p1 : Array Rule := #[
  -- If the Department determines that the documents do not establish the diagnosis of a learning disability or do not provide information to determine appropriate reasonable accommodations, the Department will offer the client the opportunity to participate in the screening and assessment process.
  ⟨.procedure, "the Department", (.fact "If the Department determines that the documents do not establish the diagnosis of a learning disability or do not provide information to determine appropriate reasonable accommodations"), .no, "offer the client the opportunity to participate in the screening and assessment process", [], (.fact "offer the client the opportunity to participate in the screening and assessment process"), .review, 63411⟩
]
def art5000 : Article := ⟨5000,"106 CMR 701.395",(art5000p0 ++ art5000p1)⟩

-- 106 CMR 701.400 https://www.mass.gov/regulations/106-CMR-70100-transitional-cash-assistance-programs-general-policies
def art5001p0 : Array Rule := #[
  -- The applicant or client has specific responsibilities as described in 106 CMR 701.410 through 701.440.
  ⟨.statement, "", .yes, .no, "The applicant or client has specific responsibilities as described in 106 CMR 701.410 through 701.440.", [], (.fact "The applicant or client has specific responsibilities as described in 106 CMR 701.410 through 701.440."), .nonoperative, 63412⟩
]
def art5001 : Article := ⟨5001,"106 CMR 701.400",art5001p0⟩

-- 106 CMR 701.410 https://www.mass.gov/regulations/106-CMR-70100-transitional-cash-assistance-programs-general-policies
def art5002p0 : Array Rule := #[
  -- To establish eligibility for TAFDC or EAEDC, the applicant or client must meet categorical and financial eligibility requirements.
  ⟨.duty, "To establish eligibility for TAFDC or EAEDC, the applicant or client", .yes, .no, "meet categorical and financial eligibility requirements", [], (.fact "meet categorical and financial eligibility requirements"), .review, 63413⟩,
  -- He or she must submit required verifications to show that these eligibility factors have been satisfied.
  ⟨.duty, "He or she", .yes, .no, "submit required verifications to show that these eligibility factors have been satisfied", [], (.fact "submit required verifications to show that these eligibility factors have been satisfied"), .draft, 63414⟩,
  -- Rules concerning verifications are found in 106 CMR 702.300 through 702.340.
  ⟨.statement, "", .yes, .no, "Rules concerning verifications are found in 106 CMR 702.300 through 702.340.", [], (.fact "Rules concerning verifications are found in 106 CMR 702.300 through 702.340."), .nonoperative, 63415⟩
]
def art5002 : Article := ⟨5002,"106 CMR 701.410",art5002p0⟩

-- 106 CMR 701.420 https://www.mass.gov/regulations/106-CMR-70100-transitional-cash-assistance-programs-general-policies
def art5003p0 : Array Rule := #[
  -- (A) Except as provided in 106 CMR 701.420(B), the applicant or client must report to the Department within ten calendar days any changes in his or her circumstances that may affect his or her eligibility or the amount of the grant.
  ⟨.duty, "the applicant or client", .yes, (.fact "Except as provided in 106 CMR 701.420(B)"), "report to the Department within ten calendar days any changes in his or her circumstances that may affect his or her eligibility or the amount of the grant", [⟨"within ten calendar days",.le,10,1,"calendar day"⟩], (.fact "report to the Department within ten calendar days any changes in his or her circumstances that may affect his or her eligibility or the amount of the grant"), .review, 63416⟩,
  -- (B) Applicants and clients do not have to report changes of less than $100 per month in earned income or income deemed from individuals with earned income.
  ⟨.statement, "", .yes, .no, "(B) Applicants and clients do not have to report changes of less than $100 per month in earned income or income deemed from individuals with earned income.", [⟨"less than $100",.lt,100,1,"dollar"⟩], (.fact "(B) Applicants and clients do not have to report changes of less than $100 per month in earned income or income deemed from individuals with earned income."), .nonoperative, 63417⟩,
  -- In no circumstances must an applicant or client report changes in earned income from the same source more frequently than once per month.
  ⟨.duty, "In no circumstances", .yes, .no, "an applicant or client report changes in earned income from the same source more frequently than once per month", [], (.fact "an applicant or client report changes in earned income from the same source more frequently than once per month"), .review, 63418⟩,
  -- (C) When income increases temporarily and the client is no longer receiving the increase in the month in which benefits would be lowered, benefits shall be adjusted based on the amount of income reasonably anticipated for that month or, if the reduction has already taken effect, a supplemental payment shall be made.
  ⟨.duty, "benefits", (.both (.fact "When income increases temporarily and the client is no longer receiving the increase in the month in which benefits would be lowered") (.fact "if the reduction has already taken effect, a supplemental payment shall be made")), .no, "be adjusted based on the amount of income reasonably anticipated for that month or", [], (.fact "be adjusted based on the amount of income reasonably anticipated for that month or"), .review, 63419⟩,
  -- The Department shall periodically notify the applicant or client of this responsibility.
  ⟨.duty, "The Department", .yes, .no, "periodically notify the applicant or client of this responsibility", [], (.fact "periodically notify the applicant or client of this responsibility"), .review, 63420⟩
]
def art5003 : Article := ⟨5003,"106 CMR 701.420",art5003p0⟩

-- 106 CMR 701.430 https://www.mass.gov/regulations/106-CMR-70100-transitional-cash-assistance-programs-general-policies
def art5004p0 : Array Rule := #[
  -- The applicant or client must provide information in response to requests from the Department's workers and Quality Control staff if such information is requested for purposes of program administration.
  ⟨.duty, "The applicant or client", (.fact "if such information is requested for purposes of program administration"), .no, "provide information in response to requests from the Department's workers and Quality Control staff", [], (.fact "provide information in response to requests from the Department's workers and Quality Control staff"), .review, 63421⟩
]
def art5004 : Article := ⟨5004,"106 CMR 701.430",art5004p0⟩

-- 106 CMR 701.440 https://www.mass.gov/regulations/106-CMR-70100-transitional-cash-assistance-programs-general-policies
def art5005p0 : Array Rule := #[
  -- The client must keep appointments scheduled by the Department to review eligibility.
  ⟨.duty, "The client", .yes, .no, "keep appointments scheduled by the Department to review eligibility", [], (.fact "keep appointments scheduled by the Department to review eligibility"), .draft, 63422⟩,
  -- Failure to keep a scheduled appointment constitutes failure to cooperate in the eligibility review process and makes the client ineligible unless he or she contacts the worker before or on the date of the appointment to reschedule.
  ⟨.statement, "", .yes, .no, "Failure to keep a scheduled appointment constitutes failure to cooperate in the eligibility review process and makes the client ineligible unless he or she contacts the worker before or on the date of the appointment to reschedule.", [], (.fact "Failure to keep a scheduled appointment constitutes failure to cooperate in the eligibility review process and makes the client ineligible unless he or she contacts the worker before or on the date of the appointment to reschedule."), .nonoperative, 63423⟩,
  -- The rescheduled appointment must occur within ten calendar days of the original appointment.
  ⟨.duty, "The rescheduled appointment", .yes, .no, "occur within ten calendar days of the original appointment", [⟨"within ten calendar days",.le,10,1,"calendar day"⟩], (.both (.fact "occur") (.quantity "elapsed | within ten calendar days of the original appointment" ⟨"within ten calendar days",.le,10,1,"calendar day"⟩)), .review, 63424⟩,
  -- 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE Failure to keep any appointments in this process shall constitute failure to cooperate in the eligibility review process unless the client contacts the worker prior to the appointment and one of the following applies:
  ⟨.construction, "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE Failure to keep any appointments in this process", .yes, (.fact "unless the client contacts the worker prior to the appointment and one of the following applies"), "constitute failure to cooperate in the eligibility review process", [], (.fact "constitute failure to cooperate in the eligibility review process"), .review, 63425⟩,
  -- (A) the appointment conflicted with the client's working hours;
  ⟨.statement, "", .yes, .no, "(A) the appointment conflicted with the client's working hours;", [], (.fact "(A) the appointment conflicted with the client's working hours;"), .nonoperative, 63426⟩,
  -- or (B) the conditions of 106 CMR 701.380(A)(1) or (2) apply.
  ⟨.statement, "", .yes, .no, "or (B) the conditions of 106 CMR 701.380(A)(1) or (2) apply.", [], (.fact "or (B) the conditions of 106 CMR 701.380(A)(1) or (2) apply."), .nonoperative, 63427⟩,
  -- Assistance shall be terminated upon proper notification when the worker cannot complete the eligibility review because the client has not appeared for the scheduled appointment.
  ⟨.duty, "Assistance", (.fact "upon proper notification when the worker cannot complete the eligibility review because the client has not appeared for the scheduled appointment"), .no, "be terminated", [], (.fact "be terminated"), .review, 63428⟩,
  -- If the client completes the eligibility review process within 30 calendar days of the termination date, the worker shall determine eligibility based upon information submitted during the process and within the 30-calendar-day period following the termination date.
  ⟨.duty, "the worker", (.both (.fact "If the client completes the eligibility review process within 30 calendar days of the termination date") (.fact "upon information submitted during the process and within the 30-calendar-day period following the termination date")), .no, "determine eligibility based", [⟨"within 30 calendar days",.le,30,1,"calendar day"⟩], (.fact "determine eligibility based"), .review, 63429⟩,
  -- If the client is determined eligible, assistance shall be authorized as of the date of the appointment (if the verifications demonstrate eligibility as of this date), or the date on which all eligibility factors were met, whichever is later.
  ⟨.duty, "assistance", (.both (.fact "If the client is determined eligible") (.fact "if the verifications demonstrate eligibility as of this date), or the date on which all eligibility factors were met, whichever is later")), .no, "be authorized as of the date of the appointment (", [], (.fact "be authorized as of the date of the appointment ("), .review, 63430⟩
]
def art5005 : Article := ⟨5005,"106 CMR 701.440",art5005p0⟩

-- 106 CMR 701.450 https://www.mass.gov/regulations/106-CMR-70100-transitional-cash-assistance-programs-general-policies
def art5006p0 : Array Rule := #[
  -- (A) Requirements. The individual authorized to access the assistance unit's grant shall have an Electronic Benefit Transfer (EBT) Card issued by the Department.
  ⟨.duty, "Requirements. The individual authorized to access the assistance unit's grant", .yes, .no, "have an Electronic Benefit Transfer (EBT) Card issued by the Department", [], (.fact "have an Electronic Benefit Transfer (EBT) Card issued by the Department"), .review, 63431⟩,
  -- This individual may be the grantee who receives a grant for an assistance unit, an ineligible grantee or an authorized payee.
  ⟨.permission, "This individual", .yes, .no, "be the grantee who receives a grant for an assistance unit, an ineligible grantee or an authorized payee", [], (.fact "be the grantee who receives a grant for an assistance unit, an ineligible grantee or an authorized payee"), .review, 63432⟩,
  -- When an EBT Card is issued to someone other than the grantee, the EBT Card shall contain both the name of the grantee and the name of the individual authorized to access the grant for an assistance unit.
  ⟨.duty, "the EBT Card", (.fact "When an EBT Card is issued to someone other than the grantee"), .no, "contain both the name of the grantee and the name of the individual authorized to access the grant for an assistance unit", [], (.fact "contain both the name of the grantee and the name of the individual authorized to access the grant for an assistance unit"), .review, 63433⟩,
  -- If requested by the grantee, an EBT Card may be issued to both him or her and the individual authorized to access the grant for an assistance unit.
  ⟨.permission, "an EBT Card", (.fact "If requested by the grantee"), .no, "be issued to both him or her and the individual authorized to access the grant for an assistance unit", [], (.fact "be issued to both him or her and the individual authorized to access the grant for an assistance unit"), .review, 63434⟩,
  -- (B) Emergency Electronic Benefit Transfer Cards.
  ⟨.statement, "", .yes, .no, "(B) Emergency Electronic Benefit Transfer Cards.", [], (.fact "(B) Emergency Electronic Benefit Transfer Cards."), .nonoperative, 63435⟩,
  -- Emergency EBT Cards shall be issued to the grantee, or the authorized payee, when the Department is unable to issue an initial or replacement EBT Card because the Department's card issuance system is not functioning.
  ⟨.duty, "Emergency EBT Cards", (.fact "when the Department is unable to issue an initial or replacement EBT Card because the Department's card issuance system is not functioning"), .no, "be issued to the grantee, or the authorized payee", [], (.fact "be issued to the grantee, or the authorized payee"), .review, 63436⟩
]
def art5006 : Article := ⟨5006,"106 CMR 701.450",art5006p0⟩

-- 106 CMR 701.510 https://www.mass.gov/regulations/106-CMR-70100-transitional-cash-assistance-programs-general-policies
def art5007p0 : Array Rule := #[
  -- (A) The time standard for Department action on a TAFDC case is the number of days within which the Department must complete the action for the delivery of the benefit.
  ⟨.duty, "The time standard for Department action on a TAFDC case is the number of days within", (.fact "which the Department"), .no, "complete the action for the delivery of the benefit", [], (.fact "complete the action for the delivery of the benefit"), .review, 63437⟩,
  -- Benefit delivery time is counted in consecutive calendar days beginning on the day after the benefit is asked for, and includes the day when the benefit is provided, or a voucher issued, or a third party is authorized to provide the benefit.
  ⟨.permission, "Benefit delivery time is counted in consecutive calendar days beginning on the day after the benefit is asked for, and includes the day or a voucher issued, or a third party", (.fact "when the benefit is provided"), .no, "provide the benefit", [], (.fact "provide the benefit"), .review, 63438⟩,
  -- Issuance of temporary MassHealth cards is measured in working days.
  ⟨.statement, "", .yes, .no, "Issuance of temporary MassHealth cards is measured in working days.", [], (.fact "Issuance of temporary MassHealth cards is measured in working days."), .nonoperative, 63439⟩,
  -- (B) A request for a benefit may be made verbally or in writing by a client or by the client's representative.
  ⟨.permission, "A request for a benefit", .yes, .no, "be made verbally or in writing by a client or by the client's representative", [], (.fact "be made verbally or in writing by a client or by the client's representative"), .review, 63440⟩,
  -- Any request must be recorded in the case record.
  ⟨.duty, "Any request", .yes, .no, "be recorded in the case record", [], (.fact "be recorded in the case record"), .review, 63441⟩,
  -- The date the request is made must be recorded.
  ⟨.duty, "The date the request is made", .yes, .no, "be recorded", [], (.fact "be recorded"), .review, 63442⟩,
  -- When the request is for replacement of a lost or stolen check, the date of the request is the date the client signs a Statement of Loss Form (FCB-1).
  ⟨.statement, "", .yes, .no, "When the request is for replacement of a lost or stolen check, the date of the request is the date the client signs a Statement of Loss Form (FCB-1).", [], (.fact "When the request is for replacement of a lost or stolen check, the date of the request is the date the client signs a Statement of Loss Form (FCB-1)."), .nonoperative, 63443⟩,
  -- A request may be made to: the worker assigned to the case, the supervisor of the worker assigned to the case, the Assistant Director or the Director.
  ⟨.permission, "A request", .yes, .no, "be made to: the worker assigned to the case, the supervisor of the worker assigned to the case, the Assistant Director or the Director", [], (.fact "be made to: the worker assigned to the case, the supervisor of the worker assigned to the case, the Assistant Director or the Director"), .review, 63444⟩,
  -- (C) In all cases, the time standard is the maximum time allowed if the client provides the required verification;
  ⟨.statement, "", .yes, .no, "(C) In all cases, the time standard is the maximum time allowed if the client provides the required verification;", [], (.fact "(C) In all cases, the time standard is the maximum time allowed if the client provides the required verification;"), .nonoperative, 63445⟩,
  -- however, the requested benefit must be provided as soon as possible.
  ⟨.duty, "however, the requested benefit", .yes, .no, "be provided as soon as possible", [], (.fact "be provided as soon as possible"), .review, 63446⟩,
  -- The time standards for providing benefits are extended by the number of days, if any, that a client is late in providing verification.
  ⟨.statement, "", .yes, .no, "The time standards for providing benefits are extended by the number of days, if any, that a client is late in providing verification.", [], (.fact "The time standards for providing benefits are extended by the number of days, if any, that a client is late in providing verification."), .nonoperative, 63447⟩,
  -- Any delay must be recorded in the case record.
  ⟨.duty, "Any delay", .yes, .no, "be recorded in the case record", [], (.fact "be recorded in the case record"), .review, 63448⟩,
  -- (D) If a client asks for a benefit in advance, and the Department action deadline is prior to the date the benefit is needed, then action will be postponed until, but not later than, the date the benefit is needed.
  ⟨.procedure, "and the Department action deadline is prior to the date the benefit is needed, then action", (.fact "If a client asks for a benefit in advance"), .no, "be postponed until, but not later than, the date the benefit is needed", [], (.fact "be postponed until, but not later than, the date the benefit is needed"), .review, 63449⟩,
  -- (E) Failure to provide a benefit within the allowable time period does not relieve the Department's obligation to provide the benefit.
  ⟨.statement, "", .yes, .no, "(E) Failure to provide a benefit within the allowable time period does not relieve the Department's obligation to provide the benefit.", [], (.fact "(E) Failure to provide a benefit within the allowable time period does not relieve the Department's obligation to provide the benefit."), .nonoperative, 63450⟩,
  -- 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE
  ⟨.statement, "", .yes, .no, "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE", [], (.fact "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE"), .nonoperative, 63451⟩
]
def art5007 : Article := ⟨5007,"106 CMR 701.510",art5007p0⟩

-- 106 CMR 701.520 https://www.mass.gov/regulations/106-CMR-70100-transitional-cash-assistance-programs-general-policies
def art5008p0 : Array Rule := #[
  -- (A) Except in cases of immediate need (see 106 CMR 702.125: Application Activities), no benefit may be provided unless all required verifications are received.
  ⟨.ban, "benefit", .yes, (.either (.fact "Except in cases of immediate need (see 106 CMR 702.125: Application Activities)") (.fact "unless all required verifications are received")), "be provided", [], (.fact "be provided"), .review, 63452⟩,
  -- If verification is needed before providing a benefit, the client must be immediately notified of the specific verification needed, the time period for the verification, and the consequences of late or missing verifications.
  ⟨.duty, "the client", (.fact "If verification is needed before providing a benefit"), .no, "be immediately notified of the specific verification needed, the time period for the verification, and the consequences of late or missing verifications", [], (.fact "be immediately notified of the specific verification needed, the time period for the verification, and the consequences of late or missing verifications"), .review, 63453⟩,
  -- (B) Immediate Notification means:
  ⟨.definition, "Immediate Notification", .yes, .no, "(B) Immediate Notification means:", [], (.fact "(B) Immediate Notification means:"), .review, 63454⟩,
  -- (1) Hand delivered written notice on the date of the in-person request for a benefit;
  ⟨.statement, "", .yes, .no, "(1) Hand delivered written notice on the date of the in-person request for a benefit;", [], (.fact "(1) Hand delivered written notice on the date of the in-person request for a benefit;"), .nonoperative, 63455⟩,
  -- (2) Notice mailed immediately or no later than three calendar days of receiving a mailed benefit request;
  ⟨.statement, "", .yes, .no, "(2) Notice mailed immediately or no later than three calendar days of receiving a mailed benefit request;", [], (.fact "(2) Notice mailed immediately or no later than three calendar days of receiving a mailed benefit request;"), .nonoperative, 63456⟩,
  -- or (3) Verbal notice on the date of a telephone request for a benefit, followed by written notice immediately or no later than three calendar days.
  ⟨.statement, "", .yes, .no, "or (3) Verbal notice on the date of a telephone request for a benefit, followed by written notice immediately or no later than three calendar days.", [], (.fact "or (3) Verbal notice on the date of a telephone request for a benefit, followed by written notice immediately or no later than three calendar days."), .nonoperative, 63457⟩,
  -- No written notice is required if the request is for a Temporary MassHealth Card.
  ⟨.statement, "", .yes, .no, "No written notice is required if the request is for a Temporary MassHealth Card.", [], (.fact "No written notice is required if the request is for a Temporary MassHealth Card."), .nonoperative, 63458⟩,
  -- (C) Once notified, the client must give the required verification in a timely manner, as provided in 106 CMR 701.530: TAFDC Table of Time Standards.
  ⟨.duty, "Once notified, the client", .yes, .no, "give the required verification in a timely manner, as provided in 106 CMR 701.530: TAFDC Table of Time Standards", [], (.fact "give the required verification in a timely manner, as provided in 106 CMR 701.530: TAFDC Table of Time Standards"), .review, 63459⟩,
  -- Client verification time is counted in consecutive calendar days beginning on the day after the Department hand delivers or mails verification requirements, and includes the day when the last item of required verification is received by the Department.
  ⟨.inclusion, "Client verification time is counted in consecutive calendar days beginning on the day after the Department hand delivers or mails verification requirements, and", (.fact "when the last item of required verification is received by the Department"), .no, "the day", [], (.fact "the day"), .review, 63460⟩,
  -- If Department notice to the client is late, the time period for verification is counted from the actual date of notification.
  ⟨.statement, "", .yes, .no, "If Department notice to the client is late, the time period for verification is counted from the actual date of notification.", [], (.fact "If Department notice to the client is late, the time period for verification is counted from the actual date of notification."), .nonoperative, 63461⟩,
  -- Failure to provide the required verification timely will postpone the date on which the Department must provide the benefit.
  ⟨.duty, "Failure to provide the required verification timely will postpone the date on", (.fact "which the Department"), .no, "provide the benefit", [], (.fact "provide the benefit"), .review, 63462⟩,
  -- However, if the Department does not notify the client of verification requirements, the time period for Department action is not extended.
  ⟨.statement, "", .yes, .no, "However, if the Department does not notify the client of verification requirements, the time period for Department action is not extended.", [], (.fact "However, if the Department does not notify the client of verification requirements, the time period for Department action is not extended."), .nonoperative, 63463⟩,
  -- (D) Where a client is late in providing required verification, but does so within 30 days of notification (or 45 days for TAFDC-Related Services as detailed in 106 CMR 701.530(E)), the request must be processed.
  ⟨.duty, "but does so within 30 days of notification (or 45 days for TAFDC-Related Services as detailed in 106 CMR 701.530(E)), the request", (.fact "Where a client is late in providing required verification"), .no, "be processed", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "be processed"), .review, 63464⟩,
  -- If timely and adequate notice has been given, and verification has not been provided by the end of 30 days (or 45 days for TAFDC-Related Services) after it was requested, or if verification provided establishes that the client is not eligible, the benefit is denied.
  ⟨.purpose, "and verification has not been provided by the end of 30 days (or 45 days for TAFDC-Related Services) after it was requested, or", (.both (.fact "If timely and adequate notice has been given") (.fact "if verification provided")), .no, "that the client is not eligible, the benefit is denied", [], (.fact "that the client is not eligible, the benefit is denied"), .review, 63465⟩,
  -- The client has the right to reapply.
  ⟨.right, "The client", .yes, .no, "reapply", [], (.fact "reapply"), .review, 63466⟩
]
def art5008 : Article := ⟨5008,"106 CMR 701.520",art5008p0⟩

-- 106 CMR 701.530 https://www.mass.gov/regulations/106-CMR-70100-transitional-cash-assistance-programs-general-policies
def art5009p0 : Array Rule := #[
  -- The time standards which apply to the benefits authorized by the TAFDC Program are given below.
  ⟨.scope, "The time standards", (.fact "which"), .no, "the benefits authorized by the TAFDC Program are given below", [], (.fact "the benefits authorized by the TAFDC Program are given below"), .review, 63467⟩,
  -- DEPARTMENT BENEFIT DELIVERY TIME CLIENT VERIFICATION (FOR TIMELY TIME FROM DATE OF BENEFITS MANUAL REFERENCE VERIFICATION) DEPARTMENT NOTICE FROM DATE OF REQUEST FOR BENEFITS
  ⟨.statement, "", .yes, .no, "DEPARTMENT BENEFIT DELIVERY TIME CLIENT VERIFICATION (FOR TIMELY TIME FROM DATE OF BENEFITS MANUAL REFERENCE VERIFICATION) DEPARTMENT NOTICE FROM DATE OF REQUEST FOR BENEFITS", [], (.fact "DEPARTMENT BENEFIT DELIVERY TIME CLIENT VERIFICATION (FOR TIMELY TIME FROM DATE OF BENEFITS MANUAL REFERENCE VERIFICATION) DEPARTMENT NOTICE FROM DATE OF REQUEST FOR BENEFITS"), .nonoperative, 63468⟩,
  -- (A) Voucher 1. Advance on Lost 106 CMR 706.530: and Stolen Check Immediate Assistance Replacement Pending Replacement* Uncashed Checks N/A seven calendar days (to issuance of voucher) Cashed Checks N/A 14 calendar days (to issuance of voucher)
  ⟨.statement, "", .yes, .no, "(A) Voucher 1. Advance on Lost 106 CMR 706.530: and Stolen Check Immediate Assistance Replacement Pending Replacement* Uncashed Checks N/A seven calendar days (to issuance of voucher) Cashed Checks N/A 14 calendar days (to issuance of voucher)", [], (.fact "(A) Voucher 1. Advance on Lost 106 CMR 706.530: and Stolen Check Immediate Assistance Replacement Pending Replacement* Uncashed Checks N/A seven calendar days (to issuance of voucher) Cashed Checks N/A 14 calendar days (to issuance of voucher)"), .nonoperative, 63469⟩,
  -- (B) Replacement of Lost 106 CMR 706.510: and Stolen Checks Authorization of a Replacement Check 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE DEPARTMENT BENEFIT DELIVERY TIME CLIENT VERIFICATION (FOR TIMELY TIME FROM DATE OF BENEFITS MANUAL REFERENCE VERIFICATION) DEPARTMENT NOTICE FROM DATE OF REQUEST FOR BENEFITS Stolen Uncashed N/A 12 calendar days (to issuance Checks of voucher) Stolen Cashed N/A 26 calendar days (to issuance Checks of voucher)
  ⟨.statement, "", .yes, .no, "(B) Replacement of Lost 106 CMR 706.510: and Stolen Checks Authorization of a Replacement Check 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE DEPARTMENT BENEFIT DELIVERY TIME CLIENT VERIFICATION (FOR TIMELY TIME FROM DATE OF BENEFITS MANUAL REFERENCE VERIFICATION) DEPARTMENT NOTICE FROM DATE OF REQUEST FOR BENEFITS Stolen Uncashed N/A 12 calendar days (to issuance Checks of voucher) Stolen Cashed N/A 26 calendar days (to issuance Checks of voucher)", [], (.fact "(B) Replacement of Lost 106 CMR 706.510: and Stolen Checks Authorization of a Replacement Check 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE DEPARTMENT BENEFIT DELIVERY TIME CLIENT VERIFICATION (FOR TIMELY TIME FROM DATE OF BENEFITS MANUAL REFERENCE VERIFICATION) DEPARTMENT NOTICE FROM DATE OF REQUEST FOR BENEFITS Stolen Uncashed N/A 12 calendar days (to issuance Checks of voucher) Stolen Cashed N/A 26 calendar days (to issuance Checks of voucher)"), .nonoperative, 63470⟩,
  -- (C) Issuance of temporary 106 CMR 702.125: next working day Next working day (to issuance MassHealth Card Application Activities of check)
  ⟨.statement, "", .yes, .no, "(C) Issuance of temporary 106 CMR 702.125: next working day Next working day (to issuance MassHealth Card Application Activities of check)", [], (.fact "(C) Issuance of temporary 106 CMR 702.125: next working day Next working day (to issuance MassHealth Card Application Activities of check)"), .nonoperative, 63471⟩,
  -- (D) Case Maintenance 1. Change in Address 106 CMR 702.400: Case eight calendar days if 14 calendar days Maintenance verification is necessary (to entry on file) (see 106 CMR 701.410) 2.
  ⟨.statement, "", .yes, .no, "(D) Case Maintenance 1. Change in Address 106 CMR 702.400: Case eight calendar days if 14 calendar days Maintenance verification is necessary (to entry on file) (see 106 CMR 701.410) 2.", [], (.fact "(D) Case Maintenance 1. Change in Address 106 CMR 702.400: Case eight calendar days if 14 calendar days Maintenance verification is necessary (to entry on file) (see 106 CMR 701.410) 2."), .nonoperative, 63472⟩,
  -- Increase in Grant 106 CMR 702.400: Case ten calendar days 19 calendar days Maintenance (to entry on file)
  ⟨.statement, "", .yes, .no, "Increase in Grant 106 CMR 702.400: Case ten calendar days 19 calendar days Maintenance (to entry on file)", [], (.fact "Increase in Grant 106 CMR 702.400: Case ten calendar days 19 calendar days Maintenance (to entry on file)"), .nonoperative, 63473⟩,
  -- (E) TAFDC-related 106 CMR 705.000 26 calendar days 45 calendar days Benefits * The period must be the number of days, if less than seven, necessary to avoid any serious and imminent risk to the health and safety of the applicant or client which might occur from not acting on the request until the full seven days have passed.
  ⟨.construction, "TAFDC-related 106 CMR 705.000 26 calendar days 45 calendar days Benefits * The period", (.fact "if less than seven, necessary to avoid any serious and imminent risk to the health and safety of the applicant or client which might occur from not acting on the request until the full seven days have passed"), .no, "be the number of days", [], (.fact "be the number of days"), .review, 63474⟩
]
def art5009 : Article := ⟨5009,"106 CMR 701.530",art5009p0⟩

-- 106 CMR 701.600 https://www.mass.gov/regulations/106-CMR-70100-transitional-cash-assistance-programs-general-policies
def art5010p0 : Array Rule := #[
  -- Certain terms have a specific meaning in administering the TAFDC and EAEDC Programs.
  ⟨.statement, "", .yes, .no, "Certain terms have a specific meaning in administering the TAFDC and EAEDC Programs.", [], (.fact "Certain terms have a specific meaning in administering the TAFDC and EAEDC Programs."), .nonoperative, 63475⟩,
  -- 106 CMR 701.600 provides definitions of these terms and, when appropriate, a manual citation where a complete definition is found.
  ⟨.statement, "", .yes, .no, "106 CMR 701.600 provides definitions of these terms and, when appropriate, a manual citation where a complete definition is found.", [], (.fact "106 CMR 701.600 provides definitions of these terms and, when appropriate, a manual citation where a complete definition is found."), .nonoperative, 63476⟩,
  -- (A) Appeal. An appeal is a written request for a fair hearing on an action proposed or taken by the Department or on the Department's failure to act.
  ⟨.statement, "", .yes, .no, "(A) Appeal. An appeal is a written request for a fair hearing on an action proposed or taken by the Department or on the Department's failure to act.", [], (.fact "(A) Appeal. An appeal is a written request for a fair hearing on an action proposed or taken by the Department or on the Department's failure to act."), .nonoperative, 63477⟩,
  -- Manual Reference: 106 CMR 343.000: Fair Hearing Rules, 702.600: Appeals.
  ⟨.statement, "", .yes, .no, "Manual Reference: 106 CMR 343.000: Fair Hearing Rules, 702.600: Appeals.", [], (.fact "Manual Reference: 106 CMR 343.000: Fair Hearing Rules, 702.600: Appeals."), .nonoperative, 63478⟩,
  -- (C) Assistance Unit. The assistance unit is composed of persons whose needs are considered in determining eligibility and the amount of the grant, and who are eligible to receive TAFDC or EAEDC benefits.
  ⟨.right, "Assistance Unit. The assistance unit is composed of persons", (.fact "whose needs are considered in determining eligibility and the amount of the grant, and who"), .no, "to receive TAFDC or EAEDC benefits", [], (.fact "to receive TAFDC or EAEDC benefits"), .review, 63479⟩,
  -- All persons required to be in the assistance unit must be included in the filing unit.
  ⟨.duty, "All persons required to be in the assistance unit", .yes, .no, "be included in the filing unit", [], (.fact "be included in the filing unit"), .review, 63480⟩,
  -- Manual Reference: 106 CMR 704.300: Membership in the Assistance Unit and Filing Unit, 704.305: Composition of the Assistance Unit, 704.320: Optional Membership in a TAFDC Assistance Unit, 704.310: Composition of the Filing Unit.
  ⟨.statement, "", .yes, .no, "Manual Reference: 106 CMR 704.300: Membership in the Assistance Unit and Filing Unit, 704.305: Composition of the Assistance Unit, 704.320: Optional Membership in a TAFDC Assistance Unit, 704.310: Composition of the Filing Unit.", [], (.fact "Manual Reference: 106 CMR 704.300: Membership in the Assistance Unit and Filing Unit, 704.305: Composition of the Assistance Unit, 704.320: Optional Membership in a TAFDC Assistance Unit, 704.310: Composition of the Filing Unit."), .nonoperative, 63481⟩,
  -- (E) Case Record. The case record is the permanent collection, in written or electronic form, of the information used to determine eligibility and provide benefits and referrals for services.
  ⟨.statement, "", .yes, .no, "(E) Case Record. The case record is the permanent collection, in written or electronic form, of the information used to determine eligibility and provide benefits and referrals for services.", [], (.fact "(E) Case Record. The case record is the permanent collection, in written or electronic form, of the information used to determine eligibility and provide benefits and referrals for services."), .nonoperative, 63482⟩,
  -- Manual Reference: 106 CMR 702.410: Documentation in the Case Record
  ⟨.statement, "", .yes, .no, "Manual Reference: 106 CMR 702.410: Documentation in the Case Record", [], (.fact "Manual Reference: 106 CMR 702.410: Documentation in the Case Record"), .nonoperative, 63483⟩,
  -- (F) Child of Mandatory Full Time School Age.
  ⟨.statement, "", .yes, .no, "(F) Child of Mandatory Full Time School Age.", [], (.fact "(F) Child of Mandatory Full Time School Age."), .nonoperative, 63484⟩,
  -- A child who has turned six years of age or begun first grade whichever is later.
  ⟨.statement, "", .yes, .no, "A child who has turned six years of age or begun first grade whichever is later.", [], (.fact "A child who has turned six years of age or begun first grade whichever is later."), .nonoperative, 63485⟩,
  -- Manual Reference: 106 CMR 703.150: TAFDC Work Program.
  ⟨.statement, "", .yes, .no, "Manual Reference: 106 CMR 703.150: TAFDC Work Program.", [], (.fact "Manual Reference: 106 CMR 703.150: TAFDC Work Program."), .nonoperative, 63486⟩,
  -- 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE
  ⟨.statement, "", .yes, .no, "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE", [], (.fact "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE"), .nonoperative, 63487⟩,
  -- (H) Competent Medical Authority. For TAFDC and EAEDC, a physician, physician's assistant, osteopath, nurse practitioner or psychologist licensed by the Commonwealth of Massachusetts, including a physician or psychiatrist from a Veterans Administration Hospital or clinic or from a Massachusetts Department of Mental Health facility or, for the limited purpose of diagnosing pregnancy and pregnancy-related incapacity, a nurse-midwife who meets the educational and certification requirements mandated by state law and/or regulations.
  ⟨.purpose, "Competent Medical Authority. For TAFDC and EAEDC, a physician, physician's assistant, osteopath, nurse practitioner or psychologist licensed by the Commonwealth of Massachusetts, including a physician or psychiatrist from a Veterans Administration Hospital or clinic or from a Massachusetts Department of Mental Health facility or, for the limited", .yes, .no, "diagnosing pregnancy and pregnancy-related incapacity, a nurse-midwife who meets the educational and certification requirements mandated by state law and/or regulations", [], (.fact "diagnosing pregnancy and pregnancy-related incapacity, a nurse-midwife who meets the educational and certification requirements mandated by state law and/or regulations"), .review, 63488⟩,
  -- (J) Dependent Child. (1) In the TAFDC program, a dependent child is a child who is younger than 18 years old, or younger than 19 years old if the child is a full-time student in grade 12 or below, in a high school or a vocational or technical training program of the equivalent level designed to lead to gainful employment, and the child is expected to graduate or complete the course of study th before his or her 19 birthday.
  ⟨.purpose, "Dependent Child. (1) In the TAFDC program, a dependent child is a child", (.both (.fact "if the child is a full-time student in grade 12 or below") (.fact "who is younger than 18 years old, or younger than 19 years old in a high school or a vocational or technical training program of the equivalent level")), .no, "lead to gainful employment, and the child is expected to graduate or complete the course of study th before his or her 19 birthday", [], (.fact "lead to gainful employment, and the child is expected to graduate or complete the course of study th before his or her 19 birthday"), .review, 63489⟩,
  -- (2) In the EAEDC program, a dependent child is a child who is younger than 18 years old and living with a caretaker as defined in 106 CMR 703.700(1)(c).
  ⟨.definition, "In the EAEDC program, a dependent child is a child", (.fact "who is younger than 18 years old and living with a caretaker"), .no, "106 CMR 703.700(1)(c)", [], (.fact "106 CMR 703.700(1)(c)"), .review, 63490⟩,
  -- (3) The term, dependent child, as used throughout 106 CMR 701.000 is understood to include the plural, when appropriate.
  ⟨.inclusion, "The term, dependent child, as used throughout 106 CMR 701.000 is understood to", (.fact "when appropriate"), .no, "the plural", [], (.fact "the plural"), .review, 63491⟩,
  -- Manual Reference: 106 CMR 703.200: TAFDC Dependent Child, and 106 CMR 703.700: EAEDC Caretaker Family.
  ⟨.statement, "", .yes, .no, "Manual Reference: 106 CMR 703.200: TAFDC Dependent Child, and 106 CMR 703.700: EAEDC Caretaker Family.", [], (.fact "Manual Reference: 106 CMR 703.200: TAFDC Dependent Child, and 106 CMR 703.700: EAEDC Caretaker Family."), .nonoperative, 63492⟩,
  -- (L) Disabled Adult. An individual younger than 66 years old in the TAFDC program or under the age of 65 in the EAEDC program who meets the Department's medical and/or vocational standards as determined by the agency or organization under contract/agreement with the Department to provide disability evaluation services.
  ⟨.statement, "", .yes, .no, "(L) Disabled Adult. An individual younger than 66 years old in the TAFDC program or under the age of 65 in the EAEDC program who meets the Department's medical and/or vocational standards as determined by the agency or organization under contract/agreement with the Department to provide disability evaluation services.", [], (.fact "(L) Disabled Adult. An individual younger than 66 years old in the TAFDC program or under the age of 65 in the EAEDC program who meets the Department's medical and/or vocational standards as determined by the agency or organization under contract/agreement with the Department to provide disability evaluation services."), .nonoperative, 63493⟩,
  -- In addition, an applicant or client shall be considered disabled if he or she is in receipt of Supplemental Security Income for the disabled, or Social Security benefits for the disabled.
  ⟨.construction, "In addition, an applicant or client", (.fact "if he or she is in receipt of Supplemental Security Income for the disabled, or Social Security benefits for the disabled"), .no, "be considered disabled", [], (.fact "be considered disabled"), .review, 63494⟩,
  -- Manual Reference: 106 CMR 703.100: TAFDC Exemptions from Time-limited Benefits, 106 CMR 703.130: TAFDC Extension of Benefits Beyond the 24-month Period, 106 CMR 703.190: TAFDC Disability Exemption Process, 106 CMR 703.610: EAEDC Participant in a Massachusetts Rehabilitation Commission Program, and 106 CMR 703.620: EAEDC Caring for the Disabled.
  ⟨.statement, "", .yes, .no, "Manual Reference: 106 CMR 703.100: TAFDC Exemptions from Time-limited Benefits, 106 CMR 703.130: TAFDC Extension of Benefits Beyond the 24-month Period, 106 CMR 703.190: TAFDC Disability Exemption Process, 106 CMR 703.610: EAEDC Participant in a Massachusetts Rehabilitation Commission Program, and 106 CMR 703.620: EAEDC Caring for the Disabled.", [], (.fact "Manual Reference: 106 CMR 703.100: TAFDC Exemptions from Time-limited Benefits, 106 CMR 703.130: TAFDC Extension of Benefits Beyond the 24-month Period, 106 CMR 703.190: TAFDC Disability Exemption Process, 106 CMR 703.610: EAEDC Participant in a Massachusetts Rehabilitation Commission Program, and 106 CMR 703.620: EAEDC Caring for the Disabled."), .nonoperative, 63495⟩,
  -- (N) Elderly Person-EAEDC. A person 65 years of age or older who meets the requirements for eligibility for the EAEDC program.
  ⟨.statement, "", .yes, .no, "(N) Elderly Person-EAEDC. A person 65 years of age or older who meets the requirements for eligibility for the EAEDC program.", [], (.fact "(N) Elderly Person-EAEDC. A person 65 years of age or older who meets the requirements for eligibility for the EAEDC program."), .nonoperative, 63496⟩,
  -- Manual Reference: 106 CMR 703.600: EAEDC Elderly - 65 Years of Age or Older.
  ⟨.statement, "", .yes, .no, "Manual Reference: 106 CMR 703.600: EAEDC Elderly - 65 Years of Age or Older.", [], (.fact "Manual Reference: 106 CMR 703.600: EAEDC Elderly - 65 Years of Age or Older."), .nonoperative, 63497⟩,
  -- (O) Eligibility Process. Those activities that are required in all cases to ensure eligibility for Department benefits.
  ⟨.statement, "", .yes, .no, "(O) Eligibility Process. Those activities that are required in all cases to ensure eligibility for Department benefits.", [], (.fact "(O) Eligibility Process. Those activities that are required in all cases to ensure eligibility for Department benefits."), .nonoperative, 63498⟩
]
def art5010p1 : Array Rule := #[
  -- These activities include the application for assistance, eligibility reviews, case maintenance activities, notification and appeal provisions.
  ⟨.inclusion, "These activities", .yes, .no, "the application for assistance, eligibility reviews, case maintenance activities, notification and appeal provisions", [], (.fact "the application for assistance, eligibility reviews, case maintenance activities, notification and appeal provisions"), .review, 63499⟩,
  -- Manual Reference: 106 CMR 702.000: Transitional Cash Assistance Program.
  ⟨.statement, "", .yes, .no, "Manual Reference: 106 CMR 702.000: Transitional Cash Assistance Program.", [], (.fact "Manual Reference: 106 CMR 702.000: Transitional Cash Assistance Program."), .nonoperative, 63500⟩,
  -- (P) Eligibility Review. A periodic reevaluation of eligibility (sometimes referred to as a redetermination).
  ⟨.statement, "", .yes, .no, "(P) Eligibility Review. A periodic reevaluation of eligibility (sometimes referred to as a redetermination).", [], (.fact "(P) Eligibility Review. A periodic reevaluation of eligibility (sometimes referred to as a redetermination)."), .nonoperative, 63501⟩,
  -- Manual Reference: 106 CMR 702.200: Eligibility Reviews.
  ⟨.statement, "", .yes, .no, "Manual Reference: 106 CMR 702.200: Eligibility Reviews.", [], (.fact "Manual Reference: 106 CMR 702.200: Eligibility Reviews."), .nonoperative, 63502⟩,
  -- (Q) Exempt Assistance Unit-TAFDC. Meets the requirements of 106 CMR 703.100: TAFDC Exemptions from Time-limited Benefits and is not subject to Time-limited Benefits and the work requirement.
  ⟨.exceptionRule, "Exempt Assistance Unit-TAFDC. Meets the requirements of 106 CMR 703.100: TAFDC Exemptions from Time-limited Benefits and", .yes, .no, "Time-limited Benefits and the work requirement", [], (.fact "Time-limited Benefits and the work requirement"), .review, 63503⟩,
  -- Manual Reference: 106 CMR 703.100: TAFDC Exemptions from Time-limited Benefits.
  ⟨.statement, "", .yes, .no, "Manual Reference: 106 CMR 703.100: TAFDC Exemptions from Time-limited Benefits.", [], (.fact "Manual Reference: 106 CMR 703.100: TAFDC Exemptions from Time-limited Benefits."), .nonoperative, 63504⟩,
  -- (S) Fair Hearing. A proceeding conducted by an impartial officer of the Division of Hearings to review an action proposed, taken or not taken by the Department, which has been appealed.
  ⟨.statement, "", .yes, .no, "(S) Fair Hearing. A proceeding conducted by an impartial officer of the Division of Hearings to review an action proposed, taken or not taken by the Department, which has been appealed.", [], (.fact "(S) Fair Hearing. A proceeding conducted by an impartial officer of the Division of Hearings to review an action proposed, taken or not taken by the Department, which has been appealed."), .nonoperative, 63505⟩,
  -- Manual Reference: 106 CMR 343.110: General Description of the Fair Hearing Process.
  ⟨.statement, "", .yes, .no, "Manual Reference: 106 CMR 343.110: General Description of the Fair Hearing Process.", [], (.fact "Manual Reference: 106 CMR 343.110: General Description of the Fair Hearing Process."), .nonoperative, 63506⟩,
  -- 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE
  ⟨.statement, "", .yes, .no, "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE", [], (.fact "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE"), .nonoperative, 63507⟩,
  -- (U) Filing Unit. Made up of those persons whose income must be used to determine eligibility and the amount of the grant for the assistance unit, regardless of whether they are included in the assistance unit.
  ⟨.duty, "Filing Unit. Made up of those persons", (.fact "whose income"), .no, "be used to determine eligibility and the amount of the grant for the assistance unit, regardless of whether they are included in the assistance unit", [], (.fact "be used to determine eligibility and the amount of the grant for the assistance unit, regardless of whether they are included in the assistance unit"), .review, 63508⟩,
  -- Manual Reference: 106 CMR 704.300: Membership in the Assistance Unit and Filing Unit, 106 CMR 704.305: Composition of the Assistance Unit, and 106 CMR 704.310: Composition of the Filing Unit.
  ⟨.statement, "", .yes, .no, "Manual Reference: 106 CMR 704.300: Membership in the Assistance Unit and Filing Unit, 106 CMR 704.305: Composition of the Assistance Unit, and 106 CMR 704.310: Composition of the Filing Unit.", [], (.fact "Manual Reference: 106 CMR 704.300: Membership in the Assistance Unit and Filing Unit, 106 CMR 704.305: Composition of the Assistance Unit, and 106 CMR 704.310: Composition of the Filing Unit."), .nonoperative, 63509⟩,
  -- (V) Full Employment Program Wages-TAFDC.
  ⟨.statement, "", .yes, .no, "(V) Full Employment Program Wages-TAFDC.", [], (.fact "(V) Full Employment Program Wages-TAFDC."), .nonoperative, 63510⟩,
  -- The gross wages a participant gets directly from his or her Full Employment Program employer.
  ⟨.statement, "", .yes, .no, "The gross wages a participant gets directly from his or her Full Employment Program employer.", [], (.fact "The gross wages a participant gets directly from his or her Full Employment Program employer."), .nonoperative, 63511⟩,
  -- Manual Reference: 106 CMR 707.180: Full Employment Program.
  ⟨.statement, "", .yes, .no, "Manual Reference: 106 CMR 707.180: Full Employment Program.", [], (.fact "Manual Reference: 106 CMR 707.180: Full Employment Program."), .nonoperative, 63512⟩,
  -- (W) Grant. The total amount of assistance that an assistance unit is eligible to receive.
  ⟨.right, "Grant. The total amount of assistance", (.fact "that an assistance unit"), .no, "to receive", [], (.fact "to receive"), .review, 63513⟩,
  -- Manual Reference: 106 CMR 704.500: Calculation of the Grant Amount.
  ⟨.statement, "", .yes, .no, "Manual Reference: 106 CMR 704.500: Calculation of the Grant Amount.", [], (.fact "Manual Reference: 106 CMR 704.500: Calculation of the Grant Amount."), .nonoperative, 63514⟩,
  -- (X) Grantees. Grantees are adults included in the grant, or not included in the grant because of a sanction, immigration status or receipt of SSI.
  ⟨.statement, "", .yes, .no, "(X) Grantees. Grantees are adults included in the grant, or not included in the grant because of a sanction, immigration status or receipt of SSI.", [], (.fact "(X) Grantees. Grantees are adults included in the grant, or not included in the grant because of a sanction, immigration status or receipt of SSI."), .nonoperative, 63515⟩,
  -- In a two-parent household, both parents are considered grantees.
  ⟨.statement, "", .yes, .no, "In a two-parent household, both parents are considered grantees.", [], (.fact "In a two-parent household, both parents are considered grantees."), .nonoperative, 63516⟩,
  -- A sanctioned grantee does not become an ineligible grantee.
  ⟨.statement, "", .yes, .no, "A sanctioned grantee does not become an ineligible grantee.", [], (.fact "A sanctioned grantee does not become an ineligible grantee."), .nonoperative, 63517⟩,
  -- An adult who meets the definition of a dependent child shall not be considered a grantee.
  ⟨.construction, "An adult", (.fact "who meets the definition of a dependent child"), .no, "be considered a grantee", [], (.fact "be considered a grantee"), .review, 63518⟩,
  -- (Y) Home Visit. A visit to the home of the applicant or client by a Department employee.
  ⟨.statement, "", .yes, .no, "(Y) Home Visit. A visit to the home of the applicant or client by a Department employee.", [], (.fact "(Y) Home Visit. A visit to the home of the applicant or client by a Department employee."), .nonoperative, 63519⟩,
  -- (Z) Household. The total group of persons who live together.
  ⟨.statement, "", .yes, .no, "(Z) Household. The total group of persons who live together.", [], (.fact "(Z) Household. The total group of persons who live together."), .nonoperative, 63520⟩,
  -- The assistance unit, the filing unit, and the household may or may not be the same group of persons.
  ⟨.permission, "The assistance unit, the filing unit, and the household", .yes, .no, "or may not be the same group of persons", [], (.fact "or may not be the same group of persons"), .review, 63521⟩,
  -- Manual Reference: 106 CMR 704.300: Membership in the Assistance Unit and Filing Unit.
  ⟨.statement, "", .yes, .no, "Manual Reference: 106 CMR 704.300: Membership in the Assistance Unit and Filing Unit.", [], (.fact "Manual Reference: 106 CMR 704.300: Membership in the Assistance Unit and Filing Unit."), .nonoperative, 63522⟩
]
def art5010p2 : Array Rule := #[
  -- (AA) Income. Any money, goods, or services received from any source, such as salaries, wages, tips, bonuses, annuities, free shelter or utilities.
  ⟨.statement, "", .yes, .no, "(AA) Income. Any money, goods, or services received from any source, such as salaries, wages, tips, bonuses, annuities, free shelter or utilities.", [], (.fact "(AA) Income. Any money, goods, or services received from any source, such as salaries, wages, tips, bonuses, annuities, free shelter or utilities."), .nonoperative, 63523⟩,
  -- Manual Reference: 106 CMR 704.200: Income.
  ⟨.statement, "", .yes, .no, "Manual Reference: 106 CMR 704.200: Income.", [], (.fact "Manual Reference: 106 CMR 704.200: Income."), .nonoperative, 63524⟩,
  -- (BB) Ineligible Grantee. Adults who receive a grant on behalf of a dependent child, but who are not themselves included in the grant, such as parent receiving SSI, an aunt, or a grandparent.
  ⟨.statement, "", .yes, .no, "(BB) Ineligible Grantee. Adults who receive a grant on behalf of a dependent child, but who are not themselves included in the grant, such as parent receiving SSI, an aunt, or a grandparent.", [], (.fact "(BB) Ineligible Grantee. Adults who receive a grant on behalf of a dependent child, but who are not themselves included in the grant, such as parent receiving SSI, an aunt, or a grandparent."), .nonoperative, 63525⟩,
  -- Some provisions of the TAFDC program, apply to an ineligible grantee who has a legal obligation to support a dependent child.
  ⟨.scope, "Some provisions of the TAFDC program", .yes, .no, "an ineligible grantee who has a legal obligation to support a dependent child", [], (.fact "an ineligible grantee who has a legal obligation to support a dependent child"), .review, 63526⟩,
  -- Sanctioned grantees are not considered ineligible grantees.
  ⟨.statement, "", .yes, .no, "Sanctioned grantees are not considered ineligible grantees.", [], (.fact "Sanctioned grantees are not considered ineligible grantees."), .nonoperative, 63527⟩,
  -- (CC) Nonexempt Assistance Unit - TAFDC.
  ⟨.statement, "", .yes, .no, "(CC) Nonexempt Assistance Unit - TAFDC.", [], (.fact "(CC) Nonexempt Assistance Unit - TAFDC."), .nonoperative, 63528⟩,
  -- An assistance unit which does not meet the requirements of 106 CMR 703.100: TAFDC Exemptions from Time-limited Benefits and is subject to Time-limited Benefits and the Work Program requirements.
  ⟨.statement, "", .yes, .no, "An assistance unit which does not meet the requirements of 106 CMR 703.100: TAFDC Exemptions from Time-limited Benefits and is subject to Time-limited Benefits and the Work Program requirements.", [], (.fact "An assistance unit which does not meet the requirements of 106 CMR 703.100: TAFDC Exemptions from Time-limited Benefits and is subject to Time-limited Benefits and the Work Program requirements."), .nonoperative, 63529⟩,
  -- Manual Reference: 106 CMR 703.100: TAFDC Exemptions from Time-limited Benefits.
  ⟨.statement, "", .yes, .no, "Manual Reference: 106 CMR 703.100: TAFDC Exemptions from Time-limited Benefits.", [], (.fact "Manual Reference: 106 CMR 703.100: TAFDC Exemptions from Time-limited Benefits."), .nonoperative, 63530⟩,
  -- (DD) Notice. A written statement of an action proposed or taken by the Department, which includes the reasons for the action, an appropriate citation to 106 CMR 701.000, and an explanation of the individual's right to appeal.
  ⟨.inclusion, "Notice. A written statement of an action proposed or taken by the Department", (.fact "which"), .no, "the reasons for the action, an appropriate citation to 106 CMR 701.000, and an explanation of the individual's right to appeal", [], (.fact "the reasons for the action, an appropriate citation to 106 CMR 701.000, and an explanation of the individual's right to appeal"), .review, 63531⟩,
  -- Timely notice is mailed in advance of the date the proposed action is effective, or in specific cases, no later than the date the action is effective.
  ⟨.commencement, "Timely notice is mailed in advance of the date the proposed action", .yes, .no, "or in specific cases, no later than the date the action is effective", [], (.fact "or in specific cases, no later than the date the action is effective"), .review, 63532⟩,
  -- Manual Reference: 106 CMR 343.140: Time Limits, 106 CMR 343.200: Adequate Notice Requirements, 106 CMR 343.210: Timely Notice Exceptions, and 106 CMR 702.500: Notification of Proposed Action.
  ⟨.statement, "", .yes, .no, "Manual Reference: 106 CMR 343.140: Time Limits, 106 CMR 343.200: Adequate Notice Requirements, 106 CMR 343.210: Timely Notice Exceptions, and 106 CMR 702.500: Notification of Proposed Action.", [], (.fact "Manual Reference: 106 CMR 343.140: Time Limits, 106 CMR 343.200: Adequate Notice Requirements, 106 CMR 343.210: Timely Notice Exceptions, and 106 CMR 702.500: Notification of Proposed Action."), .nonoperative, 63533⟩,
  -- (EE) Related Benefits. TAFDC benefits other than the grant such as infant benefits, clothing allowance, etc.
  ⟨.statement, "", .yes, .no, "(EE) Related Benefits. TAFDC benefits other than the grant such as infant benefits, clothing allowance, etc.", [], (.fact "(EE) Related Benefits. TAFDC benefits other than the grant such as infant benefits, clothing allowance, etc."), .nonoperative, 63534⟩,
  -- Manual Reference: 106 CMR 705.000: Related Benefits.
  ⟨.statement, "", .yes, .no, "Manual Reference: 106 CMR 705.000: Related Benefits.", [], (.fact "Manual Reference: 106 CMR 705.000: Related Benefits."), .nonoperative, 63535⟩,
  -- (FF) Sanctioned Grantees. Adults who would be included in the TAFDC grant, except that they have been sanctioned, such as a grantee who has failed to cooperate with child support requirements or failed to comply with his or her Work Requirement.
  ⟨.statement, "", .yes, .no, "(FF) Sanctioned Grantees. Adults who would be included in the TAFDC grant, except that they have been sanctioned, such as a grantee who has failed to cooperate with child support requirements or failed to comply with his or her Work Requirement.", [], (.fact "(FF) Sanctioned Grantees. Adults who would be included in the TAFDC grant, except that they have been sanctioned, such as a grantee who has failed to cooperate with child support requirements or failed to comply with his or her Work Requirement."), .nonoperative, 63536⟩,
  -- 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE
  ⟨.statement, "", .yes, .no, "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE", [], (.fact "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE"), .nonoperative, 63537⟩,
  -- (GG) Standards of Need-TAFDC. Used to determine financial eligibility and are also used to determine the amount of the monthly grant.
  ⟨.statement, "", .yes, .no, "(GG) Standards of Need-TAFDC. Used to determine financial eligibility and are also used to determine the amount of the monthly grant.", [], (.fact "(GG) Standards of Need-TAFDC. Used to determine financial eligibility and are also used to determine the amount of the monthly grant."), .nonoperative, 63538⟩,
  -- Manual Reference: 106 CMR 704.260: TAFDC Income Test of Eligibility, 704.410: TAFDC Table of Need Standards - Exempt Assistance Units.
  ⟨.statement, "", .yes, .no, "Manual Reference: 106 CMR 704.260: TAFDC Income Test of Eligibility, 704.410: TAFDC Table of Need Standards - Exempt Assistance Units.", [], (.fact "Manual Reference: 106 CMR 704.260: TAFDC Income Test of Eligibility, 704.410: TAFDC Table of Need Standards - Exempt Assistance Units."), .nonoperative, 63539⟩,
  -- (HH) Standards of Payment-TAFDC. The maximum amount that an assistance unit may receive as a monthly grant.
  ⟨.permission, "Standards of Payment-TAFDC. The maximum amount", (.fact "that an assistance unit"), .no, "receive as a monthly grant", [], (.fact "receive as a monthly grant"), .review, 63540⟩,
  -- Manual Reference: 106 CMR 704.420: TAFDC Table of Payment Standards - Exempt Assistance Units, 704.500: Calculation of the Grant Amount.
  ⟨.statement, "", .yes, .no, "Manual Reference: 106 CMR 704.420: TAFDC Table of Payment Standards - Exempt Assistance Units, 704.500: Calculation of the Grant Amount.", [], (.fact "Manual Reference: 106 CMR 704.420: TAFDC Table of Payment Standards - Exempt Assistance Units, 704.500: Calculation of the Grant Amount."), .nonoperative, 63541⟩,
  -- (II) Standards of Assistance-EAEDC.
  ⟨.statement, "", .yes, .no, "(II) Standards of Assistance-EAEDC.", [], (.fact "(II) Standards of Assistance-EAEDC."), .nonoperative, 63542⟩,
  -- The maximum amount that an assistance unit may receive as a monthly grant.
  ⟨.permission, "The maximum amount", (.fact "that an assistance unit"), .no, "receive as a monthly grant", [], (.fact "receive as a monthly grant"), .review, 63543⟩,
  -- Manual Reference: 106 CMR 704.440: EAEDC Table of Standards of Assistance.
  ⟨.statement, "", .yes, .no, "Manual Reference: 106 CMR 704.440: EAEDC Table of Standards of Assistance.", [], (.fact "Manual Reference: 106 CMR 704.440: EAEDC Table of Standards of Assistance."), .nonoperative, 63544⟩,
  -- (JJ) Teen Parent. A TAFDC grantee or dependent child younger than 20 years old, who is a parent, or who, if she has no other children, is pregnant.
  ⟨.statement, "", .yes, .no, "(JJ) Teen Parent. A TAFDC grantee or dependent child younger than 20 years old, who is a parent, or who, if she has no other children, is pregnant.", [], (.fact "(JJ) Teen Parent. A TAFDC grantee or dependent child younger than 20 years old, who is a parent, or who, if she has no other children, is pregnant."), .nonoperative, 63545⟩,
  -- Manual Reference: 106 CMR 703.180: TAFDC Teen Parent Eligibility.
  ⟨.statement, "", .yes, .no, "Manual Reference: 106 CMR 703.180: TAFDC Teen Parent Eligibility.", [], (.fact "Manual Reference: 106 CMR 703.180: TAFDC Teen Parent Eligibility."), .nonoperative, 63546⟩
]
def art5010p3 : Array Rule := #[
  -- (KK) Vendor Payments. Vendor payments are payments made directly to a provider of goods or services on behalf of a TAFDC or EAEDC client.
  ⟨.statement, "", .yes, .no, "(KK) Vendor Payments. Vendor payments are payments made directly to a provider of goods or services on behalf of a TAFDC or EAEDC client.", [], (.fact "(KK) Vendor Payments. Vendor payments are payments made directly to a provider of goods or services on behalf of a TAFDC or EAEDC client."), .nonoperative, 63547⟩,
  -- Vendor payments include protective payments made because of a client's mismanagement of funds.
  ⟨.inclusion, "Vendor payments", .yes, .no, "protective payments made because of a client's mismanagement of funds", [], (.fact "protective payments made because of a client's mismanagement of funds"), .review, 63548⟩,
  -- Manual Reference: 106 CMR 706.600: Vendor Payments.
  ⟨.statement, "", .yes, .no, "Manual Reference: 106 CMR 706.600: Vendor Payments.", [], (.fact "Manual Reference: 106 CMR 706.600: Vendor Payments."), .nonoperative, 63549⟩,
  -- (LL) Verification. The process of ensuring the validity of a statement or circumstance for purposes of determining or reviewing the eligibility of an applicant or client.
  ⟨.statement, "", .yes, .no, "(LL) Verification. The process of ensuring the validity of a statement or circumstance for purposes of determining or reviewing the eligibility of an applicant or client.", [], (.fact "(LL) Verification. The process of ensuring the validity of a statement or circumstance for purposes of determining or reviewing the eligibility of an applicant or client."), .nonoperative, 63550⟩,
  -- Manual Reference: 106 CMR 702.300: Verification.
  ⟨.statement, "", .yes, .no, "Manual Reference: 106 CMR 702.300: Verification.", [], (.fact "Manual Reference: 106 CMR 702.300: Verification."), .nonoperative, 63551⟩,
  -- (MM) Voucher. A Department form authorizing a vendor payment or other payment that is not the cash grant.
  ⟨.statement, "", .yes, .no, "(MM) Voucher. A Department form authorizing a vendor payment or other payment that is not the cash grant.", [], (.fact "(MM) Voucher. A Department form authorizing a vendor payment or other payment that is not the cash grant."), .nonoperative, 63552⟩,
  -- Manual Reference: 106 CMR 706.600: Vendor Payments.
  ⟨.statement, "", .yes, .no, "Manual Reference: 106 CMR 706.600: Vendor Payments.", [], (.fact "Manual Reference: 106 CMR 706.600: Vendor Payments."), .nonoperative, 63553⟩,
  -- REGULATORY AUTHORITY 106 CMR 701.000: M.G.L. c. 18.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 106 CMR 701.000: M.G.L. c. 18.", [], (.fact "REGULATORY AUTHORITY 106 CMR 701.000: M.G.L. c. 18."), .nonoperative, 63554⟩
]
def art5010 : Article := ⟨5010,"106 CMR 701.600",((art5010p0 ++ art5010p1) ++ (art5010p2 ++ art5010p3))⟩

-- 106 CMR 702.105 https://www.mass.gov/regulations/106-CMR-70200-transitional-cash-assistance-program
def art5011p0 : Array Rule := #[
  -- The Department shall provide a written or verbal summary of the regulations and requirements for the TAFDC program.
  ⟨.duty, "The Department", .yes, .no, "provide a written or verbal summary of the regulations and requirements for the TAFDC program", [], (.fact "provide a written or verbal summary of the regulations and requirements for the TAFDC program"), .review, 63555⟩,
  -- This summary shall include, but is not limited to, information about:
  ⟨.inclusion, "This summary", .yes, .no, "but is not limited to, information about", [], (.fact "but is not limited to, information about"), .review, 63556⟩,
  -- (1) time limits for assistance; (2) fraud penalties;
  ⟨.statement, "", .yes, .no, "(1) time limits for assistance; (2) fraud penalties;", [], (.fact "(1) time limits for assistance; (2) fraud penalties;"), .nonoperative, 63557⟩,
  -- (3) school attendance requirements;
  ⟨.statement, "", .yes, .no, "(3) school attendance requirements;", [], (.fact "(3) school attendance requirements;"), .nonoperative, 63558⟩,
  -- (4) immunization requirements; and
  ⟨.statement, "", .yes, .no, "(4) immunization requirements; and", [], (.fact "(4) immunization requirements; and"), .nonoperative, 63559⟩,
  -- (5) protective payments for rent or utilities.
  ⟨.statement, "", .yes, .no, "(5) protective payments for rent or utilities.", [], (.fact "(5) protective payments for rent or utilities."), .nonoperative, 63560⟩
]
def art5011 : Article := ⟨5011,"106 CMR 702.105",art5011p0⟩

-- 106 CMR 702.110 https://www.mass.gov/regulations/106-CMR-70200-transitional-cash-assistance-program
def art5012p0 : Array Rule := #[
  -- The application process consists of all the activities used to determine the eligibility of a TAFDC or EAEDC applicant.
  ⟨.statement, "", .yes, .no, "The application process consists of all the activities used to determine the eligibility of a TAFDC or EAEDC applicant.", [], (.fact "The application process consists of all the activities used to determine the eligibility of a TAFDC or EAEDC applicant."), .nonoperative, 63561⟩,
  -- These activities start with the filing of an application and concluded with a final disposition of the application.
  ⟨.statement, "", .yes, .no, "These activities start with the filing of an application and concluded with a final disposition of the application.", [], (.fact "These activities start with the filing of an application and concluded with a final disposition of the application."), .nonoperative, 63562⟩
]
def art5012 : Article := ⟨5012,"106 CMR 702.110",art5012p0⟩

-- 106 CMR 702.115 https://www.mass.gov/regulations/106-CMR-70200-transitional-cash-assistance-program
def art5013p0 : Array Rule := #[
  -- (A) Right to Apply. Every person has the right, and must be given the opportunity, to apply for assistance without delay.
  ⟨.duty, "Right to Apply. Every person has the right, and", .yes, .no, "be given the opportunity, to apply for assistance without delay", [], (.fact "be given the opportunity, to apply for assistance without delay"), .review, 63563⟩,
  -- Individuals who ask about assistance must be provided with oral and written information about the benefits, conditions of eligibility, rights and responsibilities associated with the cash assistance programs.
  ⟨.duty, "Individuals", (.fact "who ask about assistance"), .no, "be provided with oral and written information about the benefits, conditions of eligibility, rights and responsibilities associated with the cash assistance programs", [], (.fact "be provided with oral and written information about the benefits, conditions of eligibility, rights and responsibilities associated with the cash assistance programs"), .review, 63564⟩,
  -- If asked, an application must be taken even though an individual appears to be ineligible.
  ⟨.duty, "an application", (.fact "If asked"), .no, "be taken even though an individual appears to be ineligible", [], (.fact "be taken even though an individual appears to be ineligible"), .review, 63565⟩,
  -- (B) Definition. An application is a signed and dated request for assistance.
  ⟨.statement, "", .yes, .no, "(B) Definition. An application is a signed and dated request for assistance.", [], (.fact "(B) Definition. An application is a signed and dated request for assistance."), .nonoperative, 63566⟩,
  -- The application is filed when the applicant signs and dates the prescribed forms.
  ⟨.statement, "", .yes, .no, "The application is filed when the applicant signs and dates the prescribed forms.", [], (.fact "The application is filed when the applicant signs and dates the prescribed forms."), .nonoperative, 63567⟩,
  -- The application is completed by the worker during an intake interview.
  ⟨.statement, "", .yes, .no, "The application is completed by the worker during an intake interview.", [], (.fact "The application is completed by the worker during an intake interview."), .nonoperative, 63568⟩,
  -- An application is different from an inquiry, which is simply a request for information about the TAFDC program or its eligibility requirements.
  ⟨.statement, "", .yes, .no, "An application is different from an inquiry, which is simply a request for information about the TAFDC program or its eligibility requirements.", [], (.fact "An application is different from an inquiry, which is simply a request for information about the TAFDC program or its eligibility requirements."), .nonoperative, 63569⟩,
  -- An inquiry may result in an application, referral to another agency, or no further action.
  ⟨.permission, "An inquiry", .yes, .no, "result in an application, referral to another agency, or no further action", [], (.fact "result in an application, referral to another agency, or no further action"), .review, 63570⟩,
  -- (C) Application for Dependent Children.
  ⟨.statement, "", .yes, .no, "(C) Application for Dependent Children.", [], (.fact "(C) Application for Dependent Children."), .nonoperative, 63571⟩,
  -- The application for a dependent child must be filed by the grantee or the grantee’s authorized representative.
  ⟨.duty, "The application for a dependent child", .yes, .no, "be filed by the grantee or the grantee’s authorized representative", [], (.fact "be filed by the grantee or the grantee’s authorized representative"), .review, 63572⟩,
  -- (D) Activities to be Completed within 24 Hours.
  ⟨.statement, "", .yes, .no, "(D) Activities to be Completed within 24 Hours.", [], (.fact "(D) Activities to be Completed within 24 Hours."), .nonoperative, 63573⟩,
  -- If the worker cannot complete all parts of the application within 24 hours of filing, excluding weekends and holidays, he or she, or a Department representative shall, within 24 hours, complete the following activities:
  ⟨.ban, "", (.fact "If the worker"), .no, "complete all parts of the application within 24 hours of filing, excluding weekends and holidays, he or she, or a Department representative shall, within 24 hours, complete the following activities", [⟨"within 24 hours",.le,24,1,"hour"⟩], (.fact "complete all parts of the application within 24 hours of filing, excluding weekends and holidays, he or she, or a Department representative shall, within 24 hours, complete the following activities"), .review, 63574⟩,
  -- (1) Log the case in to the Department’s system which includes recording the applicant's name, address, telephone number, and the date on which the application was filed;
  ⟨.inclusion, "Log the case in to the Department’s system", (.fact "which"), .no, "recording the applicant's name, address, telephone number, and the date on which the application was filed", [], (.fact "recording the applicant's name, address, telephone number, and the date on which the application was filed"), .review, 63575⟩,
  -- (2) Ask the applicant about, and make provisions to meet, his or her immediate needs in accordance with 106 CMR 702.125;
  ⟨.statement, "", .yes, .no, "(2) Ask the applicant about, and make provisions to meet, his or her immediate needs in accordance with 106 CMR 702.125;", [], (.fact "(2) Ask the applicant about, and make provisions to meet, his or her immediate needs in accordance with 106 CMR 702.125;"), .nonoperative, 63576⟩,
  -- (3) Inform the applicant of the steps that he or she must take to complete the application and of general verification requirements and have the applicant sign and date the first part of the application;
  ⟨.duty, "Inform the applicant of the steps", (.fact "that he or she"), .no, "take to complete the application and of general verification requirements and have the applicant sign and date the first part of the application", [], (.fact "take to complete the application and of general verification requirements and have the applicant sign and date the first part of the application"), .review, 63577⟩,
  -- and (4) Schedule within seven calendar days any additional interviews that may be necessary to approve or deny the application within 30 calendar days.
  ⟨.permission, "and (4) Schedule within seven calendar days any additional interviews", (.fact "that"), .no, "be necessary to approve or deny the application within 30 calendar days", [⟨"within seven calendar days",.le,7,1,"calendar day"⟩, ⟨"within 30 calendar days",.le,30,1,"calendar day"⟩], (.fact "be necessary to approve or deny the application within 30 calendar days"), .review, 63578⟩,
  -- (a) If the applicant fails to appear for the scheduled interview, the interview shall be rescheduled for the earliest possible date.
  ⟨.duty, "the interview", (.fact "If the applicant fails to appear for the scheduled interview"), .no, "be rescheduled for the earliest possible date", [], (.fact "be rescheduled for the earliest possible date"), .review, 63579⟩,
  -- (b) If the applicant fails to appear for a second scheduled interview, the application shall be denied for failure to keep an appointment.
  ⟨.duty, "the application", (.fact "If the applicant fails to appear for a second scheduled interview"), .no, "be denied for failure to keep an appointment", [], (.fact "be denied for failure to keep an appointment"), .review, 63580⟩
]
def art5013 : Article := ⟨5013,"106 CMR 702.115",art5013p0⟩

-- 106 CMR 702.120 https://www.mass.gov/regulations/106-CMR-70200-transitional-cash-assistance-program
def art5014p0 : Array Rule := #[
  -- Each determination of eligibility may include a face-to-face interview with the applicant.
  ⟨.permission, "Each determination of eligibility", .yes, .no, "include a face-to-face interview with the applicant", [], (.fact "include a face-to-face interview with the applicant"), .draft, 63581⟩
]
def art5014 : Article := ⟨5014,"106 CMR 702.120",art5014p0⟩

-- 106 CMR 702.125 https://www.mass.gov/regulations/106-CMR-70200-transitional-cash-assistance-program
def art5015p0 : Array Rule := #[
  -- (A) Completion of Interviews. The worker is responsible for the completion of the application interview form, which is then signed by the applicant.
  ⟨.statement, "", .yes, .no, "(A) Completion of Interviews. The worker is responsible for the completion of the application interview form, which is then signed by the applicant.", [], (.fact "(A) Completion of Interviews. The worker is responsible for the completion of the application interview form, which is then signed by the applicant."), .nonoperative, 63582⟩,
  -- The worker is responsible for assuring that the information recorded accurately represents what the applicant states about his or her circumstances.
  ⟨.statement, "", .yes, .no, "The worker is responsible for assuring that the information recorded accurately represents what the applicant states about his or her circumstances.", [], (.fact "The worker is responsible for assuring that the information recorded accurately represents what the applicant states about his or her circumstances."), .nonoperative, 63583⟩,
  -- (B) Identification of the Applicant.
  ⟨.statement, "", .yes, .no, "(B) Identification of the Applicant.", [], (.fact "(B) Identification of the Applicant."), .nonoperative, 63584⟩,
  -- The worker must establish the identity of the applicant.
  ⟨.duty, "The worker", .yes, .no, "establish the identity of the applicant", [], (.fact "establish the identity of the applicant"), .draft, 63585⟩,
  -- Proof of identity may be a Social Security number, driver’s license, voter registration card, military service papers, marriage license, employment papers or any of the items provided in 106 CMR 703.220: TAFDC Dependent Child: Younger than 18 Years Old or 106 CMR 703.810: EAEDC Identification of the Applicant used in the verification of age.
  ⟨.permission, "Proof of identity", .yes, .no, "be a Social Security number, driver’s license, voter registration card, military service papers, marriage license, employment papers or any of the items provided in 106 CMR 703.220: TAFDC Dependent Child: Younger than 18 Years Old or 106 CMR 703.810: EAEDC Identification of the Applicant used in the verification of age", [], (.fact "be a Social Security number, driver’s license, voter registration card, military service papers, marriage license, employment papers or any of the items provided in 106 CMR 703.220: TAFDC Dependent Child: Younger than 18 Years Old or 106 CMR 703.810: EAEDC Identification of the Applicant used in the verification of age"), .review, 63586⟩,
  -- (C) Development of Other Benefits.
  ⟨.statement, "", .yes, .no, "(C) Development of Other Benefits.", [], (.fact "(C) Development of Other Benefits."), .nonoperative, 63587⟩,
  -- The worker must review any other benefits such as Social Security or SSI/SSP the applicant or members of the assistance unit may be entitled.
  ⟨.duty, "The worker", .yes, .no, "review any other benefits such as Social Security or SSI/SSP the applicant or members of the assistance unit may be entitled", [], (.fact "review any other benefits such as Social Security or SSI/SSP the applicant or members of the assistance unit may be entitled"), .review, 63588⟩,
  -- See 106 CMR 702.700. (D) Explanation of Rights and Responsibilities.
  ⟨.statement, "", .yes, .no, "See 106 CMR 702.700. (D) Explanation of Rights and Responsibilities.", [], (.fact "See 106 CMR 702.700. (D) Explanation of Rights and Responsibilities."), .nonoperative, 63589⟩,
  -- The applicant must be informed at the time of application of his or her rights and responsibilities associated with the program for which he or she is applying.
  ⟨.duty, "The applicant", .yes, .no, "be informed at the time of application of his or her rights and responsibilities associated with the program for which he or she is applying", [], (.fact "be informed at the time of application of his or her rights and responsibilities associated with the program for which he or she is applying"), .review, 63590⟩,
  -- See 106 CMR 701.300: Rights of Applicants and Clients, and 106 CMR 701.400: Responsibilities of Applicants and Clients.
  ⟨.statement, "", .yes, .no, "See 106 CMR 701.300: Rights of Applicants and Clients, and 106 CMR 701.400: Responsibilities of Applicants and Clients.", [], (.fact "See 106 CMR 701.300: Rights of Applicants and Clients, and 106 CMR 701.400: Responsibilities of Applicants and Clients."), .nonoperative, 63591⟩,
  -- (E) Related Benefits and Services.
  ⟨.statement, "", .yes, .no, "(E) Related Benefits and Services.", [], (.fact "(E) Related Benefits and Services."), .nonoperative, 63592⟩,
  -- The worker must inform the applicant that eligibility for TAFDC or EAEDC benefits will confer eligibility for MassHealth as specified in the regulations of the Division of Medical Assistance;
  ⟨.duty, "The worker", .yes, .no, "inform the applicant that eligibility for TAFDC or EAEDC benefits will confer eligibility for MassHealth as specified in the regulations of the Division of Medical Assistance", [], (.fact "inform the applicant that eligibility for TAFDC or EAEDC benefits will confer eligibility for MassHealth as specified in the regulations of the Division of Medical Assistance"), .review, 63593⟩,
  -- that he or she may choose to apply for SNAP benefits as part of the application and that SNAP eligibility will be determined according to SNAP eligibility criteria;
  ⟨.permission, "that he or she", .yes, .no, "choose to apply for SNAP benefits as part of the application and that SNAP eligibility will be determined according to SNAP eligibility criteria", [], (.fact "choose to apply for SNAP benefits as part of the application and that SNAP eligibility will be determined according to SNAP eligibility criteria"), .review, 63594⟩,
  -- and that if he or she is found ineligible for TAFDC or EAEDC he or she may make a separate application for MassHealth, and/or SNAP benefits.
  ⟨.permission, "and", (.both (.fact "if he or she is found ineligible for TAFDC or EAEDC he or she") (.fact "that")), .no, "make a separate application for MassHealth, and/or SNAP benefits", [], (.fact "make a separate application for MassHealth, and/or SNAP benefits"), .review, 63595⟩,
  -- The worker must make any necessary referrals for other benefits or services, such as child care.
  ⟨.duty, "The worker", .yes, .no, "make any necessary referrals for other benefits or services, such as child care", [], (.fact "make any necessary referrals for other benefits or services, such as child care"), .review, 63596⟩,
  -- See 106 CMR 705: Related Benefits.
  ⟨.statement, "", .yes, .no, "See 106 CMR 705: Related Benefits.", [], (.fact "See 106 CMR 705: Related Benefits."), .nonoperative, 63597⟩,
  -- (F) Immediate Needs. At the intake interview, or within 24 hours of the filing of the application if the intake interview cannot be held immediately, the worker must ask the applicant if he or she is in immediate need of food, shelter (including rent, fuel and utilities) or medical care.
  ⟨.ban, "Immediate Needs. At the intake interview, or within 24 hours of the filing of the application", (.both (.fact "if the intake interview") (.fact "if he or she is in immediate need of food, shelter (including rent, fuel and utilities) or medical care")), .no, "be held immediately, the worker must ask the applicant", [⟨"within 24 hours",.le,24,1,"hour"⟩], (.fact "be held immediately, the worker must ask the applicant"), .review, 63598⟩,
  -- If so, and the applicant appears to be eligible based on the information available, the worker shall inform the applicant of the option to receive an advance on the cash benefits:
  ⟨.duty, "and the applicant appears to be eligible based on the information available, the worker", (.fact "If so"), .no, "inform the applicant of the option to receive an advance on the cash benefits", [], (.fact "inform the applicant of the option to receive an advance on the cash benefits"), .review, 63599⟩,
  -- (1) An applicant has the option to receive:
  ⟨.statement, "", .yes, .no, "(1) An applicant has the option to receive:", [], (.fact "(1) An applicant has the option to receive:"), .nonoperative, 63600⟩,
  -- (a) a shelter voucher; (b) a food voucher, if he or she appears to be ineligible for SNAP benefits;
  ⟨.statement, "", .yes, .no, "(a) a shelter voucher; (b) a food voucher, if he or she appears to be ineligible for SNAP benefits;", [], (.fact "(a) a shelter voucher; (b) a food voucher, if he or she appears to be ineligible for SNAP benefits;"), .nonoperative, 63601⟩,
  -- (c) expedited SNAP benefits through EBT if he or she appears to be eligible for SNAP benefits;
  ⟨.statement, "", .yes, .no, "(c) expedited SNAP benefits through EBT if he or she appears to be eligible for SNAP benefits;", [], (.fact "(c) expedited SNAP benefits through EBT if he or she appears to be eligible for SNAP benefits;"), .nonoperative, 63602⟩,
  -- and/or (d) a temporary MassHealth card, if needed.
  ⟨.statement, "", .yes, .no, "and/or (d) a temporary MassHealth card, if needed.", [], (.fact "and/or (d) a temporary MassHealth card, if needed."), .nonoperative, 63603⟩,
  -- (2) If any of the above is requested, and the applicant appears to be eligible, the worker shall authorize:
  ⟨.duty, "and the applicant appears to be eligible, the worker", (.fact "If any of the above is requested"), .no, "authorize", [], (.fact "authorize"), .review, 63604⟩,
  -- (a) the food and/or shelter vouchers immediately;
  ⟨.statement, "", .yes, .no, "(a) the food and/or shelter vouchers immediately;", [], (.fact "(a) the food and/or shelter vouchers immediately;"), .nonoperative, 63605⟩
]
def art5015p1 : Array Rule := #[
  -- (b) expedited SNAP benefits through an EBT transaction immediately;
  ⟨.statement, "", .yes, .no, "(b) expedited SNAP benefits through an EBT transaction immediately;", [], (.fact "(b) expedited SNAP benefits through an EBT transaction immediately;"), .nonoperative, 63606⟩,
  -- and/or (c) the Temporary MassHealth card within one working day of the request.
  ⟨.statement, "", .yes, .no, "and/or (c) the Temporary MassHealth card within one working day of the request.", [], (.fact "and/or (c) the Temporary MassHealth card within one working day of the request."), .nonoperative, 63607⟩,
  -- The amounts to be authorized for food and shelter vouchers are in the table below: RENT OR MORTGAGE Unheated Facility $102.00 Heated Facility 126.30 FUEL 27.90 UTILITIES 18.60 FOOD (Individual) 41.80
  ⟨.statement, "", .yes, .no, "The amounts to be authorized for food and shelter vouchers are in the table below: RENT OR MORTGAGE Unheated Facility $102.00 Heated Facility 126.30 FUEL 27.90 UTILITIES 18.60 FOOD (Individual) 41.80", [], (.fact "The amounts to be authorized for food and shelter vouchers are in the table below: RENT OR MORTGAGE Unheated Facility $102.00 Heated Facility 126.30 FUEL 27.90 UTILITIES 18.60 FOOD (Individual) 41.80"), .nonoperative, 63608⟩,
  -- (G) Pathways to Self-sufficiency Program (PATH) for TAFDC Applicants.
  ⟨.statement, "", .yes, .no, "(G) Pathways to Self-sufficiency Program (PATH) for TAFDC Applicants.", [], (.fact "(G) Pathways to Self-sufficiency Program (PATH) for TAFDC Applicants."), .nonoperative, 63609⟩,
  -- (1) TAFDC applicants 18 years of age or older shall participate in an intake and employment assessment process which may result in referrals to appropriate employment or education/training opportunities.
  ⟨.duty, "TAFDC applicants 18 years of age or older", .yes, .no, "participate in an intake and employment assessment process which may result in referrals to appropriate employment or education/training opportunities", [], (.fact "participate in an intake and employment assessment process which may result in referrals to appropriate employment or education/training opportunities"), .review, 63610⟩,
  -- The Department shall deny applications for either the entire assistance unit or the grantee if the applicant fails to participate in PATH without good cause.
  ⟨.duty, "The Department", (.fact "if the applicant fails to participate in PATH without good cause"), .no, "deny applications for either the entire assistance unit or the grantee", [], (.fact "deny applications for either the entire assistance unit or the grantee"), .review, 63611⟩,
  -- (2) Under PATH, certain TAFDC applicants may also be subject to a Work Ready Job Diversion Program:
  ⟨.permission, "Under PATH, certain TAFDC applicants", (.fact "subject to a Work Ready Job Diversion Program"), .no, "also be", [], (.fact "also be"), .review, 63612⟩,
  -- (a) Applicants 18 years of age or older who are determined by the Department to have the necessary job skills and experience must participate in a Work Ready Job Diversion Program.
  ⟨.duty, "Applicants 18 years of age or older", (.fact "who are determined by the Department to have the necessary job skills and experience"), .no, "participate in a Work Ready Job Diversion Program", [], (.fact "participate in a Work Ready Job Diversion Program"), .review, 63613⟩,
  -- (b) Applicants will be exempted from the Work Ready Job Diversion Program if they will be exempt from the work program (See 106 CMR 703.150: TAFDC Work Program) or have requested a disability exemption (See 106 CMR 703.100: TAFDC Exemptions from Time-limited Benefits and Reduced Need and Payment Standards).
  ⟨.procedure, "Applicants", (.fact "if they will be exempt from the work program (See 106 CMR 703.150: TAFDC Work Program) or have requested a disability exemption (See 106 CMR 703.100: TAFDC Exemptions from Time-limited Benefits and Reduced Need and Payment Standards)"), .no, "be exempted from the Work Ready Job Diversion Program", [], (.fact "be exempted from the Work Ready Job Diversion Program"), .review, 63614⟩,
  -- (c) Applicants subject to the Work Ready Job Diversion Program must provide evidence of three job search contacts.
  ⟨.duty, "Applicants", (.fact "subject to the Work Ready Job Diversion Program"), .no, "provide evidence of three job search contacts", [], (.fact "provide evidence of three job search contacts"), .review, 63615⟩,
  -- Applicants must accept referrals to any appropriate Department-identified jobs.
  ⟨.duty, "Applicants", .yes, .no, "accept referrals to any appropriate Department-identified jobs", [], (.fact "accept referrals to any appropriate Department-identified jobs"), .draft, 63616⟩,
  -- (d) If no evidence of participation in the Work Ready Job Diversion Program is provided prior to day 30 of the application, the TAFDC application for the entire assistance unit will be denied.
  ⟨.procedure, "the TAFDC application for the entire assistance unit", (.fact "If no evidence of participation in the Work Ready Job Diversion Program is provided prior to day 30 of the application"), .no, "be denied", [], (.fact "be denied"), .review, 63617⟩,
  -- If the case is approved but there is no further participation or insufficient participation in the Program by the 60th day after application, the entire case will be terminated.
  ⟨.procedure, "the entire case", (.fact "If the case is approved but there is no further participation or insufficient participation in the Program by the 60th day after application"), .no, "be terminated", [], (.fact "be terminated"), .review, 63618⟩,
  -- (3) Under PATH, certain TAFDC applicants may also be subject to the Initial Job Search Program:
  ⟨.permission, "Under PATH, certain TAFDC applicants", (.fact "subject to the Initial Job Search Program"), .no, "also be", [], (.fact "also be"), .review, 63619⟩,
  -- (a) Applicants who are 18 years of age or older and not provided with a Work Ready Job Diversion referral under 106 CMR 702.125(G)(3), and who will not be exempt from the Work Program (See 106 CMR 703.150: TAFDC Work Program) or have a pending request for an exemption must provide evidence of job search in the 60-day period from the date of application.
  ⟨.duty, "Applicants", (.fact "who are 18 years of age or older and not provided with a Work Ready Job Diversion referral under 106 CMR 702.125(G)(3), and who will not be exempt from the Work Program (See 106 CMR 703.150: TAFDC Work Program) or have a pending request for an exemption"), .no, "provide evidence of job search in the 60-day period from the date of application", [], (.fact "provide evidence of job search in the 60-day period from the date of application"), .review, 63620⟩,
  -- (b) Applicants subject to the Initial Job Search Program must provide evidence of three job search contacts.
  ⟨.duty, "Applicants", (.fact "subject to the Initial Job Search Program"), .no, "provide evidence of three job search contacts", [], (.fact "provide evidence of three job search contacts"), .review, 63621⟩,
  -- The frequency of reporting of such contacts will be determined by the Department.
  ⟨.procedure, "The frequency of reporting of such contacts", .yes, .no, "be determined by the Department", [], (.fact "be determined by the Department"), .review, 63622⟩,
  -- (c) If no evidence of Initial Job Search contacts are provided prior to day 30 of the application, the TAFDC application will be denied for the grantee and any other adult subject to the requirement.
  ⟨.procedure, "the TAFDC application", (.both (.fact "If no evidence of Initial Job Search contacts are provided prior to day 30 of the application") (.fact "subject to the requirement")), .no, "be denied for the grantee and any other adult", [], (.fact "be denied for the grantee and any other adult"), .review, 63623⟩,
  -- If otherwise eligible, the remainder of the assistance unit will be approved.
  ⟨.procedure, "the remainder of the assistance unit", (.fact "If otherwise eligible"), .no, "be approved", [], (.fact "be approved"), .review, 63624⟩,
  -- If contacts are made by day 30, and the assistance unit is otherwise found eligible for TAFDC, the entire case will be approved.
  ⟨.procedure, "", (.fact "If contacts"), .no, "day 30, and the assistance unit is otherwise found eligible for TAFDC, the entire case will be approved", [], (.fact "day 30, and the assistance unit is otherwise found eligible for TAFDC, the entire case will be approved"), .review, 63625⟩,
  -- If the entire case is approved but there are no further contacts or insufficient contacts made by the 60th day after application, the grantee and any other adult subject to the requirement will be terminated.
  ⟨.procedure, "the grantee and any other adult", (.both (.fact "If the entire case is approved but there are no further contacts or insufficient contacts made by the 60th day after application") (.fact "subject to the requirement")), .no, "be terminated", [], (.fact "be terminated"), .review, 63626⟩,
  -- (d) Any job search under PATH done on-line must be done on a website approved by the Department.
  ⟨.duty, "Any job search under PATH done on-line", .yes, .no, "be done on a website approved by the Department", [], (.fact "be done on a website approved by the Department"), .review, 63627⟩,
  -- (4) The following TAFDC applicants do not have to participate in the Work Ready Job Diversion Program or the Initial Job Search Program:
  ⟨.statement, "", .yes, .no, "(4) The following TAFDC applicants do not have to participate in the Work Ready Job Diversion Program or the Initial Job Search Program:", [], (.fact "(4) The following TAFDC applicants do not have to participate in the Work Ready Job Diversion Program or the Initial Job Search Program:"), .nonoperative, 63628⟩,
  -- (a) Those attending a secondary school full time;
  ⟨.statement, "", .yes, .no, "(a) Those attending a secondary school full time;", [], (.fact "(a) Those attending a secondary school full time;"), .nonoperative, 63629⟩
]
def art5015p2 : Array Rule := #[
  -- (b) Those already participating in an education or training activity;
  ⟨.statement, "", .yes, .no, "(b) Those already participating in an education or training activity;", [], (.fact "(b) Those already participating in an education or training activity;"), .nonoperative, 63630⟩,
  -- and (c) Those participating in an inpatient substance abuse treatment program licensed or approved by the Department of Public Health.
  ⟨.statement, "", .yes, .no, "and (c) Those participating in an inpatient substance abuse treatment program licensed or approved by the Department of Public Health.", [], (.fact "and (c) Those participating in an inpatient substance abuse treatment program licensed or approved by the Department of Public Health."), .nonoperative, 63631⟩,
  -- (5) Good cause for not meeting PATH requirements may be granted based on an individual applicant’s circumstances for reasons described in 106 CMR 701.380: Good Cause Criteria or if the applicant is pursuing a domestic violence waiver from work requirements in accordance with 106 CMR 703.110: TAFDC Good Cause Waivers Due to Domestic Violence.
  ⟨.permission, "Good cause for not meeting PATH requirements", (.fact "if the applicant is pursuing a domestic violence waiver from work requirements in accordance with 106 CMR 703.110: TAFDC Good Cause Waivers Due to Domestic Violence"), .no, "be granted based on an individual applicant’s circumstances for reasons described in 106 CMR 701.380: Good Cause Criteria or", [], (.fact "be granted based on an individual applicant’s circumstances for reasons described in 106 CMR 701.380: Good Cause Criteria or"), .review, 63632⟩,
  -- If an applicant states that he or she cannot participate due to domestic violence, the applicant must be immediately referred to a Department domestic violence specialist for assistance and verification of the circumstance.
  ⟨.ban, "", (.fact "If an applicant states that he or she"), .no, "participate due to domestic violence, the applicant must be immediately referred to a Department domestic violence specialist for assistance and verification of the circumstance", [], (.fact "participate due to domestic violence, the applicant must be immediately referred to a Department domestic violence specialist for assistance and verification of the circumstance"), .review, 63633⟩,
  -- (H) Verification of Information. The worker shall require verification of the applicable eligibility factors for which verification is currently required.
  ⟨.duty, "Verification of Information. The worker", .yes, .no, "require verification of the applicable eligibility factors for which verification is currently required", [], (.fact "require verification of the applicable eligibility factors for which verification is currently required"), .review, 63634⟩,
  -- See 106 CMR 702.300 and 106 CMR 702.310.
  ⟨.statement, "", .yes, .no, "See 106 CMR 702.300 and 106 CMR 702.310.", [], (.fact "See 106 CMR 702.300 and 106 CMR 702.310."), .nonoperative, 63635⟩
]
def art5015 : Article := ⟨5015,"106 CMR 702.125",(art5015p0 ++ (art5015p1 ++ art5015p2))⟩

-- 106 CMR 702.130 https://www.mass.gov/regulations/106-CMR-70200-transitional-cash-assistance-program
def art5016p0 : Array Rule := #[
  -- Individuals and families shall make an application at the local office serving the community in which they currently reside.
  ⟨.duty, "Individuals and families", .yes, .no, "make an application at the local office serving the community in which they currently reside", [], (.fact "make an application at the local office serving the community in which they currently reside"), .draft, 63636⟩,
  -- If the applicant then moves to an area covered by another office before a determination of eligibility is made, the original office shall retain responsibility for completing the application process.
  ⟨.duty, "the original office", (.fact "If the applicant then moves to an area covered by another office before a determination of eligibility is made"), .no, "retain responsibility for completing the application process", [], (.fact "retain responsibility for completing the application process"), .draft, 63637⟩,
  -- The new office shall cooperate with the original office and shall assist the applicant when necessary.
  ⟨.duty, "The new office", (.fact "when necessary"), .no, "cooperate with the original office and shall assist the applicant", [], (.both (.fact "cooperate with the original office") (.fact "assist the applicant")), .review, 63638⟩,
  -- If the applicant is determined eligible, the case shall be established and transferred by the original office within ten calendar days of the eligibility determination to the new office.
  ⟨.duty, "the case", (.fact "If the applicant is determined eligible"), .no, "be established and transferred by the original office within ten calendar days of the eligibility determination to the new office", [⟨"within ten calendar days",.le,10,1,"calendar day"⟩], (.fact "be established and transferred by the original office within ten calendar days of the eligibility determination to the new office"), .review, 63639⟩
]
def art5016 : Article := ⟨5016,"106 CMR 702.130",art5016p0⟩

-- 106 CMR 702.140 https://www.mass.gov/regulations/106-CMR-70200-transitional-cash-assistance-program
def art5017p0 : Array Rule := #[
  -- The application process shall be concluded by an approval or denial of assistance unless the applicant voluntarily withdraws his or her application.
  ⟨.duty, "The application process", .yes, (.fact "unless the applicant voluntarily withdraws his or her application"), "be concluded by an approval or denial of assistance", [], (.fact "be concluded by an approval or denial of assistance"), .review, 63640⟩,
  -- The approval or denial must be fully supported by the facts recorded in the case record.
  ⟨.duty, "The approval or denial", .yes, .no, "be fully supported by the facts recorded in the case record", [], (.fact "be fully supported by the facts recorded in the case record"), .review, 63641⟩,
  -- Immediately upon the determination, adequate notice (See 106 CMR 702.500) shall be sent to the applicant, or next of kin, if appropriate.
  ⟨.duty, "Immediately adequate notice (See 106 CMR 702.500)", (.both (.fact "upon the determination") (.fact "if appropriate")), .no, "be sent to the applicant, or next of kin", [], (.fact "be sent to the applicant, or next of kin"), .review, 63642⟩,
  -- (A) Eligibility. If the applicant is determined eligible, he or she shall be notified in writing of the approval.
  ⟨.duty, "Eligibility. he or she", (.fact "If the applicant is determined eligible"), .no, "be notified in writing of the approval", [], (.fact "be notified in writing of the approval"), .review, 63643⟩,
  -- The notice to the applicant shall include the effective date of eligibility;
  ⟨.inclusion, "The notice to the applicant", .yes, .no, "the effective date of eligibility", [], (.fact "the effective date of eligibility"), .review, 63644⟩,
  -- the amount of assistance authorized;
  ⟨.statement, "", .yes, .no, "the amount of assistance authorized;", [], (.fact "the amount of assistance authorized;"), .nonoperative, 63645⟩,
  -- the calculations used in the income determination;
  ⟨.statement, "", .yes, .no, "the calculations used in the income determination;", [], (.fact "the calculations used in the income determination;"), .nonoperative, 63646⟩,
  -- and an explanation of the right to appeal.
  ⟨.statement, "", .yes, .no, "and an explanation of the right to appeal.", [], (.fact "and an explanation of the right to appeal."), .nonoperative, 63647⟩,
  -- (B) Ineligibility. If the applicant or any other family members for whom assistance is requested is determined ineligible, the applicant shall be notified in writing of the denial.
  ⟨.duty, "Ineligibility. the applicant", (.fact "If the applicant or any other family members for whom assistance is requested is determined ineligible"), .no, "be notified in writing of the denial", [], (.fact "be notified in writing of the denial"), .review, 63648⟩,
  -- If the worker is unable to complete the application process solely because of the lack of verifications, assistance shall also be denied.
  ⟨.duty, "assistance", (.fact "If the worker is unable to complete the application process solely because of the lack of verifications"), .no, "also be denied", [], (.fact "also be denied"), .draft, 63649⟩,
  -- If the applicant subsequently submits the required verifications within 30 calendar days of the date of the denial notice, the worker shall process the application in accordance with 106 CMR 702.170.
  ⟨.duty, "the worker", (.fact "If the applicant subsequently submits the required verifications within 30 calendar days of the date of the denial notice"), .no, "process the application in accordance with 106 CMR 702.170", [⟨"within 30 calendar days",.le,30,1,"calendar day"⟩], (.fact "process the application in accordance with 106 CMR 702.170"), .review, 63650⟩,
  -- The written notice of denial shall include the reasons for the denial;
  ⟨.inclusion, "The written notice of denial", .yes, .no, "the reasons for the denial", [], (.fact "the reasons for the denial"), .review, 63651⟩,
  -- the specific regulations supporting the denial;
  ⟨.statement, "", .yes, .no, "the specific regulations supporting the denial;", [], (.fact "the specific regulations supporting the denial;"), .nonoperative, 63652⟩,
  -- and an explanation of the right to appeal.
  ⟨.statement, "", .yes, .no, "and an explanation of the right to appeal.", [], (.fact "and an explanation of the right to appeal."), .nonoperative, 63653⟩,
  -- If eligibility is denied because the assistance unit’s income exceeds financial eligibility standards, the notice shall also include the calculations used in the income determination.
  ⟨.duty, "the notice", (.fact "If eligibility is denied because the assistance unit’s income exceeds financial eligibility standards"), .no, "also include the calculations used in the income determination", [], (.fact "also include the calculations used in the income determination"), .draft, 63654⟩,
  -- If the adverse action is the result of the lack of verifications required to make a determination of eligibility, the written notice shall contain a statement informing the applicant of the missing verification and a statement informing the applicant that a second eligibility determination will be made based on the date of application, if all required verifications are submitted within 30 calendar days of the date of the denial notice.
  ⟨.duty, "the written notice", (.both (.fact "If the adverse action is the result of the lack of verifications required to make a determination of eligibility") (.fact "if all required verifications are submitted within 30 calendar days of the date of the denial notice")), .no, "contain a statement informing the applicant of the missing verification and a statement informing the applicant that a second eligibility determination will be made based on the date of application", [⟨"within 30 calendar days",.le,30,1,"calendar day"⟩], (.fact "contain a statement informing the applicant of the missing verification and a statement informing the applicant that a second eligibility determination will be made based on the date of application"), .review, 63655⟩,
  -- If the applicant appeals a denial in which the sole issue is the lack of verification and if the applicant subsequently provides the required verifications during the appeal process, an adjustment may be made in accordance with 106 CMR 343.350(B)(1).
  ⟨.permission, "an adjustment", (.both (.fact "If the applicant appeals a denial in which the sole issue is the lack of verification") (.fact "if the applicant subsequently provides the required verifications during the appeal process")), .no, "be made in accordance with 106 CMR 343.350(B)(1)", [], (.fact "be made in accordance with 106 CMR 343.350(B)(1)"), .review, 63656⟩,
  -- (C) Voluntary Withdrawal or Request to Close Case.
  ⟨.statement, "", .yes, .no, "(C) Voluntary Withdrawal or Request to Close Case.", [], (.fact "(C) Voluntary Withdrawal or Request to Close Case."), .nonoperative, 63657⟩,
  -- Applicants and clients may voluntarily withdraw their application or request that their continued assistance be terminated at any time.
  ⟨.permission, "Applicants and clients", .yes, .no, "voluntarily withdraw their application or request that their continued assistance be terminated at any time", [], (.fact "voluntarily withdraw their application or request that their continued assistance be terminated at any time"), .review, 63658⟩,
  -- The request must be made in writing and must be confirmed by a notice sent to the applicant or client and recorded in the case record.
  ⟨.duty, "The request", .yes, .no, "be made in writing and must be confirmed by a notice sent to the applicant or client and recorded in the case record", [], (.both (.fact "be made in writing") (.fact "be confirmed by a notice sent to the applicant or client and recorded in the case record")), .review, 63659⟩,
  -- (D) Death. If the worker is told of the death of the applicant or client, assistance must be denied or terminated.
  ⟨.duty, "Death. assistance", (.fact "If the worker is told of the death of the applicant or client"), .no, "be denied or terminated", [], (.fact "be denied or terminated"), .review, 63660⟩,
  -- Verification of the death may consist of contact with the funeral director or an appropriate third person, or a newspaper obituary or other media communication.
  ⟨.permission, "Verification of the death", .yes, .no, "consist of contact with the funeral director or an appropriate third person, or a newspaper obituary or other media communication", [], (.fact "consist of contact with the funeral director or an appropriate third person, or a newspaper obituary or other media communication"), .review, 63661⟩,
  -- (E) Unable to Locate. If the worker cannot locate the applicant or client after reasonable attempts, assistance must be denied or terminated.
  ⟨.ban, "Unable to Locate", (.fact "If the worker"), .no, "locate the applicant or client after reasonable attempts, assistance must be denied or terminated", [], (.fact "locate the applicant or client after reasonable attempts, assistance must be denied or terminated"), .review, 63662⟩
]
def art5017 : Article := ⟨5017,"106 CMR 702.140",art5017p0⟩

-- 106 CMR 702.150 https://www.mass.gov/regulations/106-CMR-70200-transitional-cash-assistance-program
def art5018p0 : Array Rule := #[
  -- Assistance to eligible applicants begins on:
  ⟨.statement, "", .yes, .no, "Assistance to eligible applicants begins on:", [], (.fact "Assistance to eligible applicants begins on:"), .nonoperative, 63663⟩,
  -- (A) the date of application if verifications demonstrate that the applicable financial and nonfinancial eligibility factors have been met as of that date.
  ⟨.statement, "", .yes, .no, "(A) the date of application if verifications demonstrate that the applicable financial and nonfinancial eligibility factors have been met as of that date.", [], (.fact "(A) the date of application if verifications demonstrate that the applicable financial and nonfinancial eligibility factors have been met as of that date."), .nonoperative, 63664⟩,
  -- The date of application is the date on which the full application was signed and dated, or the date on which the first part of the application was signed and dated, whichever is earlier.
  ⟨.statement, "", .yes, .no, "The date of application is the date on which the full application was signed and dated, or the date on which the first part of the application was signed and dated, whichever is earlier.", [], (.fact "The date of application is the date on which the full application was signed and dated, or the date on which the first part of the application was signed and dated, whichever is earlier."), .nonoperative, 63665⟩,
  -- (B) the date on which the verifications demonstrated that the eligibility requirements in 106 CMR 703.000: Transitional Cash Assistance Program: Nonfinancial Eligibility and 704.000: Transitional Cash Assistance Program: Financial Eligibility have been met by the applicant, provided this date does not precede the date of application, if the verifications submitted during the application process, as well as those submitted within the time frames of 106 CMR 702.140(B), do not establish eligibility on the date of application;
  ⟨.statement, "", .yes, .no, "(B) the date on which the verifications demonstrated that the eligibility requirements in 106 CMR 703.000: Transitional Cash Assistance Program: Nonfinancial Eligibility and 704.000: Transitional Cash Assistance Program: Financial Eligibility have been met by the applicant, provided this date does not precede the date of application, if the verifications submitted during the application process, as well as those submitted within the time frames of 106 CMR 702.140(B), do not establish eligibility on the date of application;", [], (.fact "(B) the date on which the verifications demonstrated that the eligibility requirements in 106 CMR 703.000: Transitional Cash Assistance Program: Nonfinancial Eligibility and 704.000: Transitional Cash Assistance Program: Financial Eligibility have been met by the applicant, provided this date does not precede the date of application, if the verifications submitted during the application process, as well as those submitted within the time frames of 106 CMR 702.140(B), do not establish eligibility on the date of application;"), .nonoperative, 63666⟩,
  -- or (C) the day following the date assistance ended for the members of the filing unit in another state, the date of application in the Commonwealth or the date all eligibility factors are met, whichever is later, if one or more members of the filing unit was receiving public assistance in another state.
  ⟨.statement, "", .yes, .no, "or (C) the day following the date assistance ended for the members of the filing unit in another state, the date of application in the Commonwealth or the date all eligibility factors are met, whichever is later, if one or more members of the filing unit was receiving public assistance in another state.", [], (.fact "or (C) the day following the date assistance ended for the members of the filing unit in another state, the date of application in the Commonwealth or the date all eligibility factors are met, whichever is later, if one or more members of the filing unit was receiving public assistance in another state."), .nonoperative, 63667⟩
]
def art5018 : Article := ⟨5018,"106 CMR 702.150",art5018p0⟩

-- 106 CMR 702.160 https://www.mass.gov/regulations/106-CMR-70200-transitional-cash-assistance-program
def art5019p0 : Array Rule := #[
  -- (A) Completed Verifications. For those applicants who provide all required verifications within 22 calendar days of the date of application, the determination of eligibility shall be completed so that the initial benefits are provided or a notice of denial is mailed within 30 calendar days of the date of application. nd
  ⟨.duty, "Completed Verifications. For those applicants", (.fact "who provide all required verifications within 22 calendar days of the date of application, the determination of eligibility"), .no, "be completed so that the initial benefits are provided or a notice of denial is mailed within 30 calendar days of the date of application. nd", [⟨"within 22 calendar days",.le,22,1,"calendar day"⟩, ⟨"within 30 calendar days",.le,30,1,"calendar day"⟩], (.fact "be completed so that the initial benefits are provided or a notice of denial is mailed within 30 calendar days of the date of application. nd"), .review, 63668⟩,
  -- (B) Extensions. Applicants who have not provided verifications by the 22 calendar day from the date of application shall receive an eight calendar day extension to provide the required verifications.
  ⟨.duty, "Extensions. Applicants", (.fact "who have not provided verifications by the 22 calendar day from the date of application"), .no, "receive an eight calendar day extension to provide the required verifications", [], (.fact "receive an eight calendar day extension to provide the required verifications"), .review, 63669⟩,
  -- At the time the eight day extension is granted, the worker shall send the applicant a list of all outstanding eligibility factors to be verified and the alternative verifications allowed for those eligibility factors.
  ⟨.duty, "At the time the eight day extension is granted, the worker", .yes, .no, "send the applicant a list of all outstanding eligibility factors to be verified and the alternative verifications allowed for those eligibility factors", [], (.fact "send the applicant a list of all outstanding eligibility factors to be verified and the alternative verifications allowed for those eligibility factors"), .review, 63670⟩,
  -- The worker shall advise the applicant that help is available to obtain such verification.
  ⟨.duty, "The worker", .yes, .no, "advise the applicant that help is available to obtain such verification", [], (.fact "advise the applicant that help is available to obtain such verification"), .draft, 63671⟩,
  -- An additional 15 calendar day extension may be granted to applicants who make a written request for such an extension and who have a reasonable explanation for not having provided all verifications.
  ⟨.permission, "An additional 15 calendar day extension", .yes, .no, "be granted to applicants who make a written request for such an extension and who have a reasonable explanation for not having provided all verifications", [], (.fact "be granted to applicants who make a written request for such an extension and who have a reasonable explanation for not having provided all verifications"), .review, 63672⟩,
  -- The applicant’s written request for an extension must be th received by the office by the 30 day following the date of application.
  ⟨.duty, "The applicant’s written request for an extension", .yes, .no, "be th received by the office by the 30 day following the date of application", [], (.fact "be th received by the office by the 30 day following the date of application"), .review, 63673⟩,
  -- Reasonable explanations for granting an extension include, but are not limited to, the following:
  ⟨.inclusion, "Reasonable explanations for granting an extension", .yes, .no, "but are not limited to, the following", [], (.fact "but are not limited to, the following"), .review, 63674⟩,
  -- (1) the verification is dependent on a third party and the applicant has taken all necessary steps on his or her part to obtain it;
  ⟨.statement, "", .yes, .no, "(1) the verification is dependent on a third party and the applicant has taken all necessary steps on his or her part to obtain it;", [], (.fact "(1) the verification is dependent on a third party and the applicant has taken all necessary steps on his or her part to obtain it;"), .nonoperative, 63675⟩,
  -- (2) demonstrated serious illness or incapacity of the applicant or other family member has delayed providing the required verifications.
  ⟨.statement, "", .yes, .no, "(2) demonstrated serious illness or incapacity of the applicant or other family member has delayed providing the required verifications.", [], (.fact "(2) demonstrated serious illness or incapacity of the applicant or other family member has delayed providing the required verifications."), .nonoperative, 63676⟩,
  -- The worker shall make a determination of eligibility so that the initial benefits are provided or a notice of denial is mailed within eight calendar days of the receipt of all verifications.
  ⟨.duty, "The worker", .yes, .no, "make a determination of eligibility so that the initial benefits are provided or a notice of denial is mailed within eight calendar days of the receipt of all verifications", [⟨"within eight calendar days",.le,8,1,"calendar day"⟩], (.fact "make a determination of eligibility so that the initial benefits are provided or a notice of denial is mailed within eight calendar days of the receipt of all verifications"), .review, 63677⟩,
  -- If, by the last day of the initial eight day extension period, the applicant fails to either submit all verifications or request an additional extension, the worker shall deny the application for lack of verification required to make a determination of eligibility.
  ⟨.duty, "by the last day of the initial eight day extension period, the applicant fails to either submit all verifications or request an additional extension, the worker", (.fact "If"), .no, "deny the application for lack of verification required to make a determination of eligibility", [], (.fact "deny the application for lack of verification required to make a determination of eligibility"), .review, 63678⟩,
  -- If an additional extension is requested and granted and by the final day of the 15-day- extension period the applicant fails to provide all verifications, then the worker shall deny the application for lack of verification required to make a determination of eligibility.
  ⟨.duty, "then the worker", (.fact "If an additional extension is requested and granted and by the final day of the 15-day- extension period the applicant fails to provide all verifications"), .no, "deny the application for lack of verification required to make a determination of eligibility", [], (.fact "deny the application for lack of verification required to make a determination of eligibility"), .review, 63679⟩,
  -- If the applicant subsequently submits all required verifications within 30 calendar days of the date of the denial notice and if the only reason for denial was the lack of verification required to make a determination of eligibility, the worker shall make a second eligibility determination based on the date of application so that the initial benefits are provided or a notice of denial is mailed within eight calendar days of receiving all verifications.
  ⟨.duty, "the worker", (.both (.fact "If the applicant subsequently submits all required verifications within 30 calendar days of the date of the denial notice") (.fact "if the only reason for denial was the lack of verification required to make a determination of eligibility")), .no, "make a second eligibility determination based on the date of application so that the initial benefits are provided or a notice of denial is mailed within eight calendar days of receiving all verifications", [⟨"within 30 calendar days",.le,30,1,"calendar day"⟩, ⟨"within eight calendar days",.le,8,1,"calendar day"⟩], (.fact "make a second eligibility determination based on the date of application so that the initial benefits are provided or a notice of denial is mailed within eight calendar days of receiving all verifications"), .review, 63680⟩
]
def art5019 : Article := ⟨5019,"106 CMR 702.160",art5019p0⟩

-- 106 CMR 702.170 https://www.mass.gov/regulations/106-CMR-70200-transitional-cash-assistance-program
def art5020p0 : Array Rule := #[
  -- An applicant who has been denied has the right, and must be given the opportunity, to reapply without delay in accordance with 106 CMR 702.110 through 106 CMR 702.160.
  ⟨.duty, "An applicant", (.fact "who has been denied has the right, and"), .no, "be given the opportunity, to reapply without delay in accordance with 106 CMR 702.110 through 106 CMR 702.160", [], (.fact "be given the opportunity, to reapply without delay in accordance with 106 CMR 702.110 through 106 CMR 702.160"), .review, 63681⟩,
  -- If the worker could not determine eligibility solely because required verifications were not provided, and if the applicant subsequently submits all required verifications within 30 calendar days of the date of the denial notice, the applicant shall not be required to submit another application.
  ⟨.ban, "and the applicant", (.both (.fact "If the worker could not determine eligibility solely because required verifications were not provided") (.fact "if the applicant subsequently submits all required verifications within 30 calendar days of the date of the denial notice")), .no, "be required to submit another application", [⟨"within 30 calendar days",.le,30,1,"calendar day"⟩], (.fact "be required to submit another application"), .review, 63682⟩,
  -- The worker shall make an eligibility determination based on the information submitted during the initial application process and during the 30 calendar days subsequent to the denial notice.
  ⟨.duty, "The worker", .yes, .no, "make an eligibility determination based on the information submitted during the initial application process and during the 30 calendar days subsequent to the denial notice", [], (.fact "make an eligibility determination based on the information submitted during the initial application process and during the 30 calendar days subsequent to the denial notice"), .review, 63683⟩,
  -- If the verifications demonstrate that the applicant was eligible for all or any part of this time period, the date assistance begins shall be determined in accordance with 106 CMR 702.150.
  ⟨.duty, "the date assistance begins", (.fact "If the verifications demonstrate that the applicant was eligible for all or any part of this time period"), .no, "be determined in accordance with 106 CMR 702.150", [], (.fact "be determined in accordance with 106 CMR 702.150"), .review, 63684⟩,
  -- If a Reapplication is submitted, it shall be associated with the original application and the applicant shall not be required to provide any verifications that are in the case record and that are not subject to change.
  ⟨.duty, "it", (.both (.fact "If a Reapplication is submitted") (.fact "subject to change")), .no, "be associated with the original application and the applicant shall not be required to provide any verifications that are in the case record and that are not", [], (.fact "be associated with the original application and the applicant shall not be required to provide any verifications that are in the case record and that are not"), .review, 63685⟩
]
def art5020 : Article := ⟨5020,"106 CMR 702.170",art5020p0⟩

-- 106 CMR 702.180 https://www.mass.gov/regulations/106-CMR-70200-transitional-cash-assistance-program
def art5021p0 : Array Rule := #[
  -- (A) If an applicant provides all required verifications, and initial benefits are provided or notice of denial is mailed within 30 calendar days of the date of application, the Department shall have met its application time standards.
  ⟨.duty, "and initial benefits are provided or notice of denial is mailed within 30 calendar days of the date of application, the Department", (.fact "If an applicant provides all required verifications"), .no, "have met its application time standards", [⟨"within 30 calendar days",.le,30,1,"calendar day"⟩], (.fact "have met its application time standards"), .review, 63686⟩,
  -- (B) If an applicant was informed orally within 24 hours of the date of application of general verification requirements and in writing within seven calendar days of the date of application of specific verification requirements (See 106 CMR 702.115 and 702.125) the Department shall have met its application time standards if:
  ⟨.duty, "", (.both (.fact "If an applicant was informed orally within 24 hours of the date of application of general verification requirements and in writing within seven calendar days of the date of application of specific verification requirements (See 106 CMR 702.115 and 702.125) the Department") (.fact "if")), .no, "have met its application time standards", [⟨"within 24 hours",.le,24,1,"hour"⟩, ⟨"within seven calendar days",.le,7,1,"calendar day"⟩], (.fact "have met its application time standards"), .review, 63687⟩,
  -- (1) The applicant provides all required verifications within 22 calendar days of the date of application and the initial benefits are provided or a notice of denial is mailed within 30 calendar days of the date of application;
  ⟨.statement, "", .yes, .no, "(1) The applicant provides all required verifications within 22 calendar days of the date of application and the initial benefits are provided or a notice of denial is mailed within 30 calendar days of the date of application;", [], (.fact "(1) The applicant provides all required verifications within 22 calendar days of the date of application and the initial benefits are provided or a notice of denial is mailed within 30 calendar days of the date of application;"), .nonoperative, 63688⟩,
  -- or (2) The applicant is granted an extension in accordance with 106 CMR 702.160 and the initial benefits are provided or a notice of denial is mailed within eight calendar days of the receipt of all verifications.
  ⟨.statement, "", .yes, .no, "or (2) The applicant is granted an extension in accordance with 106 CMR 702.160 and the initial benefits are provided or a notice of denial is mailed within eight calendar days of the receipt of all verifications.", [], (.fact "or (2) The applicant is granted an extension in accordance with 106 CMR 702.160 and the initial benefits are provided or a notice of denial is mailed within eight calendar days of the receipt of all verifications."), .nonoperative, 63689⟩,
  -- (C) If an applicant was informed orally within 24 hours of the date of application of general verification requirements (See 106 CMR 702.115), but due to the applicant’s failure to keep a scheduled appointment (See 106 CMR 702.115) was not informed in writing within seven calendar days of the date of application of specific verification requirements (See 106 CMR 702.125), the Department shall have met its time standards if:
  ⟨.duty, "but due to the applicant’s failure to keep a scheduled appointment (See 106 CMR 702.115) was not informed in writing within seven calendar days of the date of application of specific verification requirements (See 106 CMR 702.125), the Department", (.both (.fact "If an applicant was informed orally within 24 hours of the date of application of general verification requirements (See 106 CMR 702.115)") (.fact "if")), .no, "have met its time standards", [⟨"within 24 hours",.le,24,1,"hour"⟩, ⟨"within seven calendar days",.le,7,1,"calendar day"⟩], (.fact "have met its time standards"), .review, 63690⟩,
  -- (1) The applicant is provided a written notice of the specific verification requirements at the time of the intake interview;
  ⟨.statement, "", .yes, .no, "(1) The applicant is provided a written notice of the specific verification requirements at the time of the intake interview;", [], (.fact "(1) The applicant is provided a written notice of the specific verification requirements at the time of the intake interview;"), .nonoperative, 63691⟩,
  -- and (2) Initial benefits are provided or notice of denial is mailed within eight calendar days of receipt of all verifications.
  ⟨.statement, "", .yes, .no, "and (2) Initial benefits are provided or notice of denial is mailed within eight calendar days of receipt of all verifications.", [], (.fact "and (2) Initial benefits are provided or notice of denial is mailed within eight calendar days of receipt of all verifications."), .nonoperative, 63692⟩,
  -- (D) If an applicant provides all required verifications within 30 calendar days of the date of the notice of denial for lack of verification (See 106 CMR 702.160(B)), the Department shall pay the eligible applicant all amounts owed.
  ⟨.duty, "the Department", (.fact "If an applicant provides all required verifications within 30 calendar days of the date of the notice of denial for lack of verification (See 106 CMR 702.160(B))"), .no, "pay the eligible applicant all amounts owed", [⟨"within 30 calendar days",.le,30,1,"calendar day"⟩], (.fact "pay the eligible applicant all amounts owed"), .draft, 63693⟩,
  -- If the verifications show eligibility for all or any part of this time period, the date assistance begins is established in accordance with 106 CMR 702.150.
  ⟨.procedure, "the date assistance begins", (.fact "If the verifications show eligibility for all or any part of this time period"), .no, "accordance with 106 CMR 702.150", [], (.fact "accordance with 106 CMR 702.150"), .review, 63694⟩,
  -- The Department shall have met its application time standards if initial benefits are provided or notice of denial is sent within eight calendar days of receiving all verifications.
  ⟨.duty, "The Department", (.fact "if initial benefits are provided or notice of denial is sent within eight calendar days of receiving all verifications"), .no, "have met its application time standards", [⟨"within eight calendar days",.le,8,1,"calendar day"⟩], (.fact "have met its application time standards"), .review, 63695⟩
]
def art5021 : Article := ⟨5021,"106 CMR 702.180",art5021p0⟩

-- 106 CMR 702.190 https://www.mass.gov/regulations/106-CMR-70200-transitional-cash-assistance-program
def art5022p0 : Array Rule := #[
  -- The Department shall not approve an application for new benefits for any person required to register pursuant to M.G.L. c. 6, §§ 178C through 178P, and who has failed to register until the individual registers as required by M.G.L. c. 6, §§ 178C through 178P.
  ⟨.ban, "The Department", .yes, .no, "approve an application for new benefits for any person required to register pursuant to M.G.L. c. 6, §§ 178C through 178P, and who has failed to register until the individual registers as required by M.G.L. c. 6, §§ 178C through 178P", [], (.fact "approve an application for new benefits for any person required to register pursuant to M.G.L. c. 6, §§ 178C through 178P, and who has failed to register until the individual registers as required by M.G.L. c. 6, §§ 178C through 178P"), .review, 63696⟩,
  -- Prior to the denial of benefits, the Department shall provide the applicant with:
  ⟨.duty, "Prior to the denial of benefits, the Department", .yes, .no, "provide the applicant with", [], (.fact "provide the applicant with"), .review, 63697⟩,
  -- (1) notice of the applicant’s failure to register;
  ⟨.statement, "", .yes, .no, "(1) notice of the applicant’s failure to register;", [], (.fact "(1) notice of the applicant’s failure to register;"), .nonoperative, 63698⟩,
  -- and (2) a reasonable opportunity to be heard.
  ⟨.statement, "", .yes, .no, "and (2) a reasonable opportunity to be heard.", [], (.fact "and (2) a reasonable opportunity to be heard."), .nonoperative, 63699⟩
]
def art5022 : Article := ⟨5022,"106 CMR 702.190",art5022p0⟩

-- 106 CMR 702.200 https://www.mass.gov/regulations/106-CMR-70200-transitional-cash-assistance-program
def art5023p0 : Array Rule := #[
  -- An eligibility review is a periodic review of a client’s circumstances in relation to the eligibility requirements of each program.
  ⟨.statement, "", .yes, .no, "An eligibility review is a periodic review of a client’s circumstances in relation to the eligibility requirements of each program.", [], (.fact "An eligibility review is a periodic review of a client’s circumstances in relation to the eligibility requirements of each program."), .nonoperative, 63700⟩,
  -- The focus of the eligibility review process is on those factors of eligibility that are potentially subject to change.
  ⟨.statement, "", .yes, .no, "The focus of the eligibility review process is on those factors of eligibility that are potentially subject to change.", [], (.fact "The focus of the eligibility review process is on those factors of eligibility that are potentially subject to change."), .nonoperative, 63701⟩
]
def art5023 : Article := ⟨5023,"106 CMR 702.200",art5023p0⟩

-- 106 CMR 702.210 https://www.mass.gov/regulations/106-CMR-70200-transitional-cash-assistance-program
def art5024p0 : Array Rule := #[
  -- A client’s eligibility shall be reviewed as determined by the Department.
  ⟨.duty, "A client’s eligibility", .yes, .no, "be reviewed as determined by the Department", [], (.fact "be reviewed as determined by the Department"), .review, 63702⟩
]
def art5024 : Article := ⟨5024,"106 CMR 702.210",art5024p0⟩

-- 106 CMR 702.220 https://www.mass.gov/regulations/106-CMR-70200-transitional-cash-assistance-program
def art5025p0 : Array Rule := #[
  -- An eligibility review may require an interview as determined by the Department.
  ⟨.permission, "An eligibility review", .yes, .no, "require an interview as determined by the Department", [], (.fact "require an interview as determined by the Department"), .draft, 63703⟩
]
def art5025 : Article := ⟨5025,"106 CMR 702.220",art5025p0⟩

-- 106 CMR 702.230 https://www.mass.gov/regulations/106-CMR-70200-transitional-cash-assistance-program
def art5026p0 : Array Rule := #[
  -- (A) Interview. An interview must be completed for the eligibility review and the generated form must be signed by the client.
  ⟨.duty, "Interview. An interview", .yes, .no, "be completed for the eligibility review and the generated form must be signed by the client", [], (.fact "be completed for the eligibility review and the generated form must be signed by the client"), .review, 63704⟩,
  -- (B) Verification. Verification of eligibility factors not previously verified, or reverification of factors subject to change, shall be required.
  ⟨.duty, "Verification. Verification of eligibility factors not previously verified, or reverification of factors", (.fact "subject to change"), .no, "be required", [], (.fact "be required"), .review, 63705⟩,
  -- Factors subject to change include, but are not limited to, income, assets, school attendance, health-insurance coverage, disability and household composition.
  ⟨.inclusion, "Factors", (.fact "subject to change"), .no, "but are not limited to, income, assets, school attendance, health-insurance coverage, disability and household composition", [], (.fact "but are not limited to, income, assets, school attendance, health-insurance coverage, disability and household composition"), .review, 63706⟩,
  -- (C) Related Benefits; Development of Other Benefits.
  ⟨.statement, "", .yes, .no, "(C) Related Benefits; Development of Other Benefits.", [], (.fact "(C) Related Benefits; Development of Other Benefits."), .nonoperative, 63707⟩,
  -- The worker shall make any necessary referrals or arrangements for related services or benefits, and ask about other benefits which may have become available to the client.
  ⟨.duty, "The worker", .yes, .no, "make any necessary referrals or arrangements for related services or benefits, and ask about other benefits which may have become available to the client", [], (.fact "make any necessary referrals or arrangements for related services or benefits, and ask about other benefits which may have become available to the client"), .review, 63708⟩
]
def art5026 : Article := ⟨5026,"106 CMR 702.230",art5026p0⟩

-- 106 CMR 702.240 https://www.mass.gov/regulations/106-CMR-70200-transitional-cash-assistance-program
def art5027p0 : Array Rule := #[
  -- Each eligibility review shall be concluded by a finding of continued eligibility and calculation of the grant amount, or by a finding of ineligibility.
  ⟨.duty, "Each eligibility review", .yes, .no, "be concluded by a finding of continued eligibility and calculation of the grant amount, or by a finding of ineligibility", [], (.fact "be concluded by a finding of continued eligibility and calculation of the grant amount, or by a finding of ineligibility"), .review, 63709⟩,
  -- If the worker is unable to complete the eligibility review because the client has died or cannot be located, assistance shall be terminated upon notification of death or after reasonable attempts to locate the client.
  ⟨.ban, "", (.both (.fact "If the worker is unable to complete the eligibility review because the client has died or") (.fact "upon notification of death or after reasonable attempts to locate the client")), .no, "be located, assistance shall be terminated", [], (.fact "be located, assistance shall be terminated"), .review, 63710⟩,
  -- (See 106 CMR 702.140. Assistance shall be terminated upon proper notification when the worker is unable to complete the eligibility review due to a (1) lack of verification required to determine eligibility, or (2) lack of response to the eligibility review notice.
  ⟨.duty, "(See 106 CMR 702.140. Assistance", (.fact "upon proper notification when the worker is unable to complete the eligibility review due to a (1) lack of verification required to determine eligibility, or (2) lack of response to the eligibility review notice"), .no, "be terminated", [], (.fact "be terminated"), .review, 63711⟩,
  -- Where termination has occurred solely as the result of lack of verification, and the client subsequently submits the required verifications within 30 calendar days of the termination date, the worker shall determine eligibility based upon information submitted within the 30-calendar-day period following the termination date.
  ⟨.duty, "and the client subsequently submits the required verifications within 30 calendar days of the termination date, the worker", (.both (.fact "Where termination has occurred solely as the result of lack of verification") (.fact "upon information submitted within the 30-calendar-day period following the termination date")), .no, "determine eligibility based", [⟨"within 30 calendar days",.le,30,1,"calendar day"⟩], (.fact "determine eligibility based"), .review, 63712⟩,
  -- If the client is determined to be eligible, assistance shall be authorized retroactive to the date of termination if the verification demonstrates continuous eligibility, or retroactive to the date on which all eligibility factors were met, whichever is later.
  ⟨.duty, "assistance", (.both (.fact "If the client is determined to be eligible") (.fact "if the verification demonstrates continuous eligibility, or retroactive to the date on which all eligibility factors were met, whichever is later")), .no, "be authorized retroactive to the date of termination", [], (.fact "be authorized retroactive to the date of termination"), .review, 63713⟩,
  -- The client shall be notified of any proposed action that results from the eligibility review in accordance with 106 CMR 702.500.
  ⟨.duty, "The client", .yes, .no, "be notified of any proposed action that results from the eligibility review in accordance with 106 CMR 702.500", [], (.fact "be notified of any proposed action that results from the eligibility review in accordance with 106 CMR 702.500"), .review, 63714⟩,
  -- If the client requests an appeal of a reduction/termination of benefits in which the sole issue is the lack of verifications and if the client then provides the required verifications during the appeal process, the Department shall take action in accordance with 106 CMR 343.350(B): Prehearing Adjustment.
  ⟨.duty, "the Department", (.both (.fact "If the client requests an appeal of a reduction/termination of benefits in which the sole issue is the lack of verifications") (.fact "if the client then provides the required verifications during the appeal process")), .no, "take action in accordance with 106 CMR 343.350(B): Prehearing Adjustment", [], (.fact "take action in accordance with 106 CMR 343.350(B): Prehearing Adjustment"), .review, 63715⟩,
  -- The eligibility review must be fully supported by the facts in the case record.
  ⟨.duty, "The eligibility review", .yes, .no, "be fully supported by the facts in the case record", [], (.fact "be fully supported by the facts in the case record"), .review, 63716⟩
]
def art5027 : Article := ⟨5027,"106 CMR 702.240",art5027p0⟩

-- 106 CMR 702.300 https://www.mass.gov/regulations/106-CMR-70200-transitional-cash-assistance-program
def art5028p0 : Array Rule := #[
  -- Verification is the validation of oral and written statements by means of documentation, third party contacts, and self-declarations by the applicant or client in accordance with 106 CMR 702.340.
  ⟨.definition, "Verification is the validation of oral and written statements by", .yes, .no, "of documentation, third party contacts, and self-declarations by the applicant or client in accordance with 106 CMR 702.340", [], (.fact "of documentation, third party contacts, and self-declarations by the applicant or client in accordance with 106 CMR 702.340"), .review, 63717⟩,
  -- Verification must be provided during the eligibility review process or at the time of changes affecting eligibility (See 106 CMR 702.330).
  ⟨.duty, "Verification", .yes, .no, "be provided during the eligibility review process or at the time of changes affecting eligibility (See 106 CMR 702.330)", [], (.fact "be provided during the eligibility review process or at the time of changes affecting eligibility (See 106 CMR 702.330)"), .review, 63718⟩,
  -- All documentation, as well as information obtained through third party contacts, shall be made part of the case record.
  ⟨.duty, "All documentation, as well as information obtained through third party contacts", .yes, .no, "be made part of the case record", [], (.fact "be made part of the case record"), .review, 63719⟩,
  -- Eligibility factors must always be verified as required by 106 CMR 702.330.
  ⟨.duty, "Eligibility factors", .yes, .no, "always be verified as required by 106 CMR 702.330", [], (.fact "always be verified as required by 106 CMR 702.330"), .review, 63720⟩,
  -- Verifications that are included in another case record shall be used to verify those factors that are not subject to reverification.
  ⟨.duty, "Verifications", (.both (.fact "subject to reverification") (.fact "that are included in another case record")), .no, "be used to verify those factors that are not", [], (.fact "be used to verify those factors that are not"), .review, 63721⟩,
  -- The Department shall require verification of factors, including additional verification of documentation already submitted, when the information available to the Department is contradictory, inconsistent or incomplete, or the Department determines that verification is necessary to ensure efficient administration of the TAFDC and EAEDC programs.
  ⟨.duty, "The Department", (.fact "when the information available to the Department is contradictory, inconsistent or incomplete, or the Department determines that verification is necessary to ensure efficient administration of the TAFDC and EAEDC programs"), .no, "require verification of factors, including additional verification of documentation already submitted", [], (.fact "require verification of factors, including additional verification of documentation already submitted"), .review, 63722⟩,
  -- When verification is required, only the documentation specified in the relevant sections of the regulations are acceptable unless unavailable in accordance with 106 CMR 702.311.
  ⟨.statement, "", .yes, .no, "When verification is required, only the documentation specified in the relevant sections of the regulations are acceptable unless unavailable in accordance with 106 CMR 702.311.", [], (.fact "When verification is required, only the documentation specified in the relevant sections of the regulations are acceptable unless unavailable in accordance with 106 CMR 702.311."), .nonoperative, 63723⟩,
  -- Alternative methods of verification for unavailable documents shall be accepted in accordance with 106 CMR 702.340.
  ⟨.duty, "Alternative methods of verification for unavailable documents", .yes, .no, "be accepted in accordance with 106 CMR 702.340", [], (.fact "be accepted in accordance with 106 CMR 702.340"), .review, 63724⟩,
  -- If none of the verifications listed resolves an eligibility issue, the worker may require verification from other sources.
  ⟨.permission, "the worker", (.fact "If none of the verifications listed resolves an eligibility issue"), .no, "require verification from other sources", [], (.fact "require verification from other sources"), .draft, 63725⟩
]
def art5028 : Article := ⟨5028,"106 CMR 702.300",art5028p0⟩

-- 106 CMR 702.310 https://www.mass.gov/regulations/106-CMR-70200-transitional-cash-assistance-program
def art5029p0 : Array Rule := #[
  -- The applicant or client must meet financial and nonfinancial eligibility requirements.
  ⟨.duty, "The applicant or client", .yes, .no, "meet financial and nonfinancial eligibility requirements", [], (.fact "meet financial and nonfinancial eligibility requirements"), .review, 63726⟩,
  -- The applicant or client must submit the verifications required by policy to demonstrate that he or she meets these eligibility factors.
  ⟨.duty, "The applicant or client", .yes, .no, "submit the verifications required by policy to demonstrate that he or she meets these eligibility factors", [], (.fact "submit the verifications required by policy to demonstrate that he or she meets these eligibility factors"), .review, 63727⟩,
  -- (A) The applicant or client is responsible for the following:
  ⟨.statement, "", .yes, .no, "(A) The applicant or client is responsible for the following:", [], (.fact "(A) The applicant or client is responsible for the following:"), .nonoperative, 63728⟩,
  -- (1) obtaining the required verifications;
  ⟨.statement, "", .yes, .no, "(1) obtaining the required verifications;", [], (.fact "(1) obtaining the required verifications;"), .nonoperative, 63729⟩,
  -- (2) contacting the worker if there is a delay or difficulty in obtaining verifications;
  ⟨.statement, "", .yes, .no, "(2) contacting the worker if there is a delay or difficulty in obtaining verifications;", [], (.fact "(2) contacting the worker if there is a delay or difficulty in obtaining verifications;"), .nonoperative, 63730⟩,
  -- (3) cooperating with the worker to obtain verifications when worker assistance is requested;
  ⟨.statement, "", .yes, .no, "(3) cooperating with the worker to obtain verifications when worker assistance is requested;", [], (.fact "(3) cooperating with the worker to obtain verifications when worker assistance is requested;"), .nonoperative, 63731⟩,
  -- and (4) signing collateral consent forms, if necessary.
  ⟨.statement, "", .yes, .no, "and (4) signing collateral consent forms, if necessary.", [], (.fact "and (4) signing collateral consent forms, if necessary."), .nonoperative, 63732⟩,
  -- (B) The worker is responsible for:
  ⟨.statement, "", .yes, .no, "(B) The worker is responsible for:", [], (.fact "(B) The worker is responsible for:"), .nonoperative, 63733⟩,
  -- (1) identifying the eligibility factors that must be verified;
  ⟨.duty, "identifying the eligibility factors", (.fact "that"), .no, "be verified", [], (.fact "be verified"), .review, 63734⟩,
  -- (2) identifying and providing written notice of the specific documents and the alternative documents, if applicable, that must be submitted to verify eligibility;
  ⟨.duty, "identifying and providing written notice of the specific documents and the alternative documents", (.both (.fact "if applicable") (.fact "that")), .no, "be submitted to verify eligibility", [], (.fact "be submitted to verify eligibility"), .review, 63735⟩,
  -- (3) advising the applicant/client of the consequences of failure to provide verification;
  ⟨.statement, "", .yes, .no, "(3) advising the applicant/client of the consequences of failure to provide verification;", [], (.fact "(3) advising the applicant/client of the consequences of failure to provide verification;"), .nonoperative, 63736⟩,
  -- (4) explaining the reason verifications are needed when requested and offering suggestions of where and how to obtain the verification;
  ⟨.statement, "", .yes, .no, "(4) explaining the reason verifications are needed when requested and offering suggestions of where and how to obtain the verification;", [], (.fact "(4) explaining the reason verifications are needed when requested and offering suggestions of where and how to obtain the verification;"), .nonoperative, 63737⟩,
  -- and (5) assisting in obtaining required verification when aware that the applicant or client is unable to obtain the verification for reasons beyond his or her control.
  ⟨.statement, "", .yes, .no, "and (5) assisting in obtaining required verification when aware that the applicant or client is unable to obtain the verification for reasons beyond his or her control.", [], (.fact "and (5) assisting in obtaining required verification when aware that the applicant or client is unable to obtain the verification for reasons beyond his or her control."), .nonoperative, 63738⟩,
  -- If the required documentation is not provided and the worker is unable to obtain such verification or to determine if the eligibility factors have been met, assistance for the affected household members must be denied, terminated or reduced.
  ⟨.duty, "assistance for the affected household members", (.fact "If the required documentation is not provided and the worker is unable to obtain such verification or to determine if the eligibility factors have been met"), .no, "be denied, terminated or reduced", [], (.fact "be denied, terminated or reduced"), .review, 63739⟩
]
def art5029 : Article := ⟨5029,"106 CMR 702.310",art5029p0⟩

-- 106 CMR 702.311 https://www.mass.gov/regulations/106-CMR-70200-transitional-cash-assistance-program
def art5030p0 : Array Rule := #[
  -- The client is responsible to provide verification of eligibility factors that have not previously been verified as well as those that are subject to change in accordance with 106 CMR 702.330.
  ⟨.scope, "The client is responsible to provide verification of eligibility factors", (.fact "that have not previously been verified as well as those that"), .no, "change in accordance with 106 CMR 702.330", [], (.fact "change in accordance with 106 CMR 702.330"), .review, 63740⟩,
  -- The client is responsible for cooperating with the worker in obtaining verification of continued eligibility, or for providing an acceptable reason for the unavailability of the verification within 20 calendar days of the worker’s request.
  ⟨.statement, "", .yes, .no, "The client is responsible for cooperating with the worker in obtaining verification of continued eligibility, or for providing an acceptable reason for the unavailability of the verification within 20 calendar days of the worker’s request.", [], (.fact "The client is responsible for cooperating with the worker in obtaining verification of continued eligibility, or for providing an acceptable reason for the unavailability of the verification within 20 calendar days of the worker’s request."), .nonoperative, 63741⟩,
  -- The following are acceptable reasons for unavailability:
  ⟨.statement, "", .yes, .no, "The following are acceptable reasons for unavailability:", [], (.fact "The following are acceptable reasons for unavailability:"), .nonoperative, 63742⟩,
  -- (A) the verification is dependent on a third party and the client has taken all necessary steps on his or her part to obtain it;
  ⟨.statement, "", .yes, .no, "(A) the verification is dependent on a third party and the client has taken all necessary steps on his or her part to obtain it;", [], (.fact "(A) the verification is dependent on a third party and the client has taken all necessary steps on his or her part to obtain it;"), .nonoperative, 63743⟩,
  -- (B) illness or incapacity of the client or other family member has delayed providing the required verification;
  ⟨.statement, "", .yes, .no, "(B) illness or incapacity of the client or other family member has delayed providing the required verification;", [], (.fact "(B) illness or incapacity of the client or other family member has delayed providing the required verification;"), .nonoperative, 63744⟩,
  -- (C) the client was not adequately informed of his or her responsibility to provide the required verification;
  ⟨.statement, "", .yes, .no, "(C) the client was not adequately informed of his or her responsibility to provide the required verification;", [], (.fact "(C) the client was not adequately informed of his or her responsibility to provide the required verification;"), .nonoperative, 63745⟩,
  -- (D) the client was not informed of the specific documents, including alternative verification, required to verify the eligibility factor;
  ⟨.statement, "", .yes, .no, "(D) the client was not informed of the specific documents, including alternative verification, required to verify the eligibility factor;", [], (.fact "(D) the client was not informed of the specific documents, including alternative verification, required to verify the eligibility factor;"), .nonoperative, 63746⟩,
  -- or (E) other circumstances beyond the control of the client prevented him or her from obtaining the verification.
  ⟨.statement, "", .yes, .no, "or (E) other circumstances beyond the control of the client prevented him or her from obtaining the verification.", [], (.fact "or (E) other circumstances beyond the control of the client prevented him or her from obtaining the verification."), .nonoperative, 63747⟩,
  -- If one of these situations exists, the client shall be informed of alternative verification methods, including self-declaration, (See 106 CMR 702.340), and allowed an additional ten calendar days to meet his or her verification responsibility.
  ⟨.duty, "the client", (.fact "If one of these situations exists"), .no, "be informed of alternative verification methods, including self-declaration, (See 106 CMR 702.340), and allowed an additional ten calendar days to meet his or her verification responsibility", [], (.fact "be informed of alternative verification methods, including self-declaration, (See 106 CMR 702.340), and allowed an additional ten calendar days to meet his or her verification responsibility"), .review, 63748⟩,
  -- The worker shall also offer assistance in obtaining any requested documents and/or shall use collateral contact as a means of verification in accordance with 106 CMR 702.340.
  ⟨.duty, "The worker", .yes, .no, "also offer assistance in obtaining any requested documents and/or shall use collateral contact as a means of verification in accordance with 106 CMR 702.340", [], (.fact "also offer assistance in obtaining any requested documents and/or shall use collateral contact as a means of verification in accordance with 106 CMR 702.340"), .review, 63749⟩,
  -- If the benefits of any member of the assistance unit are terminated or reduced due to lack of verification, the client must be sent a notice of adverse action.
  ⟨.duty, "the client", (.fact "If the benefits of any member of the assistance unit are terminated or reduced due to lack of verification"), .no, "be sent a notice of adverse action", [], (.fact "be sent a notice of adverse action"), .review, 63750⟩,
  -- (See 106 CMR 702.500). The notice must contain a statement informing the client that a second eligibility determination will be made if the absent verification and any verification required by changes in circumstances that have occurred in the interim are provided in the 30 calendar days following the termination/reduction date.
  ⟨.duty, "(See 106 CMR 702.500). The notice", (.fact "if the absent verification and any verification required by changes in circumstances that have occurred in the interim are provided in the 30 calendar days following the termination/reduction date"), .no, "contain a statement informing the client that a second eligibility determination will be made", [], (.fact "contain a statement informing the client that a second eligibility determination will be made"), .review, 63751⟩,
  -- If the client is subsequently determined eligible, assistance is authorized retroactive to the date of termination/reduction provided the verification demonstrate continuous eligibility or retroactive to the date all eligibility factors are met, whichever is later.
  ⟨.statement, "", .yes, .no, "If the client is subsequently determined eligible, assistance is authorized retroactive to the date of termination/reduction provided the verification demonstrate continuous eligibility or retroactive to the date all eligibility factors are met, whichever is later.", [], (.fact "If the client is subsequently determined eligible, assistance is authorized retroactive to the date of termination/reduction provided the verification demonstrate continuous eligibility or retroactive to the date all eligibility factors are met, whichever is later."), .nonoperative, 63752⟩
]
def art5030 : Article := ⟨5030,"106 CMR 702.311",art5030p0⟩

-- 106 CMR 702.315 https://www.mass.gov/regulations/106-CMR-70200-transitional-cash-assistance-program
def art5031p0 : Array Rule := #[
  -- (A) An EAEDC applicant or client is responsible for establishing that he or she is disabled.
  ⟨.statement, "", .yes, .no, "(A) An EAEDC applicant or client is responsible for establishing that he or she is disabled.", [], (.fact "(A) An EAEDC applicant or client is responsible for establishing that he or she is disabled."), .nonoperative, 63753⟩,
  -- The Department shall help the applicant or client in obtaining the necessary information and may require the applicant or client to attend an exam required by the agency or organization under contract/agreement with the Department to provide disability evaluation services.
  ⟨.duty, "The Department", .yes, .no, "help the applicant or client in obtaining the necessary information and may require the applicant or client to attend an exam required by the agency or organization under contract/agreement with the Department to provide disability evaluation services", [], (.fact "help the applicant or client in obtaining the necessary information and may require the applicant or client to attend an exam required by the agency or organization under contract/agreement with the Department to provide disability evaluation services"), .review, 63754⟩,
  -- (1) The applicant or client must provide the Department:
  ⟨.duty, "The applicant or client", .yes, .no, "provide the Department", [], (.fact "provide the Department"), .review, 63755⟩,
  -- (a) clinical and/or laboratory findings establishing that he or she has an impairment or combination of impairments that substantially reduces or eliminates his or her ability to support himself or herself;
  ⟨.statement, "", .yes, .no, "(a) clinical and/or laboratory findings establishing that he or she has an impairment or combination of impairments that substantially reduces or eliminates his or her ability to support himself or herself;", [], (.fact "(a) clinical and/or laboratory findings establishing that he or she has an impairment or combination of impairments that substantially reduces or eliminates his or her ability to support himself or herself;"), .nonoperative, 63756⟩,
  -- and (b) information regarding the various vocational factors as specified in 106 CMR 703.193(C): Physical Impairment and, if applicable, 106 CMR 703.193(D): Mental Impairment.
  ⟨.statement, "", .yes, .no, "and (b) information regarding the various vocational factors as specified in 106 CMR 703.193(C): Physical Impairment and, if applicable, 106 CMR 703.193(D): Mental Impairment.", [], (.fact "and (b) information regarding the various vocational factors as specified in 106 CMR 703.193(C): Physical Impairment and, if applicable, 106 CMR 703.193(D): Mental Impairment."), .nonoperative, 63757⟩,
  -- (2) If an applicant or client, without good cause, does not appear for a scheduled medical examination, fails to provide required medical releases, or otherwise fails to cooperate in the disability determination process, the Department or the agency or organization under contract/agreement with the Department to provide disability evaluation services, when required, shall make a determination of disability based on information received from the applicant or client and other available sources.
  ⟨.duty, "without good cause, does not appear for a scheduled medical examination, fails to provide required medical releases, or otherwise fails to cooperate in the disability determination process, the Department or the agency or organization under contract/agreement with the Department to provide disability evaluation services", (.both (.fact "If an applicant or client") (.fact "when required")), .no, "make a determination of disability based on information received from the applicant or client and other available sources", [], (.fact "make a determination of disability based on information received from the applicant or client and other available sources"), .review, 63758⟩,
  -- Religious or personal reasons opposing medical examinations or tests do not constitute good cause.
  ⟨.exclusion, "Religious or personal reasons opposing medical examinations or tests", .yes, .no, "good cause", [], (.fact "good cause"), .review, 63759⟩,
  -- (B) The Department and, if applicable, its agents, shall take reasonable steps to help applicants and client in obtaining the information necessary to make a disability determination.
  ⟨.duty, "The Department and, its agents", (.fact "if applicable"), .no, "take reasonable steps to help applicants and client in obtaining the information necessary to make a disability determination", [], (.fact "take reasonable steps to help applicants and client in obtaining the information necessary to make a disability determination"), .review, 63760⟩,
  -- (1) The worker and/or an agent of the Department is responsible for:
  ⟨.statement, "", .yes, .no, "(1) The worker and/or an agent of the Department is responsible for:", [], (.fact "(1) The worker and/or an agent of the Department is responsible for:"), .nonoperative, 63761⟩,
  -- (a) referring an applicant or client to a competent medical authority as defined in 106 CMR 701.600: Definition of Terms if the applicant or client does not have a competent medical authority and, if requested, scheduling an appointment with the competent medical authority;
  ⟨.definition, "referring an applicant or client to a competent medical authority", (.fact "if the applicant or client does not have a competent medical authority and, if requested, scheduling an appointment with the competent medical authority"), .no, "106 CMR 701.600: Definition of Terms", [], (.fact "106 CMR 701.600: Definition of Terms"), .review, 63762⟩,
  -- and (b) assisting the applicant or client in completing the Disability Supplement when, such help is requested for by the applicant or client.
  ⟨.statement, "", .yes, .no, "and (b) assisting the applicant or client in completing the Disability Supplement when, such help is requested for by the applicant or client.", [], (.fact "and (b) assisting the applicant or client in completing the Disability Supplement when, such help is requested for by the applicant or client."), .nonoperative, 63763⟩,
  -- (2) If the clinical and/or vocational information submitted by the applicant or client is incomplete or ambiguous so that a disability determination cannot be made, the agency or organization under contract/agreement with the Department to provide disability evaluation services is responsible for:
  ⟨.ban, "", (.fact "If the clinical and/or vocational information submitted by the applicant or client is incomplete or ambiguous so that a disability determination"), .no, "be made, the agency or organization under contract/agreement with the Department to provide disability evaluation services is responsible for", [], (.fact "be made, the agency or organization under contract/agreement with the Department to provide disability evaluation services is responsible for"), .review, 63764⟩,
  -- (a) gathering the information needed to make a disability determination by contacting any competent medical authority, physician, psychologist, or nurse practitioner and/or hospital identified by the applicant or client, to obtain information on any impairment that may potentially affect the applicant’s or client’s ability to work provided such impairments have been identified by the applicant or client, a competent medical authority or is otherwise evident in the record.
  ⟨.permission, "gathering the information needed to make a disability determination by contacting any competent medical authority, physician, psychologist, or nurse practitioner and/or hospital identified by the applicant or client, to obtain information on any impairment", (.fact "that"), .no, "potentially affect the applicant’s or client’s ability to work provided such impairments have been identified by the applicant or client, a competent medical authority or is otherwise evident in the record", [], (.fact "potentially affect the applicant’s or client’s ability to work provided such impairments have been identified by the applicant or client, a competent medical authority or is otherwise evident in the record"), .review, 63765⟩,
  -- The competent medical authority who completed the medical report shall be contacted for additional information and/or clarification and/or, if appropriate, further tests, prior to contacting any other competent medical authority;
  ⟨.duty, "The competent medical authority", (.both (.fact "if appropriate, further tests, prior to contacting any other competent medical authority") (.fact "who completed the medical report")), .no, "be contacted for additional information and/or clarification and/or", [], (.fact "be contacted for additional information and/or clarification and/or"), .review, 63766⟩,
  -- and (b) arranging for a competent medical authority to examine the applicant or client to obtain additional information or tests, as necessary, to clarify the incomplete or ambiguous clinical and/or vocational information that has been submitted to the Department by and/or obtained by the agency or organization under contract/agreement with the Department to provide disability evaluation services from a competent medical authority.
  ⟨.statement, "", .yes, .no, "and (b) arranging for a competent medical authority to examine the applicant or client to obtain additional information or tests, as necessary, to clarify the incomplete or ambiguous clinical and/or vocational information that has been submitted to the Department by and/or obtained by the agency or organization under contract/agreement with the Department to provide disability evaluation services from a competent medical authority.", [], (.fact "and (b) arranging for a competent medical authority to examine the applicant or client to obtain additional information or tests, as necessary, to clarify the incomplete or ambiguous clinical and/or vocational information that has been submitted to the Department by and/or obtained by the agency or organization under contract/agreement with the Department to provide disability evaluation services from a competent medical authority."), .nonoperative, 63767⟩
]
def art5031 : Article := ⟨5031,"106 CMR 702.315",art5031p0⟩

-- 106 CMR 702.320 https://www.mass.gov/regulations/106-CMR-70200-transitional-cash-assistance-program
def art5032p0 : Array Rule := #[
  -- The applicant or client must be informed that the Department will regularly request information from other sources for purposes of verifying eligibility and the effective administration of the Department’s programs.
  ⟨.duty, "The applicant or client", .yes, .no, "be informed that the Department will regularly request information from other sources for purposes of verifying eligibility and the effective administration of the Department’s programs", [], (.fact "be informed that the Department will regularly request information from other sources for purposes of verifying eligibility and the effective administration of the Department’s programs"), .review, 63768⟩,
  -- These include, but are not limited to, any federal, state, local or county agency, providers under contract with the Department, welfare departments in other states and banks and other financial institutions.
  ⟨.inclusion, "These", .yes, .no, "but are not limited to, any federal, state, local or county agency, providers under contract with the Department, welfare departments in other states and banks and other financial institutions", [], (.fact "but are not limited to, any federal, state, local or county agency, providers under contract with the Department, welfare departments in other states and banks and other financial institutions"), .review, 63769⟩,
  -- In addition, the Department may conduct other matches authorized by law.
  ⟨.permission, "In addition, the Department", .yes, .no, "conduct other matches authorized by law", [], (.fact "conduct other matches authorized by law"), .draft, 63770⟩,
  -- The Department need not obtain the applicant’s or client’s prior approval to acquire and use information from the sources and for the reasons indicated in 106 CMR 702.320.
  ⟨.statement, "", .yes, .no, "The Department need not obtain the applicant’s or client’s prior approval to acquire and use information from the sources and for the reasons indicated in 106 CMR 702.320.", [], (.fact "The Department need not obtain the applicant’s or client’s prior approval to acquire and use information from the sources and for the reasons indicated in 106 CMR 702.320."), .nonoperative, 63771⟩,
  -- In certain circumstances the Department may provide information to government sources, contractors or banks.
  ⟨.permission, "In certain circumstances the Department", .yes, .no, "provide information to government sources, contractors or banks", [], (.fact "provide information to government sources, contractors or banks"), .review, 63772⟩
]
def art5032 : Article := ⟨5032,"106 CMR 702.320",art5032p0⟩

-- 106 CMR 702.330 https://www.mass.gov/regulations/106-CMR-70200-transitional-cash-assistance-program
def art5033p0 : Array Rule := #[
  -- Some information, because it is not subject to change, only needs to be verified once unless at a later date questions are raised about the current validity of the verification or unless the Department has reason to believe that a change has or may have occurred to require reverification.
  ⟨.permission, "Some information, because it is not only needs to be verified once", (.fact "subject to change"), (.either (.fact "unless at a later date questions are raised about the current validity of the verification") (.fact "unless the Department has reason to believe that a change has or")), "have occurred to require reverification", [], (.fact "have occurred to require reverification"), .review, 63773⟩,
  -- Such information includes, but is not limited to: age, noncitizen status, application for potential benefits, application for an SSN, cooperation with CSED unless good cause has been determined, death, identity, paternity, pregnancy, relationship, and windfall/lump sum payments.
  ⟨.inclusion, "Such information", .yes, (.fact "unless good cause has been determined, death, identity, paternity, pregnancy, relationship, and windfall/lump sum payments"), "but is not limited to: age, noncitizen status, application for potential benefits, application for an SSN, cooperation with CSED", [], (.fact "but is not limited to: age, noncitizen status, application for potential benefits, application for an SSN, cooperation with CSED"), .review, 63774⟩,
  -- Information that is subject to frequent change must be reverified at eligibility reviews, at times of reported changes, or whenever the Department receives information that a change has or may have occurred that affects continued eligibility.
  ⟨.duty, "Information", (.both (.fact "subject to frequent change") (.both (.fact "whenever the Department receives information that a change has or may have occurred that affects continued eligibility") (.fact "that is"))), .no, "be reverified at eligibility reviews, at times of reported changes, or", [], (.fact "be reverified at eligibility reviews, at times of reported changes, or"), .review, 63775⟩,
  -- Such factors include, but are not limited to, bank deposits, cash on hand, health insurance coverage, incapacity, income, IRAs, Keoghs and pension plans, school attendance, securities, unemployment, and work-related expenses (e.g., dependent care).
  ⟨.inclusion, "Such factors", .yes, .no, "but are not limited to, bank deposits, cash on hand, health insurance coverage, incapacity, income, IRAs, Keoghs and pension plans, school attendance, securities, unemployment, and work-related expenses (e.g., dependent care)", [], (.fact "but are not limited to, bank deposits, cash on hand, health insurance coverage, incapacity, income, IRAs, Keoghs and pension plans, school attendance, securities, unemployment, and work-related expenses (e.g., dependent care)"), .review, 63776⟩,
  -- Other factors are subject only to occasional change and therefore need only be reverified at the time of a reported change or whenever the Department has reason to believe that a change has or may have occurred for which verification is required.
  ⟨.permission, "Other factors are subject only to occasional change and therefore need only be reverified at the time of a reported change or", (.fact "whenever the Department has reason to believe that a change has or"), .no, "have occurred for which verification is required", [], (.fact "have occurred for which verification is required"), .review, 63777⟩,
  -- Such information includes, but is not limited to, living arrangement, temporary absence and residence.
  ⟨.inclusion, "Such information", .yes, .no, "but is not limited to, living arrangement, temporary absence and residence", [], (.fact "but is not limited to, living arrangement, temporary absence and residence"), .review, 63778⟩,
  -- The Department in all cases may require reverification when information available to the Department is contradictory, inconsistent or incomplete, or the Department determines that reverification is necessary to ensure efficient administration of the TAFDC or EAEDC program.
  ⟨.permission, "The Department in all cases", (.fact "when information available to the Department is contradictory, inconsistent or incomplete, or the Department determines that reverification is necessary to ensure efficient administration of the TAFDC or EAEDC program"), .no, "require reverification", [], (.fact "require reverification"), .review, 63779⟩,
  -- 106 CMR 703.000: Transitional Cash Assistance Program: Nonfinancial Eligibility, 704.000: Transitional Cash Assistance Program: Financial Eligibility and 707.000: Transitional Cash Assistance Program: Employment Services Program for TAFDC and EAEDC contain information about specific eligibility factors (including those not mentioned in 106 CMR 702.330), the acceptable verification of those eligibility factors, and the frequency with which they must be verified.
  ⟨.duty, "106 CMR 703.000: Transitional Cash Assistance Program: Nonfinancial Eligibility, 704.000: Transitional Cash Assistance Program: Financial Eligibility and 707.000: Transitional Cash Assistance Program: Employment Services Program for TAFDC and EAEDC contain information about specific eligibility factors (including those not mentioned in 106 CMR 702.330), the acceptable verification of those eligibility factors, and the frequency with", (.fact "which they"), .no, "be verified", [], (.fact "be verified"), .review, 63780⟩,
  -- The provisions of 106 CMR 702.330 shall not apply whenever verification of an eligibility factor is required because the originally submitted documentation is missing or has been destroyed.
  ⟨.exceptionRule, "The provisions of 106 CMR 702.330", .yes, .no, "whenever verification of an eligibility factor is required because the originally submitted documentation is missing or has been destroyed", [], (.fact "whenever verification of an eligibility factor is required because the originally submitted documentation is missing or has been destroyed"), .review, 63781⟩
]
def art5033 : Article := ⟨5033,"106 CMR 702.330",art5033p0⟩

-- 106 CMR 702.340 https://www.mass.gov/regulations/106-CMR-70200-transitional-cash-assistance-program
def art5034p0 : Array Rule := #[
  -- The acceptable sources of verification are detailed in the sections of 106 CMR where the eligibility requirement is stated.
  ⟨.statement, "", .yes, .no, "The acceptable sources of verification are detailed in the sections of 106 CMR where the eligibility requirement is stated.", [], (.fact "The acceptable sources of verification are detailed in the sections of 106 CMR where the eligibility requirement is stated."), .nonoperative, 63782⟩,
  -- The method of verification differs depending upon the nature of the information.
  ⟨.statement, "", .yes, .no, "The method of verification differs depending upon the nature of the information.", [], (.fact "The method of verification differs depending upon the nature of the information."), .nonoperative, 63783⟩,
  -- If one method of verification is preferred to another, the preferred method is stated.
  ⟨.statement, "", .yes, .no, "If one method of verification is preferred to another, the preferred method is stated.", [], (.fact "If one method of verification is preferred to another, the preferred method is stated."), .nonoperative, 63784⟩,
  -- Methods of Verification include original documents, collateral contacts, self-declarations, and worker observation.
  ⟨.inclusion, "Methods of Verification", .yes, .no, "original documents, collateral contacts, self-declarations, and worker observation", [], (.fact "original documents, collateral contacts, self-declarations, and worker observation"), .review, 63785⟩,
  -- (A) Original Documents When the verification is an original document, a copy of the document must be made, if possible.
  ⟨.duty, "Original Documents a copy of the document", (.both (.fact "When the verification is an original document") (.fact "if possible")), .no, "be made", [], (.fact "be made"), .review, 63786⟩,
  -- If circumstances prevent the copying of a document and another copy is not available, the worker shall record in the case record the date and source of the document, a summary of its contents and the date the summary was made.
  ⟨.duty, "the worker", (.fact "If circumstances prevent the copying of a document and another copy is not available"), .no, "record in the case record the date and source of the document, a summary of its contents and the date the summary was made", [], (.fact "record in the case record the date and source of the document, a summary of its contents and the date the summary was made"), .review, 63787⟩,
  -- The applicant or client shall be permitted to keep the original document.
  ⟨.duty, "The applicant or client", .yes, .no, "be permitted to keep the original document", [], (.fact "be permitted to keep the original document"), .review, 63788⟩,
  -- (B) Collateral Contact Collateral contact is verbal or written confirmation of a household’s circumstances by a third party, and it may be used to verify certain types of information.
  ⟨.permission, "Collateral Contact Collateral contact is verbal or written confirmation of a household’s circumstances by a third party, and it", .yes, .no, "be used to verify certain types of information", [], (.fact "be used to verify certain types of information"), .review, 63789⟩,
  -- The worker shall obtain written consent from the applicant or client for each contact, except as specified in 106 CMR 702.320.
  ⟨.duty, "The worker", .yes, (.fact "except as specified in 106 CMR 702.320"), "obtain written consent from the applicant or client for each contact", [], (.fact "obtain written consent from the applicant or client for each contact"), .review, 63790⟩,
  -- If the applicant or client refuses to allow the Department to verify information by contacting a third party, assistance shall be denied, terminated, or reduced unless the applicant or client provides alternative verification.
  ⟨.duty, "assistance", (.fact "If the applicant or client refuses to allow the Department to verify information by contacting a third party"), (.fact "unless the applicant or client provides alternative verification"), "be denied, terminated, or reduced", [], (.fact "be denied, terminated, or reduced"), .review, 63791⟩,
  -- The worker shall record the date on which the statement was made, the relevant information, the identification and position of the person making the statement, and a means of contacting that person in the future should it become necessary to support the applicant’s or client’s right of rebuttal at a hearing, if requested.
  ⟨.duty, "The worker", (.fact "if requested"), .no, "record the date on which the statement was made, the relevant information, the identification and position of the person making the statement, and a means of contacting that person in the future should it become necessary to support the applicant’s or client’s right of rebuttal at a hearing", [], (.fact "record the date on which the statement was made, the relevant information, the identification and position of the person making the statement, and a means of contacting that person in the future should it become necessary to support the applicant’s or client’s right of rebuttal at a hearing"), .review, 63792⟩,
  -- (C) Self-declarations A self-declaration is a written statement of fact that may be given by the applicant or client or by a third party who has firsthand knowledge of the circumstances of the applicant or client.
  ⟨.permission, "Self-declarations A self-declaration is a written statement of fact", (.fact "that"), .no, "be given by the applicant or client or by a third party who has firsthand knowledge of the circumstances of the applicant or client", [], (.fact "be given by the applicant or client or by a third party who has firsthand knowledge of the circumstances of the applicant or client"), .review, 63793⟩,
  -- Applicants and clients who provide self-declarations must sign them under the penalties of perjury.
  ⟨.duty, "Applicants and clients", (.fact "who provide self-declarations"), .no, "sign them under the penalties of perjury", [], (.fact "sign them under the penalties of perjury"), .review, 63794⟩,
  -- Self-declarations shall only be accepted as the sole verification of categorical and financial eligibility, if third party verification is not feasible.
  ⟨.duty, "Self-declarations", (.fact "if third party verification is not feasible"), .no, "only be accepted as the sole verification of categorical and financial eligibility", [], (.fact "only be accepted as the sole verification of categorical and financial eligibility"), .review, 63795⟩,
  -- When the applicant or client and the worker have taken all necessary steps to obtain through collateral contact the documentary evidence required by 106 CMR 703.00: Transitional Cash Assistance Program: Nonfinancial Eligibility and 704.00: Transitional Cash Assistance Program: Financial Eligibility and the original document is not available, a self-declaration may be accepted as verification of the following eligibility factors only: cash on hand, ownership of bank deposits, inaccessibility of joint bank accounts and securities, age, relationship, noncitizen status, Canadian-born Indian status, good cause for failure to cooperate with the Child Support Enforcement Division, good cause for refusing a bona fide offer of employment or training for employment, paternity, temporary absence and health insurance coverage.
  ⟨.permission, "a self-declaration", (.fact "When the applicant or client and the worker have taken all necessary steps to obtain through collateral contact the documentary evidence required by 106 CMR 703.00: Transitional Cash Assistance Program: Nonfinancial Eligibility and 704.00: Transitional Cash Assistance Program: Financial Eligibility and the original document is not available"), .no, "be accepted as verification of the following eligibility factors only: cash on hand, ownership of bank deposits, inaccessibility of joint bank accounts and securities, age, relationship, noncitizen status, Canadian-born Indian status, good cause for failure to cooperate with the Child Support Enforcement Division, good cause for refusing a bona fide offer of employment or training for employment, paternity, temporary absence and health insurance coverage", [], (.fact "be accepted as verification of the following eligibility factors only: cash on hand, ownership of bank deposits, inaccessibility of joint bank accounts and securities, age, relationship, noncitizen status, Canadian-born Indian status, good cause for failure to cooperate with the Child Support Enforcement Division, good cause for refusing a bona fide offer of employment or training for employment, paternity, temporary absence and health insurance coverage"), .review, 63796⟩,
  -- The self-declaration shall be filed in the case record.
  ⟨.duty, "The self-declaration", .yes, .no, "be filed in the case record", [], (.fact "be filed in the case record"), .review, 63797⟩
]
def art5034 : Article := ⟨5034,"106 CMR 702.340",art5034p0⟩

-- 106 CMR 702.400 https://www.mass.gov/regulations/106-CMR-70200-transitional-cash-assistance-program
def art5035p0 : Array Rule := #[
  -- Case maintenance consists of action necessary to issue payments, adjust the grant amount, change an address, update the Department's computerized files, implement regulatory or procedural changes and document any action taken and the reasons for such action in the case record.
  ⟨.statement, "", .yes, .no, "Case maintenance consists of action necessary to issue payments, adjust the grant amount, change an address, update the Department's computerized files, implement regulatory or procedural changes and document any action taken and the reasons for such action in the case record.", [], (.fact "Case maintenance consists of action necessary to issue payments, adjust the grant amount, change an address, update the Department's computerized files, implement regulatory or procedural changes and document any action taken and the reasons for such action in the case record."), .nonoperative, 63798⟩,
  -- The time standards for certain TAFDC case maintenance actions are provided in 106 CMR 701.530: TAFDC Table of Time Standards.
  ⟨.statement, "", .yes, .no, "The time standards for certain TAFDC case maintenance actions are provided in 106 CMR 701.530: TAFDC Table of Time Standards.", [], (.fact "The time standards for certain TAFDC case maintenance actions are provided in 106 CMR 701.530: TAFDC Table of Time Standards."), .nonoperative, 63799⟩
]
def art5035 : Article := ⟨5035,"106 CMR 702.400",art5035p0⟩

-- 106 CMR 702.410 https://www.mass.gov/regulations/106-CMR-70200-transitional-cash-assistance-program
def art5036p0 : Array Rule := #[
  -- The case record is the permanent collection of the information necessary for determining eligibility and providing benefits and referrals for services.
  ⟨.statement, "", .yes, .no, "The case record is the permanent collection of the information necessary for determining eligibility and providing benefits and referrals for services.", [], (.fact "The case record is the permanent collection of the information necessary for determining eligibility and providing benefits and referrals for services."), .nonoperative, 63800⟩,
  -- All decisions regarding eligibility and case actions must be based on information documented in the case record.
  ⟨.duty, "All decisions regarding eligibility and case actions", .yes, .no, "be based on information documented in the case record", [], (.fact "be based on information documented in the case record"), .review, 63801⟩,
  -- Information in the case record is protected by provisions of confidentiality.
  ⟨.statement, "", .yes, .no, "Information in the case record is protected by provisions of confidentiality.", [], (.fact "Information in the case record is protected by provisions of confidentiality."), .nonoperative, 63802⟩,
  -- See 106 CMR 701.320: Right to Confidentiality.
  ⟨.statement, "", .yes, .no, "See 106 CMR 701.320: Right to Confidentiality.", [], (.fact "See 106 CMR 701.320: Right to Confidentiality."), .nonoperative, 63803⟩,
  -- The applicant or client may access to information in the case record.
  ⟨.permission, "The applicant or client", .yes, .no, "access to information in the case record", [], (.fact "access to information in the case record"), .draft, 63804⟩,
  -- See 106 CMR 701.330: Right to Information.
  ⟨.statement, "", .yes, .no, "See 106 CMR 701.330: Right to Information.", [], (.fact "See 106 CMR 701.330: Right to Information."), .nonoperative, 63805⟩
]
def art5036 : Article := ⟨5036,"106 CMR 702.410",art5036p0⟩

-- 106 CMR 702.500 https://www.mass.gov/regulations/106-CMR-70200-transitional-cash-assistance-program
def art5037p0 : Array Rule := #[
  -- The applicant or client must be provided with notice of any action proposed by the Department that would affect his or her claim to cash benefits, SNAP, MassHealth, or other benefits.
  ⟨.duty, "The applicant or client", .yes, .no, "be provided with notice of any action proposed by the Department that would affect his or her claim to cash benefits, SNAP, MassHealth, or other benefits", [], (.fact "be provided with notice of any action proposed by the Department that would affect his or her claim to cash benefits, SNAP, MassHealth, or other benefits"), .review, 63806⟩,
  -- Such notice must include a statement of the proposed action, including the change in the amount of financial assistance;
  ⟨.duty, "Such notice", .yes, .no, "include a statement of the proposed action, including the change in the amount of financial assistance", [], (.fact "include a statement of the proposed action, including the change in the amount of financial assistance"), .review, 63807⟩,
  -- the reasons for the proposed action;
  ⟨.statement, "", .yes, .no, "the reasons for the proposed action;", [], (.fact "the reasons for the proposed action;"), .nonoperative, 63808⟩,
  -- the citation to the regulations supporting the action;
  ⟨.statement, "", .yes, .no, "the citation to the regulations supporting the action;", [], (.fact "the citation to the regulations supporting the action;"), .nonoperative, 63809⟩,
  -- and an explanation of the client’s right to request a fair hearing.
  ⟨.statement, "", .yes, .no, "and an explanation of the client’s right to request a fair hearing.", [], (.fact "and an explanation of the client’s right to request a fair hearing."), .nonoperative, 63810⟩,
  -- Time standards for notification are provided in 106 CMR 343.140: Time Limits and 343.210: Timely Notice Exceptions.
  ⟨.statement, "", .yes, .no, "Time standards for notification are provided in 106 CMR 343.140: Time Limits and 343.210: Timely Notice Exceptions.", [], (.fact "Time standards for notification are provided in 106 CMR 343.140: Time Limits and 343.210: Timely Notice Exceptions."), .nonoperative, 63811⟩
]
def art5037 : Article := ⟨5037,"106 CMR 702.500",art5037p0⟩

-- 106 CMR 702.600 https://www.mass.gov/regulations/106-CMR-70200-transitional-cash-assistance-program
def art5038p0 : Array Rule := #[
  -- Information regarding the appeal process, the applicant’s or client’s right to request a fair hearing, and the time standards governing appeal procedures are found in 106 CMR 343.000: Fair Hearing Rules.
  ⟨.statement, "", .yes, .no, "Information regarding the appeal process, the applicant’s or client’s right to request a fair hearing, and the time standards governing appeal procedures are found in 106 CMR 343.000: Fair Hearing Rules.", [], (.fact "Information regarding the appeal process, the applicant’s or client’s right to request a fair hearing, and the time standards governing appeal procedures are found in 106 CMR 343.000: Fair Hearing Rules."), .nonoperative, 63812⟩
]
def art5038 : Article := ⟨5038,"106 CMR 702.600",art5038p0⟩

-- 106 CMR 702.610 https://www.mass.gov/regulations/106-CMR-70200-transitional-cash-assistance-program
def art5039p0 : Array Rule := #[
  -- Upon appeal, assistance may not be reduced or terminated, unless the right is waived by the client until a decision is rendered after a hearing, provided the client requested the hearing within the time limits provided in 106 CMR 343.000: Fair Hearing Rules, and none of the situations in 106 CMR 343.250: Continuation of Benefits Pending Appeals applies.
  ⟨.inactive, "", .yes, .no, "Upon appeal, assistance may not be reduced or terminated, unless the right is waived by the client until a decision is rendered after a hearing, provided the client requested the hearing within the time limits provided in 106 CMR 343.000: Fair Hearing Rules, and none of the situations in 106 CMR 343.250: Continuation of Benefits Pending Appeals applies.", [], (.fact "Upon appeal, assistance may not be reduced or terminated, unless the right is waived by the client until a decision is rendered after a hearing, provided the client requested the hearing within the time limits provided in 106 CMR 343.000: Fair Hearing Rules, and none of the situations in 106 CMR 343.250: Continuation of Benefits Pending Appeals applies."), .withheld, 63813⟩,
  -- Assistance paid pending the appeal is subject to recoupment if the Department’s action is upheld.
  ⟨.inactive, "", .yes, .no, "Assistance paid pending the appeal is subject to recoupment if the Department’s action is upheld.", [], (.fact "Assistance paid pending the appeal is subject to recoupment if the Department’s action is upheld."), .withheld, 63814⟩
]
def art5039 : Article := ⟨5039,"106 CMR 702.610",art5039p0⟩

-- 106 CMR 702.700 https://www.mass.gov/regulations/106-CMR-70200-transitional-cash-assistance-program
def art5040p0 : Array Rule := #[
  -- (A) Requirements. An applicant or client of TAFDC or EAEDC who may be eligible to receive other benefits, such as Unemployment Compensation, Social Security, Railroad Retirement or Workers' Compensation, on his or her own behalf or through an absent parent, must apply for these benefits as a condition of eligibility.
  ⟨.permission, "Requirements. An applicant or client of TAFDC or EAEDC", (.fact "who"), .no, "be eligible to receive other benefits, such as Unemployment Compensation, Social Security, Railroad Retirement or Workers' Compensation, on his or her own behalf or through an absent parent, must apply for these benefits as a condition of eligibility", [], (.fact "be eligible to receive other benefits, such as Unemployment Compensation, Social Security, Railroad Retirement or Workers' Compensation, on his or her own behalf or through an absent parent, must apply for these benefits as a condition of eligibility"), .review, 63815⟩,
  -- TAFDC or EAEDC assistance may generally be provided until other benefits are received, at which time eligibility will be reviewed.
  ⟨.permission, "TAFDC or EAEDC assistance", .yes, .no, "generally be provided until other benefits are received, at which time eligibility will be reviewed", [], (.fact "generally be provided until other benefits are received, at which time eligibility will be reviewed"), .draft, 63816⟩,
  -- An applicant, however, who has applied for and is determined eligible for Unemployment Compensation (UC) is not eligible for EAEDC during any waiting period for UC benefits.
  ⟨.exclusion, "An applicant, however", (.fact "who has applied for and is determined eligible for Unemployment Compensation (UC)"), .no, "for EAEDC during any waiting period for UC benefits", [], (.fact "for EAEDC during any waiting period for UC benefits"), .review, 63817⟩,
  -- Except as noted in the previous paragraph, if these or other benefits become available during receipt of assistance, the client must apply for such benefits to remain eligible.
  ⟨.construction, "the client", (.fact "if these or other benefits become available during receipt of assistance"), (.fact "Except as noted in the previous paragraph"), "apply for such benefits to remain eligible", [], (.fact "apply for such benefits to remain eligible"), .review, 63818⟩,
  -- Eligibility will be reviewed when the benefit is actually received.
  ⟨.procedure, "Eligibility", (.fact "when the benefit is actually received"), .no, "be reviewed", [], (.fact "be reviewed"), .review, 63819⟩,
  -- (B) Exceptions. (1) A TAFDC applicant or client is not required to apply for other benefits which may be available through an absent parent if good cause for refusing to cooperate in determining paternity or obtaining child support payments has been found in accordance with 106 CMR 703.500: TAFDC Cooperation with Child Support Requirements through 106 CMR 703.550: TAFDC Family Abandonment Penalty;
  ⟨.permission, "Exceptions. (1) A TAFDC applicant or client is not required to apply for other benefits", (.both (.fact "if good cause for refusing to cooperate in determining paternity or obtaining child support payments has been found in accordance with 106 CMR 703.500: TAFDC Cooperation with Child Support Requirements through 106 CMR 703.550: TAFDC Family Abandonment Penalty") (.fact "which")), .no, "be available through an absent parent", [], (.fact "be available through an absent parent"), .review, 63820⟩,
  -- and (2) Any TAFDC applicant or client who is a victim of a violent crime is not required to seek compensation for the violent crime whether through the Compensation to Victims of Violent Crimes Act or other source.
  ⟨.statement, "", .yes, .no, "and (2) Any TAFDC applicant or client who is a victim of a violent crime is not required to seek compensation for the violent crime whether through the Compensation to Victims of Violent Crimes Act or other source.", [], (.fact "and (2) Any TAFDC applicant or client who is a victim of a violent crime is not required to seek compensation for the violent crime whether through the Compensation to Victims of Violent Crimes Act or other source."), .nonoperative, 63821⟩
]
def art5040 : Article := ⟨5040,"106 CMR 702.700",art5040p0⟩

-- 106 CMR 702.710 https://www.mass.gov/regulations/106-CMR-70200-transitional-cash-assistance-program
def art5041p0 : Array Rule := #[
  -- (A) Individuals who are eligible for SSI/SSP and TAFDC benefits may elect to receive either SSI/SSP or TAFDC but may not receive both.
  ⟨.permission, "Individuals", (.fact "who are eligible for SSI/SSP and TAFDC benefits"), .no, "elect to receive either SSI/SSP or TAFDC but may not receive both", [], (.fact "elect to receive either SSI/SSP or TAFDC but may not receive both"), .review, 63822⟩,
  -- The worker must advise such individuals of their option to apply for either program.
  ⟨.duty, "The worker", .yes, .no, "advise such individuals of their option to apply for either program", [], (.fact "advise such individuals of their option to apply for either program"), .draft, 63823⟩,
  -- In determining how much of a TAFDC grant is countable as income to a TAFDC client who is applying for SSI, the following rules, in accordance with 106 CMR 702.710(A)(1) through (3), apply:
  ⟨.statement, "", .yes, .no, "In determining how much of a TAFDC grant is countable as income to a TAFDC client who is applying for SSI, the following rules, in accordance with 106 CMR 702.710(A)(1) through (3), apply:", [], (.fact "In determining how much of a TAFDC grant is countable as income to a TAFDC client who is applying for SSI, the following rules, in accordance with 106 CMR 702.710(A)(1) through (3), apply:"), .nonoperative, 63824⟩,
  -- (1) If no income is being deducted from the TAFDC grant, the countable income to the client is the incremental standard of payment.
  ⟨.statement, "", .yes, .no, "(1) If no income is being deducted from the TAFDC grant, the countable income to the client is the incremental standard of payment.", [], (.fact "(1) If no income is being deducted from the TAFDC grant, the countable income to the client is the incremental standard of payment."), .nonoperative, 63825⟩,
  -- See 106 CMR 704.420: TAFDC Table of Payment Standards - Exempt Assistance Units.
  ⟨.statement, "", .yes, .no, "See 106 CMR 704.420: TAFDC Table of Payment Standards - Exempt Assistance Units.", [], (.fact "See 106 CMR 704.420: TAFDC Table of Payment Standards - Exempt Assistance Units."), .nonoperative, 63826⟩,
  -- (2) If income is being deducted from the TAFDC grant, and some or all of that income is the personal income of the client, the countable income to the client is the incremental need standard less the applicant’s personal income.
  ⟨.statement, "", .yes, .no, "(2) If income is being deducted from the TAFDC grant, and some or all of that income is the personal income of the client, the countable income to the client is the incremental need standard less the applicant’s personal income.", [], (.fact "(2) If income is being deducted from the TAFDC grant, and some or all of that income is the personal income of the client, the countable income to the client is the incremental need standard less the applicant’s personal income."), .nonoperative, 63827⟩,
  -- See 106 CMR 704.410: TAFDC Table of Need Standards - Exempt Assistance Units.
  ⟨.statement, "", .yes, .no, "See 106 CMR 704.410: TAFDC Table of Need Standards - Exempt Assistance Units.", [], (.fact "See 106 CMR 704.410: TAFDC Table of Need Standards - Exempt Assistance Units."), .nonoperative, 63828⟩,
  -- (3) If income is being deducted from the TAFDC grant, and none of that income is the personal income of the client, the countable income to the client is the TAFDC grant divided by the number of people in the assistance unit.
  ⟨.statement, "", .yes, .no, "(3) If income is being deducted from the TAFDC grant, and none of that income is the personal income of the client, the countable income to the client is the TAFDC grant divided by the number of people in the assistance unit.", [], (.fact "(3) If income is being deducted from the TAFDC grant, and none of that income is the personal income of the client, the countable income to the client is the TAFDC grant divided by the number of people in the assistance unit."), .nonoperative, 63829⟩,
  -- (B) An EAEDC applicant or client who appears to meet the age or disability standards for Social Security Disability benefits (RSDI/SSI) set forth in 20 CFR Part 416, Subpart I, must apply for and cooperate in the Social Security application process as a condition of receipt of cash benefits.
  ⟨.construction, "An EAEDC applicant or client", (.fact "who appears to meet the age or disability standards for Social Security Disability benefits (RSDI/SSI) set forth in 20 CFR Part 416, Subpart I"), .no, "apply for and cooperate in the Social Security application process as a condition of receipt of cash benefits", [], (.fact "apply for and cooperate in the Social Security application process as a condition of receipt of cash benefits"), .review, 63830⟩,
  -- A person appears to meet the Social Security Disability (RSDI/SSI) standards for disability if he or she is unable to or has a reduced capacity to work because of a physical or mental impairment that has lasted or is expected to last one year or more.
  ⟨.statement, "", .yes, .no, "A person appears to meet the Social Security Disability (RSDI/SSI) standards for disability if he or she is unable to or has a reduced capacity to work because of a physical or mental impairment that has lasted or is expected to last one year or more.", [⟨"one year or more",.ge,1,1,"year"⟩], (.fact "A person appears to meet the Social Security Disability (RSDI/SSI) standards for disability if he or she is unable to or has a reduced capacity to work because of a physical or mental impairment that has lasted or is expected to last one year or more."), .nonoperative, 63831⟩,
  -- A person who is determined to be eligible for SSI or SSP, including the person subject to recoupment as specified in 106 CMR 703.191(A), is ineligible for EAEDC.
  ⟨.exclusion, "A person", (.both (.fact "subject to recoupment as specified in 106 CMR 703.191(A)") (.fact "who is determined to be eligible for SSI or SSP, including the person")), .no, "for EAEDC", [], (.fact "for EAEDC"), .review, 63832⟩,
  -- The application must be completed within the EAEDC application or eligibility review time standards.
  ⟨.duty, "The application", .yes, .no, "be completed within the EAEDC application or eligibility review time standards", [], (.fact "be completed within the EAEDC application or eligibility review time standards"), .review, 63833⟩,
  -- An applicant or client who must apply for Social Security Disability (RSDI/SSI) as a condition of EAEDC eligibility must complete a form prescribed by the Department that authorizes reimbursement to the Department of EAEDC assistance received pending SSI approval.
  ⟨.construction, "An applicant or client", (.fact "who"), .no, "apply for Social Security Disability (RSDI/SSI) as a condition of EAEDC eligibility must complete a form prescribed by the Department that authorizes reimbursement to the Department of EAEDC assistance received pending SSI approval", [], (.fact "apply for Social Security Disability (RSDI/SSI) as a condition of EAEDC eligibility must complete a form prescribed by the Department that authorizes reimbursement to the Department of EAEDC assistance received pending SSI approval"), .review, 63834⟩,
  -- The form authorizes: (1) the Social Security Administration (SSA) to send the client’s retroactive check to the Department;
  ⟨.statement, "", .yes, .no, "The form authorizes: (1) the Social Security Administration (SSA) to send the client’s retroactive check to the Department;", [], (.fact "The form authorizes: (1) the Social Security Administration (SSA) to send the client’s retroactive check to the Department;"), .nonoperative, 63835⟩,
  -- (2) the Department to deduct from that check the amount of EAEDC paid during the period covered by the SSI grant, and return the balance, if any, to the client.
  ⟨.statement, "", .yes, .no, "(2) the Department to deduct from that check the amount of EAEDC paid during the period covered by the SSI grant, and return the balance, if any, to the client.", [], (.fact "(2) the Department to deduct from that check the amount of EAEDC paid during the period covered by the SSI grant, and return the balance, if any, to the client."), .nonoperative, 63836⟩,
  -- The Department’s right to reimbursement for EAEDC benefits paid pending approval of a client’s SSI benefits is not affected by a subsequent award of retroactive Social Security benefits, including, but not limited to, Social Security Disability Insurance (SSDI) benefits.
  ⟨.statement, "", .yes, .no, "The Department’s right to reimbursement for EAEDC benefits paid pending approval of a client’s SSI benefits is not affected by a subsequent award of retroactive Social Security benefits, including, but not limited to, Social Security Disability Insurance (SSDI) benefits.", [], (.fact "The Department’s right to reimbursement for EAEDC benefits paid pending approval of a client’s SSI benefits is not affected by a subsequent award of retroactive Social Security benefits, including, but not limited to, Social Security Disability Insurance (SSDI) benefits."), .nonoperative, 63837⟩,
  -- Verification of a Social Security Disability (RSDI/SSI) application must be provided by the applicant or client or by computer match with SSA in accordance with 106 CMR 702.320.
  ⟨.duty, "Verification of a Social Security Disability (RSDI/SSI) application", .yes, .no, "be provided by the applicant or client or by computer match with SSA in accordance with 106 CMR 702.320", [], (.fact "be provided by the applicant or client or by computer match with SSA in accordance with 106 CMR 702.320"), .review, 63838⟩,
  -- When a cash applicant or client who is required to apply for the benefits fails to apply for and cooperate in the SSA application process or appeal a denial, if requested by the Department, he or she is ineligible for cash benefits and his or her assistance shall be denied or terminated.
  ⟨.construction, "", (.both (.fact "When a cash applicant or client who") (.fact "if requested by the Department, he or she is ineligible for cash benefits and his or her assistance shall be denied or terminated")), .no, "apply for the benefits fails to apply for and cooperate in the SSA application process or appeal a denial", [], (.fact "apply for the benefits fails to apply for and cooperate in the SSA application process or appeal a denial"), .review, 63839⟩
]
def art5041 : Article := ⟨5041,"106 CMR 702.710",art5041p0⟩

-- 106 CMR 702.720 https://www.mass.gov/regulations/106-CMR-70200-transitional-cash-assistance-program
def art5042p0 : Array Rule := #[
  -- (A) TAFDC applicants and clients may be eligible for non-federal Veterans' Services Benefits
  ⟨.permission, "TAFDC applicants and clients", .yes, .no, "be eligible for non-federal Veterans' Services Benefits", [], (.fact "be eligible for non-federal Veterans' Services Benefits"), .review, 63840⟩,
  -- (VSB) under M.G.L. c. 115. They may elect to participate in either the TAFDC or the Veterans' Services program, but may not participate in both.
  ⟨.permission, "under M.G.L. c. 115. They", .yes, .no, "elect to participate in either the TAFDC or the Veterans' Services program, but may not participate in both", [], (.fact "elect to participate in either the TAFDC or the Veterans' Services program, but may not participate in both"), .review, 63841⟩,
  -- The TAFDC worker must advise such individuals of their option to apply for either program.
  ⟨.duty, "The TAFDC worker", .yes, .no, "advise such individuals of their option to apply for either program", [], (.fact "advise such individuals of their option to apply for either program"), .draft, 63842⟩,
  -- (B) EAEDC applicants or clients may be eligible for non-federal VSB under M.G.L. c. 115.
  ⟨.permission, "EAEDC applicants or clients", .yes, .no, "be eligible for non-federal VSB under M.G.L. c. 115", [], (.fact "be eligible for non-federal VSB under M.G.L. c. 115"), .review, 63843⟩,
  -- Such EAEDC applicants or clients are not eligible for EAEDC.
  ⟨.exclusion, "Such EAEDC applicants or clients", .yes, .no, "for EAEDC", [], (.fact "for EAEDC"), .review, 63844⟩,
  -- The worker must advise those who may be eligible for VSB that they must apply for such benefits as a condition of eligibility for EAEDC before a determination of eligibility for EAEDC can be made.
  ⟨.duty, "The worker", .yes, .no, "advise those who may be eligible for VSB that they must apply for such benefits as a condition of eligibility for EAEDC before a determination of eligibility for EAEDC can be made", [], (.fact "advise those who may be eligible for VSB that they must apply for such benefits as a condition of eligibility for EAEDC before a determination of eligibility for EAEDC can be made"), .review, 63845⟩,
  -- Any time that an EAEDC client appears eligible for VSB, he or she must apply for such benefits and provide written notification of ineligibility from the Department of Veterans' Services office as a condition of continuing EAEDC eligibility.
  ⟨.construction, "Any time", (.fact "that an EAEDC client appears eligible for VSB, he or she"), .no, "apply for such benefits and provide written notification of ineligibility from the Department of Veterans' Services office as a condition of continuing EAEDC eligibility", [], (.fact "apply for such benefits and provide written notification of ineligibility from the Department of Veterans' Services office as a condition of continuing EAEDC eligibility"), .review, 63846⟩
]
def art5042 : Article := ⟨5042,"106 CMR 702.720",art5042p0⟩

-- 106 CMR 702.800 https://www.mass.gov/regulations/106-CMR-70200-transitional-cash-assistance-program
def art5043p0 : Array Rule := #[
  -- (A) Benefits may be provided under the TAFDC, EAEDC, or MassHealth programs as a result of an accident, injury, or illness.
  ⟨.permission, "Benefits", .yes, .no, "be provided under the TAFDC, EAEDC, or MassHealth programs as a result of an accident, injury, or illness", [], (.fact "be provided under the TAFDC, EAEDC, or MassHealth programs as a result of an accident, injury, or illness"), .review, 63847⟩,
  -- When payment is expected to be provided by liability insurance, Workers’ Compensation, or other source, the Department and MassHealth require an assignment which conveys and transfers to the Department the right to recover an amount equal to the benefits provided as a result of said accident, injury, or illness.
  ⟨.statement, "", .yes, .no, "When payment is expected to be provided by liability insurance, Workers’ Compensation, or other source, the Department and MassHealth require an assignment which conveys and transfers to the Department the right to recover an amount equal to the benefits provided as a result of said accident, injury, or illness.", [], (.fact "When payment is expected to be provided by liability insurance, Workers’ Compensation, or other source, the Department and MassHealth require an assignment which conveys and transfers to the Department the right to recover an amount equal to the benefits provided as a result of said accident, injury, or illness."), .nonoperative, 63848⟩,
  -- This assignment is required as a condition of initial and continuing eligibility at application, eligibility review, or at any time that the information becomes known to the Department.
  ⟨.statement, "", .yes, .no, "This assignment is required as a condition of initial and continuing eligibility at application, eligibility review, or at any time that the information becomes known to the Department.", [], (.fact "This assignment is required as a condition of initial and continuing eligibility at application, eligibility review, or at any time that the information becomes known to the Department."), .nonoperative, 63849⟩,
  -- The applicant or client is required to notify the Department, in writing, when a claim for compensation or recovery has begun, and of any settlement negotiations before they become final.
  ⟨.duty, "The applicant or client", (.fact "when a claim for compensation or recovery has begun, and of any settlement negotiations before they become final"), .no, "notify the Department, in writing", [], (.fact "notify the Department, in writing"), .review, 63850⟩,
  -- A claim includes, but is not limited to:
  ⟨.inclusion, "A claim", .yes, .no, "but is not limited to", [], (.fact "but is not limited to"), .review, 63851⟩,
  -- (1) a court action or other proceeding;
  ⟨.statement, "", .yes, .no, "(1) a court action or other proceeding;", [], (.fact "(1) a court action or other proceeding;"), .nonoperative, 63852⟩,
  -- (2) notification to the applicant’s or client’s own insurance company;
  ⟨.statement, "", .yes, .no, "(2) notification to the applicant’s or client’s own insurance company;", [], (.fact "(2) notification to the applicant’s or client’s own insurance company;"), .nonoperative, 63853⟩,
  -- and/or (3) notification to any third party that may be liable.
  ⟨.permission, "and/or (3) notification to any third party", (.fact "that"), .no, "be liable", [], (.fact "be liable"), .review, 63854⟩,
  -- (B) It is the responsibility of the applicant or client to provide the details of a claim for any member of the filing unit.
  ⟨.statement, "", .yes, .no, "(B) It is the responsibility of the applicant or client to provide the details of a claim for any member of the filing unit.", [], (.fact "(B) It is the responsibility of the applicant or client to provide the details of a claim for any member of the filing unit."), .nonoperative, 63855⟩,
  -- The information required includes, but is not limited to, the following:
  ⟨.inclusion, "The information required", .yes, .no, "but is not limited to, the following", [], (.fact "but is not limited to, the following"), .review, 63856⟩,
  -- (1) name and address of the applicant or client;
  ⟨.statement, "", .yes, .no, "(1) name and address of the applicant or client;", [], (.fact "(1) name and address of the applicant or client;"), .nonoperative, 63857⟩,
  -- (2) date and place of the accident, injury, or illness;
  ⟨.statement, "", .yes, .no, "(2) date and place of the accident, injury, or illness;", [], (.fact "(2) date and place of the accident, injury, or illness;"), .nonoperative, 63858⟩,
  -- (3) type of case (i.e., industrial accident, personal injury, etc.);
  ⟨.statement, "", .yes, .no, "(3) type of case (i.e., industrial accident, personal injury, etc.);", [], (.fact "(3) type of case (i.e., industrial accident, personal injury, etc.);"), .nonoperative, 63859⟩,
  -- (4) explanation of the circumstances surrounding the accident, injury, or illness and the status of the case;
  ⟨.statement, "", .yes, .no, "(4) explanation of the circumstances surrounding the accident, injury, or illness and the status of the case;", [], (.fact "(4) explanation of the circumstances surrounding the accident, injury, or illness and the status of the case;"), .nonoperative, 63860⟩,
  -- (5) name and address of the applicant’s or client’s attorney;
  ⟨.statement, "", .yes, .no, "(5) name and address of the applicant’s or client’s attorney;", [], (.fact "(5) name and address of the applicant’s or client’s attorney;"), .nonoperative, 63861⟩,
  -- (6) name and address of all insurance companies involved including Personal Injury Protection (PIP) carriers, and the name of the insured individual;
  ⟨.statement, "", .yes, .no, "(6) name and address of all insurance companies involved including Personal Injury Protection (PIP) carriers, and the name of the insured individual;", [], (.fact "(6) name and address of all insurance companies involved including Personal Injury Protection (PIP) carriers, and the name of the insured individual;"), .nonoperative, 63862⟩,
  -- (7) a copy of the applicant’s or client’s automobile insurance Coverage Selection Page (if involved in an automobile accident);
  ⟨.statement, "", .yes, .no, "(7) a copy of the applicant’s or client’s automobile insurance Coverage Selection Page (if involved in an automobile accident);", [], (.fact "(7) a copy of the applicant’s or client’s automobile insurance Coverage Selection Page (if involved in an automobile accident);"), .nonoperative, 63863⟩,
  -- (8) a copy of any other type of insurance that the applicant or client owns that may be applicable;
  ⟨.permission, "a copy of any other type of insurance", (.fact "that the applicant or client owns that"), .no, "be applicable", [], (.fact "be applicable"), .review, 63864⟩,
  -- (9) a copy of any complaints and/or other legal documents filed by the applicant or client or on his or her behalf or on behalf of any member of the filing unit;
  ⟨.statement, "", .yes, .no, "(9) a copy of any complaints and/or other legal documents filed by the applicant or client or on his or her behalf or on behalf of any member of the filing unit;", [], (.fact "(9) a copy of any complaints and/or other legal documents filed by the applicant or client or on his or her behalf or on behalf of any member of the filing unit;"), .nonoperative, 63865⟩,
  -- and (10) a copy of the police report (if applicable).
  ⟨.statement, "", .yes, .no, "and (10) a copy of the police report (if applicable).", [], (.fact "and (10) a copy of the police report (if applicable)."), .nonoperative, 63866⟩,
  -- Upon any partial or final settlement of the case, the applicant or client who signed the original assignment or his or her attorney or authorized representative (if the applicant or client has one) is required to provide the Department with information on the amount of the settlement and the details surrounding it.
  ⟨.duty, "the applicant or client", (.both (.fact "Upon any partial or final settlement of the case") (.both (.fact "if the applicant or client has one)") (.fact "who signed the original assignment or his or her attorney or authorized representative ("))), .no, "provide the Department with information on the amount of the settlement and the details surrounding it", [], (.fact "provide the Department with information on the amount of the settlement and the details surrounding it"), .review, 63867⟩,
  -- Failure to comply with any of these provisions is grounds for denial, closing, and/or referral to the Bureau of Special Investigations.
  ⟨.statement, "", .yes, .no, "Failure to comply with any of these provisions is grounds for denial, closing, and/or referral to the Bureau of Special Investigations.", [], (.fact "Failure to comply with any of these provisions is grounds for denial, closing, and/or referral to the Bureau of Special Investigations."), .nonoperative, 63868⟩,
  -- Workers may not compute the amount of a lien, but must make a referral to the Department’s authorized agent for computing the amount of a lien.
  ⟨.ban, "Workers", .yes, .no, "compute the amount of a lien, but must make a referral to the Department’s authorized agent for computing the amount of a lien", [], (.fact "compute the amount of a lien, but must make a referral to the Department’s authorized agent for computing the amount of a lien"), .review, 63869⟩,
  -- REGULATORY AUTHORITY 106 CMR 702.000: M.G.L. c. 18.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 106 CMR 702.000: M.G.L. c. 18.", [], (.fact "REGULATORY AUTHORITY 106 CMR 702.000: M.G.L. c. 18."), .nonoperative, 63870⟩
]
def art5043 : Article := ⟨5043,"106 CMR 702.800",art5043p0⟩

-- 106 CMR 703.010 https://www.mass.gov/regulations/106-CMR-70300-transitional-cash-assistance-program-nonfinancial-eligibility
def art5044p0 : Array Rule := #[
  -- In order to receive EAEDC, an applicant or client must meet all of the applicable eligibility requirements.
  ⟨.duty, "In order to receive EAEDC, an applicant or client", .yes, .no, "meet all of the applicable eligibility requirements", [], (.fact "meet all of the applicable eligibility requirements"), .draft, 63871⟩,
  -- These requirements are both nonfinancial or financial.
  ⟨.statement, "", .yes, .no, "These requirements are both nonfinancial or financial.", [], (.fact "These requirements are both nonfinancial or financial."), .nonoperative, 63872⟩,
  -- The nonfinancial requirements for EAEDC eligibility are:
  ⟨.statement, "", .yes, .no, "The nonfinancial requirements for EAEDC eligibility are:", [], (.fact "The nonfinancial requirements for EAEDC eligibility are:"), .nonoperative, 63873⟩,
  -- (A) 106 CMR 703.600: Elderly - 65 Years of Age or Older;
  ⟨.statement, "", .yes, .no, "(A) 106 CMR 703.600: Elderly - 65 Years of Age or Older;", [], (.fact "(A) 106 CMR 703.600: Elderly - 65 Years of Age or Older;"), .nonoperative, 63874⟩,
  -- (B) 106 CMR 703.191: Disabled; (C) 106 CMR 703.610: Participant in a Massachusetts Rehabilitation Commission Program;
  ⟨.statement, "", .yes, .no, "(B) 106 CMR 703.191: Disabled; (C) 106 CMR 703.610: Participant in a Massachusetts Rehabilitation Commission Program;", [], (.fact "(B) 106 CMR 703.191: Disabled; (C) 106 CMR 703.610: Participant in a Massachusetts Rehabilitation Commission Program;"), .nonoperative, 63875⟩,
  -- (D) 106 CMR 703.620: Caring for the Disabled;
  ⟨.statement, "", .yes, .no, "(D) 106 CMR 703.620: Caring for the Disabled;", [], (.fact "(D) 106 CMR 703.620: Caring for the Disabled;"), .nonoperative, 63876⟩,
  -- (E) 106 CMR 703.700: Caretaker Family;
  ⟨.statement, "", .yes, .no, "(E) 106 CMR 703.700: Caretaker Family;", [], (.fact "(E) 106 CMR 703.700: Caretaker Family;"), .nonoperative, 63877⟩,
  -- (G) 106 CMR 703.800: Age, Identity, Resident, Place of Residence, Temporary Absence, and Disqualifying Absences;
  ⟨.statement, "", .yes, .no, "(G) 106 CMR 703.800: Age, Identity, Resident, Place of Residence, Temporary Absence, and Disqualifying Absences;", [], (.fact "(G) 106 CMR 703.800: Age, Identity, Resident, Place of Residence, Temporary Absence, and Disqualifying Absences;"), .nonoperative, 63878⟩,
  -- (H) 106 CMR 703.400: Citizens, Noncitizens and Canadian-born Indians;
  ⟨.statement, "", .yes, .no, "(H) 106 CMR 703.400: Citizens, Noncitizens and Canadian-born Indians;", [], (.fact "(H) 106 CMR 703.400: Citizens, Noncitizens and Canadian-born Indians;"), .nonoperative, 63879⟩,
  -- and (I) 106 CMR 701.230: Social Security Number (SSN).
  ⟨.statement, "", .yes, .no, "and (I) 106 CMR 701.230: Social Security Number (SSN).", [], (.fact "and (I) 106 CMR 701.230: Social Security Number (SSN)."), .nonoperative, 63880⟩,
  -- 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE
  ⟨.statement, "", .yes, .no, "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE", [], (.fact "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE"), .nonoperative, 63881⟩
]
def art5044 : Article := ⟨5044,"106 CMR 703.010",art5044p0⟩

-- 106 CMR 703.100 https://www.mass.gov/regulations/106-CMR-70300-transitional-cash-assistance-program-nonfinancial-eligibility
def art5045p0 : Array Rule := #[
  -- (A) Requirements. (1) An assistance unit is exempt from the TAFDC time-limited benefits restrictions found at 106 CMR 703.120, if the grantee:
  ⟨.exceptionRule, "Requirements. (1) An assistance unit", (.fact "if the grantee"), .no, "the TAFDC time-limited benefits restrictions found at 106 CMR 703.120", [], (.fact "the TAFDC time-limited benefits restrictions found at 106 CMR 703.120"), .review, 63882⟩,
  -- (a) is disabled as defined in 106 CMR 703.190.
  ⟨.definition, "is disabled", .yes, .no, "106 CMR 703.190", [], (.fact "106 CMR 703.190"), .review, 63883⟩,
  -- A client who requests an exemption under this clause shall, as a condition of continued eligibility, apply for Social Security Disability benefits (RSDI/SSI) and, if requested by the Department, appeal a denial of Social Security Disability benefits at the Social Security Administration as specified in 106 CMR 703.190.
  ⟨.duty, "A client", (.both (.fact "if requested by the Department, appeal a denial of Social Security Disability benefits at the Social Security Administration as specified in 106 CMR 703.190") (.fact "who requests an exemption under this clause")), .no, "as a condition of continued eligibility, apply for Social Security Disability benefits (RSDI/SSI) and", [], (.fact "as a condition of continued eligibility, apply for Social Security Disability benefits (RSDI/SSI) and"), .review, 63884⟩,
  -- Clients who do not comply with the Department’s request to apply for Social Security Disability benefits or appeal a decision shall not be granted a work exemption under this clause;
  ⟨.ban, "Clients", (.fact "who do not comply with the Department’s request to apply for Social Security Disability benefits or appeal a decision"), .no, "be granted a work exemption under this clause", [], (.fact "be granted a work exemption under this clause"), .review, 63885⟩,
  -- (b) is essential to the care of one of the following disabled persons living in the home: 1. a child;
  ⟨.statement, "", .yes, .no, "(b) is essential to the care of one of the following disabled persons living in the home: 1. a child;", [], (.fact "(b) is essential to the care of one of the following disabled persons living in the home: 1. a child;"), .nonoperative, 63886⟩,
  -- 2. the grantee's spouse; or 3. the child's other parent.
  ⟨.statement, "", .yes, .no, "2. the grantee's spouse; or 3. the child's other parent.", [], (.fact "2. the grantee's spouse; or 3. the child's other parent."), .nonoperative, 63887⟩,
  -- A client who requests this exemption shall either apply for Social Security Disability benefits on behalf of the disabled child or spouse or the disabled spouse or child’s other parent must apply for benefits on his or her own behalf.
  ⟨.duty, "A client", (.fact "who requests this exemption"), .no, "either apply for Social Security Disability benefits on behalf of the disabled child or spouse or the disabled spouse or child’s other parent must apply for benefits on his or her own behalf", [], (.fact "either apply for Social Security Disability benefits on behalf of the disabled child or spouse or the disabled spouse or child’s other parent must apply for benefits on his or her own behalf"), .review, 63888⟩,
  -- Verification of such required Social Security Disability benefits applications must be provided. rd
  ⟨.duty, "Verification of such required Social Security Disability benefits applications", .yes, .no, "be provided. rd", [], (.fact "be provided. rd"), .review, 63889⟩,
  -- (c) is in their 33 week or later of pregnancy or in their third trimester of pregnancy who have submitted documentation signed by a primary care provider or an obstetrician, gynecologist, nurse-midwife or family practitioner that the client has a pregnancy-related medical condition that prevents the client from working;
  ⟨.statement, "", .yes, .no, "(c) is in their 33 week or later of pregnancy or in their third trimester of pregnancy who have submitted documentation signed by a primary care provider or an obstetrician, gynecologist, nurse-midwife or family practitioner that the client has a pregnancy-related medical condition that prevents the client from working;", [], (.fact "(c) is in their 33 week or later of pregnancy or in their third trimester of pregnancy who have submitted documentation signed by a primary care provider or an obstetrician, gynecologist, nurse-midwife or family practitioner that the client has a pregnancy-related medical condition that prevents the client from working;"), .nonoperative, 63890⟩,
  -- (d) has a child living in the home younger than two years of age and in the assistance unit or is not in the assistance unit in accordance with 106 CMR 704.305(A)(5)(a), (b), and (c) because the child: 1. receives SSI;
  ⟨.statement, "", .yes, .no, "(d) has a child living in the home younger than two years of age and in the assistance unit or is not in the assistance unit in accordance with 106 CMR 704.305(A)(5)(a), (b), and (c) because the child: 1. receives SSI;", [], (.fact "(d) has a child living in the home younger than two years of age and in the assistance unit or is not in the assistance unit in accordance with 106 CMR 704.305(A)(5)(a), (b), and (c) because the child: 1. receives SSI;"), .nonoperative, 63891⟩,
  -- 2. receives state and/or federal foster care maintenance payments;
  ⟨.statement, "", .yes, .no, "2. receives state and/or federal foster care maintenance payments;", [], (.fact "2. receives state and/or federal foster care maintenance payments;"), .nonoperative, 63892⟩,
  -- or 3. receives state and/or federal adoption assistance;
  ⟨.statement, "", .yes, .no, "or 3. receives state and/or federal adoption assistance;", [], (.fact "or 3. receives state and/or federal adoption assistance;"), .nonoperative, 63893⟩,
  -- A grantee may not claim this exemption for a teen parent's dependent child if that child's parent is living in the home.
  ⟨.ban, "A grantee", (.fact "if that child's parent is living in the home"), .no, "claim this exemption for a teen parent's dependent child", [], (.fact "claim this exemption for a teen parent's dependent child"), .draft, 63894⟩,
  -- (e) has a child living in the home under the age of three months and not included in the assistance unit;
  ⟨.statement, "", .yes, .no, "(e) has a child living in the home under the age of three months and not included in the assistance unit;", [], (.fact "(e) has a child living in the home under the age of three months and not included in the assistance unit;"), .nonoperative, 63895⟩,
  -- (f) is a teen parent younger than 20 years old who is meeting the living arrangement requirements found at 106 CMR 703.180 and attending school, not beyond high school, full time;
  ⟨.statement, "", .yes, .no, "(f) is a teen parent younger than 20 years old who is meeting the living arrangement requirements found at 106 CMR 703.180 and attending school, not beyond high school, full time;", [], (.fact "(f) is a teen parent younger than 20 years old who is meeting the living arrangement requirements found at 106 CMR 703.180 and attending school, not beyond high school, full time;"), .nonoperative, 63896⟩,
  -- or a combination of a full-time HiSET program and participation in an approved training or employment-related activity for a total of 20 hours per week;
  ⟨.statement, "", .yes, .no, "or a combination of a full-time HiSET program and participation in an approved training or employment-related activity for a total of 20 hours per week;", [], (.fact "or a combination of a full-time HiSET program and participation in an approved training or employment-related activity for a total of 20 hours per week;"), .nonoperative, 63897⟩,
  -- or if living in a teen structured living program, meeting the requirements found at 106 CMR 703.183;
  ⟨.statement, "", .yes, .no, "or if living in a teen structured living program, meeting the requirements found at 106 CMR 703.183;", [], (.fact "or if living in a teen structured living program, meeting the requirements found at 106 CMR 703.183;"), .nonoperative, 63898⟩,
  -- (g) is an ineligible grantee, except that an ineligible grantee who has a legal obligation to support his or her dependent children in the assistance unit shall not be exempt unless he or she meets one of the exemptions specified in 106 CMR 703.100(A)(1)(a) through
  ⟨.ban, "is an ineligible grantee", .yes, (.either (.fact "except that an ineligible grantee who has a legal obligation to support his or her dependent children in the assistance unit") (.fact "unless he or she meets one of the exemptions specified in 106 CMR 703.100(A)(1)(a) through")), "be exempt", [], (.fact "be exempt"), .review, 63899⟩,
  -- (f) or (h); or he or she cannot work for pay due to his or her alien status;
  ⟨.ban, "or (h); or he or she", .yes, .no, "work for pay due to his or her alien status", [], (.fact "work for pay due to his or her alien status"), .review, 63900⟩,
  -- or (h) is 66 years of age or older or a grantee between 60 and 66 years of age, who is the primary caregiver for the child and retired prior to applying for TAFDC benefits [Note: 106 CMR 703.100(A)(1)(h) was formerly found at 106 CMR 203.100(A)(1)(h)].
  ⟨.statement, "", .yes, .no, "or (h) is 66 years of age or older or a grantee between 60 and 66 years of age, who is the primary caregiver for the child and retired prior to applying for TAFDC benefits [Note: 106 CMR 703.100(A)(1)(h) was formerly found at 106 CMR 203.100(A)(1)(h)].", [], (.fact "or (h) is 66 years of age or older or a grantee between 60 and 66 years of age, who is the primary caregiver for the child and retired prior to applying for TAFDC benefits [Note: 106 CMR 703.100(A)(1)(h) was formerly found at 106 CMR 203.100(A)(1)(h)]."), .nonoperative, 63901⟩,
  -- (2) In a two-parent household, both grantees must meet one of the exemptions found at 106 CMR 703.100(A)(1)(a) through (f) or (h) for the assistance unit to be exempt from specified in 106 CMR 704.415: TAFDC Table of Need Standards - Nonexempt Assistance Units;
  ⟨.duty, "In a two-parent household, both grantees", .yes, .no, "meet one of the exemptions found at 106 CMR 703.100(A)(1)(a) through (f) or (h) for the assistance unit to be exempt from specified in 106 CMR 704.415: TAFDC Table of Need Standards - Nonexempt Assistance Units", [], (.fact "meet one of the exemptions found at 106 CMR 703.100(A)(1)(a) through (f) or (h) for the assistance unit to be exempt from specified in 106 CMR 704.415: TAFDC Table of Need Standards - Nonexempt Assistance Units"), .review, 63902⟩,
  -- (3) In a two-parent family, only one parent may claim an exemption at 106 CMR 703.100(A)(1)(b), (d), or (e).
  ⟨.permission, "In a two-parent family, only one parent", .yes, .no, "claim an exemption at 106 CMR 703.100(A)(1)(b), (d), or (e)", [], (.fact "claim an exemption at 106 CMR 703.100(A)(1)(b), (d), or (e)"), .review, 63903⟩,
  -- In addition, in a two-parent family, if one parent claims the exemption at:
  ⟨.statement, "", .yes, .no, "In addition, in a two-parent family, if one parent claims the exemption at:", [], (.fact "In addition, in a two-parent family, if one parent claims the exemption at:"), .nonoperative, 63904⟩,
  -- (a) 106 CMR 703.100(A)(1)(a) as a disabled grantee, the other parent may not claim an exemption at 106 CMR 703.100(A)(1)(b), (d), or (e) unless there is medical documentation that the disabled grantee is unable to provide care for the person listed in 106 CMR 703.100(A)(1)(b), (d), or (e);
  ⟨.ban, "106 CMR 703.100(A)(1)(a) as a disabled grantee, the other parent", .yes, (.fact "unless there is medical documentation that the disabled grantee is unable to provide care for the person listed in 106 CMR 703.100(A)(1)(b), (d), or (e)"), "claim an exemption at 106 CMR 703.100(A)(1)(b), (d), or (e)", [], (.fact "claim an exemption at 106 CMR 703.100(A)(1)(b), (d), or (e)"), .review, 63905⟩
]
def art5045p1 : Array Rule := #[
  -- and/or 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE
  ⟨.statement, "", .yes, .no, "and/or 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE", [], (.fact "and/or 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE"), .nonoperative, 63906⟩,
  -- (b) 106 CMR 703.100(A)(1)(c) as a pregnant woman, the other parent may not claim an exemption at 106 CMR 703.100(A)(1)(b), (d), or (e) unless there is medical documentation that the pregnant woman is unable to provide care for the person listed in 106 CMR 703.100(A)(1)(b), (d), or (e).
  ⟨.ban, "106 CMR 703.100(A)(1)(c) as a pregnant woman, the other parent", .yes, (.fact "unless there is medical documentation that the pregnant woman is unable to provide care for the person listed in 106 CMR 703.100(A)(1)(b), (d), or (e)"), "claim an exemption at 106 CMR 703.100(A)(1)(b), (d), or (e)", [], (.fact "claim an exemption at 106 CMR 703.100(A)(1)(b), (d), or (e)"), .review, 63907⟩,
  -- (4) An exempt grantee remains exempt until the grantee no longer meets the criteria for an exemption.
  ⟨.statement, "", .yes, .no, "(4) An exempt grantee remains exempt until the grantee no longer meets the criteria for an exemption.", [], (.fact "(4) An exempt grantee remains exempt until the grantee no longer meets the criteria for an exemption."), .nonoperative, 63908⟩,
  -- A grantee must inform the Department as soon as his or her circumstances change in a way that may affect his or her exemption status.
  ⟨.duty, "A grantee", .yes, .no, "inform the Department as soon as his or her circumstances change in a way that may affect his or her exemption status", [], (.fact "inform the Department as soon as his or her circumstances change in a way that may affect his or her exemption status"), .review, 63909⟩,
  -- (5) A nonexempt grantee may appeal a nonexempt status determination.
  ⟨.permission, "A nonexempt grantee", .yes, .no, "appeal a nonexempt status determination", [], (.fact "appeal a nonexempt status determination"), .draft, 63910⟩,
  -- However, if the grantee’s nonexempt status is upheld at the fair hearing, the period during which the appeal decision was reached is included in the calculation of the 24-month maximum period of eligibility specified in 106 CMR 703.120.
  ⟨.statement, "", .yes, .no, "However, if the grantee’s nonexempt status is upheld at the fair hearing, the period during which the appeal decision was reached is included in the calculation of the 24-month maximum period of eligibility specified in 106 CMR 703.120.", [], (.fact "However, if the grantee’s nonexempt status is upheld at the fair hearing, the period during which the appeal decision was reached is included in the calculation of the 24-month maximum period of eligibility specified in 106 CMR 703.120."), .nonoperative, 63911⟩,
  -- (6) In the event that a grantee claims an exemption but is determined to be nonexempt as a result of the verification process, the period during which the verification process was being completed shall be included in the calculation of the 24-month maximum period of eligibility as specified in 106 CMR 703.200.
  ⟨.duty, "the period during", (.both (.fact "In the event that a grantee claims an exemption but is determined to be nonexempt as a result of the verification process") (.fact "which the verification process was being completed")), .no, "be included in the calculation of the 24-month maximum period of eligibility as specified in 106 CMR 703.200", [], (.fact "be included in the calculation of the 24-month maximum period of eligibility as specified in 106 CMR 703.200"), .review, 63912⟩,
  -- (7) If a grantee claims an exemption but is determined to be nonexempt as a result of the verification process, the period during which the verification process was being completed is included in the calculation of the 24-month maximum period of eligibility specified in 106 CMR 703.120.
  ⟨.statement, "", .yes, .no, "(7) If a grantee claims an exemption but is determined to be nonexempt as a result of the verification process, the period during which the verification process was being completed is included in the calculation of the 24-month maximum period of eligibility specified in 106 CMR 703.120.", [], (.fact "(7) If a grantee claims an exemption but is determined to be nonexempt as a result of the verification process, the period during which the verification process was being completed is included in the calculation of the 24-month maximum period of eligibility specified in 106 CMR 703.120."), .nonoperative, 63913⟩,
  -- (B) Verifications. A grantee who claims an exemption under 106 CMR 703.100(A)(1) must provide the appropriate verification.
  ⟨.duty, "Verifications. A grantee", (.fact "who claims an exemption under 106 CMR 703.100(A)(1)"), .no, "provide the appropriate verification", [], (.fact "provide the appropriate verification"), .review, 63914⟩,
  -- (1) A disabled grantee must provide verifications specified in 106 CMR 703.190 for the TAFDC Disability Exemption Process.
  ⟨.duty, "A disabled grantee", .yes, .no, "provide verifications specified in 106 CMR 703.190 for the TAFDC Disability Exemption Process", [], (.fact "provide verifications specified in 106 CMR 703.190 for the TAFDC Disability Exemption Process"), .review, 63915⟩,
  -- (2) A grantee who claims an exemption under 106 CMR 703.100(A)(1)(b)1. must show that he or she cannot look for, obtain or keep full-time employment because the child’s disabilities make the grantee essential to the care of the child.
  ⟨.duty, "A grantee", (.fact "who claims an exemption under 106 CMR 703.100(A)(1)(b)1"), .no, "show that he or she cannot look for, obtain or keep full-time employment because the child’s disabilities make the grantee essential to the care of the child", [], (.fact "show that he or she cannot look for, obtain or keep full-time employment because the child’s disabilities make the grantee essential to the care of the child"), .review, 63916⟩,
  -- The following verifications must be provided to the Department:
  ⟨.duty, "The following verifications", .yes, .no, "be provided to the Department", [], (.fact "be provided to the Department"), .review, 63917⟩,
  -- (a) verification that the disabled child receives Supplemental Security Income (SSI);
  ⟨.statement, "", .yes, .no, "(a) verification that the disabled child receives Supplemental Security Income (SSI);", [], (.fact "(a) verification that the disabled child receives Supplemental Security Income (SSI);"), .nonoperative, 63918⟩,
  -- or written verification of the disability from the disabled child’s competent medical authority as defined in 106 CMR 701.600: Definition of Terms.
  ⟨.definition, "or written verification of the disability from the disabled child’s competent medical authority", .yes, .no, "106 CMR 701.600: Definition of Terms", [], (.fact "106 CMR 701.600: Definition of Terms"), .review, 63919⟩,
  -- This verification must be on a form prescribed by the Department;
  ⟨.duty, "This verification", .yes, .no, "be on a form prescribed by the Department", [], (.fact "be on a form prescribed by the Department"), .review, 63920⟩,
  -- (b) On the form referrenced in 106 CMR 703.100(B)(2)(a), a statement specifying the severity of the child’s disability and the extent of the care the disabled child requires;
  ⟨.statement, "", .yes, .no, "(b) On the form referrenced in 106 CMR 703.100(B)(2)(a), a statement specifying the severity of the child’s disability and the extent of the care the disabled child requires;", [], (.fact "(b) On the form referrenced in 106 CMR 703.100(B)(2)(a), a statement specifying the severity of the child’s disability and the extent of the care the disabled child requires;"), .nonoperative, 63921⟩,
  -- and (c) If the child attends school full time, or is otherwise out of the home, documentation that the child has disability-related needs during the day and/or night, which require care that prevents the grantee from looking for, obtaining or keeping full-time employment.
  ⟨.statement, "", .yes, .no, "and (c) If the child attends school full time, or is otherwise out of the home, documentation that the child has disability-related needs during the day and/or night, which require care that prevents the grantee from looking for, obtaining or keeping full-time employment.", [], (.fact "and (c) If the child attends school full time, or is otherwise out of the home, documentation that the child has disability-related needs during the day and/or night, which require care that prevents the grantee from looking for, obtaining or keeping full-time employment."), .nonoperative, 63922⟩,
  -- Documentation may be provided on the form referenced in 106 CMR 703.100(B)(2)(a), or by a statement from the grantee, that is supported by another document or third party source.
  ⟨.permission, "Documentation", .yes, .no, "be provided on the form referenced in 106 CMR 703.100(B)(2)(a), or by a statement from the grantee, that is supported by another document or third party source", [], (.fact "be provided on the form referenced in 106 CMR 703.100(B)(2)(a), or by a statement from the grantee, that is supported by another document or third party source"), .review, 63923⟩,
  -- (3) A grantee who claims to be essential to the care of one of the persons listed in 106 CMR 703.100(A)(1)(b) must provide:
  ⟨.duty, "A grantee", (.fact "who claims to be essential to the care of one of the persons listed in 106 CMR 703.100(A)(1)(b)"), .no, "provide", [], (.fact "provide"), .review, 63924⟩,
  -- (a) verification that the disabled person: 1. receives SSI for disability, or Social Security for disability;
  ⟨.statement, "", .yes, .no, "(a) verification that the disabled person: 1. receives SSI for disability, or Social Security for disability;", [], (.fact "(a) verification that the disabled person: 1. receives SSI for disability, or Social Security for disability;"), .nonoperative, 63925⟩,
  -- 2. receives TAFDC and meets the requirements for the Disability Exemption Process as specified in 106 CMR 703.190;
  ⟨.statement, "", .yes, .no, "2. receives TAFDC and meets the requirements for the Disability Exemption Process as specified in 106 CMR 703.190;", [], (.fact "2. receives TAFDC and meets the requirements for the Disability Exemption Process as specified in 106 CMR 703.190;"), .nonoperative, 63926⟩,
  -- or 3. if not receiving TAFDC, has written verification of the disability on a form prescribed by the Department completed by a competent medical authority as defined in 106 CMR 701.600: Definition of Terms;
  ⟨.statement, "", .yes, .no, "or 3. if not receiving TAFDC, has written verification of the disability on a form prescribed by the Department completed by a competent medical authority as defined in 106 CMR 701.600: Definition of Terms;", [], (.fact "or 3. if not receiving TAFDC, has written verification of the disability on a form prescribed by the Department completed by a competent medical authority as defined in 106 CMR 701.600: Definition of Terms;"), .nonoperative, 63927⟩,
  -- and (b) written documentation on a form prescribed by the Department completed by a competent medical authority as defined in 106 CMR 701.600: Definition of Terms that specifies the severity of the disability, the reason the grantee is essential to the care of the disabled person, and that the grantee cannot be employed because he or she must be in the home to care for the disabled person.
  ⟨.ban, "and (b) written documentation on a form prescribed by the Department completed by a competent medical authority as defined in 106 CMR 701.600: Definition of Terms", (.fact "that specifies the severity of the disability, the reason the grantee is essential to the care of the disabled person, and that the grantee"), .no, "be employed because he or she must be in the home to care for the disabled person", [], (.fact "be employed because he or she must be in the home to care for the disabled person"), .review, 63928⟩,
  -- (4) A teen parent younger that 20 years of age who is claiming an exemption must provide verification that he or she meets the requirements of 106 CMR 703.180.
  ⟨.duty, "A teen parent younger", (.fact "that 20 years of age who is claiming an exemption"), .no, "provide verification that he or she meets the requirements of 106 CMR 703.180", [], (.fact "provide verification that he or she meets the requirements of 106 CMR 703.180"), .review, 63929⟩
]
def art5045p2 : Array Rule := #[
  -- 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE
  ⟨.statement, "", .yes, .no, "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE", [], (.fact "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE"), .nonoperative, 63930⟩,
  -- (5) An ineligible grantee who has a legal obligation to support his or her dependent children in the assistance unit must provide either the applicable verifications specified in 106 CMR 703.100(B)(1) through (4) or the verification specified in 106 CMR 703.430, if unable to work for pay due to noncitizen status.
  ⟨.duty, "An ineligible grantee", (.both (.fact "if unable to work for pay due to noncitizen status") (.fact "who has a legal obligation to support his or her dependent children in the assistance unit")), .no, "provide either the applicable verifications specified in 106 CMR 703.100(B)(1) through (4) or the verification specified in 106 CMR 703.430", [], (.fact "provide either the applicable verifications specified in 106 CMR 703.100(B)(1) through (4) or the verification specified in 106 CMR 703.430"), .review, 63931⟩,
  -- (6) Verification of pregnancy shall be in accordance with 106 CMR 703.210.
  ⟨.duty, "Verification of pregnancy", .yes, .no, "be in accordance with 106 CMR 703.210", [], (.fact "be in accordance with 106 CMR 703.210"), .review, 63932⟩,
  -- (7) Verification that a grantee is 66 years of age or older or between 60 and 66 years of age shall be in accordance with 106 CMR 703.220(B).
  ⟨.duty, "Verification", (.fact "that a grantee is 66 years of age or older or between 60 and 66 years of age"), .no, "be in accordance with 106 CMR 703.220(B)", [], (.fact "be in accordance with 106 CMR 703.220(B)"), .review, 63933⟩
]
def art5045 : Article := ⟨5045,"106 CMR 703.100",(art5045p0 ++ (art5045p1 ++ art5045p2))⟩

-- 106 CMR 703.110 https://www.mass.gov/regulations/106-CMR-70300-transitional-cash-assistance-program-nonfinancial-eligibility
def art5046p0 : Array Rule := #[
  -- (A) Definition of Domestic Violence.
  ⟨.statement, "", .yes, .no, "(A) Definition of Domestic Violence.", [], (.fact "(A) Definition of Domestic Violence."), .nonoperative, 63934⟩,
  -- The following acts by a current or former intimate partner, spouse, relative, or household member shall be considered domestic violence:
  ⟨.construction, "The following acts by a current or former intimate partner, spouse, relative, or household member", .yes, .no, "be considered domestic violence", [], (.fact "be considered domestic violence"), .review, 63935⟩,
  -- (1) physical acts that resulted in, or threatened to result in, physical injury;
  ⟨.statement, "", .yes, .no, "(1) physical acts that resulted in, or threatened to result in, physical injury;", [], (.fact "(1) physical acts that resulted in, or threatened to result in, physical injury;"), .nonoperative, 63936⟩,
  -- (2) sexual abuse; (3) sexual activity involving a dependent child;
  ⟨.statement, "", .yes, .no, "(2) sexual abuse; (3) sexual activity involving a dependent child;", [], (.fact "(2) sexual abuse; (3) sexual activity involving a dependent child;"), .nonoperative, 63937⟩,
  -- (4) being forced to engage in nonconsensual sexual acts or activities;
  ⟨.statement, "", .yes, .no, "(4) being forced to engage in nonconsensual sexual acts or activities;", [], (.fact "(4) being forced to engage in nonconsensual sexual acts or activities;"), .nonoperative, 63938⟩,
  -- (5) threats of, or attempts at, physical or sexual abuse;
  ⟨.statement, "", .yes, .no, "(5) threats of, or attempts at, physical or sexual abuse;", [], (.fact "(5) threats of, or attempts at, physical or sexual abuse;"), .nonoperative, 63939⟩,
  -- (6) mental or emotional abuse which would significantly reduce the victim’s capacity to care for himself or herself or his or her child or significantly reduce his or her capacity to perform essential activities of daily living;
  ⟨.statement, "", .yes, .no, "(6) mental or emotional abuse which would significantly reduce the victim’s capacity to care for himself or herself or his or her child or significantly reduce his or her capacity to perform essential activities of daily living;", [], (.fact "(6) mental or emotional abuse which would significantly reduce the victim’s capacity to care for himself or herself or his or her child or significantly reduce his or her capacity to perform essential activities of daily living;"), .nonoperative, 63940⟩,
  -- (7) neglect or deprivation of medical care;
  ⟨.statement, "", .yes, .no, "(7) neglect or deprivation of medical care;", [], (.fact "(7) neglect or deprivation of medical care;"), .nonoperative, 63941⟩,
  -- or (8) stalking. (B) Requirements.
  ⟨.statement, "", .yes, .no, "or (8) stalking. (B) Requirements.", [], (.fact "or (8) stalking. (B) Requirements."), .nonoperative, 63942⟩,
  -- (1) The Department shall inform all applicants or clients that referrals to community-based programs are available to past and present victims of domestic violence, and that they may be eligible for waivers of certain program requirements due to domestic violence.
  ⟨.duty, "The Department", .yes, .no, "inform all applicants or clients that referrals to community-based programs are available to past and present victims of domestic violence, and that they may be eligible for waivers of certain program requirements due to domestic violence", [], (.fact "inform all applicants or clients that referrals to community-based programs are available to past and present victims of domestic violence, and that they may be eligible for waivers of certain program requirements due to domestic violence"), .review, 63943⟩,
  -- Such notification shall take place at application, at eligibility review and any time the Department receives information indicating that the applicant or client may have a history of domestic violence.
  ⟨.duty, "Such notification", .yes, .no, "take place at application, at eligibility review and any time the Department receives information indicating that the applicant or client may have a history of domestic violence", [], (.fact "take place at application, at eligibility review and any time the Department receives information indicating that the applicant or client may have a history of domestic violence"), .review, 63944⟩,
  -- (2) The Department shall give applicants and clients written information about domestic violence, including how to contact community-based domestic violence programs, and rights regarding confidentiality.
  ⟨.duty, "The Department", .yes, .no, "give applicants and clients written information about domestic violence, including how to contact community-based domestic violence programs, and rights regarding confidentiality", [], (.fact "give applicants and clients written information about domestic violence, including how to contact community-based domestic violence programs, and rights regarding confidentiality"), .review, 63945⟩,
  -- The Department shall also inform applicants and clients that community-based domestic violence programs may be able to help them to request waivers and document the need for waivers.
  ⟨.duty, "The Department", .yes, .no, "also inform applicants and clients that community-based domestic violence programs may be able to help them to request waivers and document the need for waivers", [], (.fact "also inform applicants and clients that community-based domestic violence programs may be able to help them to request waivers and document the need for waivers"), .review, 63946⟩,
  -- (4) An applicant or client may request a good cause waiver of certain TAFDC program requirements due to domestic violence, at any time, including:
  ⟨.permission, "An applicant or client", .yes, .no, "request a good cause waiver of certain TAFDC program requirements due to domestic violence, at any time, including", [], (.fact "request a good cause waiver of certain TAFDC program requirements due to domestic violence, at any time, including"), .review, 63947⟩,
  -- (a) the work program requirement; (b) the 24-month time limit;
  ⟨.statement, "", .yes, .no, "(a) the work program requirement; (b) the 24-month time limit;", [], (.fact "(a) the work program requirement; (b) the 24-month time limit;"), .nonoperative, 63948⟩,
  -- and (c) teen parent school attendance requirements.
  ⟨.statement, "", .yes, .no, "and (c) teen parent school attendance requirements.", [], (.fact "and (c) teen parent school attendance requirements."), .nonoperative, 63949⟩,
  -- Good cause waivers due to domestic violence may be granted on a case by case basis and may be temporary or permanent, as determined by the Department.
  ⟨.permission, "Good cause waivers due to domestic violence", .yes, .no, "be granted on a case by case basis and may be temporary or permanent, as determined by the Department", [], (.fact "be granted on a case by case basis and may be temporary or permanent, as determined by the Department"), .review, 63950⟩,
  -- Temporary waivers shall be granted for not more than six months.
  ⟨.duty, "Temporary waivers", .yes, .no, "be granted for not more than six months", [⟨"not more than six months",.le,6,1,"month"⟩], (.fact "be granted for not more than six months"), .review, 63951⟩,
  -- At the time of the expiration of the waiver, the continued need for the waiver shall be reviewed.
  ⟨.duty, "At the time of the expiration of the waiver, the continued need for the waiver", .yes, .no, "be reviewed", [], (.fact "be reviewed"), .review, 63952⟩,
  -- The applicant or client has the burden of producing evidence to establish good cause due to domestic violence;
  ⟨.statement, "", .yes, .no, "The applicant or client has the burden of producing evidence to establish good cause due to domestic violence;", [], (.fact "The applicant or client has the burden of producing evidence to establish good cause due to domestic violence;"), .nonoperative, 63953⟩,
  -- however, the worker may assist. The applicant or client may need to produce evidence of the ongoing need for a good cause waiver, and may show that he or she is currently participating in a domestic violence program, or has otherwise begun to address the domestic violence issue leading to the waiver.
  ⟨.permission, "however, the worker", .yes, .no, "assist. The applicant or client may need to produce evidence of the ongoing need for a good cause waiver, and may show that he or she is currently participating in a domestic violence program, or has otherwise begun to address the domestic violence issue leading to the waiver", [], (.fact "assist. The applicant or client may need to produce evidence of the ongoing need for a good cause waiver, and may show that he or she is currently participating in a domestic violence program, or has otherwise begun to address the domestic violence issue leading to the waiver"), .review, 63954⟩,
  -- (5) The Department shall decide whether a good cause waiver for domestic violence shall be granted, the type of the waiver, if any, and the length of the waiver.
  ⟨.duty, "The Department", (.fact "if any, and the length of the waiver"), .no, "decide whether a good cause waiver for domestic violence shall be granted, the type of the waiver", [], (.fact "decide whether a good cause waiver for domestic violence shall be granted, the type of the waiver"), .review, 63955⟩,
  -- If a good cause waiver due to domestic violence is granted, the Department may ask the applicant or client speak with a trained domestic violence professional.
  ⟨.permission, "the Department", (.fact "If a good cause waiver due to domestic violence is granted"), .no, "ask the applicant or client speak with a trained domestic violence professional", [], (.fact "ask the applicant or client speak with a trained domestic violence professional"), .review, 63956⟩,
  -- (6) The Department may also reassess any Employment Development Plan (EDP) of an applicant or client who the Department determines cannot meet the EDP due to domestic violence.
  ⟨.permission, "The Department", .yes, .no, "also reassess any Employment Development Plan (EDP) of an applicant or client who the Department determines cannot meet the EDP due to domestic violence", [], (.fact "also reassess any Employment Development Plan (EDP) of an applicant or client who the Department determines cannot meet the EDP due to domestic violence"), .review, 63957⟩
]
def art5046p1 : Array Rule := #[
  -- 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE
  ⟨.statement, "", .yes, .no, "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE", [], (.fact "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE"), .nonoperative, 63958⟩,
  -- (7) A victim of domestic violence may also have good cause for failure to cooperate with child support requirements.
  ⟨.permission, "A victim of domestic violence", .yes, .no, "also have good cause for failure to cooperate with child support requirements", [], (.fact "also have good cause for failure to cooperate with child support requirements"), .draft, 63959⟩,
  -- (See 106 CMR 703.520 through 703.526).
  ⟨.statement, "", .yes, .no, "(See 106 CMR 703.520 through 703.526).", [], (.fact "(See 106 CMR 703.520 through 703.526)."), .nonoperative, 63960⟩,
  -- (C) Basis for Good Cause Due to Domestic Violence.
  ⟨.statement, "", .yes, .no, "(C) Basis for Good Cause Due to Domestic Violence.", [], (.fact "(C) Basis for Good Cause Due to Domestic Violence."), .nonoperative, 63961⟩,
  -- Basis for a good cause waiver due to domestic violence is present in any of the following circumstances:
  ⟨.statement, "", .yes, .no, "Basis for a good cause waiver due to domestic violence is present in any of the following circumstances:", [], (.fact "Basis for a good cause waiver due to domestic violence is present in any of the following circumstances:"), .nonoperative, 63962⟩,
  -- (1) Imposition of the specific requirement may place the applicant or client or his or her child at risk of domestic violence which may result in serious harm or emotional impairment to the applicant or client or his or her child.
  ⟨.permission, "Imposition of the specific requirement", .yes, .no, "place the applicant or client or his or her child at risk of domestic violence which may result in serious harm or emotional impairment to the applicant or client or his or her child", [], (.fact "place the applicant or client or his or her child at risk of domestic violence which may result in serious harm or emotional impairment to the applicant or client or his or her child"), .review, 63963⟩,
  -- A serious emotional impairment is one of such severity that would significantly reduce the applicant’s or client’s capacity to care for himself or herself or significantly reduce his or her capacity to perform essential activities of daily living.
  ⟨.statement, "", .yes, .no, "A serious emotional impairment is one of such severity that would significantly reduce the applicant’s or client’s capacity to care for himself or herself or significantly reduce his or her capacity to perform essential activities of daily living.", [], (.fact "A serious emotional impairment is one of such severity that would significantly reduce the applicant’s or client’s capacity to care for himself or herself or significantly reduce his or her capacity to perform essential activities of daily living."), .nonoperative, 63964⟩,
  -- (2) Compliance with the specific requirement may:
  ⟨.permission, "Compliance with the specific requirement", .yes, .no, "(2) Compliance with the specific requirement may:", [], (.fact "(2) Compliance with the specific requirement may:"), .review, 63965⟩,
  -- (a) make it more difficult for the applicant or client or his or her child to escape domestic violence;
  ⟨.statement, "", .yes, .no, "(a) make it more difficult for the applicant or client or his or her child to escape domestic violence;", [], (.fact "(a) make it more difficult for the applicant or client or his or her child to escape domestic violence;"), .nonoperative, 63966⟩,
  -- or (b) unfairly penalize the applicant or client or his or her child as a current or former victim of domestic violence, or as a person who is at risk of further domestic violence.
  ⟨.statement, "", .yes, .no, "or (b) unfairly penalize the applicant or client or his or her child as a current or former victim of domestic violence, or as a person who is at risk of further domestic violence.", [], (.fact "or (b) unfairly penalize the applicant or client or his or her child as a current or former victim of domestic violence, or as a person who is at risk of further domestic violence."), .nonoperative, 63967⟩,
  -- (D) Verification of Good Cause Due to Domestic Violence.
  ⟨.statement, "", .yes, .no, "(D) Verification of Good Cause Due to Domestic Violence.", [], (.fact "(D) Verification of Good Cause Due to Domestic Violence."), .nonoperative, 63968⟩,
  -- (1) Evidence of the existence of domestic violence alone is not sufficient to show the need for a good cause waiver due to domestic violence.
  ⟨.statement, "", .yes, .no, "(1) Evidence of the existence of domestic violence alone is not sufficient to show the need for a good cause waiver due to domestic violence.", [], (.fact "(1) Evidence of the existence of domestic violence alone is not sufficient to show the need for a good cause waiver due to domestic violence."), .nonoperative, 63969⟩,
  -- The evidence must also meet the criteria specified in 106 CMR 703.110(C).
  ⟨.duty, "The evidence", .yes, .no, "also meet the criteria specified in 106 CMR 703.110(C)", [], (.fact "also meet the criteria specified in 106 CMR 703.110(C)"), .review, 63970⟩,
  -- The Department shall consider any credible evidence that is relevant to the claim of good cause.
  ⟨.duty, "The Department", .yes, .no, "consider any credible evidence that is relevant to the claim of good cause", [], (.fact "consider any credible evidence that is relevant to the claim of good cause"), .draft, 63971⟩,
  -- The Department shall determine what evidence is credible and the weight given to that evidence.
  ⟨.duty, "The Department", .yes, .no, "determine what evidence is credible and the weight given to that evidence", [], (.fact "determine what evidence is credible and the weight given to that evidence"), .review, 63972⟩,
  -- (2) An applicant or client must verify a good cause claim due to domestic violence by providing:
  ⟨.duty, "An applicant or client", .yes, .no, "verify a good cause claim due to domestic violence by providing", [], (.fact "verify a good cause claim due to domestic violence by providing"), .review, 63973⟩,
  -- (a) a signed statement which includes: 1. the basis for the good cause claim as found at 106 CMR 703.110(C);
  ⟨.inclusion, "a signed statement", (.fact "which"), .no, "1. the basis for the good cause claim as found at 106 CMR 703.110(C)", [], (.fact "1. the basis for the good cause claim as found at 106 CMR 703.110(C)"), .review, 63974⟩,
  -- 2. the reason he or she believes imposition of the specific requirement may place him or her or his or her child at risk of domestic violence, which may result in serious harm or emotional impairment or penalize him or her, or make it more difficult for him or her or his or her child to escape domestic violence;
  ⟨.permission, "2. the reason he or she believes imposition of the specific requirement", .yes, .no, "place him or her or his or her child at risk of domestic violence, which may result in serious harm or emotional impairment or penalize him or her, or make it more difficult for him or her or his or her child to escape domestic violence", [], (.fact "place him or her or his or her child at risk of domestic violence, which may result in serious harm or emotional impairment or penalize him or her, or make it more difficult for him or her or his or her child to escape domestic violence"), .review, 63975⟩,
  -- and 3. a description of the relevant incidents including the approximate dates of the incidents;
  ⟨.statement, "", .yes, .no, "and 3. a description of the relevant incidents including the approximate dates of the incidents;", [], (.fact "and 3. a description of the relevant incidents including the approximate dates of the incidents;"), .nonoperative, 63976⟩,
  -- and (b) court, medical, criminal, child protective service, psychological, law enforcement or school records;
  ⟨.statement, "", .yes, .no, "and (b) court, medical, criminal, child protective service, psychological, law enforcement or school records;", [], (.fact "and (b) court, medical, criminal, child protective service, psychological, law enforcement or school records;"), .nonoperative, 63977⟩,
  -- (c) documents showing he or she has an order of protection under M.G.L. c. 209A or has taken other legal steps to end the domestic violence, evidence that he or she has sought safe haven in a domestic violence shelter or similar refuge, documentation of injuries such as medical records or photographs;
  ⟨.statement, "", .yes, .no, "(c) documents showing he or she has an order of protection under M.G.L. c. 209A or has taken other legal steps to end the domestic violence, evidence that he or she has sought safe haven in a domestic violence shelter or similar refuge, documentation of injuries such as medical records or photographs;", [], (.fact "(c) documents showing he or she has an order of protection under M.G.L. c. 209A or has taken other legal steps to end the domestic violence, evidence that he or she has sought safe haven in a domestic violence shelter or similar refuge, documentation of injuries such as medical records or photographs;"), .nonoperative, 63978⟩,
  -- or (d) if the documentation described in 106 CMR 703.110(D)(2)(b) or (c) is unavailable or inconclusive, a sworn statement from the applicant or client and at least one other individual with knowledge of the circumstances which provides with specificity a history of domestic violence, rape or incest and other facts which support his or her good cause claim.
  ⟨.statement, "", .yes, .no, "or (d) if the documentation described in 106 CMR 703.110(D)(2)(b) or (c) is unavailable or inconclusive, a sworn statement from the applicant or client and at least one other individual with knowledge of the circumstances which provides with specificity a history of domestic violence, rape or incest and other facts which support his or her good cause claim.", [], (.fact "or (d) if the documentation described in 106 CMR 703.110(D)(2)(b) or (c) is unavailable or inconclusive, a sworn statement from the applicant or client and at least one other individual with knowledge of the circumstances which provides with specificity a history of domestic violence, rape or incest and other facts which support his or her good cause claim."), .nonoperative, 63979⟩
]
def art5046 : Article := ⟨5046,"106 CMR 703.110",(art5046p0 ++ art5046p1)⟩

-- 106 CMR 703.120 https://www.mass.gov/regulations/106-CMR-70300-transitional-cash-assistance-program-nonfinancial-eligibility
def art5047p0 : Array Rule := #[
  -- (A) A nonexempt grantee, including each grantee in a two-parent family, who is receiving TAFDC or who would be receiving TAFDC but for a TAFDC sanction, may only receive TAFDC for a maximum of a cumulative 24 months in a continuous 60-month period.
  ⟨.permission, "A nonexempt grantee, including each grantee in a two-parent family", (.fact "who is receiving TAFDC or who would be receiving TAFDC but for a TAFDC sanction"), .no, "only receive TAFDC for a maximum of a cumulative 24 months in a continuous 60-month period", [], (.fact "only receive TAFDC for a maximum of a cumulative 24 months in a continuous 60-month period"), .review, 63980⟩,
  -- The ineligibility shall apply to all members of the assistance unit.
  ⟨.construction, "The ineligibility", .yes, .no, "apply to all members of the assistance unit", [], (.fact "apply to all members of the assistance unit"), .review, 63981⟩,
  -- (1) The initial continuous 60-month period begins on the date an assistance unit first becomes eligible for TAFDC.
  ⟨.statement, "", .yes, .no, "(1) The initial continuous 60-month period begins on the date an assistance unit first becomes eligible for TAFDC.", [], (.fact "(1) The initial continuous 60-month period begins on the date an assistance unit first becomes eligible for TAFDC."), .nonoperative, 63982⟩,
  -- The maximum cumulative 24-month period in a continuous 60-month period begins on the date that an exempt grantee becomes nonexempt, or the date a nonexempt grantee first becomes eligible for TAFDC, whichever is later.
  ⟨.statement, "", .yes, .no, "The maximum cumulative 24-month period in a continuous 60-month period begins on the date that an exempt grantee becomes nonexempt, or the date a nonexempt grantee first becomes eligible for TAFDC, whichever is later.", [], (.fact "The maximum cumulative 24-month period in a continuous 60-month period begins on the date that an exempt grantee becomes nonexempt, or the date a nonexempt grantee first becomes eligible for TAFDC, whichever is later."), .nonoperative, 63983⟩,
  -- (2) An assistance unit shall be considered to be receiving TAFDC if it:
  ⟨.construction, "An assistance unit", (.fact "if it"), .no, "be considered to be receiving TAFDC", [], (.fact "be considered to be receiving TAFDC"), .review, 63984⟩,
  -- (a) receives a TAFDC grant; 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE
  ⟨.statement, "", .yes, .no, "(a) receives a TAFDC grant; 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE", [], (.fact "(a) receives a TAFDC grant; 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE"), .nonoperative, 63985⟩,
  -- (b) has a grantee participating in the Full Employment Program or supported work;
  ⟨.statement, "", .yes, .no, "(b) has a grantee participating in the Full Employment Program or supported work;", [], (.fact "(b) has a grantee participating in the Full Employment Program or supported work;"), .nonoperative, 63986⟩,
  -- or (c) receives TAFDC benefits through vendor payments.
  ⟨.statement, "", .yes, .no, "or (c) receives TAFDC benefits through vendor payments.", [], (.fact "or (c) receives TAFDC benefits through vendor payments."), .nonoperative, 63987⟩,
  -- (3) The calculation of a nonexempt grantee’s cumulative 24-month period shall stop when:
  ⟨.duty, "The calculation of a nonexempt grantee’s cumulative 24-month period", (.fact "when"), .no, "stop", [], (.fact "stop"), .review, 63988⟩,
  -- (a) the entire assistance unit is ineligible, including ineligibility as the result of a sanction;
  ⟨.exclusion, "the entire assistance unit", .yes, .no, "including ineligibility as the result of a sanction", [], (.fact "including ineligibility as the result of a sanction"), .review, 63989⟩,
  -- (b) the grantee becomes exempt as specified in 106 CMR 703.100;
  ⟨.statement, "", .yes, .no, "(b) the grantee becomes exempt as specified in 106 CMR 703.100;", [], (.fact "(b) the grantee becomes exempt as specified in 106 CMR 703.100;"), .nonoperative, 63990⟩,
  -- or (c) the assistance unit voluntarily withdraws from TAFDC.
  ⟨.statement, "", .yes, .no, "or (c) the assistance unit voluntarily withdraws from TAFDC.", [], (.fact "or (c) the assistance unit voluntarily withdraws from TAFDC."), .nonoperative, 63991⟩,
  -- The calculation of the cumulative 24-month period resumes when the grantee becomes nonexempt in the same continuous 60-month period.
  ⟨.statement, "", .yes, .no, "The calculation of the cumulative 24-month period resumes when the grantee becomes nonexempt in the same continuous 60-month period.", [], (.fact "The calculation of the cumulative 24-month period resumes when the grantee becomes nonexempt in the same continuous 60-month period."), .nonoperative, 63992⟩,
  -- (4) A nonexempt grantee’s cumulative 24-month period is not stopped when there is a sanction period imposed on a member of the assistance unit, except as specified in 106 CMR 703.120(A)(3)(a).
  ⟨.statement, "", .yes, .no, "(4) A nonexempt grantee’s cumulative 24-month period is not stopped when there is a sanction period imposed on a member of the assistance unit, except as specified in 106 CMR 703.120(A)(3)(a).", [], (.fact "(4) A nonexempt grantee’s cumulative 24-month period is not stopped when there is a sanction period imposed on a member of the assistance unit, except as specified in 106 CMR 703.120(A)(3)(a)."), .nonoperative, 63993⟩,
  -- (5) The calculation of the 60-month period cannot be stopped.
  ⟨.ban, "The calculation of the 60-month period", .yes, .no, "be stopped", [], (.fact "be stopped"), .review, 63994⟩,
  -- (6) If aid to the assistance unit has been terminated because of the end of the cumulative 24- month period, the assistance unit may establish eligibility for TAFDC before the end of the continuous 60-month period if the grantee meets an exemption found at 106 CMR 703.100.
  ⟨.permission, "the assistance unit", (.both (.fact "If aid to the assistance unit has been terminated because of the end of the cumulative 24- month period") (.fact "if the grantee meets an exemption found at 106 CMR 703.100")), .no, "establish eligibility for TAFDC before the end of the continuous 60-month period", [], (.fact "establish eligibility for TAFDC before the end of the continuous 60-month period"), .draft, 63995⟩,
  -- (7) At the end of a continuous 60-month period, a nonexempt grantee may reapply for TAFDC and begin a new cumulative 24-month eligibility period and a new continuous 60- month period.
  ⟨.permission, "At the end of a continuous 60-month period, a nonexempt grantee", .yes, .no, "reapply for TAFDC and begin a new cumulative 24-month eligibility period and a new continuous 60- month period", [], (.fact "reapply for TAFDC and begin a new cumulative 24-month eligibility period and a new continuous 60- month period"), .review, 63996⟩,
  -- (8) In a two-parent household, both parents shall have the same 60-month period.
  ⟨.duty, "In a two-parent household, both parents", .yes, .no, "have the same 60-month period", [], (.fact "have the same 60-month period"), .draft, 63997⟩,
  -- If, because of a prior period of assistance, both parents do not share the same start date of their 60-month period, the earliest date shall apply to the household.
  ⟨.construction, "because of a prior period of assistance, both parents do not share the same start date of their 60-month period, the earliest date", (.fact "If"), .no, "apply to the household", [], (.fact "apply to the household"), .review, 63998⟩,
  -- (B) Exception. (1) A teen parent (see 106 CMR 703.180) who received assistance as a member of another TAFDC assistance unit may reapply for TAFDC, if he or she meets the teen parent requirements found at 106 CMR 703.180, and:
  ⟨.permission, "Exception. (1) A teen parent (see 106 CMR 703.180)", (.both (.fact "if he or she meets the teen parent requirements found at 106 CMR 703.180, and") (.fact "who received assistance as a member of another TAFDC assistance unit")), .no, "reapply for TAFDC", [], (.fact "reapply for TAFDC"), .review, 63999⟩,
  -- (a) he or she is not eligible to be included in another assistance unit;
  ⟨.exclusion, "he or she", .yes, .no, "to be included in another assistance unit", [], (.fact "to be included in another assistance unit"), .review, 64000⟩,
  -- or (b) the other TAFDC case is closed.
  ⟨.statement, "", .yes, .no, "or (b) the other TAFDC case is closed.", [], (.fact "or (b) the other TAFDC case is closed."), .nonoperative, 64001⟩,
  -- (2) At the time of the reapplication, the worker shall determine if the teen parent meets an exemption specified in 106 CMR 703.100, and:
  ⟨.duty, "At the time of the reapplication, the worker", (.fact "if the teen parent meets an exemption specified in 106 CMR 703.100, and"), .no, "determine", [], (.fact "determine"), .review, 64002⟩,
  -- (a) if the teen parent meets an exemption, the assistance unit will be exempt from the time-limited benefits defined in 106 CMR 703.120(A);
  ⟨.procedure, "the assistance unit", (.fact "if the teen parent meets an exemption"), .no, "be exempt from the time-limited benefits defined in 106 CMR 703.120(A)", [], (.fact "be exempt from the time-limited benefits defined in 106 CMR 703.120(A)"), .review, 64003⟩
]
def art5047p1 : Array Rule := #[
  -- or (b) if the teen parent does not meet an exemption, the teen parent is nonexempt and the time-limited benefits defined in 106 CMR 703.120(A) will apply.
  ⟨.procedure, "or (b) the teen parent is nonexempt and the time-limited benefits defined in 106 CMR 703.120(A)", (.fact "if the teen parent does not meet an exemption"), .no, "apply", [], (.fact "apply"), .review, 64004⟩,
  -- (D) Verification for a Waiver of the 24-month Period.
  ⟨.statement, "", .yes, .no, "(D) Verification for a Waiver of the 24-month Period.", [], (.fact "(D) Verification for a Waiver of the 24-month Period."), .nonoperative, 64005⟩,
  -- (1) The preferred verification of death is the death certificate.
  ⟨.statement, "", .yes, .no, "(1) The preferred verification of death is the death certificate.", [], (.fact "(1) The preferred verification of death is the death certificate."), .nonoperative, 64006⟩,
  -- If the death certificate cannot be obtained, death is verified by a signed statement from the funeral director or a newspaper death notice.
  ⟨.ban, "", (.fact "If the death certificate"), .no, "be obtained, death is verified by a signed statement from the funeral director or a newspaper death notice", [], (.fact "be obtained, death is verified by a signed statement from the funeral director or a newspaper death notice"), .review, 64007⟩,
  -- If these are not available, death is verified by the following:
  ⟨.statement, "", .yes, .no, "If these are not available, death is verified by the following:", [], (.fact "If these are not available, death is verified by the following:"), .nonoperative, 64008⟩,
  -- (a) Veterans Administration (VA) records;
  ⟨.statement, "", .yes, .no, "(a) Veterans Administration (VA) records;", [], (.fact "(a) Veterans Administration (VA) records;"), .nonoperative, 64009⟩,
  -- 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE
  ⟨.statement, "", .yes, .no, "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE", [], (.fact "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE"), .nonoperative, 64010⟩,
  -- (b) Hospital records; (c) Records of other medical or long-term care institutions;
  ⟨.statement, "", .yes, .no, "(b) Hospital records; (c) Records of other medical or long-term care institutions;", [], (.fact "(b) Hospital records; (c) Records of other medical or long-term care institutions;"), .nonoperative, 64011⟩,
  -- (d) Military service records; (e) Police records;
  ⟨.statement, "", .yes, .no, "(d) Military service records; (e) Police records;", [], (.fact "(d) Military service records; (e) Police records;"), .nonoperative, 64012⟩,
  -- or (f) Social Security Survivor's Benefits (RSDI).
  ⟨.statement, "", .yes, .no, "or (f) Social Security Survivor's Benefits (RSDI).", [], (.fact "or (f) Social Security Survivor's Benefits (RSDI)."), .nonoperative, 64013⟩,
  -- (2) a written report from a physician that verifies the incapacity and the inability of the child's custodial parents to care for the child;
  ⟨.statement, "", .yes, .no, "(2) a written report from a physician that verifies the incapacity and the inability of the child's custodial parents to care for the child;", [], (.fact "(2) a written report from a physician that verifies the incapacity and the inability of the child's custodial parents to care for the child;"), .nonoperative, 64014⟩,
  -- (3) documentation that the legal custody or guardianship of the child has been transferred to the other parent or a relative;
  ⟨.statement, "", .yes, .no, "(3) documentation that the legal custody or guardianship of the child has been transferred to the other parent or a relative;", [], (.fact "(3) documentation that the legal custody or guardianship of the child has been transferred to the other parent or a relative;"), .nonoperative, 64015⟩,
  -- (4) written documentation from the penal institution verifying the incarceration of the custodial parents and the dates of incarceration and expected release, if any;
  ⟨.statement, "", .yes, .no, "(4) written documentation from the penal institution verifying the incarceration of the custodial parents and the dates of incarceration and expected release, if any;", [], (.fact "(4) written documentation from the penal institution verifying the incarceration of the custodial parents and the dates of incarceration and expected release, if any;"), .nonoperative, 64016⟩,
  -- or (5) written documentation from the institution where the custodial parent is institutionalized, as well as the date of admission and expected date of discharge, if any.
  ⟨.statement, "", .yes, .no, "or (5) written documentation from the institution where the custodial parent is institutionalized, as well as the date of admission and expected date of discharge, if any.", [], (.fact "or (5) written documentation from the institution where the custodial parent is institutionalized, as well as the date of admission and expected date of discharge, if any."), .nonoperative, 64017⟩
]
def art5047 : Article := ⟨5047,"106 CMR 703.120",(art5047p0 ++ art5047p1)⟩

-- 106 CMR 703.130 https://www.mass.gov/regulations/106-CMR-70300-transitional-cash-assistance-program-nonfinancial-eligibility
def art5048p0 : Array Rule := #[
  -- The Commissioner or designee may extend benefits beyond the 24-month period under certain circumstances.
  ⟨.permission, "The Commissioner or designee", .yes, .no, "extend benefits beyond the 24-month period under certain circumstances", [], (.fact "extend benefits beyond the 24-month period under certain circumstances"), .draft, 64018⟩,
  -- A nonexempt grantee granted an extension must meet all other program requirements.
  ⟨.duty, "A nonexempt grantee granted an extension", .yes, .no, "meet all other program requirements", [], (.fact "meet all other program requirements"), .draft, 64019⟩,
  -- Requests for extensions will be reviewed and determined on a case-by-case basis.
  ⟨.procedure, "Requests for extensions", .yes, .no, "be reviewed and determined on a case-by-case basis", [], (.fact "be reviewed and determined on a case-by-case basis"), .review, 64020⟩,
  -- Granted extensions may be reviewed and revised as the Commissioner or designee deems appropriate.
  ⟨.permission, "Granted extensions", .yes, .no, "be reviewed and revised as the Commissioner or designee deems appropriate", [], (.fact "be reviewed and revised as the Commissioner or designee deems appropriate"), .review, 64021⟩,
  -- An individual may request an extension of benefits beyond the 24-month period after a nonexempt grantee has used 22 months of time-limited benefits, or at any time when an individual has already received 24 months of time-limited benefits.
  ⟨.permission, "An individual", (.fact "when an individual has already received 24 months of time-limited benefits"), .no, "request an extension of benefits beyond the 24-month period after a nonexempt grantee has used 22 months of time-limited benefits, or at any time", [], (.fact "request an extension of benefits beyond the 24-month period after a nonexempt grantee has used 22 months of time-limited benefits, or at any time"), .review, 64022⟩,
  -- (A) Requirements. (1) Before determining whether or not to approve an extension, the Commissioner or designee shall consider:
  ⟨.duty, "Requirements. (1) Before determining whether or not to approve an extension, the Commissioner or designee", .yes, .no, "consider", [], (.fact "consider"), .review, 64023⟩,
  -- (a) the degree that a nonexempt grantee has and is cooperating, with the Department in work-related activities.
  ⟨.statement, "", .yes, .no, "(a) the degree that a nonexempt grantee has and is cooperating, with the Department in work-related activities.", [], (.fact "(a) the degree that a nonexempt grantee has and is cooperating, with the Department in work-related activities."), .nonoperative, 64024⟩,
  -- Work-related activities are those which are intended to lead to full-time employment;
  ⟨.statement, "", .yes, .no, "Work-related activities are those which are intended to lead to full-time employment;", [], (.fact "Work-related activities are those which are intended to lead to full-time employment;"), .nonoperative, 64025⟩,
  -- (b) whether the nonexempt grantee has been sanctioned or has otherwise failed to cooperate with the Department's rules and regulations;
  ⟨.statement, "", .yes, .no, "(b) whether the nonexempt grantee has been sanctioned or has otherwise failed to cooperate with the Department's rules and regulations;", [], (.fact "(b) whether the nonexempt grantee has been sanctioned or has otherwise failed to cooperate with the Department's rules and regulations;"), .nonoperative, 64026⟩,
  -- (c) whether the grantee received and/or rejected job offers reduced his or her employment hours or quit a job without good cause as specified in 106 CMR 701.380: Good Cause Criteria, or has been fired for cause;
  ⟨.statement, "", .yes, .no, "(c) whether the grantee received and/or rejected job offers reduced his or her employment hours or quit a job without good cause as specified in 106 CMR 701.380: Good Cause Criteria, or has been fired for cause;", [], (.fact "(c) whether the grantee received and/or rejected job offers reduced his or her employment hours or quit a job without good cause as specified in 106 CMR 701.380: Good Cause Criteria, or has been fired for cause;"), .nonoperative, 64027⟩,
  -- (d) whether appropriate job opportunities currently exist locally.
  ⟨.statement, "", .yes, .no, "(d) whether appropriate job opportunities currently exist locally.", [], (.fact "(d) whether appropriate job opportunities currently exist locally."), .nonoperative, 64028⟩,
  -- A job opportunity is appropriate when the grantee meets the minimum requirements for a job;
  ⟨.statement, "", .yes, .no, "A job opportunity is appropriate when the grantee meets the minimum requirements for a job;", [], (.fact "A job opportunity is appropriate when the grantee meets the minimum requirements for a job;"), .nonoperative, 64029⟩,
  -- (e) whether suitable state-standard child care (including special needs care) is available during the grantee’s hours of employment and commuting time;
  ⟨.statement, "", .yes, .no, "(e) whether suitable state-standard child care (including special needs care) is available during the grantee’s hours of employment and commuting time;", [], (.fact "(e) whether suitable state-standard child care (including special needs care) is available during the grantee’s hours of employment and commuting time;"), .nonoperative, 64030⟩,
  -- and (f) whether the client demonstrated a good faith effort to meet his or her economic independence goals.
  ⟨.statement, "", .yes, .no, "and (f) whether the client demonstrated a good faith effort to meet his or her economic independence goals.", [], (.fact "and (f) whether the client demonstrated a good faith effort to meet his or her economic independence goals."), .nonoperative, 64031⟩,
  -- If a client has not demonstrated a good faith effort, but is otherwise found eligible for an extension under 703.130(A)(1)(a), (c) through (f), the Commissioner, in his or her discretion, may continue to provide benefits on behalf of any dependent children.
  ⟨.permission, "but is otherwise found eligible for an extension under 703.130(A)(1)(a), (c) through (f), the Commissioner, in his or her discretion", (.fact "If a client has not demonstrated a good faith effort"), .no, "continue to provide benefits on behalf of any dependent children", [], (.fact "continue to provide benefits on behalf of any dependent children"), .review, 64032⟩,
  -- (2) A nonexempt grantee who is participating in an approved education or training activity at the end of the 24-month period may be granted a three month extension to complete the activity.
  ⟨.permission, "A nonexempt grantee", (.fact "who is participating in an approved education or training activity at the end of the 24-month period"), .no, "be granted a three month extension to complete the activity", [], (.fact "be granted a three month extension to complete the activity"), .review, 64033⟩,
  -- If necessary, a second three month extension may be granted to complete the activity.
  ⟨.permission, "a second three month extension", (.fact "If necessary"), .no, "be granted to complete the activity", [], (.fact "be granted to complete the activity"), .review, 64034⟩,
  -- (3) A nonexempt grantee who is working full time (35 hours per week), requests an extension and is otherwise eligible, shall be granted an extension.
  ⟨.duty, "A nonexempt grantee", (.fact "who is working full time (35 hours per week), requests an extension and is otherwise eligible"), .no, "be granted an extension", [], (.fact "be granted an extension"), .review, 64035⟩,
  -- (B) Conditions of Extension. (1) Each extension is limited to a period of up to three months.
  ⟨.statement, "", .yes, .no, "(B) Conditions of Extension. (1) Each extension is limited to a period of up to three months.", [], (.fact "(B) Conditions of Extension. (1) Each extension is limited to a period of up to three months."), .nonoperative, 64036⟩,
  -- (2) In addition to the requirements specified in 106 CMR 703.130, all TAFDC financial and nonfinancial eligibility requirements must be met to qualify for and continue to receive an extension.
  ⟨.duty, "In addition to the requirements specified in 106 CMR 703.130, all TAFDC financial and nonfinancial eligibility requirements", .yes, .no, "be met to qualify for and continue to receive an extension", [], (.fact "be met to qualify for and continue to receive an extension"), .review, 64037⟩,
  -- (3) There is no limit to the number of extensions for which an assistance unit may qualify.
  ⟨.permission, "There is no limit to the number of extensions for", (.fact "which an assistance unit"), .no, "qualify", [], (.fact "qualify"), .review, 64038⟩,
  -- 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE
  ⟨.statement, "", .yes, .no, "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE", [], (.fact "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE"), .nonoperative, 64039⟩,
  -- (C) Extension Activities. The Department will determine which activities the nonexempt grantee should participate with the goal of obtaining full-time employment.
  ⟨.procedure, "Extension Activities. The Department", .yes, .no, "determine which activities the nonexempt grantee should participate with the goal of obtaining full-time employment", [], (.fact "determine which activities the nonexempt grantee should participate with the goal of obtaining full-time employment"), .review, 64040⟩,
  -- These activities may include: (1) a vocational evaluation;
  ⟨.permission, "These activities", .yes, .no, "include: (1) a vocational evaluation", [], (.fact "include: (1) a vocational evaluation"), .review, 64041⟩
]
def art5048p1 : Array Rule := #[
  -- (2) referral, enrollment and participation in a vocational program specified by the Department or employment subsidized through the grantee’s TAFDC grant;
  ⟨.statement, "", .yes, .no, "(2) referral, enrollment and participation in a vocational program specified by the Department or employment subsidized through the grantee’s TAFDC grant;", [], (.fact "(2) referral, enrollment and participation in a vocational program specified by the Department or employment subsidized through the grantee’s TAFDC grant;"), .nonoperative, 64042⟩,
  -- (3) job search or structured job search;
  ⟨.statement, "", .yes, .no, "(3) job search or structured job search;", [], (.fact "(3) job search or structured job search;"), .nonoperative, 64043⟩,
  -- and (4) other activities deemed appropriate by the Department.
  ⟨.statement, "", .yes, .no, "and (4) other activities deemed appropriate by the Department.", [], (.fact "and (4) other activities deemed appropriate by the Department."), .nonoperative, 64044⟩,
  -- In a two-parent assistance unit, each nonexempt grantee must participate in the activities listed in 106 CMR 703.130(C)(1) through (4).
  ⟨.duty, "In a two-parent assistance unit, each nonexempt grantee", .yes, .no, "participate in the activities listed in 106 CMR 703.130(C)(1) through (4)", [], (.fact "participate in the activities listed in 106 CMR 703.130(C)(1) through (4)"), .review, 64045⟩,
  -- 106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE
  ⟨.statement, "", .yes, .no, "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE", [], (.fact "106 CMR DEPARTMENT OF TRANSITIONAL ASSISTANCE"), .nonoperative, 64046⟩
]
def art5048 : Article := ⟨5048,"106 CMR 703.130",(art5048p0 ++ art5048p1)⟩

-- Check artificial fact patterns against the actual declarations above.
#eval Bench.checkAll #[art4935, art4936, art4937, art4938, art4939, art4940, art4941, art4942, art4943, art4944, art4945, art4946, art4947, art4948, art4949, art4950, art4951, art4952, art4953, art4954, art4955, art4956, art4957, art4958, art4959, art4960, art4961, art4962, art4963, art4964, art4965, art4966, art4967, art4968, art4969, art4970, art4971, art4972, art4973, art4974, art4975, art4976, art4977, art4978, art4979, art4980, art4981, art4982, art4983, art4984, art4985, art4986, art4987, art4988, art4989, art4990, art4991, art4992, art4993, art4994, art4995, art4996, art4997, art4998, art4999, art5000, art5001, art5002, art5003, art5004, art5005, art5006, art5007, art5008, art5009, art5010, art5011, art5012, art5013, art5014, art5015, art5016, art5017, art5018, art5019, art5020, art5021, art5022, art5023, art5024, art5025, art5026, art5027, art5028, art5029, art5030, art5031, art5032, art5033, art5034, art5035, art5036, art5037, art5038, art5039, art5040, art5041, art5042, art5043, art5044, art5045, art5046, art5047, art5048]

import Bench
open MADepth
namespace MADepth.Library
set_option maxRecDepth 8000
set_option maxHeartbeats 5000000

-- 105 CMR 140.315 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2513p0 : Array Rule := #[
  -- (A) Each clinic shall retain sufficient qualified professional health care staff to render adequately and appropriately to each patient’s needs the health services the clinic is licensed to provide.
  ⟨.duty, "Each clinic", .yes, .no, "retain sufficient qualified professional health care staff to render adequately and appropriately to each patient’s needs the health services the clinic is licensed to provide", [], (.fact "retain sufficient qualified professional health care staff to render adequately and appropriately to each patient’s needs the health services the clinic is licensed to provide"), .review, 37868⟩,
  -- The clinic shall ensure the qualifications of its practitioners extend to appropriate training for the age range of patients treated at the clinic.
  ⟨.duty, "The clinic", .yes, .no, "ensure the qualifications of its practitioners extend to appropriate training for the age range of patients treated at the clinic", [], (.fact "ensure the qualifications of its practitioners extend to appropriate training for the age range of patients treated at the clinic"), .draft, 37869⟩,
  -- Professional health care staff shall be registered or licensed as required by law.
  ⟨.duty, "Professional health care staff", .yes, .no, "be registered or licensed as required by law", [], (.fact "be registered or licensed as required by law"), .review, 37870⟩,
  -- They shall comply with the regulations of their registration or licensing boards, including all applicable supervision requirements.
  ⟨.duty, "They", .yes, .no, "comply with the regulations of their registration or licensing boards, including all applicable supervision requirements", [], (.fact "comply with the regulations of their registration or licensing boards, including all applicable supervision requirements"), .review, 37871⟩,
  -- (B) At least one professional health care staff member shall be present when patient health care services are being provided in the clinic.
  ⟨.duty, "At least one professional health care staff member", (.fact "when patient health care services are being provided in the clinic"), .no, "be present", [], (.fact "be present"), .review, 37872⟩
]
def art2513 : Article := ⟨2513,"105 CMR 140.315",art2513p0⟩

-- 105 CMR 140.316 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2514p0 : Array Rule := #[
  -- If a clinic provides nutrition educational and counseling services, a nutritionist must be retained on at least a part-time basis to provide or supervise the service.
  ⟨.duty, "a nutritionist", (.fact "If a clinic provides nutrition educational and counseling services"), .no, "be retained on at least a part-time basis to provide or supervise the service", [], (.fact "be retained on at least a part-time basis to provide or supervise the service"), .review, 37873⟩
]
def art2514 : Article := ⟨2514,"105 CMR 140.316",art2514p0⟩

-- 105 CMR 140.317 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2515p0 : Array Rule := #[
  -- If a clinic provides social services, the clinic shall retain on at least a part-time basis a social worker to provide or supervise the service.
  ⟨.duty, "the clinic", (.fact "If a clinic provides social services"), .no, "retain on at least a part-time basis a social worker to provide or supervise the service", [], (.fact "retain on at least a part-time basis a social worker to provide or supervise the service"), .review, 37874⟩
]
def art2515 : Article := ⟨2515,"105 CMR 140.317",art2515p0⟩

-- 105 CMR 140.318 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2516p0 : Array Rule := #[
  -- There shall be a program of evidence-based, ongoing in-service training that pertains to the service type(s) the clinic is licensed to provide for all staff providing health care services.
  ⟨.construction, "There", .yes, .no, "be a program of evidence-based, ongoing in-service training that pertains to the service type(s) the clinic is licensed to provide for all staff providing health care services", [], (.fact "be a program of evidence-based, ongoing in-service training that pertains to the service type(s) the clinic is licensed to provide for all staff providing health care services"), .review, 37875⟩,
  -- Such training may include case studies and staff presentations provided within the facility or may be obtained through participation in continuing education courses offered outside the clinic.
  ⟨.permission, "Such training", .yes, .no, "include case studies and staff presentations provided within the facility or may be obtained through participation in continuing education courses offered outside the clinic", [], (.fact "include case studies and staff presentations provided within the facility or may be obtained through participation in continuing education courses offered outside the clinic"), .review, 37876⟩
]
def art2516 : Article := ⟨2516,"105 CMR 140.318",art2516p0⟩

-- 105 CMR 140.330 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2517p0 : Array Rule := #[
  -- No clinic licensed pursuant to 105 CMR 140.000 may provide services at a satellite, unless the satellite meets, independently of its parent clinic, all the requirements imposed on clinics by 105 CMR 140.000, except that a satellite clinic, as part of the legal entity operating its parent clinic, shall have no separate articles of organization, or bylaws or other charter of its own, and no separate governing body, shareholders, members, or officers.
  ⟨.ban, "clinic licensed pursuant to 105 CMR 140.000", .yes, (.fact "unless the satellite meets, independently of its parent clinic, all the requirements imposed on clinics by 105 CMR 140.000, except that a satellite clinic, as part of the legal entity operating its parent clinic, shall have no separate articles of organization, or bylaws or other charter of its own, and no separate governing body, shareholders, members, or officers"), "provide services at a satellite", [], (.fact "provide services at a satellite"), .review, 37877⟩
]
def art2517 : Article := ⟨2517,"105 CMR 140.330",art2517p0⟩

-- 105 CMR 140.340 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2518p0 : Array Rule := #[
  -- A clinic pharmacy shall dispense or administer controlled substances as defined by M.G.L. c. 94C, § 1 only to patients currently under treatment at the clinic and employees of the clinic in accordance with employee health policies, pursuant to the prescription of a clinic practitioner legally authorized to issue prescriptions.
  ⟨.duty, "A clinic pharmacy", .yes, .no, "dispense or administer controlled substances as defined by M.G.L. c. 94C, § 1 only to patients currently under treatment at the clinic and employees of the clinic in accordance with employee health policies, pursuant to the prescription of a clinic practitioner legally authorized to issue prescriptions", [], (.fact "dispense or administer controlled substances as defined by M.G.L. c. 94C, § 1 only to patients currently under treatment at the clinic and employees of the clinic in accordance with employee health policies, pursuant to the prescription of a clinic practitioner legally authorized to issue prescriptions"), .review, 37878⟩
]
def art2518 : Article := ⟨2518,"105 CMR 140.340",art2518p0⟩

-- 105 CMR 140.341 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2519p0 : Array Rule := #[
  -- A clinic that maintains prescription medications on its premises must register annually under the Controlled Substances Act with the Drug Control Program pursuant to M.G.L. c. 94C, § 7 and operate in accordance with all applicable federal, state, and local laws and regulations.
  ⟨.duty, "A clinic", (.fact "that maintains prescription medications on its premises"), .no, "register annually under the Controlled Substances Act with the Drug Control Program pursuant to M.G.L. c. 94C, § 7 and operate in accordance with all applicable federal, state, and local laws and regulations", [], (.fact "register annually under the Controlled Substances Act with the Drug Control Program pursuant to M.G.L. c. 94C, § 7 and operate in accordance with all applicable federal, state, and local laws and regulations"), .review, 37879⟩
]
def art2519 : Article := ⟨2519,"105 CMR 140.341",art2519p0⟩

-- 105 CMR 140.342 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2520p0 : Array Rule := #[
  -- (A) Pharmacy Director. The clinic shall employ a registered pharmacist to direct and manage the clinic pharmacy.
  ⟨.duty, "Pharmacy Director. The clinic", .yes, .no, "employ a registered pharmacist to direct and manage the clinic pharmacy", [], (.fact "employ a registered pharmacist to direct and manage the clinic pharmacy"), .review, 37880⟩,
  -- (B) Registered Pharmacist. A registered pharmacist shall be on duty whenever the clinic pharmacy is open.
  ⟨.duty, "Registered Pharmacist. A registered pharmacist", (.fact "whenever the clinic pharmacy is open"), .no, "be on duty", [], (.fact "be on duty"), .review, 37881⟩
]
def art2520 : Article := ⟨2520,"105 CMR 140.342",art2520p0⟩

-- 105 CMR 140.343 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2521p0 : Array Rule := #[
  -- (A) Each clinic that operates a clinic pharmacy shall maintain a pharmacy policy manual describing in writing the organization of the clinic pharmacy and the specific services it provides.
  ⟨.duty, "Each clinic", (.fact "that operates a clinic pharmacy"), .no, "maintain a pharmacy policy manual describing in writing the organization of the clinic pharmacy and the specific services it provides", [], (.fact "maintain a pharmacy policy manual describing in writing the organization of the clinic pharmacy and the specific services it provides"), .review, 37882⟩,
  -- (B) The policy manual shall be reviewed annually by the pharmacyand therapeutics committee and include at least those policies required under 105 CMR 140.344(B).
  ⟨.duty, "The policy manual", .yes, .no, "be reviewed annually by the pharmacyand therapeutics committee and include at least those policies required under 105 CMR 140.344(B)", [], (.fact "be reviewed annually by the pharmacyand therapeutics committee and include at least those policies required under 105 CMR 140.344(B)"), .review, 37883⟩
]
def art2521 : Article := ⟨2521,"105 CMR 140.343",art2521p0⟩

-- 105 CMR 140.344 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2522p0 : Array Rule := #[
  -- Each clinic that maintains and operates a clinic pharmacy shall establish a pharmacy and therapeutics committee composed of members of the medical staff, the pharmacy director, the clinic administrator or his or her representative, members of the nursing staff and other personnel as appropriate to the services the clinic provides.
  ⟨.duty, "Each clinic", (.fact "that maintains and operates a clinic pharmacy"), .no, "establish a pharmacy and therapeutics committee composed of members of the medical staff, the pharmacy director, the clinic administrator or his or her representative, members of the nursing staff and other personnel as appropriate to the services the clinic provides", [], (.fact "establish a pharmacy and therapeutics committee composed of members of the medical staff, the pharmacy director, the clinic administrator or his or her representative, members of the nursing staff and other personnel as appropriate to the services the clinic provides"), .review, 37884⟩,
  -- (A) The committee shall serve as an advisory group to the medical staff and pharmacy director on matters concerning drugs used in the clinic.
  ⟨.duty, "The committee", .yes, .no, "serve as an advisory group to the medical staff and pharmacy director on matters concerning drugs used in the clinic", [], (.fact "serve as an advisory group to the medical staff and pharmacy director on matters concerning drugs used in the clinic"), .review, 37885⟩,
  -- The committee shall review all reports of medication errors and adverse drug reactions.
  ⟨.duty, "The committee", .yes, .no, "review all reports of medication errors and adverse drug reactions", [], (.fact "review all reports of medication errors and adverse drug reactions"), .review, 37886⟩,
  -- The committee shall meet at least quarterly and shall keep minutes of its meetings.
  ⟨.duty, "The committee", .yes, .no, "meet at least quarterly and shall keep minutes of its meetings", [], (.both (.fact "meet at least quarterly") (.fact "keep minutes of its meetings")), .review, 37887⟩,
  -- (B) The committee shall develop written policies for safe and effective drug therapy, distribution, control and use.
  ⟨.duty, "The committee", .yes, .no, "develop written policies for safe and effective drug therapy, distribution, control and use", [], (.fact "develop written policies for safe and effective drug therapy, distribution, control and use"), .review, 37888⟩,
  -- The clinic shall adopt policies developed and recommended by the committee, including at least:
  ⟨.duty, "The clinic", .yes, .no, "adopt policies developed and recommended by the committee, including at least", [], (.fact "adopt policies developed and recommended by the committee, including at least"), .review, 37889⟩,
  -- (1) a therapeutic guide and recommended drug list for use in the clinic, which shall be reviewed not less than once a year;
  ⟨.duty, "a therapeutic guide and recommended drug list for use in the clinic", (.fact "which"), .no, "be reviewed not less than once a year", [], (.fact "be reviewed not less than once a year"), .review, 37890⟩,
  -- (2) standards concerning the use and control of investigational drugs and drug research programs;
  ⟨.statement, "", .yes, .no, "(2) standards concerning the use and control of investigational drugs and drug research programs;", [], (.fact "(2) standards concerning the use and control of investigational drugs and drug research programs;"), .nonoperative, 37891⟩,
  -- (3) procedures for access to drugs for use by the clinic when the pharmacy is closed, and a list of persons who are allowed such access;
  ⟨.statement, "", .yes, .no, "(3) procedures for access to drugs for use by the clinic when the pharmacy is closed, and a list of persons who are allowed such access;", [], (.fact "(3) procedures for access to drugs for use by the clinic when the pharmacy is closed, and a list of persons who are allowed such access;"), .nonoperative, 37892⟩,
  -- (4) methods to ensure appropriateness of continuing drug therapy;
  ⟨.statement, "", .yes, .no, "(4) methods to ensure appropriateness of continuing drug therapy;", [], (.fact "(4) methods to ensure appropriateness of continuing drug therapy;"), .nonoperative, 37893⟩,
  -- (5) procedures for reporting and preventing medication errors and reporting adverse drug reactions;
  ⟨.statement, "", .yes, .no, "(5) procedures for reporting and preventing medication errors and reporting adverse drug reactions;", [], (.fact "(5) procedures for reporting and preventing medication errors and reporting adverse drug reactions;"), .nonoperative, 37894⟩,
  -- (6) methods to ensure compliance with M.G.L. c. 112, § 12D, and 105 CMR 720.000: List of Interchangeable Drug Products, 105 CMR 721.000: Standards for Prescription Format and Security in Massachusetts and 105 CMR 722.000: Dispensing Procedures for Clinic and Hospital Pharmacies;
  ⟨.statement, "", .yes, .no, "(6) methods to ensure compliance with M.G.L. c. 112, § 12D, and 105 CMR 720.000: List of Interchangeable Drug Products, 105 CMR 721.000: Standards for Prescription Format and Security in Massachusetts and 105 CMR 722.000: Dispensing Procedures for Clinic and Hospital Pharmacies;", [], (.fact "(6) methods to ensure compliance with M.G.L. c. 112, § 12D, and 105 CMR 720.000: List of Interchangeable Drug Products, 105 CMR 721.000: Standards for Prescription Format and Security in Massachusetts and 105 CMR 722.000: Dispensing Procedures for Clinic and Hospital Pharmacies;"), .nonoperative, 37895⟩,
  -- (7) a drug recall procedure that can be readily implemented;
  ⟨.statement, "", .yes, .no, "(7) a drug recall procedure that can be readily implemented;", [], (.fact "(7) a drug recall procedure that can be readily implemented;"), .nonoperative, 37896⟩,
  -- and (8) systems for the control and accountability of all drugs including, but not limited to, procedures for reporting theft, loss or suspected tampering of any controlled substance, in accordance with 105 CMR 700.005(D).
  ⟨.statement, "", .yes, .no, "and (8) systems for the control and accountability of all drugs including, but not limited to, procedures for reporting theft, loss or suspected tampering of any controlled substance, in accordance with 105 CMR 700.005(D).", [], (.fact "and (8) systems for the control and accountability of all drugs including, but not limited to, procedures for reporting theft, loss or suspected tampering of any controlled substance, in accordance with 105 CMR 700.005(D)."), .nonoperative, 37897⟩,
  -- Such policies must ensure compliance with up to date standards for product quality, security and record keeping systems.
  ⟨.duty, "Such policies", .yes, .no, "ensure compliance with up to date standards for product quality, security and record keeping systems", [], (.both (.fact "ensure compliance with up to date standards for product quality, security") (.fact "record keeping systems")), .draft, 37898⟩
]
def art2522 : Article := ⟨2522,"105 CMR 140.344",art2522p0⟩

-- 105 CMR 140.345 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2523p0 : Array Rule := #[
  -- A clinic with a pharmacy shall comply with the requirements of 105 CMR 140.345 and 105 CMR 722.000: Dispensing Procedures for Clinic and Hospital Pharmacies, which shall be included in the clinic pharmacy policy manual.
  ⟨.duty, "A clinic with a pharmacy", .yes, .no, "comply with the requirements of 105 CMR 140.345 and 105 CMR 722.000: Dispensing Procedures for Clinic and Hospital Pharmacies, which shall be included in the clinic pharmacy policy manual", [], (.fact "comply with the requirements of 105 CMR 140.345 and 105 CMR 722.000: Dispensing Procedures for Clinic and Hospital Pharmacies, which shall be included in the clinic pharmacy policy manual"), .review, 37899⟩,
  -- (A) Administration. All drugs administered to patients in the clinic shall be administered by appropriately licensed personnel.
  ⟨.duty, "Administration. All drugs administered to patients in the clinic", .yes, .no, "be administered by appropriately licensed personnel", [], (.fact "be administered by appropriately licensed personnel"), .review, 37900⟩,
  -- (B) Access to Emergency Drugs. The clinic shall maintain an emergency medication kit.
  ⟨.duty, "Access to Emergency Drugs. The clinic", .yes, .no, "maintain an emergency medication kit", [], (.fact "maintain an emergency medication kit"), .review, 37901⟩,
  -- The emergency medication kit shall be kept in a separate sealed container when not in use.
  ⟨.duty, "The emergency medication kit", (.fact "when not in use"), .no, "be kept in a separate sealed container", [], (.fact "be kept in a separate sealed container"), .review, 37902⟩,
  -- Drugs requiring refrigeration shall be kept in a separate sealed container under proper refrigeration when not in use.
  ⟨.duty, "Drugs requiring refrigeration", (.fact "when not in use"), .no, "be kept in a separate sealed container under proper refrigeration", [], (.fact "be kept in a separate sealed container under proper refrigeration"), .review, 37903⟩,
  -- Each emergency medication kit shall be prepared, packaged and sealed by a registered pharmacist or pharmacyintern under the direct supervision of a registered pharmacist, and shall contain a list of contents on the outside cover and within the box.
  ⟨.duty, "Each emergency medication kit", .yes, .no, "be prepared, packaged and sealed by a registered pharmacist or pharmacyintern under the direct supervision of a registered pharmacist, and shall contain a list of contents on the outside cover and within the box", [], (.both (.fact "be prepared, packaged and sealed by a registered pharmacist or pharmacyintern under the direct supervision of a registered pharmacist,") (.fact "contain a list of contents on the outside cover and within the box")), .review, 37904⟩,
  -- After an emergency medication kit has been opened, it shall be inspected, restocked and resealed by a registered pharmacist or a pharmacy intern under the direct supervision of a registered pharmacist the next day the clinic pharmacy is open.
  ⟨.duty, "it", (.fact "After an emergency medication kit has been opened"), .no, "be inspected, restocked and resealed by a registered pharmacist or a pharmacy intern under the direct supervision of a registered pharmacist the next day the clinic pharmacy is open", [], (.fact "be inspected, restocked and resealed by a registered pharmacist or a pharmacy intern under the direct supervision of a registered pharmacist the next day the clinic pharmacy is open"), .review, 37905⟩,
  -- (C) Drugs for External Use; Poisons.
  ⟨.statement, "", .yes, .no, "(C) Drugs for External Use; Poisons.", [], (.fact "(C) Drugs for External Use; Poisons."), .nonoperative, 37906⟩,
  -- The clinic pharmacy shall label drugs for external use and poisons as such, and shall keep such drugs separate from other medications.
  ⟨.duty, "The clinic pharmacy", .yes, .no, "label drugs for external use and poisons as such, and shall keep such drugs separate from other medications", [], (.both (.fact "label drugs for external use and poisons as such,") (.fact "keep such drugs separate from other medications")), .review, 37907⟩,
  -- (D) Labeling. All drugs shall be labeled adequately, including cautionary statements as appropriate.
  ⟨.duty, "Labeling. All drugs", .yes, .no, "be labeled adequately, including cautionary statements as appropriate", [], (.fact "be labeled adequately, including cautionary statements as appropriate"), .review, 37908⟩,
  -- Clinic staff shall return drug containers with illegible, incomplete, damaged, worn, soiled, or missing labels to the clinic pharmacy, and the pharmacy staff shall dispose of such containers and drugs appropriately.
  ⟨.duty, "Clinic staff", .yes, .no, "return drug containers with illegible, incomplete, damaged, worn, soiled, or missing labels to the clinic pharmacy, and the pharmacy staff shall dispose of such containers and drugs appropriately", [], (.fact "return drug containers with illegible, incomplete, damaged, worn, soiled, or missing labels to the clinic pharmacy, and the pharmacy staff shall dispose of such containers and drugs appropriately"), .review, 37909⟩,
  -- (E) Outdated Drugs. As drugs become outdated, the clinic pharmacy shall eliminate them from its stock in accordance with clinic policy.
  ⟨.duty, "Outdated Drugs. As drugs become outdated, the clinic pharmacy", .yes, .no, "eliminate them from its stock in accordance with clinic policy", [], (.fact "eliminate them from its stock in accordance with clinic policy"), .review, 37910⟩,
  -- All drugs shall be destroyed in accordance with applicable state and federal laws.
  ⟨.duty, "All drugs", .yes, .no, "be destroyed in accordance with applicable state and federal laws", [], (.fact "be destroyed in accordance with applicable state and federal laws"), .review, 37911⟩,
  -- (F) Prescriptions. All prescriptions shall be issued to patients and transmitted to a pharmacy on an Electronic Prescribing System, as defined in 105 CMR 721.000: Standards for Prescription Format and Security in Massachusetts, unless an ePrescribing exception, listed in 105 CMR 721.070: ePrescribing Exceptions, is applicable.
  ⟨.duty, "Prescriptions. All prescriptions", .yes, (.fact "unless an ePrescribing exception, listed in 105 CMR 721.070: ePrescribing Exceptions, is applicable"), "be issued to patients and transmitted to a pharmacy on an Electronic Prescribing System, as defined in 105 CMR 721.000: Standards for Prescription Format and Security in Massachusetts", [], (.fact "be issued to patients and transmitted to a pharmacy on an Electronic Prescribing System, as defined in 105 CMR 721.000: Standards for Prescription Format and Security in Massachusetts"), .review, 37912⟩
]
def art2523 : Article := ⟨2523,"105 CMR 140.345",art2523p0⟩

-- 105 CMR 140.346 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2524p0 : Array Rule := #[
  -- (A) Drug Preparation Areas. The clinic pharmacy shall have adequate and properly controlled drug preparation areas, wherever drugs are prepared for administration or dispensing.
  ⟨.duty, "Drug Preparation Areas. The clinic pharmacy", .yes, .no, "have adequate and properly controlled drug preparation areas, wherever drugs are prepared for administration or dispensing", [], (.fact "have adequate and properly controlled drug preparation areas, wherever drugs are prepared for administration or dispensing"), .review, 37913⟩,
  -- The areas shall have adequate lighting, ventilation and temperature controls, and be located such that personnel will not be interrupted when handling drugs.
  ⟨.duty, "The areas", (.fact "when handling drugs"), .no, "have adequate lighting, ventilation and temperature controls, and be located such that personnel will not be interrupted", [], (.fact "have adequate lighting, ventilation and temperature controls, and be located such that personnel will not be interrupted"), .review, 37914⟩,
  -- (B) Storage of Drugs. Drugs shall be stored under proper conditions to ensure product stability and security.
  ⟨.duty, "Storage of Drugs. Drugs", .yes, .no, "be stored under proper conditions to ensure product stability and security", [], (.fact "be stored under proper conditions to ensure product stability and security"), .review, 37915⟩,
  -- Drug storage facilities shall be locked.
  ⟨.duty, "Drug storage facilities", .yes, .no, "be locked", [], (.fact "be locked"), .review, 37916⟩,
  -- Schedule II drugs shall be kept double locked.
  ⟨.duty, "Schedule II drugs", .yes, .no, "be kept double locked", [], (.fact "be kept double locked"), .review, 37917⟩,
  -- (C) Reference Materials. The clinic pharmacy shall maintain and make available up-to-date pharmaceutical reference materials to furnish the clinic pharmacy and other staff with adequate information concerning drugs.
  ⟨.duty, "Reference Materials. The clinic pharmacy", .yes, .no, "maintain and make available up-to-date pharmaceutical reference materials to furnish the clinic pharmacy and other staff with adequate information concerning drugs", [], (.fact "maintain and make available up-to-date pharmaceutical reference materials to furnish the clinic pharmacy and other staff with adequate information concerning drugs"), .review, 37918⟩,
  -- (D) Antidote Information; Poison Control Center.
  ⟨.statement, "", .yes, .no, "(D) Antidote Information; Poison Control Center.", [], (.fact "(D) Antidote Information; Poison Control Center."), .nonoperative, 37919⟩,
  -- The clinic pharmacy shall maintain authoritative and current antidote information, readily available in the pharmacy for emergency reference, along with the telephone number of the regional poison control center.
  ⟨.duty, "The clinic pharmacy", .yes, .no, "maintain authoritative and current antidote information, readily available in the pharmacy for emergency reference, along with the telephone number of the regional poison control center", [], (.fact "maintain authoritative and current antidote information, readily available in the pharmacy for emergency reference, along with the telephone number of the regional poison control center"), .review, 37920⟩
]
def art2524 : Article := ⟨2524,"105 CMR 140.346",art2524p0⟩

-- 105 CMR 140.347 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2525p0 : Array Rule := #[
  -- If the clinic does not maintain a clinic pharmacy, but drugs are stored and administered at the clinic directly to patients, the clinic shall comply with the requirements of 105 CMR 140.347 and 105 CMR 700.000: Implementation of M.G.L. c. 94C.
  ⟨.duty, "but drugs are stored and administered at the clinic directly to patients, the clinic", (.fact "If the clinic does not maintain a clinic pharmacy"), .no, "comply with the requirements of 105 CMR 140.347 and 105 CMR 700.000: Implementation of M.G.L. c. 94C", [], (.fact "comply with the requirements of 105 CMR 140.347 and 105 CMR 700.000: Implementation of M.G.L. c. 94C"), .review, 37921⟩,
  -- (A) Compliance with Federal and State Law.
  ⟨.statement, "", .yes, .no, "(A) Compliance with Federal and State Law.", [], (.fact "(A) Compliance with Federal and State Law."), .nonoperative, 37922⟩,
  -- The clinic must register annually under the Controlled Substances Act with the Department pursuant to M.G.L. c. 94C, § 7 and shall comply with all applicable federal, state, and local drug laws and regulations.
  ⟨.duty, "The clinic", .yes, .no, "register annually under the Controlled Substances Act with the Department pursuant to M.G.L. c. 94C, § 7 and shall comply with all applicable federal, state, and local drug laws and regulations", [], (.both (.fact "register annually under the Controlled Substances Act with the Department pursuant to M.G.L. c. 94C, § 7") (.fact "comply with all applicable federal, state, and local drug laws and regulations")), .review, 37923⟩,
  -- (B) Record System. The clinic professional services director or his or her designee shall be responsible for ensuring a record system that maintains control over the requisitioning and administration of controlled substances.
  ⟨.duty, "Record System. The clinic professional services director or his or her designee", .yes, .no, "be responsible for ensuring a record system that maintains control over the requisitioning and administration of controlled substances", [], (.fact "be responsible for ensuring a record system that maintains control over the requisitioning and administration of controlled substances"), .review, 37924⟩,
  -- The recordkeepingsystem shall complywith all federal and state laws and regulations.
  ⟨.duty, "The recordkeepingsystem", .yes, .no, "complywith all federal and state laws and regulations", [], (.fact "complywith all federal and state laws and regulations"), .review, 37925⟩,
  -- (C) Storage of Drugs. Drugs shall be stored under proper conditions to ensure product stability and security.
  ⟨.duty, "Storage of Drugs. Drugs", .yes, .no, "be stored under proper conditions to ensure product stability and security", [], (.fact "be stored under proper conditions to ensure product stability and security"), .review, 37926⟩,
  -- Drug storage facilities shall be locked.
  ⟨.duty, "Drug storage facilities", .yes, .no, "be locked", [], (.fact "be locked"), .review, 37927⟩,
  -- Schedule II drugs shall be kept double locked.
  ⟨.duty, "Schedule II drugs", .yes, .no, "be kept double locked", [], (.fact "be kept double locked"), .review, 37928⟩,
  -- (D) Medications for External Use. The clinic shall accurately label each medication for external use as such, and shall store such medications separately from medications for internal use.
  ⟨.duty, "Medications for External Use. The clinic", .yes, .no, "accurately label each medication for external use as such, and shall store such medications separately from medications for internal use", [], (.both (.fact "accurately label each medication for external use as such,") (.fact "store such medications separately from medications for internal use")), .review, 37929⟩,
  -- (E) Outdated Drugs. Outdated drugs shall be eliminated from the clinic’s stock in accordance with clinic policies.
  ⟨.duty, "Outdated Drugs. Outdated drugs", .yes, .no, "be eliminated from the clinic’s stock in accordance with clinic policies", [], (.fact "be eliminated from the clinic’s stock in accordance with clinic policies"), .review, 37930⟩,
  -- All drugs shall be destroyed in accordance with applicable state and federal laws.
  ⟨.duty, "All drugs", .yes, .no, "be destroyed in accordance with applicable state and federal laws", [], (.fact "be destroyed in accordance with applicable state and federal laws"), .review, 37931⟩,
  -- (F) Administration of Medications.
  ⟨.statement, "", .yes, .no, "(F) Administration of Medications.", [], (.fact "(F) Administration of Medications."), .nonoperative, 37932⟩,
  -- All drugs administered directly to patients in the clinic shall be administered by appropriately licensed personnel.
  ⟨.duty, "All drugs administered directly to patients in the clinic", .yes, .no, "be administered by appropriately licensed personnel", [], (.fact "be administered by appropriately licensed personnel"), .review, 37933⟩,
  -- Prescriptions shall be issued for all drugs not administered within the clinic.
  ⟨.duty, "Prescriptions", .yes, .no, "be issued for all drugs not administered within the clinic", [], (.fact "be issued for all drugs not administered within the clinic"), .review, 37934⟩,
  -- However, drugs may be dispensed by a prescribing practitioner for immediate treatment until such time as a prescription can be filled at a pharmacy.
  ⟨.permission, "However, drugs", .yes, .no, "be dispensed by a prescribing practitioner for immediate treatment until such time as a prescription can be filled at a pharmacy", [], (.fact "be dispensed by a prescribing practitioner for immediate treatment until such time as a prescription can be filled at a pharmacy"), .review, 37935⟩,
  -- (G) Labeling. All drugs shall be adequately and distinctly labeled.
  ⟨.duty, "Labeling. All drugs", .yes, .no, "be adequately and distinctly labeled", [], (.fact "be adequately and distinctly labeled"), .review, 37936⟩,
  -- (H) Reference Source. The clinic shall maintain and make available up-to-date pharmaceutical reference materials for reference by clinic staff.
  ⟨.duty, "Reference Source. The clinic", .yes, .no, "maintain and make available up-to-date pharmaceutical reference materials for reference by clinic staff", [], (.fact "maintain and make available up-to-date pharmaceutical reference materials for reference by clinic staff"), .review, 37937⟩
]
def art2525 : Article := ⟨2525,"105 CMR 140.347",art2525p0⟩

-- 105 CMR 140.350 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2526p0 : Array Rule := #[
  -- In-house clinical laboratory services offered by a clinic are subject to clinical laboratory approval as set forth in 105 CMR 180.000: The Operation and Licensing of Clinical Laboratories, and 42 CFR 493, except that laboratory director qualifications must, at a minimum, meet CLIA requirements and any Department administrative guidelines.
  ⟨.duty, "In-house clinical laboratory services offered by a clinic are and 42 CFR 493", (.fact "subject to clinical laboratory approval as set forth in 105 CMR 180.000: The Operation and Licensing of Clinical Laboratories"), (.fact "except that laboratory director qualifications"), "at a minimum, meet CLIA requirements and any Department administrative guidelines", [], (.fact "at a minimum, meet CLIA requirements and any Department administrative guidelines"), .review, 37938⟩
]
def art2526 : Article := ⟨2526,"105 CMR 140.350",art2526p0⟩

-- 105 CMR 140.351 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2527p0 : Array Rule := #[
  -- (A) A clinic may enter into a written contract for the provision of all or part of its clinical laboratory services with a laboratory independent of the clinic that is licensed, approved or certified by the appropriate federal or state agencies.
  ⟨.permission, "A clinic", .yes, .no, "enter into a written contract for the provision of all or part of its clinical laboratory services with a laboratory independent of the clinic that is licensed, approved or certified by the appropriate federal or state agencies", [], (.fact "enter into a written contract for the provision of all or part of its clinical laboratory services with a laboratory independent of the clinic that is licensed, approved or certified by the appropriate federal or state agencies"), .review, 37939⟩,
  -- (B) The clinic must have detailed written statements of policy on procedures for the collection, transport, and handling of specimens referred to such an outside laboratory.
  ⟨.duty, "The clinic", .yes, .no, "have detailed written statements of policy on procedures for the collection, transport, and handling of specimens referred to such an outside laboratory", [], (.fact "have detailed written statements of policy on procedures for the collection, transport, and handling of specimens referred to such an outside laboratory"), .review, 37940⟩,
  -- These written statements shall be available for review by the Commissioner.
  ⟨.duty, "These written statements", .yes, .no, "be available for review by the Commissioner", [], (.fact "be available for review by the Commissioner"), .review, 37941⟩
]
def art2527 : Article := ⟨2527,"105 CMR 140.351",art2527p0⟩

-- 105 CMR 140.360 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2528p0 : Array Rule := #[
  -- Each clinic that provides diagnostic radiology shall comply with M.G.L. c. 111, § 5B, and 105 CMR 120.000: The Control of Radiation.
  ⟨.duty, "Each clinic", (.fact "that provides diagnostic radiology"), .no, "comply with M.G.L. c. 111, § 5B, and 105 CMR 120.000: The Control of Radiation", [], (.fact "comply with M.G.L. c. 111, § 5B, and 105 CMR 120.000: The Control of Radiation"), .review, 37942⟩,
  -- Clinics providing such service must register with the Department’s Division of Radiation Control pursuant to 105 CMR 120.100.
  ⟨.duty, "Clinics providing such service", .yes, .no, "register with the Department’s Division of Radiation Control pursuant to 105 CMR 120.100", [], (.fact "register with the Department’s Division of Radiation Control pursuant to 105 CMR 120.100"), .review, 37943⟩,
  -- The provisions of 105 CMR 140.361 through 140.362 do not apply to a clinic that is licensed to provide dental services only.
  ⟨.exceptionRule, "The provisions of 105 CMR 140.361 through 140.362", .yes, .no, "a clinic that is licensed to provide dental services only", [], (.fact "a clinic that is licensed to provide dental services only"), .review, 37944⟩
]
def art2528 : Article := ⟨2528,"105 CMR 140.360",art2528p0⟩

-- 105 CMR 140.361 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2529p0 : Array Rule := #[
  -- Each clinic that provides diagnostic radiology shall retain, at least on a consulting basis, a board certified or board qualified radiologist to meet the needs of the clinic.
  ⟨.duty, "Each clinic", (.fact "that provides diagnostic radiology"), .no, "retain, at least on a consulting basis, a board certified or board qualified radiologist to meet the needs of the clinic", [], (.fact "retain, at least on a consulting basis, a board certified or board qualified radiologist to meet the needs of the clinic"), .review, 37945⟩,
  -- The radiologist shall be responsible for the proper performance of the radiological services.
  ⟨.duty, "The radiologist", .yes, .no, "be responsible for the proper performance of the radiological services", [], (.fact "be responsible for the proper performance of the radiological services"), .review, 37946⟩
]
def art2529 : Article := ⟨2529,"105 CMR 140.361",art2529p0⟩

-- 105 CMR 140.362 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2530p0 : Array Rule := #[
  -- Diagnostic radiology procedures that are not performed or directly supervised at all times by a board certified or board qualified radiologist shall be performed only by radiologic technologists licensed pursuant to M.G.L. c. 111, § 5L, and 105 CMR 125.000: Licensing of Radiologic Technologists.
  ⟨.duty, "Diagnostic radiology procedures", (.fact "that are not performed or directly supervised at all times by a board certified or board qualified radiologist"), .no, "be performed only by radiologic technologists licensed pursuant to M.G.L. c. 111, § 5L, and 105 CMR 125.000: Licensing of Radiologic Technologists", [], (.fact "be performed only by radiologic technologists licensed pursuant to M.G.L. c. 111, § 5L, and 105 CMR 125.000: Licensing of Radiologic Technologists"), .review, 37947⟩
]
def art2530 : Article := ⟨2530,"105 CMR 140.362",art2530p0⟩

-- 105 CMR 140.363 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2531p0 : Array Rule := #[
  -- Each clinic providing diagnostic radiology services shall provide the following, in adequate and suitable form for the services provided:
  ⟨.duty, "Each clinic providing diagnostic radiology services", .yes, .no, "provide the following, in adequate and suitable form for the services provided", [], (.fact "provide the following, in adequate and suitable form for the services provided"), .review, 37948⟩,
  -- (1) X-ray equipment appropriate to the diagnostic services offered by the clinic;
  ⟨.statement, "", .yes, .no, "(1) X-ray equipment appropriate to the diagnostic services offered by the clinic;", [], (.fact "(1) X-ray equipment appropriate to the diagnostic services offered by the clinic;"), .nonoperative, 37949⟩,
  -- (2) at least one radiographic room of adequate size for the equipment provided;
  ⟨.statement, "", .yes, .no, "(2) at least one radiographic room of adequate size for the equipment provided;", [], (.fact "(2) at least one radiographic room of adequate size for the equipment provided;"), .nonoperative, 37950⟩,
  -- (3) space for preparation of barium mixtures, if applicable;
  ⟨.statement, "", .yes, .no, "(3) space for preparation of barium mixtures, if applicable;", [], (.fact "(3) space for preparation of barium mixtures, if applicable;"), .nonoperative, 37951⟩,
  -- and (4) adequate storage space for files of X-ray films.
  ⟨.statement, "", .yes, .no, "and (4) adequate storage space for files of X-ray films.", [], (.fact "and (4) adequate storage space for files of X-ray films."), .nonoperative, 37952⟩
]
def art2531 : Article := ⟨2531,"105 CMR 140.363",art2531p0⟩

-- 105 CMR 140.364 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2532p0 : Array Rule := #[
  -- Each clinic operating a mammography facility, as defined in M.G.L. c. 111, § 5Q, and 105 CMR 127.000: Licensing of Mammography Facilities, shall obtain and maintain a license issued pursuant to 105 CMR 127.000.
  ⟨.duty, "Each clinic operating a mammography facility, as defined in M.G.L. c. 111, § 5Q, and 105 CMR 127.000: Licensing of Mammography Facilities", .yes, .no, "obtain and maintain a license issued pursuant to 105 CMR 127.000", [], (.fact "obtain and maintain a license issued pursuant to 105 CMR 127.000"), .review, 37953⟩
]
def art2532 : Article := ⟨2532,"105 CMR 140.364",art2532p0⟩

-- 105 CMR 140.370 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2533p0 : Array Rule := #[
  -- (A) Each clinic shall establish an organized, comprehensive program adequate to regularly review and evaluate the quality of care provided.
  ⟨.duty, "Each clinic", .yes, .no, "establish an organized, comprehensive program adequate to regularly review and evaluate the quality of care provided", [], (.fact "establish an organized, comprehensive program adequate to regularly review and evaluate the quality of care provided"), .review, 37954⟩,
  -- The program shall: (1) be defined in writing and approved by its governing body;
  ⟨.duty, "The program", .yes, .no, "(1) be defined in writing and approved by its governing body", [], (.fact "(1) be defined in writing and approved by its governing body"), .review, 37955⟩,
  -- (2) identify an individual to be responsible for the implementation and continuity of the program;
  ⟨.statement, "", .yes, .no, "(2) identify an individual to be responsible for the implementation and continuity of the program;", [], (.fact "(2) identify an individual to be responsible for the implementation and continuity of the program;"), .nonoperative, 37956⟩,
  -- (3) be reevaluated at least annually;
  ⟨.statement, "", .yes, .no, "(3) be reevaluated at least annually;", [], (.fact "(3) be reevaluated at least annually;"), .nonoperative, 37957⟩,
  -- and (4) describe the mechanisms in effect to identify and resolve problems.
  ⟨.statement, "", .yes, .no, "and (4) describe the mechanisms in effect to identify and resolve problems.", [], (.fact "and (4) describe the mechanisms in effect to identify and resolve problems."), .nonoperative, 37958⟩,
  -- (B) The findings of the program shall, as appropriate, be utilized in the revision of clinic policies and procedures.
  ⟨.duty, "The findings of the program", .yes, .no, "as appropriate, be utilized in the revision of clinic policies and procedures", [], (.fact "as appropriate, be utilized in the revision of clinic policies and procedures"), .review, 37959⟩,
  -- (C) Clinics licensed for surgical services shall meet the additional requirements set forth in 105 CMR 140.613.
  ⟨.duty, "Clinics licensed for surgical services", .yes, .no, "meet the additional requirements set forth in 105 CMR 140.613", [], (.fact "meet the additional requirements set forth in 105 CMR 140.613"), .review, 37960⟩
]
def art2533 : Article := ⟨2533,"105 CMR 140.370",art2533p0⟩

-- 105 CMR 140.380 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2534p0 : Array Rule := #[
  -- Each clinic that administers human whole blood and/or its components and/or derivatives in transfusion shall meet the following requirements:
  ⟨.duty, "Each clinic", (.fact "that administers human whole blood and/or its components and/or derivatives in transfusion"), .no, "meet the following requirements", [], (.fact "meet the following requirements"), .review, 37961⟩,
  -- (A) The clinic shall have a current, effective agreement with a blood bank licensed by the Department that meets the requirements of 105 CMR 135.000: Use of Blood, Blood Components, and Derivatives for the Purpose of Transfusion.
  ⟨.duty, "The clinic", .yes, .no, "have a current, effective agreement with a blood bank licensed by the Department that meets the requirements of 105 CMR 135.000: Use of Blood, Blood Components, and Derivatives for the Purpose of Transfusion", [], (.fact "have a current, effective agreement with a blood bank licensed by the Department that meets the requirements of 105 CMR 135.000: Use of Blood, Blood Components, and Derivatives for the Purpose of Transfusion"), .review, 37962⟩,
  -- (B) The clinic shall obtain blood from a licensed blood bank immediately prior to its administration.
  ⟨.duty, "The clinic", .yes, .no, "obtain blood from a licensed blood bank immediately prior to its administration", [], (.fact "obtain blood from a licensed blood bank immediately prior to its administration"), .draft, 37963⟩,
  -- All blood so obtained shall be identified, stored, handled, and administered in accordance with the requirements of 105 CMR 135.000: Use of Blood, Blood Components, and Derivatives for the Purpose of Transfusion.
  ⟨.duty, "All blood so obtained", .yes, .no, "be identified, stored, handled, and administered in accordance with the requirements of 105 CMR 135.000: Use of Blood, Blood Components, and Derivatives for the Purpose of Transfusion", [], (.fact "be identified, stored, handled, and administered in accordance with the requirements of 105 CMR 135.000: Use of Blood, Blood Components, and Derivatives for the Purpose of Transfusion"), .review, 37964⟩,
  -- (C) The clinic shall develop policies and procedures specific to all aspects of the procurement, storage and administration of blood.
  ⟨.duty, "The clinic", .yes, .no, "develop policies and procedures specific to all aspects of the procurement, storage and administration of blood", [], (.fact "develop policies and procedures specific to all aspects of the procurement, storage and administration of blood"), .review, 37965⟩,
  -- These policies and procedures at a minimum shall address patient selection and consent, the requirements for explicit written order(s) from a physician, nurse practitioner, or physician assistant the prompt availability of physicians in the event of an emergency, the proper identification of the patient, the qualifications and training of the registered nurse administering the blood, the monitoring of patients undergoing transfusion, including the required observation time following administration, procedures to follow in the event of a transfusion reaction and recordkeeping requirements.
  ⟨.duty, "These policies and procedures at a minimum", .yes, .no, "address patient selection and consent, the requirements for explicit written order(s) from a physician, nurse practitioner, or physician assistant the prompt availability of physicians in the event of an emergency, the proper identification of the patient, the qualifications and training of the registered nurse administering the blood, the monitoring of patients undergoing transfusion, including the required observation time following administration, procedures to follow in the event of a transfusion reaction and recordkeeping requirements", [], (.fact "address patient selection and consent, the requirements for explicit written order(s) from a physician, nurse practitioner, or physician assistant the prompt availability of physicians in the event of an emergency, the proper identification of the patient, the qualifications and training of the registered nurse administering the blood, the monitoring of patients undergoing transfusion, including the required observation time following administration, procedures to follow in the event of a transfusion reaction and recordkeeping requirements"), .review, 37966⟩,
  -- (D) Prior to the initiation of a program to procure, store and administer blood for transfusion, each clinic shall inform the Department in writing and receive Department approval.
  ⟨.duty, "Prior to the initiation of a program to procure, store and administer blood for transfusion, each clinic", .yes, .no, "inform the Department in writing and receive Department approval", [], (.fact "inform the Department in writing and receive Department approval"), .review, 37967⟩,
  -- Department approval shall be based on compliance with 105 CMR 140.380(A), (B) and (C) and other relevant clinic licensure regulations.
  ⟨.duty, "Department approval", .yes, .no, "be based on compliance with 105 CMR 140.380(A), (B) and (C) and other relevant clinic licensure regulations", [], (.fact "be based on compliance with 105 CMR 140.380(A), (B) and (C) and other relevant clinic licensure regulations"), .review, 37968⟩,
  -- (E) Except as provided for in 105 CMR 140.614, transfusion of blood shall not be permitted as part of the surgical service of a clinic.
  ⟨.ban, "transfusion of blood", .yes, (.fact "Except as provided for in 105 CMR 140.614"), "be permitted as part of the surgical service of a clinic", [], (.fact "be permitted as part of the surgical service of a clinic"), .review, 37969⟩
]
def art2534 : Article := ⟨2534,"105 CMR 140.380",art2534p0⟩

-- 105 CMR 140.381 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2535p0 : Array Rule := #[
  -- Autologous hematopoietic progenitor/stem cell transplantation may be performed in a separately licensed freestanding clinic if the clinic transplantation services are a formal part of a hospital-based hematopoietic progenitor/ stem cell transplantation program.
  ⟨.permission, "Autologous hematopoietic progenitor/stem cell transplantation", (.fact "if the clinic transplantation services are a formal part of a hospital-based hematopoietic progenitor/ stem cell transplantation program"), .no, "be performed in a separately licensed freestanding clinic", [], (.fact "be performed in a separately licensed freestanding clinic"), .review, 37970⟩,
  -- The clinic must have a written, current collaboration agreement with the hospital-based hematopoietic progenitor/stem cell transplantation program.
  ⟨.duty, "The clinic", .yes, .no, "have a written, current collaboration agreement with the hospital-based hematopoietic progenitor/stem cell transplantation program", [], (.fact "have a written, current collaboration agreement with the hospital-based hematopoietic progenitor/stem cell transplantation program"), .draft, 37971⟩,
  -- The collaboration agreement shall, at a minimum:
  ⟨.duty, "The collaboration agreement", .yes, .no, "at a minimum", [], (.fact "at a minimum"), .review, 37972⟩,
  -- (1) Describe the services to be provided at the clinic site;
  ⟨.statement, "", .yes, .no, "(1) Describe the services to be provided at the clinic site;", [], (.fact "(1) Describe the services to be provided at the clinic site;"), .nonoperative, 37973⟩,
  -- (2) Describe the support services available at the hospital site, with particular attention to availability for patient care consultation by all members of the multidisciplinary team including, but not limited to, physicians, nurses, nutritionists, social workers, physical therapists and psychologists;
  ⟨.statement, "", .yes, .no, "(2) Describe the support services available at the hospital site, with particular attention to availability for patient care consultation by all members of the multidisciplinary team including, but not limited to, physicians, nurses, nutritionists, social workers, physical therapists and psychologists;", [], (.fact "(2) Describe the support services available at the hospital site, with particular attention to availability for patient care consultation by all members of the multidisciplinary team including, but not limited to, physicians, nurses, nutritionists, social workers, physical therapists and psychologists;"), .nonoperative, 37974⟩,
  -- (3) Describe the oversight responsibilities of the hospital;
  ⟨.statement, "", .yes, .no, "(3) Describe the oversight responsibilities of the hospital;", [], (.fact "(3) Describe the oversight responsibilities of the hospital;"), .nonoperative, 37975⟩,
  -- (4) Identify a physician or nurse coordinator on-site at the clinic;
  ⟨.statement, "", .yes, .no, "(4) Identify a physician or nurse coordinator on-site at the clinic;", [], (.fact "(4) Identify a physician or nurse coordinator on-site at the clinic;"), .nonoperative, 37976⟩,
  -- (5) Describe the quality assessment and assurance programs for transplantation at the clinic site, with particular attention to how the assessment data is used to improve services and how the data is integrated in both the clinic’s and the hospital’s quality assurance programs;
  ⟨.statement, "", .yes, .no, "(5) Describe the quality assessment and assurance programs for transplantation at the clinic site, with particular attention to how the assessment data is used to improve services and how the data is integrated in both the clinic’s and the hospital’s quality assurance programs;", [], (.fact "(5) Describe the quality assessment and assurance programs for transplantation at the clinic site, with particular attention to how the assessment data is used to improve services and how the data is integrated in both the clinic’s and the hospital’s quality assurance programs;"), .nonoperative, 37977⟩,
  -- and (6) Be signed and dated by the Hospital Administrator, Hospital Vice President of Nursing or Clinical Services, Hospital Hematopoietic Progenitor/Stem Cell Transplantation Program Director, Clinic Medical Director and Clinic Physician or Nurse Coordinator.
  ⟨.statement, "", .yes, .no, "and (6) Be signed and dated by the Hospital Administrator, Hospital Vice President of Nursing or Clinical Services, Hospital Hematopoietic Progenitor/Stem Cell Transplantation Program Director, Clinic Medical Director and Clinic Physician or Nurse Coordinator.", [], (.fact "and (6) Be signed and dated by the Hospital Administrator, Hospital Vice President of Nursing or Clinical Services, Hospital Hematopoietic Progenitor/Stem Cell Transplantation Program Director, Clinic Medical Director and Clinic Physician or Nurse Coordinator."), .nonoperative, 37978⟩
]
def art2535 : Article := ⟨2535,"105 CMR 140.381",art2535p0⟩

-- 105 CMR 140.400 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2536p0 : Array Rule := #[
  -- The requirements of 105 CMR 140.401 through 140.404 are applicable to clinics subject to Department licensure to provide dental services.
  ⟨.scope, "The requirements of 105 CMR 140.401 through 140.404", (.fact "subject to Department licensure to provide dental services"), .no, "to clinics", [], (.fact "to clinics"), .review, 37979⟩
]
def art2536 : Article := ⟨2536,"105 CMR 140.400",art2536p0⟩

-- 105 CMR 140.401 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2537p0 : Array Rule := #[
  -- A clinic offering dental services shall at a minimum provide oral diagnostic services;
  ⟨.duty, "A clinic offering dental services", .yes, .no, "at a minimum provide oral diagnostic services", [], (.fact "at a minimum provide oral diagnostic services"), .review, 37980⟩,
  -- services to maintain oral health and prevent oral disease;
  ⟨.statement, "", .yes, .no, "services to maintain oral health and prevent oral disease;", [], (.fact "services to maintain oral health and prevent oral disease;"), .nonoperative, 37981⟩,
  -- basic restorative dental care; and services to relieve dental pain and infection.
  ⟨.statement, "", .yes, .no, "basic restorative dental care; and services to relieve dental pain and infection.", [], (.fact "basic restorative dental care; and services to relieve dental pain and infection."), .nonoperative, 37982⟩
]
def art2537 : Article := ⟨2537,"105 CMR 140.401",art2537p0⟩

-- 105 CMR 140.402 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2538p0 : Array Rule := #[
  -- (A) Each clinic shall be staffed with one or more dentists as necessary to provide or supervise the provision of dental services.
  ⟨.duty, "Each clinic", .yes, .no, "be staffed with one or more dentists as necessary to provide or supervise the provision of dental services", [], (.fact "be staffed with one or more dentists as necessary to provide or supervise the provision of dental services"), .review, 37983⟩,
  -- (B) Dental hygienists employed by the clinic shall be registered by the Board under M.G.L. c. 112, § 51.
  ⟨.duty, "Dental hygienists employed by the clinic", .yes, .no, "be registered by the Board under M.G.L. c. 112, § 51", [], (.fact "be registered by the Board under M.G.L. c. 112, § 51"), .review, 37984⟩,
  -- (C) Dental assistants employed shall be licensed pursuant to M.G.L. c. 112, § 51½ and shall meet the requirements of 234 CMR 4.11: Initial Dental Assistant Licensure for EFDA-, CA- and FTDA-qualified Individuals and 234 CMR 4.12: Initial Licensure for Dental Assistants Trained on the Job.
  ⟨.duty, "Dental assistants employed", .yes, .no, "be licensed pursuant to M.G.L. c. 112, § 51½ and shall meet the requirements of 234 CMR 4.11: Initial Dental Assistant Licensure for EFDA-, CA- and FTDA-qualified Individuals and 234 CMR 4.12: Initial Licensure for Dental Assistants Trained on the Job", [], (.both (.fact "be licensed pursuant to M.G.L. c. 112, § 51½") (.fact "meet the requirements of 234 CMR 4.11: Initial Dental Assistant Licensure for EFDA-, CA- and FTDA-qualified Individuals and 234 CMR 4.12: Initial Licensure for Dental Assistants Trained on the Job")), .review, 37985⟩
]
def art2538 : Article := ⟨2538,"105 CMR 140.402",art2538p0⟩

-- 105 CMR 140.403 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2539p0 : Array Rule := #[
  -- (A) Each clinic offering dental services shall have a written policy providing for the referral of patients to other health care providers as necessary for services that are not part of the clinic’s services.
  ⟨.duty, "Each clinic offering dental services", .yes, .no, "have a written policy providing for the referral of patients to other health care providers as necessary for services that are not part of the clinic’s services", [], (.fact "have a written policy providing for the referral of patients to other health care providers as necessary for services that are not part of the clinic’s services"), .draft, 37986⟩,
  -- (B) Each clinic shall have policies and procedures for recalling patients on a periodic basis as appropriate for the patient’s needs for dental care maintenance procedures.
  ⟨.duty, "Each clinic", .yes, .no, "have policies and procedures for recalling patients on a periodic basis as appropriate for the patient’s needs for dental care maintenance procedures", [], (.fact "have policies and procedures for recalling patients on a periodic basis as appropriate for the patient’s needs for dental care maintenance procedures"), .review, 37987⟩
]
def art2539 : Article := ⟨2539,"105 CMR 140.403",art2539p0⟩

-- 105 CMR 140.404 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2540p0 : Array Rule := #[
  -- (A) Each clinic licensed for dental services may administer local anesthesia, nitrous oxide sedation and conscious intravenous sedation.
  ⟨.permission, "Each clinic licensed for dental services", .yes, .no, "administer local anesthesia, nitrous oxide sedation and conscious intravenous sedation", [], (.fact "administer local anesthesia, nitrous oxide sedation and conscious intravenous sedation"), .review, 37988⟩,
  -- General anesthesia may not be administered, unless the clinic is licensed under 105 CMR 140.600 through 140.614 to provide surgical services.
  ⟨.ban, "General anesthesia", .yes, (.fact "unless the clinic is licensed under 105 CMR 140.600 through 140.614 to provide surgical services"), "be administered", [], (.fact "be administered"), .review, 37989⟩,
  -- (B) Conscious intravenous sedation may only be performed by individuals with appropriate training as established separately by the Commissioner as administrative guidelines.
  ⟨.permission, "Conscious intravenous sedation", .yes, .no, "only be performed by individuals with appropriate training as established separately by the Commissioner as administrative guidelines", [], (.fact "only be performed by individuals with appropriate training as established separately by the Commissioner as administrative guidelines"), .review, 37990⟩
]
def art2540 : Article := ⟨2540,"105 CMR 140.404",art2540p0⟩

-- 105 CMR 140.405 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2541p0 : Array Rule := #[
  -- A clinic that performs dental surgical procedures including, but not limited to, procedures requiring general anesthesia, advanced oral maxillofacial surgery, removal of a large tumor, or major surgery to the mandible or maxilla such as reduction of a fractured jaw must be licensed to provide surgical services pursuant to 105 CMR 140.600(B).
  ⟨.duty, "A clinic", (.fact "that performs dental surgical procedures including, but not limited to, procedures requiring general anesthesia, advanced oral maxillofacial surgery, removal of a large tumor, or major surgery to the mandible or maxilla such as reduction of a fractured jaw"), .no, "be licensed to provide surgical services pursuant to 105 CMR 140.600(B)", [], (.fact "be licensed to provide surgical services pursuant to 105 CMR 140.600(B)"), .review, 37991⟩
]
def art2541 : Article := ⟨2541,"105 CMR 140.405",art2541p0⟩

-- 105 CMR 140.450 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2542p0 : Array Rule := #[
  -- The requirements of 105 CMR 140.451 through 140.453 are applicable to clinics subject to Department licensure to provide mobile health services.
  ⟨.scope, "The requirements of 105 CMR 140.451 through 140.453", (.fact "subject to Department licensure to provide mobile health services"), .no, "to clinics", [], (.fact "to clinics"), .review, 37992⟩
]
def art2542 : Article := ⟨2542,"105 CMR 140.450",art2542p0⟩

-- 105 CMR 140.451 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2543p0 : Array Rule := #[
  -- (A) Host sites for mobile services may include community environments including, but not limited to, long-term care facilities licensed pursuant to M.G.L. c. 111, § 71, assisted living facilities, corporate or business locations, community centers, social service agencies, or churches.
  ⟨.permission, "Host sites for mobile services", .yes, .no, "include community environments including, but not limited to, long-term care facilities licensed pursuant to M.G.L. c. 111, § 71, assisted living facilities, corporate or business locations, community centers, social service agencies, or churches", [], (.fact "include community environments including, but not limited to, long-term care facilities licensed pursuant to M.G.L. c. 111, § 71, assisted living facilities, corporate or business locations, community centers, social service agencies, or churches"), .review, 37993⟩,
  -- (B) Host sites shall not include commercial office space rented by the licensed clinic.
  ⟨.ban, "Host sites", .yes, .no, "include commercial office space rented by the licensed clinic", [], (.fact "include commercial office space rented by the licensed clinic"), .draft, 37994⟩,
  -- (C) If the site is leased, rented or otherwise under the control of the clinic, the clinic must obtain approval for the site as a satellite.
  ⟨.duty, "rented or otherwise under the control of the clinic, the clinic", (.fact "If the site is leased"), .no, "obtain approval for the site as a satellite", [], (.fact "obtain approval for the site as a satellite"), .review, 37995⟩
]
def art2543 : Article := ⟨2543,"105 CMR 140.451",art2543p0⟩

-- 105 CMR 140.452 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2544p0 : Array Rule := #[
  -- (A) The clinic may not store medications at any host site.
  ⟨.ban, "The clinic", .yes, .no, "store medications at any host site", [], (.fact "store medications at any host site"), .draft, 37996⟩,
  -- (B) The clinic may not store medications overnight in a mobile, portable or mobile/portable unit.
  ⟨.ban, "The clinic", .yes, .no, "store medications overnight in a mobile, portable or mobile/portable unit", [], (.fact "store medications overnight in a mobile, portable or mobile/portable unit"), .review, 37997⟩
]
def art2544 : Article := ⟨2544,"105 CMR 140.452",art2544p0⟩

-- 105 CMR 140.453 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2545p0 : Array Rule := #[
  -- The clinic shall appropriatelyidentifythe mobile, portable or mobile/portable unit, including, if applicable, signage identifying any affiliation with the host site.
  ⟨.duty, "The clinic", (.fact "if applicable, signage identifying any affiliation with the host site"), .no, "appropriatelyidentifythe mobile, portable or mobile/portable unit, including", [], (.fact "appropriatelyidentifythe mobile, portable or mobile/portable unit, including"), .review, 37998⟩,
  -- All signage must clearly state that the unit provides mobile services, and, if applicable, state that the service is sponsored by a parent or host facility.
  ⟨.duty, "All signage", (.fact "if applicable, state that the service is sponsored by a parent or host facility"), .no, "clearly state that the unit provides mobile services, and", [], (.fact "clearly state that the unit provides mobile services, and"), .review, 37999⟩
]
def art2545 : Article := ⟨2545,"105 CMR 140.453",art2545p0⟩

-- 105 CMR 140.500 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2546p0 : Array Rule := #[
  -- To provide Mental Health Services, as that term is defined in 105 CMR 140.020, clinics must meet the requirements of 105 CMR 140.510 through 140.560.
  ⟨.duty, "To provide Mental Health Services, as", (.fact "that term is defined in 105 CMR 140.020, clinics"), .no, "meet the requirements of 105 CMR 140.510 through 140.560", [], (.fact "meet the requirements of 105 CMR 140.510 through 140.560"), .review, 38000⟩
]
def art2546 : Article := ⟨2546,"105 CMR 140.500",art2546p0⟩

-- 105 CMR 140.510 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2547p0 : Array Rule := #[
  -- For purposes of 105 CMR 140.500 through 140.560, each clinic licensed to provide mental health services shall operate a mental health program that provides, internally or by contract, in accordance with the requirements of 105 CMR 140.520, the following services, as appropriate to the patient’s chief complaint or problem:
  ⟨.duty, "For purposes of 105 CMR 140.500 through 140.560, each clinic licensed to provide mental health services", .yes, .no, "operate a mental health program that provides, internally or by contract, in accordance with the requirements of 105 CMR 140.520, the following services, as appropriate to the patient’s chief complaint or problem", [], (.fact "operate a mental health program that provides, internally or by contract, in accordance with the requirements of 105 CMR 140.520, the following services, as appropriate to the patient’s chief complaint or problem"), .review, 38001⟩,
  -- (1) intake services including, but not limited to, a substance use disorder screening;
  ⟨.statement, "", .yes, .no, "(1) intake services including, but not limited to, a substance use disorder screening;", [], (.fact "(1) intake services including, but not limited to, a substance use disorder screening;"), .nonoperative, 38002⟩,
  -- (2) evaluation and diagnostic services;
  ⟨.statement, "", .yes, .no, "(2) evaluation and diagnostic services;", [], (.fact "(2) evaluation and diagnostic services;"), .nonoperative, 38003⟩,
  -- (3) treatment planning services; (4) treatment services that include:
  ⟨.inclusion, "treatment planning services; (4) treatment services", (.fact "that"), .no, "(3) treatment planning services; (4) treatment services that include:", [], (.fact "(3) treatment planning services; (4) treatment services that include:"), .review, 38004⟩,
  -- (a) case consultation, psychotherapy and counseling;
  ⟨.statement, "", .yes, .no, "(a) case consultation, psychotherapy and counseling;", [], (.fact "(a) case consultation, psychotherapy and counseling;"), .nonoperative, 38005⟩,
  -- and (b) pharmacotherapy; (5) emergency services;
  ⟨.statement, "", .yes, .no, "and (b) pharmacotherapy; (5) emergency services;", [], (.fact "and (b) pharmacotherapy; (5) emergency services;"), .nonoperative, 38006⟩,
  -- and (6) referral services including for, but not limited to, any co-occurring substance use disorder.
  ⟨.statement, "", .yes, .no, "and (6) referral services including for, but not limited to, any co-occurring substance use disorder.", [], (.fact "and (6) referral services including for, but not limited to, any co-occurring substance use disorder."), .nonoperative, 38007⟩,
  -- Emergency services may be provided by arrangement.
  ⟨.permission, "Emergency services", .yes, .no, "be provided by arrangement", [], (.fact "be provided by arrangement"), .review, 38008⟩,
  -- If emergency services are provided by arrangement, there must be a written agreement between the clinic and the provider to meet the requirements set forth in 105 CMR 140.520(E)(1) and (2).
  ⟨.construction, "there", (.fact "If emergency services are provided by arrangement"), .no, "be a written agreement between the clinic and the provider to meet the requirements set forth in 105 CMR 140.520(E)(1) and (2)", [], (.fact "be a written agreement between the clinic and the provider to meet the requirements set forth in 105 CMR 140.520(E)(1) and (2)"), .review, 38009⟩
]
def art2547 : Article := ⟨2547,"105 CMR 140.510",art2547p0⟩

-- 105 CMR 140.520 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2548p0 : Array Rule := #[
  -- (A) Intake Services. During intake, the clinic licensed to provide mental health services must accumulate and record at least the minimally required patient information necessary to facilitate evaluation and diagnostic services and/or for referral to an appropriate professional person or agency.
  ⟨.duty, "Intake Services. During intake, the clinic licensed to provide mental health services", .yes, .no, "accumulate and record at least the minimally required patient information necessary to facilitate evaluation and diagnostic services and/or for referral to an appropriate professional person or agency", [], (.fact "accumulate and record at least the minimally required patient information necessary to facilitate evaluation and diagnostic services and/or for referral to an appropriate professional person or agency"), .review, 38010⟩,
  -- This intake must include screening for any co-occurring substance use disorder.
  ⟨.duty, "This intake", .yes, .no, "include screening for any co-occurring substance use disorder", [], (.fact "include screening for any co-occurring substance use disorder"), .draft, 38011⟩,
  -- (B) Evaluation and Diagnostic Services.
  ⟨.statement, "", .yes, .no, "(B) Evaluation and Diagnostic Services.", [], (.fact "(B) Evaluation and Diagnostic Services."), .nonoperative, 38012⟩,
  -- (1) Evaluation and diagnostic services must be documented and shall include:
  ⟨.duty, "Evaluation and diagnostic services", .yes, .no, "be documented and shall include", [], (.both (.fact "be documented") (.fact "include")), .review, 38013⟩,
  -- (a) Identification of the patients presenting complaint or problem at the time of evaluation;
  ⟨.statement, "", .yes, .no, "(a) Identification of the patients presenting complaint or problem at the time of evaluation;", [], (.fact "(a) Identification of the patients presenting complaint or problem at the time of evaluation;"), .nonoperative, 38014⟩,
  -- (b) An assessment of the current status and history of the patient’s physical and psychological health;
  ⟨.statement, "", .yes, .no, "(b) An assessment of the current status and history of the patient’s physical and psychological health;", [], (.fact "(b) An assessment of the current status and history of the patient’s physical and psychological health;"), .nonoperative, 38015⟩,
  -- (c) Current and former substance use disorder treatment, or any other related treatment, including pharmacotherapy;
  ⟨.statement, "", .yes, .no, "(c) Current and former substance use disorder treatment, or any other related treatment, including pharmacotherapy;", [], (.fact "(c) Current and former substance use disorder treatment, or any other related treatment, including pharmacotherapy;"), .nonoperative, 38016⟩,
  -- and (d) Current and former social, economic, developmental, and educational functioning, describing both strengths and needs.
  ⟨.statement, "", .yes, .no, "and (d) Current and former social, economic, developmental, and educational functioning, describing both strengths and needs.", [], (.fact "and (d) Current and former social, economic, developmental, and educational functioning, describing both strengths and needs."), .nonoperative, 38017⟩,
  -- The above assessment shall be conducted by health care providers trained in completing such an evaluation, which includes evidence-based, specialized training in the assessment of substance used disorders, as appropriate to the patient’s needs.
  ⟨.duty, "The above assessment", .yes, .no, "be conducted by health care providers trained in completing such an evaluation, which includes evidence-based, specialized training in the assessment of substance used disorders, as appropriate to the patient’s needs", [], (.fact "be conducted by health care providers trained in completing such an evaluation, which includes evidence-based, specialized training in the assessment of substance used disorders, as appropriate to the patient’s needs"), .review, 38018⟩,
  -- (2) After initiating a patient’s evaluation, but prior to completion, patient treatment may begin, provided that sufficient information to initiate treatment for the presenting complaint or problem on that day of services is obtained and that the evaluation is completed in a reasonable timeframe.
  ⟨.permission, "but prior to completion, patient treatment", (.both (.fact "After initiating a patient’s evaluation") (.fact "provided that sufficient information to initiate treatment for the presenting complaint or problem on that day of services is obtained and that the evaluation is completed in a reasonable timeframe")), .no, "begin", [], (.fact "begin"), .review, 38019⟩,
  -- When appropriate, a diagnostic evaluation shall include the finding of a formal mental status examination and a diagnosis.
  ⟨.inclusion, "a diagnostic evaluation", (.fact "When appropriate"), .no, "the finding of a formal mental status examination and a diagnosis", [], (.fact "the finding of a formal mental status examination and a diagnosis"), .review, 38020⟩,
  -- (3) When the initial evaluation indicates further assessment beyond the scope of the clinic’s capabilities, the clinic program must refer the patient to the appropriate health care provider, pursuant to 105 CMR 140.520(F).
  ⟨.duty, "the clinic program", (.fact "When the initial evaluation indicates further assessment beyond the scope of the clinic’s capabilities"), .no, "refer the patient to the appropriate health care provider, pursuant to 105 CMR 140.520(F)", [], (.fact "refer the patient to the appropriate health care provider, pursuant to 105 CMR 140.520(F)"), .review, 38021⟩,
  -- (C) Treatment Planning Services. (1) The patient’s written treatment plan shall be appropriate to the patient’s presenting complaint or problem and based on information gathered during the intake, evaluation and diagnostic process, including any substance use disorder screening results.
  ⟨.duty, "Treatment Planning Services. (1) The patient’s written treatment plan", .yes, .no, "be appropriate to the patient’s presenting complaint or problem and based on information gathered during the intake, evaluation and diagnostic process, including any substance use disorder screening results", [], (.fact "be appropriate to the patient’s presenting complaint or problem and based on information gathered during the intake, evaluation and diagnostic process, including any substance use disorder screening results"), .review, 38022⟩,
  -- The treatment plan must reflect the services delivered to address the chief complaint or problem on the date of first presentation as well as services rendered during subsequent encounters.
  ⟨.duty, "The treatment plan", .yes, .no, "reflect the services delivered to address the chief complaint or problem on the date of first presentation as well as services rendered during subsequent encounters", [], (.fact "reflect the services delivered to address the chief complaint or problem on the date of first presentation as well as services rendered during subsequent encounters"), .review, 38023⟩,
  -- As treatment progresses, further assessment and diagnostic information must be gathered and documented so as to inform longitudinal treatment planning.
  ⟨.duty, "As treatment progresses, further assessment and diagnostic information", .yes, .no, "be gathered and documented so as to inform longitudinal treatment planning", [], (.fact "be gathered and documented so as to inform longitudinal treatment planning"), .review, 38024⟩,
  -- (2) The treatment plan must include at least the following information, as appropriate to the patient’s presenting complaint or problem:
  ⟨.duty, "The treatment plan", .yes, .no, "include at least the following information, as appropriate to the patient’s presenting complaint or problem", [], (.fact "include at least the following information, as appropriate to the patient’s presenting complaint or problem"), .review, 38025⟩,
  -- (a) identified problems and needs relevant to treatment and discharge expressed in behavioral, descriptive terms;
  ⟨.statement, "", .yes, .no, "(a) identified problems and needs relevant to treatment and discharge expressed in behavioral, descriptive terms;", [], (.fact "(a) identified problems and needs relevant to treatment and discharge expressed in behavioral, descriptive terms;"), .nonoperative, 38026⟩,
  -- (b) the patient’s strengths and needs;
  ⟨.statement, "", .yes, .no, "(b) the patient’s strengths and needs;", [], (.fact "(b) the patient’s strengths and needs;"), .nonoperative, 38027⟩,
  -- (c) measurable treatment goals addressing identified problems with time guidelines for accomplishing goals;
  ⟨.statement, "", .yes, .no, "(c) measurable treatment goals addressing identified problems with time guidelines for accomplishing goals;", [], (.fact "(c) measurable treatment goals addressing identified problems with time guidelines for accomplishing goals;"), .nonoperative, 38028⟩,
  -- (d) identified clinical interventions, including pharmacotherapy, to obtain treatment goals;
  ⟨.statement, "", .yes, .no, "(d) identified clinical interventions, including pharmacotherapy, to obtain treatment goals;", [], (.fact "(d) identified clinical interventions, including pharmacotherapy, to obtain treatment goals;"), .nonoperative, 38029⟩,
  -- (e) evidence of patient involvement in formulation of the treatment plan;
  ⟨.statement, "", .yes, .no, "(e) evidence of patient involvement in formulation of the treatment plan;", [], (.fact "(e) evidence of patient involvement in formulation of the treatment plan;"), .nonoperative, 38030⟩,
  -- (f) clearly defined staff responsibilities and assignments for implementing the plan;
  ⟨.statement, "", .yes, .no, "(f) clearly defined staff responsibilities and assignments for implementing the plan;", [], (.fact "(f) clearly defined staff responsibilities and assignments for implementing the plan;"), .nonoperative, 38031⟩,
  -- (g) the date the plan was last reviewed and/or revised;
  ⟨.statement, "", .yes, .no, "(g) the date the plan was last reviewed and/or revised;", [], (.fact "(g) the date the plan was last reviewed and/or revised;"), .nonoperative, 38032⟩,
  -- and (h) the signatures and licenses and/or degrees of staff involved in the review and/or revision.
  ⟨.statement, "", .yes, .no, "and (h) the signatures and licenses and/or degrees of staff involved in the review and/or revision.", [], (.fact "and (h) the signatures and licenses and/or degrees of staff involved in the review and/or revision."), .nonoperative, 38033⟩
]
def art2548p1 : Array Rule := #[
  -- (3) The treatment plan must be revised as necessaryto reflect current problems, specific and concrete goals, and treatments.
  ⟨.duty, "The treatment plan", .yes, .no, "be revised as necessaryto reflect current problems, specific and concrete goals, and treatments", [], (.fact "be revised as necessaryto reflect current problems, specific and concrete goals, and treatments"), .review, 38034⟩,
  -- (D) Treatment Services. (1) Case Consultation, Psychotherapy, and Counseling Services.
  ⟨.statement, "", .yes, .no, "(D) Treatment Services. (1) Case Consultation, Psychotherapy, and Counseling Services.", [], (.fact "(D) Treatment Services. (1) Case Consultation, Psychotherapy, and Counseling Services."), .nonoperative, 38035⟩,
  -- These services must include case consultation, individual, group, couple, and familytherapies provided byand/or supervised by the mental health professionals identified in 105 CMR 140.530(C).
  ⟨.duty, "These services", .yes, .no, "include case consultation, individual, group, couple, and familytherapies provided byand/or supervised by the mental health professionals identified in 105 CMR 140.530(C)", [], (.fact "include case consultation, individual, group, couple, and familytherapies provided byand/or supervised by the mental health professionals identified in 105 CMR 140.530(C)"), .review, 38036⟩,
  -- There must be documentation of progress towards defined treatment plan goals as a result of the clinical intervention(s).
  ⟨.duty, "There", .yes, .no, "be documentation of progress towards defined treatment plan goals as a result of the clinical intervention(s)", [], (.fact "be documentation of progress towards defined treatment plan goals as a result of the clinical intervention(s)"), .review, 38037⟩,
  -- (2) Pharmacotherapy Services. These services must include, but are not limited to, an assessment of the patient’s psychiatric symptoms and disorders, health status including medical conditions and medications, use or misuse of alcohol or other substancesand prior experience with psychiatric medications.
  ⟨.duty, "Pharmacotherapy Services. These services", .yes, .no, "include, but are not limited to, an assessment of the patient’s psychiatric symptoms and disorders, health status including medical conditions and medications, use or misuse of alcohol or other substancesand prior experience with psychiatric medications", [], (.fact "include, but are not limited to, an assessment of the patient’s psychiatric symptoms and disorders, health status including medical conditions and medications, use or misuse of alcohol or other substancesand prior experience with psychiatric medications"), .review, 38038⟩,
  -- Services also include medication prescribing, reviewing, and monitoring by a prescriber working within the scope of their training and license.
  ⟨.inclusion, "Services also", .yes, .no, "medication prescribing, reviewing, and monitoring by a prescriber working within the scope of their training and license", [], (.fact "medication prescribing, reviewing, and monitoring by a prescriber working within the scope of their training and license"), .review, 38039⟩,
  -- The services may also include administration of medications in accordance with a prescribing practitioner's order or prescription.
  ⟨.permission, "The services", .yes, .no, "also include administration of medications in accordance with a prescribing practitioner's order or prescription", [], (.fact "also include administration of medications in accordance with a prescribing practitioner's order or prescription"), .review, 38040⟩,
  -- The clinic may contract with appropriately licensed individuals with the authority to prescribe medications.
  ⟨.permission, "The clinic", .yes, .no, "contract with appropriately licensed individuals with the authority to prescribe medications", [], (.fact "contract with appropriately licensed individuals with the authority to prescribe medications"), .draft, 38041⟩,
  -- (3) When necessary treatment services for a patient are beyond the scope of the clinic’s capabilities, the clinic program must refer the patient to the appropriate health care provider, pursuant to 105 CMR 140.520(F).
  ⟨.duty, "the clinic program", (.fact "When necessary treatment services for a patient are beyond the scope of the clinic’s capabilities"), .no, "refer the patient to the appropriate health care provider, pursuant to 105 CMR 140.520(F)", [], (.fact "refer the patient to the appropriate health care provider, pursuant to 105 CMR 140.520(F)"), .review, 38042⟩,
  -- (E) Emergency Services. Each clinic licensed to provide mental health services must provide clinic coverage 24 hours aper day, seven days per week that includes evaluation, diagnosis, and disposition services for an existing patient's presenting crisis, including short-term intervention and/or referral, and must have a written policy addressing emergency treatment referral for patients and individuals pursuant to 105 CMR 140.305(A).
  ⟨.duty, "Emergency Services. Each clinic licensed to provide mental health services", .yes, .no, "provide clinic coverage 24 hours aper day, seven days per week that includes evaluation, diagnosis, and disposition services for an existing patient's presenting crisis, including short-term intervention and/or referral, and must have a written policy addressing emergency treatment referral for patients and individuals pursuant to 105 CMR 140.305(A)", [], (.both (.fact "provide clinic coverage 24 hours aper day, seven days per week that includes evaluation, diagnosis, and disposition services for an existing patient's presenting crisis, including short-term intervention and/or referral,") (.fact "have a written policy addressing emergency treatment referral for patients and individuals pursuant to 105 CMR 140.305(A)")), .review, 38043⟩,
  -- Such coverage must include telephone coverage that provides qualified professionals who are available to talk with patients over the telephone during nonbusiness hours and, if indicated, arrange for further care and assistance directly or through referrals in real time.
  ⟨.duty, "Such coverage", (.fact "if indicated, arrange for further care and assistance directly or through referrals in real time"), .no, "include telephone coverage that provides qualified professionals who are available to talk with patients over the telephone during nonbusiness hours and", [], (.fact "include telephone coverage that provides qualified professionals who are available to talk with patients over the telephone during nonbusiness hours and"), .review, 38044⟩,
  -- (a) During nonbusiness hours, a prerecorded message will not fulfill 105 CMR 140.520(E) requirement for access to a qualified professional by phone.
  ⟨.ban, "a prerecorded message", (.fact "During nonbusiness hours"), .no, "fulfill 105 CMR 140.520(E) requirement for access to a qualified professional by phone", [], (.fact "fulfill 105 CMR 140.520(E) requirement for access to a qualified professional by phone"), .review, 38045⟩,
  -- (b) Clinics are expected to keep a current on call roster of clinicians available to speak with patients at all times, as well as information on available regional services.
  ⟨.statement, "", .yes, .no, "(b) Clinics are expected to keep a current on call roster of clinicians available to speak with patients at all times, as well as information on available regional services.", [], (.fact "(b) Clinics are expected to keep a current on call roster of clinicians available to speak with patients at all times, as well as information on available regional services."), .nonoperative, 38046⟩,
  -- (F) Referral Services. Each clinic licensed to provide mental health services must have written policies and procedures that address the referral of patients to the appropriate health care providers including, but not limited to, substance use disorder providers, should the patient’s identified health needs exceed the scope of services provided by the clinic’s mental health service.
  ⟨.duty, "Referral Services. Each clinic licensed to provide mental health services", .yes, .no, "have written policies and procedures that address the referral of patients to the appropriate health care providers including, but not limited to, substance use disorder providers, should the patient’s identified health needs exceed the scope of services provided by the clinic’s mental health service", [], (.fact "have written policies and procedures that address the referral of patients to the appropriate health care providers including, but not limited to, substance use disorder providers, should the patient’s identified health needs exceed the scope of services provided by the clinic’s mental health service"), .review, 38047⟩,
  -- Such policies and procedures must also address emergency referral, including for voluntary and involuntary commitments to psychiatric hospitals.
  ⟨.duty, "Such policies and procedures", .yes, .no, "also address emergency referral, including for voluntary and involuntary commitments to psychiatric hospitals", [], (.fact "also address emergency referral, including for voluntary and involuntary commitments to psychiatric hospitals"), .review, 38048⟩,
  -- (G) Other services not specifically listed in 105 CMR 140.520 that enhance and augment the required or adequate mental health services, such as case management or community rehabilitation support, may be but are not required to be provided by the licensed clinic.
  ⟨.permission, "Other services not specifically listed in 105 CMR 140.520", (.fact "that enhance and augment the required or adequate mental health services, such as case management or community rehabilitation support"), .no, "be but are not required to be provided by the licensed clinic", [], (.fact "be but are not required to be provided by the licensed clinic"), .review, 38049⟩
]
def art2548 : Article := ⟨2548,"105 CMR 140.520",(art2548p0 ++ art2548p1)⟩

-- 105 CMR 140.530 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2549p0 : Array Rule := #[
  -- (A) A clinic providing mental health services must provide a multidisciplinary staff who meets the requirements set forth at 105 CMR 140.530(B), and shall ensure an adequate number of staff are available to fulfill the program’s objectives, including substance use disorder screening, as appropriate.
  ⟨.duty, "A clinic providing mental health services", .yes, .no, "provide a multidisciplinary staff who meets the requirements set forth at 105 CMR 140.530(B), and shall ensure an adequate number of staff are available to fulfill the program’s objectives, including substance use disorder screening, as appropriate", [], (.both (.fact "provide a multidisciplinary staff who meets the requirements set forth at 105 CMR 140.530(B),") (.fact "ensure an adequate number of staff are available to fulfill the program’s objectives, including substance use disorder screening, as appropriate")), .review, 38050⟩,
  -- The staff may also include other related mental health professionals necessary for the provision of intake, evaluation, diagnostic and treatment services.
  ⟨.permission, "The staff", .yes, .no, "also include other related mental health professionals necessary for the provision of intake, evaluation, diagnostic and treatment services", [], (.fact "also include other related mental health professionals necessary for the provision of intake, evaluation, diagnostic and treatment services"), .review, 38051⟩,
  -- The staff must be appropriately trained to assess and treat mental health conditions, which may include co- occurring substance use disorders.
  ⟨.duty, "The staff", .yes, .no, "be appropriately trained to assess and treat mental health conditions, which may include co- occurring substance use disorders", [], (.fact "be appropriately trained to assess and treat mental health conditions, which may include co- occurring substance use disorders"), .review, 38052⟩,
  -- (B) Personnel Qualifications. (1) The clinic must have on staff or contract with a psychiatrist who is a physician, as defined in 105 CMR 140.020, and who is board certified by the American Board of Psychiatry and Neurology or the American Osteopathic Board of Neurology and Psychiatry, or eligible for such certification.
  ⟨.duty, "Personnel Qualifications. (1) The clinic", .yes, .no, "have on staff or contract with a psychiatrist who is a physician, as defined in 105 CMR 140.020, and who is board certified by the American Board of Psychiatry and Neurology or the American Osteopathic Board of Neurology and Psychiatry, or eligible for such certification", [], (.fact "have on staff or contract with a psychiatrist who is a physician, as defined in 105 CMR 140.020, and who is board certified by the American Board of Psychiatry and Neurology or the American Osteopathic Board of Neurology and Psychiatry, or eligible for such certification"), .review, 38053⟩,
  -- Such psychiatrist shall be responsible for prescribing, or monitoring and supervising, the prescription of all medications.
  ⟨.duty, "Such psychiatrist", .yes, .no, "be responsible for prescribing, or monitoring and supervising, the prescription of all medications", [], (.fact "be responsible for prescribing, or monitoring and supervising, the prescription of all medications"), .review, 38054⟩,
  -- (2) In addition to the requirements of 105 CMR 140.530(B)(1), the multidisciplinary staff must include at least two of the following types of mental health professionals:
  ⟨.duty, "In addition to the requirements of 105 CMR 140.530(B)(1), the multidisciplinary staff", .yes, .no, "include at least two of the following types of mental health professionals", [], (.fact "include at least two of the following types of mental health professionals"), .review, 38055⟩,
  -- (a) Psychologist. A psychologist licensed by the Massachusetts Board of Registration of Psychologists pursuant to M.G.L. c. 112, §§ 118 through 127, and 251 CMR 3.00: Registration of Psychologists.
  ⟨.statement, "", .yes, .no, "(a) Psychologist. A psychologist licensed by the Massachusetts Board of Registration of Psychologists pursuant to M.G.L. c. 112, §§ 118 through 127, and 251 CMR 3.00: Registration of Psychologists.", [], (.fact "(a) Psychologist. A psychologist licensed by the Massachusetts Board of Registration of Psychologists pursuant to M.G.L. c. 112, §§ 118 through 127, and 251 CMR 3.00: Registration of Psychologists."), .nonoperative, 38056⟩,
  -- (b) Social Worker. A licensed independent clinical social worker.
  ⟨.statement, "", .yes, .no, "(b) Social Worker. A licensed independent clinical social worker.", [], (.fact "(b) Social Worker. A licensed independent clinical social worker."), .nonoperative, 38057⟩,
  -- (c) Psychiatric Nurse. A registered nurse with a master’s degree in psychiatric nursing licensed by the Board of Registration in Nursing pursuant to M.G.L. c. 112, § 80B, and 244 CMR 3.00: Registered Nurse and Licensed Practical Nurse.
  ⟨.statement, "", .yes, .no, "(c) Psychiatric Nurse. A registered nurse with a master’s degree in psychiatric nursing licensed by the Board of Registration in Nursing pursuant to M.G.L. c. 112, § 80B, and 244 CMR 3.00: Registered Nurse and Licensed Practical Nurse.", [], (.fact "(c) Psychiatric Nurse. A registered nurse with a master’s degree in psychiatric nursing licensed by the Board of Registration in Nursing pursuant to M.G.L. c. 112, § 80B, and 244 CMR 3.00: Registered Nurse and Licensed Practical Nurse."), .nonoperative, 38058⟩,
  -- (d) Psychiatric Nurse Mental Health Clinical Specialist.
  ⟨.statement, "", .yes, .no, "(d) Psychiatric Nurse Mental Health Clinical Specialist.", [], (.fact "(d) Psychiatric Nurse Mental Health Clinical Specialist."), .nonoperative, 38059⟩,
  -- A psychiatric nurse mental health clinical specialist licensed by the Board of Registration in Nursing pursuant to M.G.L. c. 112, § 80B, and 244 CMR 4.00: Advanced Practice Registered Nursing.
  ⟨.statement, "", .yes, .no, "A psychiatric nurse mental health clinical specialist licensed by the Board of Registration in Nursing pursuant to M.G.L. c. 112, § 80B, and 244 CMR 4.00: Advanced Practice Registered Nursing.", [], (.fact "A psychiatric nurse mental health clinical specialist licensed by the Board of Registration in Nursing pursuant to M.G.L. c. 112, § 80B, and 244 CMR 4.00: Advanced Practice Registered Nursing."), .nonoperative, 38060⟩,
  -- (e) Licensed Mental Health Counselor.
  ⟨.statement, "", .yes, .no, "(e) Licensed Mental Health Counselor.", [], (.fact "(e) Licensed Mental Health Counselor."), .nonoperative, 38061⟩,
  -- A licensed mental health counselor licensed by the Board of Registration of Allied Mental Health and Human Service Professions pursuant to M.G.L. c. 112, § 165, and 262 CMR 2.00: Requirements for Licensure as a Mental Health Counselor.
  ⟨.statement, "", .yes, .no, "A licensed mental health counselor licensed by the Board of Registration of Allied Mental Health and Human Service Professions pursuant to M.G.L. c. 112, § 165, and 262 CMR 2.00: Requirements for Licensure as a Mental Health Counselor.", [], (.fact "A licensed mental health counselor licensed by the Board of Registration of Allied Mental Health and Human Service Professions pursuant to M.G.L. c. 112, § 165, and 262 CMR 2.00: Requirements for Licensure as a Mental Health Counselor."), .nonoperative, 38062⟩,
  -- (f) Licensed Alcohol and Drug Counselor.
  ⟨.statement, "", .yes, .no, "(f) Licensed Alcohol and Drug Counselor.", [], (.fact "(f) Licensed Alcohol and Drug Counselor."), .nonoperative, 38063⟩,
  -- An alcohol and drug counselor licensed by the Department pursuant to 105 CMR 168.000: Licensure of Alcohol and Drug Counselors.
  ⟨.statement, "", .yes, .no, "An alcohol and drug counselor licensed by the Department pursuant to 105 CMR 168.000: Licensure of Alcohol and Drug Counselors.", [], (.fact "An alcohol and drug counselor licensed by the Department pursuant to 105 CMR 168.000: Licensure of Alcohol and Drug Counselors."), .nonoperative, 38064⟩,
  -- (g) Other Licensed Mental Health and Substance Use Disorder Practitioners.
  ⟨.statement, "", .yes, .no, "(g) Other Licensed Mental Health and Substance Use Disorder Practitioners.", [], (.fact "(g) Other Licensed Mental Health and Substance Use Disorder Practitioners."), .nonoperative, 38065⟩,
  -- Other mental health and substance use disorder practitioners licensed by the Division of Professional Licensure, the Department or any Board of Registration and deemed by the Department to be mental health and substance use disorder professionals.
  ⟨.statement, "", .yes, .no, "Other mental health and substance use disorder practitioners licensed by the Division of Professional Licensure, the Department or any Board of Registration and deemed by the Department to be mental health and substance use disorder professionals.", [], (.fact "Other mental health and substance use disorder practitioners licensed by the Division of Professional Licensure, the Department or any Board of Registration and deemed by the Department to be mental health and substance use disorder professionals."), .nonoperative, 38066⟩,
  -- (3) A clinic whose mental health service consists solely of a psychiatric day treatment program as defined in 105 CMR 140.020 may substitute a rehabilitation counselor or occupational therapist as defined in 105 CMR 140.530(B)(3)(a) and (b) for one of the professionals listed in 105 CMR 140.530(B)(2)(b) through (g):
  ⟨.permission, "A clinic", (.fact "whose mental health service consists solely of a psychiatric day treatment program as defined in 105 CMR 140.020"), .no, "substitute a rehabilitation counselor or occupational therapist as defined in 105 CMR 140.530(B)(3)(a) and (b) for one of the professionals listed in 105 CMR 140.530(B)(2)(b) through (g)", [], (.fact "substitute a rehabilitation counselor or occupational therapist as defined in 105 CMR 140.530(B)(3)(a) and (b) for one of the professionals listed in 105 CMR 140.530(B)(2)(b) through (g)"), .review, 38067⟩,
  -- (a) Rehabilitation Counselor. An individual who has at least a master’s degree in rehabilitation or vocational counseling and one year’s full-time supervised experience in a mental health setting, or its equivalent.
  ⟨.statement, "", .yes, .no, "(a) Rehabilitation Counselor. An individual who has at least a master’s degree in rehabilitation or vocational counseling and one year’s full-time supervised experience in a mental health setting, or its equivalent.", [], (.fact "(a) Rehabilitation Counselor. An individual who has at least a master’s degree in rehabilitation or vocational counseling and one year’s full-time supervised experience in a mental health setting, or its equivalent."), .nonoperative, 38068⟩,
  -- (b) Occupational Therapist. An individual licensed by the Massachusetts Board of Registration of Allied Health Professions and currently certified or eligible for certification by the American Occupational Therapy Association.
  ⟨.statement, "", .yes, .no, "(b) Occupational Therapist. An individual licensed by the Massachusetts Board of Registration of Allied Health Professions and currently certified or eligible for certification by the American Occupational Therapy Association.", [], (.fact "(b) Occupational Therapist. An individual licensed by the Massachusetts Board of Registration of Allied Health Professions and currently certified or eligible for certification by the American Occupational Therapy Association."), .nonoperative, 38069⟩,
  -- The occupational therapist must have at least one year of experience in a mental health setting.
  ⟨.duty, "The occupational therapist", .yes, .no, "have at least one year of experience in a mental health setting", [⟨"at least one year",.ge,1,1,"year"⟩], (.fact "have at least one year of experience in a mental health setting"), .draft, 38070⟩,
  -- (C) Mental Health Clinic Leadership Responsibilities.
  ⟨.statement, "", .yes, .no, "(C) Mental Health Clinic Leadership Responsibilities.", [], (.fact "(C) Mental Health Clinic Leadership Responsibilities."), .nonoperative, 38071⟩,
  -- In addition to the requirements at 105 CMR 140.310 through 140.312, clinics with a licensed mental health service must designate a lead for the mental health service who meets the qualifications outlined in 105 CMR 140.530(B)(1) or 140.530(B)(2)(a) through (e) and who is responsible for establishing all administrative policies and protocols for the mental health service;
  ⟨.duty, "In addition to the requirements at 105 CMR 140.310 through 140.312, clinics with a licensed mental health service", .yes, .no, "designate a lead for the mental health service who meets the qualifications outlined in 105 CMR 140.530(B)(1) or 140.530(B)(2)(a) through (e) and who is responsible for establishing all administrative policies and protocols for the mental health service", [], (.fact "designate a lead for the mental health service who meets the qualifications outlined in 105 CMR 140.530(B)(1) or 140.530(B)(2)(a) through (e) and who is responsible for establishing all administrative policies and protocols for the mental health service"), .review, 38072⟩,
  -- provided that standards informing medical policies and protocols must be approved by medical personnel.
  ⟨.duty, "", (.fact "provided that standards informing medical policies and protocols"), .no, "be approved by medical personnel", [], (.fact "be approved by medical personnel"), .review, 38073⟩
]
def art2549p1 : Array Rule := #[
  -- The professional services director, as required by 105 CMR 140.311, may be designated the mental health clinic lead if such director is a mental health professional listed in 105 CMR 140.530(B).
  ⟨.permission, "The professional services director, as required by 105 CMR 140.311", (.fact "if such director is a mental health professional listed in 105 CMR 140.530(B)"), .no, "be designated the mental health clinic lead", [], (.fact "be designated the mental health clinic lead"), .review, 38074⟩,
  -- (D) Supervision. All staff members other than those meeting the qualifications set forth in 105 CMR 140.530(B) must be clinically supervised on a regular basis by licensed professional staff members as defined in 105 CMR 140.530(B).
  ⟨.duty, "Supervision. All staff members", .yes, (.fact "other than those meeting the qualifications set forth in 105 CMR 140.530(B)"), "be clinically supervised on a regular basis by licensed professional staff members as defined in 105 CMR 140.530(B)", [], (.fact "be clinically supervised on a regular basis by licensed professional staff members as defined in 105 CMR 140.530(B)"), .review, 38075⟩,
  -- The documentation of supervision must be available for review.
  ⟨.duty, "The documentation of supervision", .yes, .no, "be available for review", [], (.fact "be available for review"), .review, 38076⟩
]
def art2549 : Article := ⟨2549,"105 CMR 140.530",(art2549p0 ++ art2549p1)⟩

-- 105 CMR 140.540 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2550p0 : Array Rule := #[
  -- (A) The clinic must establish a case review process that includes a review of each patient’s treatment plan and progress including, but not limited to, a patient’s prescribed medication.
  ⟨.duty, "The clinic", .yes, .no, "establish a case review process that includes a review of each patient’s treatment plan and progress including, but not limited to, a patient’s prescribed medication", [], (.fact "establish a case review process that includes a review of each patient’s treatment plan and progress including, but not limited to, a patient’s prescribed medication"), .review, 38077⟩,
  -- (B) Case review shall be conducted by one or more members of the multidisciplinary staff as defined in 105 CMR 140.530(B).
  ⟨.duty, "Case review", .yes, .no, "be conducted by one or more members of the multidisciplinary staff as defined in 105 CMR 140.530(B)", [], (.fact "be conducted by one or more members of the multidisciplinary staff as defined in 105 CMR 140.530(B)"), .review, 38078⟩,
  -- (C) Case review shall not be completed by the mental health professional(s) responsible for implementing the patient’s treatment plan.
  ⟨.ban, "Case review", .yes, .no, "be completed by the mental health professional(s) responsible for implementing the patient’s treatment plan", [], (.fact "be completed by the mental health professional(s) responsible for implementing the patient’s treatment plan"), .review, 38079⟩,
  -- (D) Case reviews must be conducted as necessary, but at least once a year or at discharge.
  ⟨.duty, "Case reviews", .yes, .no, "be conducted as necessary, but at least once a year or at discharge", [], (.fact "be conducted as necessary, but at least once a year or at discharge"), .review, 38080⟩,
  -- The frequency of case reviews shall be based upon the patient’s current problems, specific and concrete goals and treatment.
  ⟨.duty, "The frequency of case reviews", (.fact "upon the patient’s current problems, specific and concrete goals and treatment"), .no, "be based", [], (.fact "be based"), .review, 38081⟩
]
def art2550 : Article := ⟨2550,"105 CMR 140.540",art2550p0⟩

-- 105 CMR 140.550 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2551p0 : Array Rule := #[
  -- In addition to the requirements at 105 CMR 140.302, clinics with a licensed mental health service must comply with the following:
  ⟨.duty, "In addition to the requirements at 105 CMR 140.302, clinics with a licensed mental health service", .yes, .no, "comply with the following", [], (.fact "comply with the following"), .review, 38082⟩,
  -- (A) Documentation of the delivery of mental health services, which may include substance use disorder treatment, including progress notes or statements recorded by the mental health professionals who are responsible for implementing the patient’s treatment plan.
  ⟨.permission, "Documentation of the delivery of mental health services", (.fact "which"), .no, "include substance use disorder treatment, including progress notes or statements recorded by the mental health professionals who are responsible for implementing the patient’s treatment plan", [], (.fact "include substance use disorder treatment, including progress notes or statements recorded by the mental health professionals who are responsible for implementing the patient’s treatment plan"), .review, 38083⟩,
  -- In the case of unlicensed clinicians recording progress notes or implementing treatment plans, a licensed clinician is responsible for clinical oversight of all clinical activities.
  ⟨.statement, "", .yes, .no, "In the case of unlicensed clinicians recording progress notes or implementing treatment plans, a licensed clinician is responsible for clinical oversight of all clinical activities.", [], (.fact "In the case of unlicensed clinicians recording progress notes or implementing treatment plans, a licensed clinician is responsible for clinical oversight of all clinical activities."), .nonoperative, 38084⟩,
  -- (B) Patient records must be created and maintained in accordance with all federal and state laws, regulations, and requirements applicable to the services provided.
  ⟨.duty, "Patient records", .yes, .no, "be created and maintained in accordance with all federal and state laws, regulations, and requirements applicable to the services provided", [], (.fact "be created and maintained in accordance with all federal and state laws, regulations, and requirements applicable to the services provided"), .review, 38085⟩
]
def art2551 : Article := ⟨2551,"105 CMR 140.550",art2551p0⟩

-- 105 CMR 140.560 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2552p0 : Array Rule := #[
  -- (A) A mental health outreach program must be operated by a clinic licensed to provide mental health services.
  ⟨.duty, "A mental health outreach program", .yes, .no, "be operated by a clinic licensed to provide mental health services", [], (.fact "be operated by a clinic licensed to provide mental health services"), .review, 38086⟩,
  -- (B) Outreach programs shall be operated in conformance with the standards for mental health services contained in 105 CMR 140.500 through 140.550.
  ⟨.duty, "Outreach programs", .yes, .no, "be operated in conformance with the standards for mental health services contained in 105 CMR 140.500 through 140.550", [], (.fact "be operated in conformance with the standards for mental health services contained in 105 CMR 140.500 through 140.550"), .review, 38087⟩,
  -- (C) Outreach services may include diagnostic services and treatment services, including emergency services provided to patients in their homes or other community environments.
  ⟨.permission, "Outreach services", .yes, .no, "include diagnostic services and treatment services, including emergency services provided to patients in their homes or other community environments", [], (.fact "include diagnostic services and treatment services, including emergency services provided to patients in their homes or other community environments"), .review, 38088⟩,
  -- (D) Documentation of services delivered in settings other than the clinic must describe the place of service in which the care was delivered.
  ⟨.duty, "Documentation of services delivered in settings", .yes, (.fact "other than the clinic"), "describe the place of service in which the care was delivered", [], (.fact "describe the place of service in which the care was delivered"), .draft, 38089⟩,
  -- (E) When outreach services must be provided in buildings with community health or social service uses, the site will be maintained in a safe and sanitary manner.
  ⟨.duty, "", (.fact "When outreach services"), .no, "be provided in buildings with community health or social service uses, the site will be maintained in a safe and sanitary manner", [], (.fact "be provided in buildings with community health or social service uses, the site will be maintained in a safe and sanitary manner"), .review, 38090⟩,
  -- (F) If the mental health outreach program site is leased, rented or otherwise under the control of the clinic, the clinic must obtain approval for the mental health outreach program as a satellite.
  ⟨.duty, "rented or otherwise under the control of the clinic, the clinic", (.fact "If the mental health outreach program site is leased"), .no, "obtain approval for the mental health outreach program as a satellite", [], (.fact "obtain approval for the mental health outreach program as a satellite"), .review, 38091⟩
]
def art2552 : Article := ⟨2552,"105 CMR 140.560",art2552p0⟩

-- 105 CMR 140.600 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2553p0 : Array Rule := #[
  -- (A) The requirements of 105 CMR 140.600 through 140.614 are applicable to clinics subject to Department licensure to provide surgical services.
  ⟨.scope, "The requirements of 105 CMR 140.600 through 140.614", (.fact "subject to Department licensure to provide surgical services"), .no, "to clinics", [], (.fact "to clinics"), .review, 38092⟩,
  -- (B) A clinic may perform surgery, including those dental surgical procedures set forth in 105 CMR 140.600(C), only if specifically licensed to do so by the Department, unless it performs only simple surgical procedures such as incision and drainage or suturing of simple lacerations.
  ⟨.permission, "A clinic", (.fact "only if specifically licensed to do so by the Department, unless it performs only simple surgical procedures such as incision and drainage or suturing of simple lacerations"), .no, "perform surgery, including those dental surgical procedures set forth in 105 CMR 140.600(C)", [], (.fact "perform surgery, including those dental surgical procedures set forth in 105 CMR 140.600(C)"), .review, 38093⟩,
  -- (C) Dental surgical procedures for which a clinic must be licensed pursuant to 105 CMR 140.600(B) include procedures requiring general anesthesia;
  ⟨.duty, "Dental surgical procedures for", (.fact "which a clinic"), .no, "be licensed pursuant to 105 CMR 140.600(B) include procedures requiring general anesthesia", [], (.fact "be licensed pursuant to 105 CMR 140.600(B) include procedures requiring general anesthesia"), .review, 38094⟩,
  -- advanced oral maxillofacial surgery;
  ⟨.statement, "", .yes, .no, "advanced oral maxillofacial surgery;", [], (.fact "advanced oral maxillofacial surgery;"), .nonoperative, 38095⟩,
  -- removal of a large tumor; or major surgery to the mandible or maxilla such as reduction of a fractured jaw.
  ⟨.statement, "", .yes, .no, "removal of a large tumor; or major surgery to the mandible or maxilla such as reduction of a fractured jaw.", [], (.fact "removal of a large tumor; or major surgery to the mandible or maxilla such as reduction of a fractured jaw."), .nonoperative, 38096⟩,
  -- (D) A clinic may perform surgical procedures under regional or general anesthesia only if licensed to provide surgical services.
  ⟨.permission, "A clinic", (.fact "only if licensed to provide surgical services"), .no, "perform surgical procedures under regional or general anesthesia", [], (.fact "perform surgical procedures under regional or general anesthesia"), .review, 38097⟩,
  -- (E) No clinic may perform cardiac catheterization services.
  ⟨.ban, "clinic", .yes, .no, "perform cardiac catheterization services", [], (.fact "perform cardiac catheterization services"), .draft, 38098⟩
]
def art2553 : Article := ⟨2553,"105 CMR 140.600",art2553p0⟩

-- 105 CMR 140.601 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2554p0 : Array Rule := #[
  -- A clinic licensed to perform surgery must comply with the standards of the Medicare Conditions of Participation for Ambulatory Surgical Services set forth in 42 CFR 416.42(a)(I) relating to anesthesia risk and evaluation;
  ⟨.duty, "A clinic licensed to perform surgery", .yes, .no, "comply with the standards of the Medicare Conditions of Participation for Ambulatory Surgical Services set forth in 42 CFR 416.42(a)(I) relating to anesthesia risk and evaluation", [], (.fact "comply with the standards of the Medicare Conditions of Participation for Ambulatory Surgical Services set forth in 42 CFR 416.42(a)(I) relating to anesthesia risk and evaluation"), .review, 38099⟩,
  -- 42 CFR 416.44(a)(1) and (2) relating to physical environment;
  ⟨.statement, "", .yes, .no, "42 CFR 416.44(a)(1) and (2) relating to physical environment;", [], (.fact "42 CFR 416.44(a)(1) and (2) relating to physical environment;"), .nonoperative, 38100⟩,
  -- 42 CFR 416.44(c) relating to emergency equipment;
  ⟨.statement, "", .yes, .no, "42 CFR 416.44(c) relating to emergency equipment;", [], (.fact "42 CFR 416.44(c) relating to emergency equipment;"), .nonoperative, 38101⟩,
  -- and 42 CFR 416.44(d) relating to emergency personnel.
  ⟨.statement, "", .yes, .no, "and 42 CFR 416.44(d) relating to emergency personnel.", [], (.fact "and 42 CFR 416.44(d) relating to emergency personnel."), .nonoperative, 38102⟩,
  -- Clinics administering general anesthesia shall also comply with 42 CFR 416.44(b) of the Medicare Conditions of Participation relating to safety from fire.
  ⟨.duty, "Clinics administering general anesthesia", .yes, .no, "also comply with 42 CFR 416.44(b) of the Medicare Conditions of Participation relating to safety from fire", [], (.fact "also comply with 42 CFR 416.44(b) of the Medicare Conditions of Participation relating to safety from fire"), .review, 38103⟩
]
def art2554 : Article := ⟨2554,"105 CMR 140.601",art2554p0⟩

-- 105 CMR 140.602 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2555p0 : Array Rule := #[
  -- (A) Surgical staff shall be granted privileges to perform only those surgical procedures that they are legally and professionally qualified to perform.
  ⟨.duty, "Surgical staff", .yes, .no, "be granted privileges to perform only those surgical procedures that they are legally and professionally qualified to perform", [], (.fact "be granted privileges to perform only those surgical procedures that they are legally and professionally qualified to perform"), .review, 38104⟩,
  -- (B) Anesthesia staff shall be granted privileges to administer anesthesia, including conscious intravenous sedation, only in accordance with their legal and professional qualifications.
  ⟨.duty, "Anesthesia staff", .yes, .no, "be granted privileges to administer anesthesia, including conscious intravenous sedation, only in accordance with their legal and professional qualifications", [], (.fact "be granted privileges to administer anesthesia, including conscious intravenous sedation, only in accordance with their legal and professional qualifications"), .review, 38105⟩,
  -- (C) Surgical and anesthesia privileges shall be granted by the governing body based on the recommendation of the Surgery Director or Anesthesia Director.
  ⟨.duty, "Surgical and anesthesia privileges", .yes, .no, "be granted by the governing body based on the recommendation of the Surgery Director or Anesthesia Director", [], (.fact "be granted by the governing body based on the recommendation of the Surgery Director or Anesthesia Director"), .review, 38106⟩,
  -- (D) The clinic shall maintain a list of individuals granted surgical and/or anesthesia privileges including each individual’s name, profession, specialty and the surgical procedures he or she is permitted to perform or the type of anesthesia he or she is permitted to administer.
  ⟨.duty, "The clinic", .yes, .no, "maintain a list of individuals granted surgical and/or anesthesia privileges including each individual’s name, profession, specialty and the surgical procedures he or she is permitted to perform or the type of anesthesia he or she is permitted to administer", [], (.fact "maintain a list of individuals granted surgical and/or anesthesia privileges including each individual’s name, profession, specialty and the surgical procedures he or she is permitted to perform or the type of anesthesia he or she is permitted to administer"), .review, 38107⟩
]
def art2555 : Article := ⟨2555,"105 CMR 140.602",art2555p0⟩

-- 105 CMR 140.603 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2556p0 : Array Rule := #[
  -- (A) Each clinic licensed to perform surgery shall designate, as appropriate for the services offered, a physician, podiatrist or dentist with surgical privileges and certification by an appropriate specialty board, as the Surgery Director.
  ⟨.duty, "Each clinic licensed to perform surgery", .yes, .no, "designate, as appropriate for the services offered, a physician, podiatrist or dentist with surgical privileges and certification by an appropriate specialty board, as the Surgery Director", [], (.fact "designate, as appropriate for the services offered, a physician, podiatrist or dentist with surgical privileges and certification by an appropriate specialty board, as the Surgery Director"), .review, 38108⟩,
  -- (B) The Surgery Director shall direct and observe surgical staff and is responsible for maintaining the quality of surgery.
  ⟨.duty, "The Surgery Director", .yes, .no, "direct and observe surgical staff and is responsible for maintaining the quality of surgery", [], (.fact "direct and observe surgical staff and is responsible for maintaining the quality of surgery"), .review, 38109⟩,
  -- (C) Clinics performing only dental surgery shall designate a dentist who is board certified by the American Board of Oral and Maxillofacial Surgery as the Surgery Director.
  ⟨.duty, "Clinics performing only dental surgery", .yes, .no, "designate a dentist who is board certified by the American Board of Oral and Maxillofacial Surgery as the Surgery Director", [], (.fact "designate a dentist who is board certified by the American Board of Oral and Maxillofacial Surgery as the Surgery Director"), .review, 38110⟩
]
def art2556 : Article := ⟨2556,"105 CMR 140.603",art2556p0⟩

-- 105 CMR 140.604 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2557p0 : Array Rule := #[
  -- Each clinic licensed to perform surgery shall determine, with the advice of its surgery director, the types of surgical procedures it may perform.
  ⟨.duty, "Each clinic licensed to perform surgery", .yes, .no, "determine, with the advice of its surgery director, the types of surgical procedures it may perform", [], (.fact "determine, with the advice of its surgery director, the types of surgical procedures it may perform"), .review, 38111⟩,
  -- The clinic shall maintain a current list of these procedures.
  ⟨.duty, "The clinic", .yes, .no, "maintain a current list of these procedures", [], (.fact "maintain a current list of these procedures"), .draft, 38112⟩
]
def art2557 : Article := ⟨2557,"105 CMR 140.604",art2557p0⟩

-- 105 CMR 140.605 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2558p0 : Array Rule := #[
  -- (A) A physician shall perform a physical examination, review the patient’s medical history, and review the results of pertinent preoperative diagnostic studies prior to surgery.
  ⟨.duty, "A physician", .yes, .no, "perform a physical examination, review the patient’s medical history, and review the results of pertinent preoperative diagnostic studies prior to surgery", [], (.both (.fact "perform a physical examination, review the patient’s medical history,") (.fact "review the results of pertinent preoperative diagnostic studies prior to surgery")), .draft, 38113⟩,
  -- (B) Prior to the performance of a dental surgical procedure where there is no known medical problem, a dentist may perform a physical examination, review the patient medical history, and review the results of pertinent preoperative diagnostic studies prior to surgery in lieu of a physician upon:
  ⟨.permission, "Prior to the performance of a dental surgical procedure a dentist", (.both (.fact "where there is no known medical problem") (.fact "upon")), .no, "perform a physical examination, review the patient medical history, and review the results of pertinent preoperative diagnostic studies prior to surgery in lieu of a physician", [], (.both (.fact "perform a physical examination, review the patient medical history,") (.fact "review the results of pertinent preoperative diagnostic studies prior to surgery in lieu of a physician")), .review, 38114⟩,
  -- (1) successful completion of a physical evaluation program or course at an accredited hospital or teaching institution, and
  ⟨.statement, "", .yes, .no, "(1) successful completion of a physical evaluation program or course at an accredited hospital or teaching institution, and", [], (.fact "(1) successful completion of a physical evaluation program or course at an accredited hospital or teaching institution, and"), .nonoperative, 38115⟩,
  -- (2) board certification or eligibility by the American Board of Oral and Maxillofacial Surgery or by the American Board of Pedodontics.
  ⟨.statement, "", .yes, .no, "(2) board certification or eligibility by the American Board of Oral and Maxillofacial Surgery or by the American Board of Pedodontics.", [], (.fact "(2) board certification or eligibility by the American Board of Oral and Maxillofacial Surgery or by the American Board of Pedodontics."), .nonoperative, 38116⟩,
  -- (C) Each patient undergoing regional or general anesthesia shall have a preoperative evaluation performed by a physician or in the case of patients without medical problems admitted for dental procedures, dentist with anesthesia privileges.
  ⟨.duty, "Each patient undergoing regional or general anesthesia", .yes, .no, "have a preoperative evaluation performed by a physician or in the case of patients without medical problems admitted for dental procedures, dentist with anesthesia privileges", [], (.fact "have a preoperative evaluation performed by a physician or in the case of patients without medical problems admitted for dental procedures, dentist with anesthesia privileges"), .review, 38117⟩
]
def art2558 : Article := ⟨2558,"105 CMR 140.605",art2558p0⟩

-- 105 CMR 140.606 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2559p0 : Array Rule := #[
  -- (A) Each clinic administering regional or general anesthesia shall designate an anesthesiologist to be responsible for the anesthesia services.
  ⟨.duty, "Each clinic administering regional or general anesthesia", .yes, .no, "designate an anesthesiologist to be responsible for the anesthesia services", [], (.fact "designate an anesthesiologist to be responsible for the anesthesia services"), .draft, 38118⟩,
  -- For the purposes of 105 CMR 140.600 through 140.614, an anesthesiologist is a physician who is certified by the American Board in Anesthesiology.
  ⟨.statement, "", .yes, .no, "For the purposes of 105 CMR 140.600 through 140.614, an anesthesiologist is a physician who is certified by the American Board in Anesthesiology.", [], (.fact "For the purposes of 105 CMR 140.600 through 140.614, an anesthesiologist is a physician who is certified by the American Board in Anesthesiology."), .nonoperative, 38119⟩,
  -- (B) The Anesthesia Director is responsible for the supervision of all persons administering anesthesia in the clinic, the review of all anesthesia complications and the development of policies and procedures related to preoperative and postoperative anesthesia care.
  ⟨.statement, "", .yes, .no, "(B) The Anesthesia Director is responsible for the supervision of all persons administering anesthesia in the clinic, the review of all anesthesia complications and the development of policies and procedures related to preoperative and postoperative anesthesia care.", [], (.fact "(B) The Anesthesia Director is responsible for the supervision of all persons administering anesthesia in the clinic, the review of all anesthesia complications and the development of policies and procedures related to preoperative and postoperative anesthesia care."), .nonoperative, 38120⟩
]
def art2559 : Article := ⟨2559,"105 CMR 140.606",art2559p0⟩

-- 105 CMR 140.607 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2560p0 : Array Rule := #[
  -- No surgical procedure shall be initiated without adequate assistance present in the operating room:
  ⟨.ban, "surgical procedure", .yes, .no, "be initiated without adequate assistance present in the operating room", [], (.fact "be initiated without adequate assistance present in the operating room"), .review, 38121⟩,
  -- (A) The operating room circulator shall meet the definition and functions set out in 105 CMR 140.620 and 105 CMR 140.621;
  ⟨.duty, "The operating room circulator", .yes, .no, "meet the definition and functions set out in 105 CMR 140.620 and 105 CMR 140.621", [], (.fact "meet the definition and functions set out in 105 CMR 140.620 and 105 CMR 140.621"), .review, 38122⟩,
  -- and (B) The person administering general anesthesia, functioning within his or her scope of practice, shall be someone other than the primary operating surgeon.
  ⟨.duty, "and (B) The person administering general anesthesia, functioning within his or her scope of practice", .yes, (.fact "other than the primary operating surgeon"), "be someone", [], (.fact "be someone"), .review, 38123⟩
]
def art2560 : Article := ⟨2560,"105 CMR 140.607",art2560p0⟩

-- 105 CMR 140.608 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2561p0 : Array Rule := #[
  -- (A) Acceptable aseptic techniques shall be used by all persons in the surgical area.
  ⟨.duty, "Acceptable aseptic techniques", .yes, .no, "be used by all persons in the surgical area", [], (.fact "be used by all persons in the surgical area"), .review, 38124⟩,
  -- (B) Each clinic licensed to perform surgery shall designate a receiving area appropriately designed and equipped for preoperative preparation, examination, holding and observation of patients.
  ⟨.duty, "Each clinic licensed to perform surgery", .yes, .no, "designate a receiving area appropriately designed and equipped for preoperative preparation, examination, holding and observation of patients", [], (.fact "designate a receiving area appropriately designed and equipped for preoperative preparation, examination, holding and observation of patients"), .review, 38125⟩,
  -- (C) Each clinic licensed to perform surgery shall have at least one operating room.
  ⟨.duty, "Each clinic licensed to perform surgery", .yes, .no, "have at least one operating room", [], (.fact "have at least one operating room"), .draft, 38126⟩
]
def art2561 : Article := ⟨2561,"105 CMR 140.608",art2561p0⟩

-- 105 CMR 140.609 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2562p0 : Array Rule := #[
  -- (A) Except as provided in 105 CMR 140.609(B), all specimens of tissue removed during a surgical procedure shall be submitted to a pathologist for microscopic examination.
  ⟨.duty, "all specimens of tissue removed during a surgical procedure", .yes, (.fact "Except as provided in 105 CMR 140.609(B)"), "be submitted to a pathologist for microscopic examination", [], (.fact "be submitted to a pathologist for microscopic examination"), .review, 38127⟩,
  -- (B) An exception to the requirements of 105 CMR 140.609(A) may be made in the case of dental surgery involving tooth removal where no soft tooth tissue pathology is suspected.
  ⟨.permission, "An exception to the requirements of 105 CMR 140.609(A)", (.fact "where no soft tooth tissue pathology is suspected"), .no, "be made in the case of dental surgery involving tooth removal", [], (.fact "be made in the case of dental surgery involving tooth removal"), .review, 38128⟩,
  -- The number of teeth, including fragments, shall be recorded in the patient’s record.
  ⟨.duty, "The number of teeth, including fragments", .yes, .no, "be recorded in the patient’s record", [], (.fact "be recorded in the patient’s record"), .review, 38129⟩,
  -- (C) Each clinic licensed to perform surgeryshall have written policies and procedures governing microscopic examination of tissue and the verification of removal of non-tissue specimens, such as foreign bodies.
  ⟨.statement, "", .yes, .no, "(C) Each clinic licensed to perform surgeryshall have written policies and procedures governing microscopic examination of tissue and the verification of removal of non-tissue specimens, such as foreign bodies.", [], (.fact "(C) Each clinic licensed to perform surgeryshall have written policies and procedures governing microscopic examination of tissue and the verification of removal of non-tissue specimens, such as foreign bodies."), .nonoperative, 38130⟩,
  -- (D) The results of all tissue examinations shall be entered in the patient’s medical record.
  ⟨.duty, "The results of all tissue examinations", .yes, .no, "be entered in the patient’s medical record", [], (.fact "be entered in the patient’s medical record"), .review, 38131⟩,
  -- Each clinic shall provide treatment, or referral for treatment of any diagnosed pathological condition.
  ⟨.duty, "Each clinic", .yes, .no, "provide treatment, or referral for treatment of any diagnosed pathological condition", [], (.fact "provide treatment, or referral for treatment of any diagnosed pathological condition"), .review, 38132⟩
]
def art2562 : Article := ⟨2562,"105 CMR 140.609",art2562p0⟩

-- 105 CMR 140.610 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2563p0 : Array Rule := #[
  -- (A) Each postoperative patient shall be supervised constantly while recovering from surgery and anesthesia by a registered nurse trained to recognize complications until released from the recovery area.
  ⟨.duty, "Each postoperative patient", .yes, .no, "be supervised constantly while recovering from surgery and anesthesia by a registered nurse trained to recognize complications until released from the recovery area", [], (.fact "be supervised constantly while recovering from surgery and anesthesia by a registered nurse trained to recognize complications until released from the recovery area"), .review, 38133⟩,
  -- (B) Patients shall be sufficiently recovered from surgery and anesthesia prior to discharge.
  ⟨.duty, "Patients", .yes, .no, "be sufficiently recovered from surgery and anesthesia prior to discharge", [], (.fact "be sufficiently recovered from surgery and anesthesia prior to discharge"), .review, 38134⟩,
  -- The individual who performed the surgical procedure shall be responsible for a postoperative evaluation and shall enter his or her report and discharge order into the patient’s record prior to the patient’s discharge.
  ⟨.duty, "The individual", (.fact "who performed the surgical procedure"), .no, "be responsible for a postoperative evaluation and shall enter his or her report and discharge order into the patient’s record prior to the patient’s discharge", [], (.both (.fact "be responsible for a postoperative evaluation") (.fact "enter his or her report and discharge order into the patient’s record prior to the patient’s discharge")), .review, 38135⟩,
  -- Patients recovering from general or regional anesthesia shall have a post anesthesia evaluation performed by a physician or, in the case of a patient without medical problems admitted for dental procedures, a dentist with anesthesia privileges.
  ⟨.duty, "Patients recovering from general or regional anesthesia", .yes, .no, "have a post anesthesia evaluation performed by a physician or, in the case of a patient without medical problems admitted for dental procedures, a dentist with anesthesia privileges", [], (.fact "have a post anesthesia evaluation performed by a physician or, in the case of a patient without medical problems admitted for dental procedures, a dentist with anesthesia privileges"), .review, 38136⟩,
  -- (C) The clinic shall provide each patient with written instructions including possible complications arising from the surgery, how to recognize these complications, whom to contact for follow-up care with questions if the clinic is closed and in the event of an emergency.
  ⟨.duty, "The clinic", (.fact "if the clinic is closed and in the event of an emergency"), .no, "provide each patient with written instructions including possible complications arising from the surgery, how to recognize these complications, whom to contact for follow-up care with questions", [], (.fact "provide each patient with written instructions including possible complications arising from the surgery, how to recognize these complications, whom to contact for follow-up care with questions"), .review, 38137⟩
]
def art2563 : Article := ⟨2563,"105 CMR 140.610",art2563p0⟩

-- 105 CMR 140.612 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2564p0 : Array Rule := #[
  -- In addition to the physical environment requirements set forth in 105 CMR 140.201 through 140.208 and 105 CMR 140.601, each clinic licensed to perform surgery shall meet the physical environment and safety requirements of 105 CMR 140.612.
  ⟨.duty, "In addition to the physical environment requirements set forth in 105 CMR 140.201 through 140.208 and 105 CMR 140.601, each clinic licensed to perform surgery", .yes, .no, "meet the physical environment and safety requirements of 105 CMR 140.612", [], (.fact "meet the physical environment and safety requirements of 105 CMR 140.612"), .review, 38138⟩,
  -- (A) Each clinic licensed to perform surgery using regional or general anesthesia shall inspect the condition of electrical and mechanical medical equipment used in each operating room when such equipment is obtained and regularly thereafter.
  ⟨.duty, "Each clinic licensed to perform surgery using regional or general anesthesia", (.fact "when such equipment is obtained and regularly thereafter"), .no, "inspect the condition of electrical and mechanical medical equipment used in each operating room", [], (.fact "inspect the condition of electrical and mechanical medical equipment used in each operating room"), .review, 38139⟩,
  -- A licensed electrician or biomedical technician shall routinely test and maintain electrical equipment.
  ⟨.duty, "A licensed electrician or biomedical technician", .yes, .no, "routinely test and maintain electrical equipment", [], (.fact "routinely test and maintain electrical equipment"), .review, 38140⟩,
  -- Written records must be kept of such inspections.
  ⟨.duty, "Written records", .yes, .no, "be kept of such inspections", [], (.fact "be kept of such inspections"), .review, 38141⟩,
  -- (B) Each clinic must have an adequate sterilizing area, instrument storage area, change area, scrub area, pack area, and clean-up area.
  ⟨.duty, "Each clinic", .yes, .no, "have an adequate sterilizing area, instrument storage area, change area, scrub area, pack area, and clean-up area", [], (.fact "have an adequate sterilizing area, instrument storage area, change area, scrub area, pack area, and clean-up area"), .review, 38142⟩,
  -- Clean work areas shall be physically separate from soiled work areas.
  ⟨.duty, "Clean work areas", .yes, .no, "be physically separate from soiled work areas", [], (.fact "be physically separate from soiled work areas"), .review, 38143⟩,
  -- (C) Emergency power shall be available in the surgical and recovery areas.
  ⟨.duty, "Emergency power", .yes, .no, "be available in the surgical and recovery areas", [], (.fact "be available in the surgical and recovery areas"), .review, 38144⟩
]
def art2564 : Article := ⟨2564,"105 CMR 140.612",art2564p0⟩

-- 105 CMR 140.613 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2565p0 : Array Rule := #[
  -- (A) In addition to the requirements set forth in 105 CMR 140.370, the quality assurance program established by each clinic licensed to perform surgery shall include reviews of at least the following:
  ⟨.inclusion, "In addition to the requirements set forth in 105 CMR 140.370, the quality assurance program established by each clinic licensed to perform surgery", .yes, .no, "reviews of at least the following", [], (.fact "reviews of at least the following"), .review, 38145⟩,
  -- (1) medical necessity of procedures performed, including the review of tissue removed at surgery to determine agreement or disagreement among the preoperative, postoperative and pathological diagnoses;
  ⟨.statement, "", .yes, .no, "(1) medical necessity of procedures performed, including the review of tissue removed at surgery to determine agreement or disagreement among the preoperative, postoperative and pathological diagnoses;", [], (.fact "(1) medical necessity of procedures performed, including the review of tissue removed at surgery to determine agreement or disagreement among the preoperative, postoperative and pathological diagnoses;"), .nonoperative, 38146⟩,
  -- (2) whether adequate pre and postoperative services and procedures met patient needs;
  ⟨.statement, "", .yes, .no, "(2) whether adequate pre and postoperative services and procedures met patient needs;", [], (.fact "(2) whether adequate pre and postoperative services and procedures met patient needs;"), .nonoperative, 38147⟩,
  -- and (3) all complications. (B) Each clinic shall use the findings of the assessments required by 105 CMR 140.613(A) in the revision of clinic policies and consideration of clinical privileges.
  ⟨.duty, "and (3) all complications. (B) Each clinic", .yes, .no, "use the findings of the assessments required by 105 CMR 140.613(A) in the revision of clinic policies and consideration of clinical privileges", [], (.fact "use the findings of the assessments required by 105 CMR 140.613(A) in the revision of clinic policies and consideration of clinical privileges"), .review, 38148⟩,
  -- (C) Each clinic shall document all such reviews conducted and their findings and shall make such documentation available to the Department upon request.
  ⟨.duty, "Each clinic", (.fact "upon request"), .no, "document all such reviews conducted and their findings and shall make such documentation available to the Department", [], (.both (.fact "document all such reviews conducted and their findings") (.fact "make such documentation available to the Department")), .review, 38149⟩
]
def art2565 : Article := ⟨2565,"105 CMR 140.613",art2565p0⟩

-- 105 CMR 140.614 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2566p0 : Array Rule := #[
  -- (A) Surgical services shall not do procedures that generally result in extensive blood loss or for which the need for blood replacement is anticipated.
  ⟨.ban, "Surgical services", .yes, .no, "do procedures that generally result in extensive blood loss or for which the need for blood replacement is anticipated", [], (.fact "do procedures that generally result in extensive blood loss or for which the need for blood replacement is anticipated"), .review, 38150⟩,
  -- (B) Transfusions shall be permitted as part of the clinic’s surgical services in accordance with 105 CMR 135.410: Transfusion Outside of a Licensed Hospital that allow such transfusions outside a transfusion service in rare and unusual circumstances as deemed necessary by the blood bank director, provided that blood or blood product is released to the requesting physician and that physician is responsible for the transfusion.
  ⟨.duty, "Transfusions", (.fact "provided that blood or blood product is released to the requesting physician and that physician is responsible for the transfusion"), .no, "be permitted as part of the clinic’s surgical services in accordance with 105 CMR 135.410: Transfusion Outside of a Licensed Hospital that allow such transfusions outside a transfusion service in rare and unusual circumstances as deemed necessary by the blood bank director", [], (.fact "be permitted as part of the clinic’s surgical services in accordance with 105 CMR 135.410: Transfusion Outside of a Licensed Hospital that allow such transfusions outside a transfusion service in rare and unusual circumstances as deemed necessary by the blood bank director"), .review, 38151⟩,
  -- (C) Surgical services that administer whole blood and/or its components and/or derivatives in transfusion as authorized by 105 CMR 140.614(B) shall meet the requirements set forth in 105 CMR 140.380(A) through (C).
  ⟨.duty, "Surgical services", (.fact "that administer whole blood and/or its components and/or derivatives in transfusion as authorized by 105 CMR 140.614(B)"), .no, "meet the requirements set forth in 105 CMR 140.380(A) through (C)", [], (.fact "meet the requirements set forth in 105 CMR 140.380(A) through (C)"), .review, 38152⟩
]
def art2566 : Article := ⟨2566,"105 CMR 140.614",art2566p0⟩

-- 105 CMR 140.620 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2567p0 : Array Rule := #[
  -- For the purposes of 105 CMR 140.621, the following terms have the following meanings: Operating Room Circulator.
  ⟨.statement, "", .yes, .no, "For the purposes of 105 CMR 140.621, the following terms have the following meanings: Operating Room Circulator.", [], (.fact "For the purposes of 105 CMR 140.621, the following terms have the following meanings: Operating Room Circulator."), .nonoperative, 38153⟩,
  -- A licensed registered nurse who is educated, trained and experienced in perioperative nursing, who is immediately available to physically intervene in providing care to a surgical patient.
  ⟨.statement, "", .yes, .no, "A licensed registered nurse who is educated, trained and experienced in perioperative nursing, who is immediately available to physically intervene in providing care to a surgical patient.", [], (.fact "A licensed registered nurse who is educated, trained and experienced in perioperative nursing, who is immediately available to physically intervene in providing care to a surgical patient."), .nonoperative, 38154⟩,
  -- Surgical Technologist. Any person who provides surgical technology services who is not licensed or registered under M.G.L. c. 112, §§ 2, 16, 74 or 74A, or who is not an intern, resident, fellow or medical officer who conducts or assists with the performance of surgery.
  ⟨.definition, "Surgical Technologist", .yes, .no, "Any person who provides surgical technology services who is not licensed or registered under M.G.L. c. 112, §§ 2, 16, 74 or 74A, or who is not an intern, resident, fellow or medical officer who conducts or assists with the performance of surgery", [], (.fact "Any person who provides surgical technology services who is not licensed or registered under M.G.L. c. 112, §§ 2, 16, 74 or 74A, or who is not an intern, resident, fellow or medical officer who conducts or assists with the performance of surgery"), .review, 38155⟩,
  -- Surgical Technology. Surgical patient care including, but not limited to, one or more of the following:
  ⟨.statement, "", .yes, .no, "Surgical Technology. Surgical patient care including, but not limited to, one or more of the following:", [], (.fact "Surgical Technology. Surgical patient care including, but not limited to, one or more of the following:"), .nonoperative, 38156⟩,
  -- (1) collaboration with an operating room circulator prior to a surgical procedure to carry out the plan of care bypreparing the operating room, gathering and preparing sterile supplies, instruments and equipment, preparing and maintaining the sterile field using sterile and aseptic technique and ensuring surgical equipment is functioning properly and safely;
  ⟨.statement, "", .yes, .no, "(1) collaboration with an operating room circulator prior to a surgical procedure to carry out the plan of care bypreparing the operating room, gathering and preparing sterile supplies, instruments and equipment, preparing and maintaining the sterile field using sterile and aseptic technique and ensuring surgical equipment is functioning properly and safely;", [], (.fact "(1) collaboration with an operating room circulator prior to a surgical procedure to carry out the plan of care bypreparing the operating room, gathering and preparing sterile supplies, instruments and equipment, preparing and maintaining the sterile field using sterile and aseptic technique and ensuring surgical equipment is functioning properly and safely;"), .nonoperative, 38157⟩,
  -- (2) intraoperative anticipation and response to the needs of a surgeon and other team members by monitoring the sterile field and providing the required instruments or supplies;
  ⟨.statement, "", .yes, .no, "(2) intraoperative anticipation and response to the needs of a surgeon and other team members by monitoring the sterile field and providing the required instruments or supplies;", [], (.fact "(2) intraoperative anticipation and response to the needs of a surgeon and other team members by monitoring the sterile field and providing the required instruments or supplies;"), .nonoperative, 38158⟩,
  -- (3) performance of tasks at the sterile field, as directed in an operating room setting, including:
  ⟨.statement, "", .yes, .no, "(3) performance of tasks at the sterile field, as directed in an operating room setting, including:", [], (.fact "(3) performance of tasks at the sterile field, as directed in an operating room setting, including:"), .nonoperative, 38159⟩,
  -- (a) passing supplies, equipment or instruments;
  ⟨.statement, "", .yes, .no, "(a) passing supplies, equipment or instruments;", [], (.fact "(a) passing supplies, equipment or instruments;"), .nonoperative, 38160⟩,
  -- (b) sponging or suctioning an operative site;
  ⟨.statement, "", .yes, .no, "(b) sponging or suctioning an operative site;", [], (.fact "(b) sponging or suctioning an operative site;"), .nonoperative, 38161⟩,
  -- (c) preparing and cutting suture material;
  ⟨.statement, "", .yes, .no, "(c) preparing and cutting suture material;", [], (.fact "(c) preparing and cutting suture material;"), .nonoperative, 38162⟩,
  -- (d) transferring and irrigating with fluids;
  ⟨.statement, "", .yes, .no, "(d) transferring and irrigating with fluids;", [], (.fact "(d) transferring and irrigating with fluids;"), .nonoperative, 38163⟩,
  -- (e) transferring, but not administering, drugs within the sterile field;
  ⟨.statement, "", .yes, .no, "(e) transferring, but not administering, drugs within the sterile field;", [], (.fact "(e) transferring, but not administering, drugs within the sterile field;"), .nonoperative, 38164⟩,
  -- (f) handling specimens; (g) holding retractors;
  ⟨.statement, "", .yes, .no, "(f) handling specimens; (g) holding retractors;", [], (.fact "(f) handling specimens; (g) holding retractors;"), .nonoperative, 38165⟩,
  -- and (h) assisting in counting sponges, needles, supplies and instruments with an operating room circulator.
  ⟨.statement, "", .yes, .no, "and (h) assisting in counting sponges, needles, supplies and instruments with an operating room circulator.", [], (.fact "and (h) assisting in counting sponges, needles, supplies and instruments with an operating room circulator."), .nonoperative, 38166⟩
]
def art2567 : Article := ⟨2567,"105 CMR 140.620",art2567p0⟩

-- 105 CMR 140.621 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2568p0 : Array Rule := #[
  -- (A) Each clinic licensed to provide surgical services shall adopt policies and procedures addressing the following requirements set forth in M.G.L. c. 111, § 229.
  ⟨.duty, "Each clinic licensed to provide surgical services", .yes, .no, "adopt policies and procedures addressing the following requirements set forth in M.G.L. c. 111, § 229", [], (.fact "adopt policies and procedures addressing the following requirements set forth in M.G.L. c. 111, § 229"), .review, 38167⟩,
  -- (1) The clinic may not employ or otherwise retain the services of any person to perform surgical technology tasks or functions, unless such person:
  ⟨.ban, "The clinic", .yes, (.fact "unless such person"), "employ or otherwise retain the services of any person to perform surgical technology tasks or functions", [], (.fact "employ or otherwise retain the services of any person to perform surgical technology tasks or functions"), .review, 38168⟩,
  -- (a) has successfully completed an accredited educational program for surgical technologists and holds and maintains a certified surgical technologist credential administered by a nationally recognized surgical technologist certifying body accredited by the National Commission for Certifying Agencies and recognized by the American College of Surgeons and the Association of Surgical Technologists;
  ⟨.statement, "", .yes, .no, "(a) has successfully completed an accredited educational program for surgical technologists and holds and maintains a certified surgical technologist credential administered by a nationally recognized surgical technologist certifying body accredited by the National Commission for Certifying Agencies and recognized by the American College of Surgeons and the Association of Surgical Technologists;", [], (.fact "(a) has successfully completed an accredited educational program for surgical technologists and holds and maintains a certified surgical technologist credential administered by a nationally recognized surgical technologist certifying body accredited by the National Commission for Certifying Agencies and recognized by the American College of Surgeons and the Association of Surgical Technologists;"), .nonoperative, 38169⟩,
  -- or (b) has successfully completed an accredited school of surgical technology, but has not, as of the date of hire, obtained the certified surgical technologist certification required in 105 CMR 140.621(A)(1)(a);
  ⟨.statement, "", .yes, .no, "or (b) has successfully completed an accredited school of surgical technology, but has not, as of the date of hire, obtained the certified surgical technologist certification required in 105 CMR 140.621(A)(1)(a);", [], (.fact "or (b) has successfully completed an accredited school of surgical technology, but has not, as of the date of hire, obtained the certified surgical technologist certification required in 105 CMR 140.621(A)(1)(a);"), .nonoperative, 38170⟩,
  -- provided, however, such certification shall be obtained within 12 months of the graduation date;
  ⟨.duty, "provided, however, such certification", .yes, .no, "be obtained within 12 months of the graduation date", [⟨"within 12 months",.le,12,1,"month"⟩], (.both (.fact "be obtained") (.quantity "elapsed | within 12 months of the graduation date" ⟨"within 12 months",.le,12,1,"month"⟩)), .review, 38171⟩,
  -- or (c) was employed as a surgical technologist in a surgical facility on or before July 1, 2013;
  ⟨.statement, "", .yes, .no, "or (c) was employed as a surgical technologist in a surgical facility on or before July 1, 2013;", [], (.fact "or (c) was employed as a surgical technologist in a surgical facility on or before July 1, 2013;"), .nonoperative, 38172⟩,
  -- or (d) has successfully completed a training program for surgical technology in the Army, Navy, Air Force, Marine Corps or Coast Guard of the United States or in the United States Public Health Service deemed appropriate by the commissioner;
  ⟨.statement, "", .yes, .no, "or (d) has successfully completed a training program for surgical technology in the Army, Navy, Air Force, Marine Corps or Coast Guard of the United States or in the United States Public Health Service deemed appropriate by the commissioner;", [], (.fact "or (d) has successfully completed a training program for surgical technology in the Army, Navy, Air Force, Marine Corps or Coast Guard of the United States or in the United States Public Health Service deemed appropriate by the commissioner;"), .nonoperative, 38173⟩,
  -- or (e) is performing surgical technology tasks or functions in the service of the federal government, but only to the extent the person is performing duties related to that service.
  ⟨.statement, "", .yes, .no, "or (e) is performing surgical technology tasks or functions in the service of the federal government, but only to the extent the person is performing duties related to that service.", [], (.fact "or (e) is performing surgical technology tasks or functions in the service of the federal government, but only to the extent the person is performing duties related to that service."), .nonoperative, 38174⟩,
  -- (2) A person employed or otherwise retained to practice surgical technology in a clinic may assist in the performance of operating room circulator duties under the direct clinical supervision, limited to clinical guidance, of the operating room circulator if:
  ⟨.permission, "A person employed or otherwise retained to practice surgical technology in a clinic", (.fact "if"), .no, "assist in the performance of operating room circulator duties under the direct clinical supervision, limited to clinical guidance, of the operating room circulator", [], (.fact "assist in the performance of operating room circulator duties under the direct clinical supervision, limited to clinical guidance, of the operating room circulator"), .review, 38175⟩,
  -- (a) the operating room circulator is present in the operating room for the duration of the procedure;
  ⟨.statement, "", .yes, .no, "(a) the operating room circulator is present in the operating room for the duration of the procedure;", [], (.fact "(a) the operating room circulator is present in the operating room for the duration of the procedure;"), .nonoperative, 38176⟩,
  -- (b) any such assistance has been assigned to such person by the operating room circulator;
  ⟨.statement, "", .yes, .no, "(b) any such assistance has been assigned to such person by the operating room circulator;", [], (.fact "(b) any such assistance has been assigned to such person by the operating room circulator;"), .nonoperative, 38177⟩,
  -- and (c) such assistance is consistent with the education, training and experience of the person providing such assistance.
  ⟨.statement, "", .yes, .no, "and (c) such assistance is consistent with the education, training and experience of the person providing such assistance.", [], (.fact "and (c) such assistance is consistent with the education, training and experience of the person providing such assistance."), .nonoperative, 38178⟩,
  -- (B) A clinic may employ a surgical technologist who does not meet the requirements of 105 CMR 140.621(A) if the clinic receives a waiver from the department signifying the clinic has:
  ⟨.permission, "A clinic", (.fact "if the clinic receives a waiver from the department signifying the clinic has"), .no, "employ a surgical technologist who does not meet the requirements of 105 CMR 140.621(A)", [], (.fact "employ a surgical technologist who does not meet the requirements of 105 CMR 140.621(A)"), .review, 38179⟩,
  -- (1) made a diligent and thorough effort to employ qualified surgical technologists who meet the requirements of 105 CMR 140.621(A)(1);
  ⟨.statement, "", .yes, .no, "(1) made a diligent and thorough effort to employ qualified surgical technologists who meet the requirements of 105 CMR 140.621(A)(1);", [], (.fact "(1) made a diligent and thorough effort to employ qualified surgical technologists who meet the requirements of 105 CMR 140.621(A)(1);"), .nonoperative, 38180⟩,
  -- and (2) is unable to employ enough qualified surgical technologists for its needs.
  ⟨.statement, "", .yes, .no, "and (2) is unable to employ enough qualified surgical technologists for its needs.", [], (.fact "and (2) is unable to employ enough qualified surgical technologists for its needs."), .nonoperative, 38181⟩,
  -- (C) Nothing in 105 CMR 140.621 shall prohibit a licensed registered nurse, licensed or registered health care provider or other health care practitioner from performing surgical technology tasks or functions if such person is acting within the scope of such person’s license.
  ⟨.duty, "Nothing in 105 CMR 140.621", (.fact "if such person is acting within the scope of such person’s license"), .no, "prohibit a licensed registered nurse, licensed or registered health care provider or other health care practitioner from performing surgical technology tasks or functions", [], (.fact "prohibit a licensed registered nurse, licensed or registered health care provider or other health care practitioner from performing surgical technology tasks or functions"), .review, 38182⟩
]
def art2568 : Article := ⟨2568,"105 CMR 140.621",art2568p0⟩

-- 105 CMR 140.700 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2569p0 : Array Rule := #[
  -- For the purpose of 105 CMR 140.701 through 140.702, the term “physical rehabilitation services” shall mean physical therapy, occupational therapy or speech therapy services.
  ⟨.definition, "For the purpose of 105 CMR 140.701 through 140.702, the term “physical rehabilitation services”", .yes, .no, "physical therapy, occupational therapy or speech therapy services", [], (.fact "physical therapy, occupational therapy or speech therapy services"), .review, 38183⟩,
  -- The requirements of 105 CMR 140.701 through 140.702 are applicable to clinics subject to Department licensure licensed to provide physical rehabilitation services.
  ⟨.scope, "The requirements of 105 CMR 140.701 through 140.702", (.fact "subject to Department licensure licensed to provide physical rehabilitation services"), .no, "to clinics", [], (.fact "to clinics"), .review, 38184⟩
]
def art2569 : Article := ⟨2569,"105 CMR 140.700",art2569p0⟩

-- 105 CMR 140.701 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2570p0 : Array Rule := #[
  -- (A) Each clinic providing physical rehabilitation services shall retain, at least on a consulting basis, one physician to, at a minimum, assist in establishing and implementing patient care policies and to provide medical consultation as needed.
  ⟨.duty, "Each clinic providing physical rehabilitation services", .yes, .no, "retain, at least on a consulting basis, one physician to, at a minimum, assist in establishing and implementing patient care policies and to provide medical consultation as needed", [], (.fact "retain, at least on a consulting basis, one physician to, at a minimum, assist in establishing and implementing patient care policies and to provide medical consultation as needed"), .review, 38185⟩,
  -- (B) A clinic shall accept a patient for rehabilitation services only on the order of a clinic physician or referring physician who indicates the diagnosis and anticipated goals, and who is responsible for the general medical direction of such services as part of the total care of the patient.
  ⟨.duty, "A clinic", .yes, .no, "accept a patient for rehabilitation services only on the order of a clinic physician or referring physician who indicates the diagnosis and anticipated goals, and who is responsible for the general medical direction of such services as part of the total care of the patient", [], (.fact "accept a patient for rehabilitation services only on the order of a clinic physician or referring physician who indicates the diagnosis and anticipated goals, and who is responsible for the general medical direction of such services as part of the total care of the patient"), .review, 38186⟩,
  -- (C) For each patient there shall be written plan of care approved by the physician.
  ⟨.duty, "For each patient there", .yes, .no, "be written plan of care approved by the physician", [], (.fact "be written plan of care approved by the physician"), .review, 38187⟩,
  -- The plan of care must specify the type, amount, frequency and duration of the services to be provided.
  ⟨.duty, "The plan of care", .yes, .no, "specify the type, amount, frequency and duration of the services to be provided", [], (.fact "specify the type, amount, frequency and duration of the services to be provided"), .review, 38188⟩,
  -- The plan of care and results of treatment shall be reviewed by the physician at least every 60 days or more often if required.
  ⟨.duty, "The plan of care and results of treatment", (.fact "if required"), .no, "be reviewed by the physician at least every 60 days or more often", [⟨"60 days or more",.ge,60,1,"day"⟩], (.fact "be reviewed by the physician at least every 60 days or more often"), .review, 38189⟩
]
def art2570 : Article := ⟨2570,"105 CMR 140.701",art2570p0⟩

-- 105 CMR 140.702 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2571p0 : Array Rule := #[
  -- If a clinic provides rehabilitation services, the clinic shall retain on at least a part-time basis qualified therapists to provide directly or to supervise the provision of the service.
  ⟨.duty, "the clinic", (.fact "If a clinic provides rehabilitation services"), .no, "retain on at least a part-time basis qualified therapists to provide directly or to supervise the provision of the service", [], (.fact "retain on at least a part-time basis qualified therapists to provide directly or to supervise the provision of the service"), .review, 38190⟩,
  -- For the purposes of 105 CMR 140.700 through 140.702, a “qualified physical therapist” shall be a physical therapist who meets the requirements of M.G.L. c. 112, § 23I.
  ⟨.construction, "For the purposes of 105 CMR 140.700 through 140.702, a “qualified physical therapist”", .yes, .no, "be a physical therapist who meets the requirements of M.G.L. c. 112, § 23I", [], (.fact "be a physical therapist who meets the requirements of M.G.L. c. 112, § 23I"), .review, 38191⟩,
  -- A “physical therapist assistant” shall be a person who meets the requirements of M.G.L. c. 112, § 23J.
  ⟨.construction, "A “physical therapist assistant”", .yes, .no, "be a person who meets the requirements of M.G.L. c. 112, § 23J", [], (.fact "be a person who meets the requirements of M.G.L. c. 112, § 23J"), .review, 38192⟩,
  -- For the purpose of 105 CMR 140.700 through 140.702, a “qualified speech pathologist” shall be a person who meets the requirements of M.G.L. c. 112, § 144.
  ⟨.construction, "For the purpose of 105 CMR 140.700 through 140.702, a “qualified speech pathologist”", .yes, .no, "be a person who meets the requirements of M.G.L. c. 112, § 144", [], (.fact "be a person who meets the requirements of M.G.L. c. 112, § 144"), .review, 38193⟩,
  -- For the purposes of 105 CMR 140.700 through 140.702, a “qualified occupational therapist” shall be a person who meets the requirements of M.G.L. c. 112, § 23G.
  ⟨.construction, "For the purposes of 105 CMR 140.700 through 140.702, a “qualified occupational therapist”", .yes, .no, "be a person who meets the requirements of M.G.L. c. 112, § 23G", [], (.fact "be a person who meets the requirements of M.G.L. c. 112, § 23G"), .review, 38194⟩,
  -- An “occupational therapy assistant” shall be a person who meets the requirements of M.G.L. c. 112, § 23H.
  ⟨.construction, "An “occupational therapy assistant”", .yes, .no, "be a person who meets the requirements of M.G.L. c. 112, § 23H", [], (.fact "be a person who meets the requirements of M.G.L. c. 112, § 23H"), .review, 38195⟩
]
def art2571 : Article := ⟨2571,"105 CMR 140.702",art2571p0⟩

-- 105 CMR 140.801 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2572p0 : Array Rule := #[
  -- To provide Substance Use Disorder Treatment Services, as that term is defined in 105 CMR 140.020, a clinic must meet the applicable programmatic and staffing requirements set forth in 105 CMR 164.000: Licensure of Substance Abuse Treatment Programs.
  ⟨.duty, "To provide Substance Use Disorder Treatment Services, as", (.fact "that term is defined in 105 CMR 140.020, a clinic"), .no, "meet the applicable programmatic and staffing requirements set forth in 105 CMR 164.000: Licensure of Substance Abuse Treatment Programs", [], (.fact "meet the applicable programmatic and staffing requirements set forth in 105 CMR 164.000: Licensure of Substance Abuse Treatment Programs"), .review, 38196⟩
]
def art2572 : Article := ⟨2572,"105 CMR 140.801",art2572p0⟩

-- 105 CMR 140.901 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2573p0 : Array Rule := #[
  -- An applicant to add birth center services to its license shall develop, through an interdisciplinary team, written policies and procedures to ensure the safe operation of the birth center prior to submitting an application for approval.
  ⟨.duty, "An applicant to add birth center services to its license", .yes, .no, "develop, through an interdisciplinary team, written policies and procedures to ensure the safe operation of the birth center prior to submitting an application for approval", [], (.fact "develop, through an interdisciplinary team, written policies and procedures to ensure the safe operation of the birth center prior to submitting an application for approval"), .review, 38197⟩,
  -- A birth center shall implement, review and revise, through an interdisciplinary team as needed, but not less than once a year, its written policies and procedures.
  ⟨.duty, "A birth center", .yes, .no, "implement, review and revise, through an interdisciplinary team as needed, but not less than once a year, its written policies and procedures", [], (.fact "implement, review and revise, through an interdisciplinary team as needed, but not less than once a year, its written policies and procedures"), .review, 38198⟩,
  -- A birth center shall ensure all staff, including any temporary staff and volunteers, are trained and determined to be competent as needed for their duties under the policies and procedures developed by the facility.
  ⟨.duty, "A birth center", .yes, .no, "ensure all staff, including any temporary staff and volunteers, are trained and determined to be competent as needed for their duties under the policies and procedures developed by the facility", [], (.fact "ensure all staff, including any temporary staff and volunteers, are trained and determined to be competent as needed for their duties under the policies and procedures developed by the facility"), .review, 38199⟩,
  -- A birth center’s policies shall include at a minimum, but not be limited to:
  ⟨.inclusion, "A birth center’s policies", .yes, .no, "at a minimum, but not be limited to", [], (.fact "at a minimum, but not be limited to"), .review, 38200⟩,
  -- (A) Patient admission criteria including specific information by which a pregnant person’s risk status will be established.
  ⟨.procedure, "Patient admission criteria including specific information by", (.fact "which a pregnant person’s risk status"), .no, "be established", [], (.fact "be established"), .review, 38201⟩,
  -- (B) Off-hour coverage. (C) Consultation and referral for obstetric and pediatric care.
  ⟨.statement, "", .yes, .no, "(B) Off-hour coverage. (C) Consultation and referral for obstetric and pediatric care.", [], (.fact "(B) Off-hour coverage. (C) Consultation and referral for obstetric and pediatric care."), .nonoperative, 38202⟩,
  -- (D) Specific patient transfer criteria.
  ⟨.statement, "", .yes, .no, "(D) Specific patient transfer criteria.", [], (.fact "(D) Specific patient transfer criteria."), .nonoperative, 38203⟩,
  -- (E) Emergency procedures, including adult and neonatal cardiopulmonary resuscitation.
  ⟨.statement, "", .yes, .no, "(E) Emergency procedures, including adult and neonatal cardiopulmonary resuscitation.", [], (.fact "(E) Emergency procedures, including adult and neonatal cardiopulmonary resuscitation."), .nonoperative, 38204⟩,
  -- (F) Standards for medication procurement, storage and administration.
  ⟨.statement, "", .yes, .no, "(F) Standards for medication procurement, storage and administration.", [], (.fact "(F) Standards for medication procurement, storage and administration."), .nonoperative, 38205⟩,
  -- (G) Protocols for screening newborns for critical congenital heart disease with pulse oximetry or another test approved by the Department in accordance with Department guidelines.
  ⟨.statement, "", .yes, .no, "(G) Protocols for screening newborns for critical congenital heart disease with pulse oximetry or another test approved by the Department in accordance with Department guidelines.", [], (.fact "(G) Protocols for screening newborns for critical congenital heart disease with pulse oximetry or another test approved by the Department in accordance with Department guidelines."), .nonoperative, 38206⟩
]
def art2573 : Article := ⟨2573,"105 CMR 140.901",art2573p0⟩

-- 105 CMR 140.902 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2574p0 : Array Rule := #[
  -- A birth center shall have adequate, trained staff who are licensed as required and are available at all times to meet the needs of its patients including, but not limited to:
  ⟨.duty, "A birth center", .yes, .no, "have adequate, trained staff who are licensed as required and are available at all times to meet the needs of its patients including, but not limited to", [], (.fact "have adequate, trained staff who are licensed as required and are available at all times to meet the needs of its patients including, but not limited to"), .review, 38207⟩,
  -- (A) Administrative Director of the Birth Center.
  ⟨.statement, "", .yes, .no, "(A) Administrative Director of the Birth Center.", [], (.fact "(A) Administrative Director of the Birth Center."), .nonoperative, 38208⟩,
  -- (1) A birth center shall have an administrative director who shall be responsible for implementing and overseeing the operational policies of the birth center.
  ⟨.duty, "A birth center", .yes, .no, "have an administrative director who shall be responsible for implementing and overseeing the operational policies of the birth center", [], (.fact "have an administrative director who shall be responsible for implementing and overseeing the operational policies of the birth center"), .review, 38209⟩,
  -- (2) The administrative director must have health care and business experience.
  ⟨.duty, "The administrative director", .yes, .no, "have health care and business experience", [], (.fact "have health care and business experience"), .review, 38210⟩,
  -- (3) One person may serve as both administrative director and director of medical affairs if the individual meets the requirements for both positions and can perform the duties of both positions.
  ⟨.permission, "One person", (.fact "if the individual meets the requirements for both positions and can perform the duties of both positions"), .no, "serve as both administrative director and director of medical affairs", [], (.fact "serve as both administrative director and director of medical affairs"), .review, 38211⟩,
  -- (4) One person may serve as the administrative director and the clinic administrator if the individual meets the requirements for both positions and can perform the duties of both positions.
  ⟨.permission, "One person", (.fact "if the individual meets the requirements for both positions and can perform the duties of both positions"), .no, "serve as the administrative director and the clinic administrator", [], (.fact "serve as the administrative director and the clinic administrator"), .review, 38212⟩,
  -- (B) Director of Medical Affairs. (1) A birth center shall have a Director of Medical Affairs who shall be an obstetrician, a certified nurse midwife, certified professional midwife, family practitioner or gynecologist.
  ⟨.duty, "Director of Medical Affairs. (1) A birth center", .yes, .no, "have a Director of Medical Affairs who shall be an obstetrician, a certified nurse midwife, certified professional midwife, family practitioner or gynecologist", [], (.fact "have a Director of Medical Affairs who shall be an obstetrician, a certified nurse midwife, certified professional midwife, family practitioner or gynecologist"), .review, 38213⟩,
  -- The Director of Medical Affairs must be licensed to practice in the Commonwealth, and their professional scope of practice must include preconception, prenatal, labor, birth and postpartum care and earlycare of the newborn and who maybe the primaryattendants during the perinatal period;
  ⟨.duty, "The Director of Medical Affairs", .yes, .no, "be licensed to practice in the Commonwealth, and their professional scope of practice must include preconception, prenatal, labor, birth and postpartum care and earlycare of the newborn and who maybe the primaryattendants during the perinatal period", [], (.fact "be licensed to practice in the Commonwealth, and their professional scope of practice must include preconception, prenatal, labor, birth and postpartum care and earlycare of the newborn and who maybe the primaryattendants during the perinatal period"), .review, 38214⟩,
  -- and (2) The Director of Medical Affairs shall be responsible for advising and consulting with the medical staff of the birth center on all matters related to medical management of pregnancy, birth, post-partum, newborn and gynecologic health care, including policies, procedures and protocols that are outside the scope of midwifery practice.
  ⟨.duty, "and (2) The Director of Medical Affairs", .yes, .no, "be responsible for advising and consulting with the medical staff of the birth center on all matters related to medical management of pregnancy, birth, post-partum, newborn and gynecologic health care, including policies, procedures and protocols that are outside the scope of midwifery practice", [], (.fact "be responsible for advising and consulting with the medical staff of the birth center on all matters related to medical management of pregnancy, birth, post-partum, newborn and gynecologic health care, including policies, procedures and protocols that are outside the scope of midwifery practice"), .review, 38215⟩,
  -- (C) Required Staffing at Births. (1) Birth Attendant.
  ⟨.statement, "", .yes, .no, "(C) Required Staffing at Births. (1) Birth Attendant.", [], (.fact "(C) Required Staffing at Births. (1) Birth Attendant."), .nonoperative, 38216⟩,
  -- A certified nurse-midwife, certified professional midwife, or an obstetrician or family practitioner.
  ⟨.statement, "", .yes, .no, "A certified nurse-midwife, certified professional midwife, or an obstetrician or family practitioner.", [], (.fact "A certified nurse-midwife, certified professional midwife, or an obstetrician or family practitioner."), .nonoperative, 38217⟩,
  -- The Birth Attendant must be licensed to practice in the Commonwealth, and their professional scope of practice must include preconception, prenatal, labor, birth and postpartum care and early care of the newborn.
  ⟨.duty, "The Birth Attendant", .yes, .no, "be licensed to practice in the Commonwealth, and their professional scope of practice must include preconception, prenatal, labor, birth and postpartum care and early care of the newborn", [], (.fact "be licensed to practice in the Commonwealth, and their professional scope of practice must include preconception, prenatal, labor, birth and postpartum care and early care of the newborn"), .review, 38218⟩,
  -- The Birth Attendant shall attend each pregnant person in labor from the time of admission;
  ⟨.duty, "The Birth Attendant", .yes, .no, "attend each pregnant person in labor from the time of admission", [], (.fact "attend each pregnant person in labor from the time of admission"), .review, 38219⟩,
  -- during labor; during the birth; and through the immediate postpartum period.
  ⟨.statement, "", .yes, .no, "during labor; during the birth; and through the immediate postpartum period.", [], (.fact "during labor; during the birth; and through the immediate postpartum period."), .nonoperative, 38220⟩,
  -- Such attendance may be delegated only to another birth attendant.
  ⟨.permission, "Such attendance", .yes, .no, "be delegated only to another birth attendant", [], (.fact "be delegated only to another birth attendant"), .review, 38221⟩,
  -- (2) Birth Assistant. A second staff person shall also be present at each birth.
  ⟨.duty, "Birth Assistant. A second staff person", .yes, .no, "also be present at each birth", [], (.fact "also be present at each birth"), .review, 38222⟩,
  -- The second staff person must be either a certified nurse-midwife, or a licensed nurse, or a provider licensed or certified by the Department as specified in Department guidelines.
  ⟨.duty, "The second staff person", .yes, .no, "be either a certified nurse-midwife, or a licensed nurse, or a provider licensed or certified by the Department as specified in Department guidelines", [], (.fact "be either a certified nurse-midwife, or a licensed nurse, or a provider licensed or certified by the Department as specified in Department guidelines"), .review, 38223⟩,
  -- For purposes of 105 CMR 140.902(C), licensed nurses shall include registered nurses and licensed practical nurses.
  ⟨.inclusion, "For purposes of 105 CMR 140.902(C), licensed nurses", .yes, .no, "registered nurses and licensed practical nurses", [], (.fact "registered nurses and licensed practical nurses"), .review, 38224⟩,
  -- (3) Licensed nurses functioning as a birth assistant must have experience providing direct clinical care to laboring patients, in any setting, that includes training or experience in
  ⟨.duty, "Licensed nurses functioning as a birth assistant", .yes, .no, "have experience providing direct clinical care to laboring patients, in any setting, that includes training or experience in", [], (.fact "have experience providing direct clinical care to laboring patients, in any setting, that includes training or experience in"), .review, 38225⟩,
  -- (a) adult and infant resuscitation;
  ⟨.statement, "", .yes, .no, "(a) adult and infant resuscitation;", [], (.fact "(a) adult and infant resuscitation;"), .nonoperative, 38226⟩,
  -- (b) assessing the phases and stages of labor;
  ⟨.statement, "", .yes, .no, "(b) assessing the phases and stages of labor;", [], (.fact "(b) assessing the phases and stages of labor;"), .nonoperative, 38227⟩,
  -- (c) psychology and physiology of labor and delivery;
  ⟨.statement, "", .yes, .no, "(c) psychology and physiology of labor and delivery;", [], (.fact "(c) psychology and physiology of labor and delivery;"), .nonoperative, 38228⟩,
  -- and (d) equipment and supplies used for labor and delivery.
  ⟨.statement, "", .yes, .no, "and (d) equipment and supplies used for labor and delivery.", [], (.fact "and (d) equipment and supplies used for labor and delivery."), .nonoperative, 38229⟩
]
def art2574 : Article := ⟨2574,"105 CMR 140.902",art2574p0⟩

-- 105 CMR 140.903 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2575p0 : Array Rule := #[
  -- Each birth center shall have safe and adequate equipment available to meet the needs of its patients, including those with disabilities, and shall include at a minimum:
  ⟨.duty, "Each birth center", .yes, .no, "have safe and adequate equipment available to meet the needs of its patients, including those with disabilities, and shall include at a minimum", [], (.both (.fact "have safe and adequate equipment available to meet the needs of its patients, including those with disabilities,") (.fact "include at a minimum")), .review, 38230⟩,
  -- (A) A neonatal warming device in accordance with Department guidelines.
  ⟨.statement, "", .yes, .no, "(A) A neonatal warming device in accordance with Department guidelines.", [], (.fact "(A) A neonatal warming device in accordance with Department guidelines."), .nonoperative, 38231⟩,
  -- (B) A microscope for routine office examination of vaginal smears.
  ⟨.statement, "", .yes, .no, "(B) A microscope for routine office examination of vaginal smears.", [], (.fact "(B) A microscope for routine office examination of vaginal smears."), .nonoperative, 38232⟩,
  -- (C) A sufficient number of sphygmomanometers and auscultation equipment, including a fetoscope or fetal doppler.
  ⟨.statement, "", .yes, .no, "(C) A sufficient number of sphygmomanometers and auscultation equipment, including a fetoscope or fetal doppler.", [], (.fact "(C) A sufficient number of sphygmomanometers and auscultation equipment, including a fetoscope or fetal doppler."), .nonoperative, 38233⟩,
  -- (D) Equipment and supplies for administration of intravenous fluids, and adult and infant resuscitation as required by procedures outlined in the birth center's protocols.
  ⟨.statement, "", .yes, .no, "(D) Equipment and supplies for administration of intravenous fluids, and adult and infant resuscitation as required by procedures outlined in the birth center's protocols.", [], (.fact "(D) Equipment and supplies for administration of intravenous fluids, and adult and infant resuscitation as required by procedures outlined in the birth center's protocols."), .nonoperative, 38234⟩,
  -- (E) A supply of oxygen, including portable oxygen available for emergency use.
  ⟨.statement, "", .yes, .no, "(E) A supply of oxygen, including portable oxygen available for emergency use.", [], (.fact "(E) A supply of oxygen, including portable oxygen available for emergency use."), .nonoperative, 38235⟩,
  -- (F) Portable suction available for both the birthing person and the infant.
  ⟨.statement, "", .yes, .no, "(F) Portable suction available for both the birthing person and the infant.", [], (.fact "(F) Portable suction available for both the birthing person and the infant."), .nonoperative, 38236⟩
]
def art2575 : Article := ⟨2575,"105 CMR 140.903",art2575p0⟩

-- 105 CMR 140.904 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2576p0 : Array Rule := #[
  -- A birth center shall maintain accurate and complete records on all of its patients.
  ⟨.duty, "A birth center", .yes, .no, "maintain accurate and complete records on all of its patients", [], (.fact "maintain accurate and complete records on all of its patients"), .review, 38237⟩,
  -- (A) At a minimum, with respect to each newborn, the following information shall be included
  ⟨.duty, "At a minimum, with respect to each newborn, the following information", .yes, .no, "be included", [], (.fact "be included"), .review, 38238⟩,
  -- (1) The condition of the infant at birth to include APGAR Score (or its equivalent) at one minute and five minutes, time of sustained respiration, details of physical abnormalities and pathological states.
  ⟨.inclusion, "The condition of the infant at birth to", .yes, .no, "APGAR Score (or its equivalent) at one minute and five minutes, time of sustained respiration, details of physical abnormalities and pathological states", [], (.fact "APGAR Score (or its equivalent) at one minute and five minutes, time of sustained respiration, details of physical abnormalities and pathological states"), .review, 38239⟩,
  -- (2) Date and hour of birth, birth weight and period of gestation.
  ⟨.statement, "", .yes, .no, "(2) Date and hour of birth, birth weight and period of gestation.", [], (.fact "(2) Date and hour of birth, birth weight and period of gestation."), .nonoperative, 38240⟩,
  -- (3) Number of cord vessels and any abnormalities of the placenta.
  ⟨.statement, "", .yes, .no, "(3) Number of cord vessels and any abnormalities of the placenta.", [], (.fact "(3) Number of cord vessels and any abnormalities of the placenta."), .nonoperative, 38241⟩,
  -- (4) Verification of eye prophylaxis.
  ⟨.statement, "", .yes, .no, "(4) Verification of eye prophylaxis.", [], (.fact "(4) Verification of eye prophylaxis."), .nonoperative, 38242⟩,
  -- (5) Metabolic screening. (6) Treatments, medications and special procedures.
  ⟨.statement, "", .yes, .no, "(5) Metabolic screening. (6) Treatments, medications and special procedures.", [], (.fact "(5) Metabolic screening. (6) Treatments, medications and special procedures."), .nonoperative, 38243⟩,
  -- (7) Condition at discharge or transfer.
  ⟨.statement, "", .yes, .no, "(7) Condition at discharge or transfer.", [], (.fact "(7) Condition at discharge or transfer."), .nonoperative, 38244⟩,
  -- (B) At a minimum, with respect to each pregnant and birthing person, the following information shall be included:
  ⟨.duty, "At a minimum, with respect to each pregnant and birthing person, the following information", .yes, .no, "be included", [], (.fact "be included"), .review, 38245⟩,
  -- (1) Birth person's medical and obstetric history including prenatal course.
  ⟨.statement, "", .yes, .no, "(1) Birth person's medical and obstetric history including prenatal course.", [], (.fact "(1) Birth person's medical and obstetric history including prenatal course."), .nonoperative, 38246⟩,
  -- (2) Antenatal blood serology, Rh factor, blood type, HBsAg test, rubella antibodyand Group B streptococcal culture results.
  ⟨.statement, "", .yes, .no, "(2) Antenatal blood serology, Rh factor, blood type, HBsAg test, rubella antibodyand Group B streptococcal culture results.", [], (.fact "(2) Antenatal blood serology, Rh factor, blood type, HBsAg test, rubella antibodyand Group B streptococcal culture results."), .nonoperative, 38247⟩,
  -- In addition, results of maternal HIV testing, if applicable.
  ⟨.statement, "", .yes, .no, "In addition, results of maternal HIV testing, if applicable.", [], (.fact "In addition, results of maternal HIV testing, if applicable."), .nonoperative, 38248⟩,
  -- (3) Admission examination including the condition of both the birthing person and fetus.
  ⟨.statement, "", .yes, .no, "(3) Admission examination including the condition of both the birthing person and fetus.", [], (.fact "(3) Admission examination including the condition of both the birthing person and fetus."), .nonoperative, 38249⟩,
  -- (4) Complete description of progress of labor and delivery, signed by the attending physician or certified nurse midwife.
  ⟨.statement, "", .yes, .no, "(4) Complete description of progress of labor and delivery, signed by the attending physician or certified nurse midwife.", [], (.fact "(4) Complete description of progress of labor and delivery, signed by the attending physician or certified nurse midwife."), .nonoperative, 38250⟩,
  -- (5) Names and credentials of all those present during delivery.
  ⟨.statement, "", .yes, .no, "(5) Names and credentials of all those present during delivery.", [], (.fact "(5) Names and credentials of all those present during delivery."), .nonoperative, 38251⟩,
  -- (6) Description of postpartum course, including complications and treatments, signed by the attending certified professional midwife, physician or certified nurse midwife.
  ⟨.statement, "", .yes, .no, "(6) Description of postpartum course, including complications and treatments, signed by the attending certified professional midwife, physician or certified nurse midwife.", [], (.fact "(6) Description of postpartum course, including complications and treatments, signed by the attending certified professional midwife, physician or certified nurse midwife."), .nonoperative, 38252⟩,
  -- (7) Medications, including contraceptives, prescribed at discharge.
  ⟨.statement, "", .yes, .no, "(7) Medications, including contraceptives, prescribed at discharge.", [], (.fact "(7) Medications, including contraceptives, prescribed at discharge."), .nonoperative, 38253⟩,
  -- (8) Assessment, diagnosis, interventions and teaching.
  ⟨.statement, "", .yes, .no, "(8) Assessment, diagnosis, interventions and teaching.", [], (.fact "(8) Assessment, diagnosis, interventions and teaching."), .nonoperative, 38254⟩,
  -- (9) Method of infant feeding and infant feeding plan of care and progress and documentation of lactation care and services provided.
  ⟨.statement, "", .yes, .no, "(9) Method of infant feeding and infant feeding plan of care and progress and documentation of lactation care and services provided.", [], (.fact "(9) Method of infant feeding and infant feeding plan of care and progress and documentation of lactation care and services provided."), .nonoperative, 38255⟩,
  -- (10) If neonatal death occurs, cause of death, assessment of the family's coping mechanisms and plans for follow-up and/or referral of the family.
  ⟨.statement, "", .yes, .no, "(10) If neonatal death occurs, cause of death, assessment of the family's coping mechanisms and plans for follow-up and/or referral of the family.", [], (.fact "(10) If neonatal death occurs, cause of death, assessment of the family's coping mechanisms and plans for follow-up and/or referral of the family."), .nonoperative, 38256⟩
]
def art2576 : Article := ⟨2576,"105 CMR 140.904",art2576p0⟩

-- 105 CMR 140.905 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2577p0 : Array Rule := #[
  -- (A) The birth center shall provide a program of care, which includes at least the following:
  ⟨.duty, "The birth center", .yes, .no, "provide a program of care, which includes at least the following", [], (.fact "provide a program of care, which includes at least the following"), .review, 38257⟩,
  -- (1) A personal and family history;
  ⟨.statement, "", .yes, .no, "(1) A personal and family history;", [], (.fact "(1) A personal and family history;"), .nonoperative, 38258⟩,
  -- (2) A physical examination and appropriate laboratory tests;
  ⟨.statement, "", .yes, .no, "(2) A physical examination and appropriate laboratory tests;", [], (.fact "(2) A physical examination and appropriate laboratory tests;"), .nonoperative, 38259⟩,
  -- (3) A program of prenatal care that shall include components of self-help, self-care, and fetal assessment;
  ⟨.inclusion, "A program of prenatal care", (.fact "that"), .no, "components of self-help, self-care, and fetal assessment", [], (.fact "components of self-help, self-care, and fetal assessment"), .review, 38260⟩,
  -- (4) A program of prenatal education that shall include the importance of nutrition, preparation for birth and breast or chest feeding, and information on adverse effects of smoking, alcohol and other drugs;
  ⟨.inclusion, "A program of prenatal education", (.fact "that"), .no, "the importance of nutrition, preparation for birth and breast or chest feeding, and information on adverse effects of smoking, alcohol and other drugs", [], (.fact "the importance of nutrition, preparation for birth and breast or chest feeding, and information on adverse effects of smoking, alcohol and other drugs"), .review, 38261⟩,
  -- (5) Intrapartum and postpartum services that foster parental control and responsibility for the birth experience and infant parental bonding;
  ⟨.statement, "", .yes, .no, "(5) Intrapartum and postpartum services that foster parental control and responsibility for the birth experience and infant parental bonding;", [], (.fact "(5) Intrapartum and postpartum services that foster parental control and responsibility for the birth experience and infant parental bonding;"), .nonoperative, 38262⟩,
  -- (6) Labor support for the pregnant person and their family;
  ⟨.statement, "", .yes, .no, "(6) Labor support for the pregnant person and their family;", [], (.fact "(6) Labor support for the pregnant person and their family;"), .nonoperative, 38263⟩,
  -- (7) Immediate postpartum care and newborn assessment;
  ⟨.statement, "", .yes, .no, "(7) Immediate postpartum care and newborn assessment;", [], (.fact "(7) Immediate postpartum care and newborn assessment;"), .nonoperative, 38264⟩,
  -- (8) Required eye prophylaxis; (9) Postpartum laboratory examination;
  ⟨.statement, "", .yes, .no, "(8) Required eye prophylaxis; (9) Postpartum laboratory examination;", [], (.fact "(8) Required eye prophylaxis; (9) Postpartum laboratory examination;"), .nonoperative, 38265⟩,
  -- (10) Newborn metabolic screening and other such tests as may be required;
  ⟨.permission, "Newborn metabolic screening and other such tests as", .yes, .no, "be required", [], (.fact "be required"), .review, 38266⟩,
  -- (11) A postpartum examination, including perinatal mood disorder screening, and family planning;
  ⟨.statement, "", .yes, .no, "(11) A postpartum examination, including perinatal mood disorder screening, and family planning;", [], (.fact "(11) A postpartum examination, including perinatal mood disorder screening, and family planning;"), .nonoperative, 38267⟩,
  -- (12) A plan for routine gynecologic health care;
  ⟨.statement, "", .yes, .no, "(12) A plan for routine gynecologic health care;", [], (.fact "(12) A plan for routine gynecologic health care;"), .nonoperative, 38268⟩,
  -- and (13) A program for prevention of Rh immunization.
  ⟨.statement, "", .yes, .no, "and (13) A program for prevention of Rh immunization.", [], (.fact "and (13) A program for prevention of Rh immunization."), .nonoperative, 38269⟩,
  -- (B) The birth center shall have access to diagnostic services, including clinical laboratory, sonography, radiology, and electronic monitoring.
  ⟨.duty, "The birth center", .yes, .no, "have access to diagnostic services, including clinical laboratory, sonography, radiology, and electronic monitoring", [], (.fact "have access to diagnostic services, including clinical laboratory, sonography, radiology, and electronic monitoring"), .review, 38270⟩,
  -- (C) Birthing persons and infants may be discharged or transferred within 24 hours after birth.
  ⟨.permission, "Birthing persons and infants", .yes, .no, "be discharged or transferred within 24 hours after birth", [⟨"within 24 hours",.le,24,1,"hour"⟩], (.fact "be discharged or transferred within 24 hours after birth"), .review, 38271⟩,
  -- (D) Maternal and newborn examinations shall be performed by the birth center professional staff or a physician or certified nurse-midwife of the family's choice within 72 hours of birth.
  ⟨.duty, "Maternal and newborn examinations", .yes, .no, "be performed by the birth center professional staff or a physician or certified nurse-midwife of the family's choice within 72 hours of birth", [⟨"within 72 hours",.le,72,1,"hour"⟩], (.fact "be performed by the birth center professional staff or a physician or certified nurse-midwife of the family's choice within 72 hours of birth"), .review, 38272⟩,
  -- Such examinations shall include required laboratory tests for health screening.
  ⟨.inclusion, "Such examinations", .yes, .no, "required laboratory tests for health screening", [], (.fact "required laboratory tests for health screening"), .draft, 38273⟩,
  -- (E) Each birth center shall develop and implement written policies and procedures for the prompt and safe transfer of the obstetrical patient and of the newborn for emergency treatment beyond that provided in the birth center.
  ⟨.duty, "Each birth center", .yes, .no, "develop and implement written policies and procedures for the prompt and safe transfer of the obstetrical patient and of the newborn for emergency treatment beyond that provided in the birth center", [], (.fact "develop and implement written policies and procedures for the prompt and safe transfer of the obstetrical patient and of the newborn for emergency treatment beyond that provided in the birth center"), .review, 38274⟩,
  -- (F) Each birth center shall have written policies and procedures for the coordination of ongoing care and transfer of patients to hospitals for treatment beyond that provided by the birth center which must include, at a minimum, the process for providing the patients' medical records to the hospital at the time of transfer.
  ⟨.duty, "Each birth center", .yes, .no, "have written policies and procedures for the coordination of ongoing care and transfer of patients to hospitals for treatment beyond that provided by the birth center which must include, at a minimum, the process for providing the patients' medical records to the hospital at the time of transfer", [], (.fact "have written policies and procedures for the coordination of ongoing care and transfer of patients to hospitals for treatment beyond that provided by the birth center which must include, at a minimum, the process for providing the patients' medical records to the hospital at the time of transfer"), .review, 38275⟩,
  -- (G) A birth center must conduct newborn infant hearing screening in accordance with the requirements regarding screening at 105 CMR 130.616(D)(2)(I): Universal Newborn Hearing Screening Programs.
  ⟨.duty, "A birth center", .yes, .no, "conduct newborn infant hearing screening in accordance with the requirements regarding screening at 105 CMR 130.616(D)(2)(I): Universal Newborn Hearing Screening Programs", [], (.fact "conduct newborn infant hearing screening in accordance with the requirements regarding screening at 105 CMR 130.616(D)(2)(I): Universal Newborn Hearing Screening Programs"), .review, 38276⟩,
  -- If a birth center does not have the equipment or ability to conduct such a screening, the birth center shall refer the newborn infant to a hospital or clinic able to conduct such screening.
  ⟨.duty, "the birth center", (.fact "If a birth center does not have the equipment or ability to conduct such a screening"), .no, "refer the newborn infant to a hospital or clinic able to conduct such screening", [], (.fact "refer the newborn infant to a hospital or clinic able to conduct such screening"), .review, 38277⟩,
  -- Prior to discharge, a birth center that is not able to conduct a hearing screening shall:
  ⟨.duty, "Prior to discharge, a birth center", (.fact "that is not able to conduct a hearing screening"), .no, "Prior to discharge, a birth center that is not able to conduct a hearing screening shall:", [], (.fact "Prior to discharge, a birth center that is not able to conduct a hearing screening shall:"), .review, 38278⟩,
  -- (1) make an appointment for a screening for each newborn infant at a screening site.
  ⟨.statement, "", .yes, .no, "(1) make an appointment for a screening for each newborn infant at a screening site.", [], (.fact "(1) make an appointment for a screening for each newborn infant at a screening site."), .nonoperative, 38279⟩,
  -- (2) provide written information in the language understood by the parent or guardian to the parent or guardian about the importance of the screening, coverage of the costs of the screening by third-party payers, the time of any screening appointment scheduled, and the location and phone number of the hearing screening site.
  ⟨.statement, "", .yes, .no, "(2) provide written information in the language understood by the parent or guardian to the parent or guardian about the importance of the screening, coverage of the costs of the screening by third-party payers, the time of any screening appointment scheduled, and the location and phone number of the hearing screening site.", [], (.fact "(2) provide written information in the language understood by the parent or guardian to the parent or guardian about the importance of the screening, coverage of the costs of the screening by third-party payers, the time of any screening appointment scheduled, and the location and phone number of the hearing screening site."), .nonoperative, 38280⟩
]
def art2577p1 : Array Rule := #[
  -- (3) within two weeks of the birth of a child, confirm the hearing screening has been completed and, if not, contact the parent or guardian of the newborn infant.
  ⟨.statement, "", .yes, .no, "(3) within two weeks of the birth of a child, confirm the hearing screening has been completed and, if not, contact the parent or guardian of the newborn infant.", [], (.fact "(3) within two weeks of the birth of a child, confirm the hearing screening has been completed and, if not, contact the parent or guardian of the newborn infant."), .nonoperative, 38281⟩,
  -- (4) As part of the annual report submitted to the Department pursuant to 105 CMR 130.616(D)(2)(I): Universal Newborn Hearing Screening Programs, the birth center shall submit information regarding the follow-up for hearing screening of newborn infants.
  ⟨.duty, "As part of the annual report submitted to the Department pursuant to 105 CMR 130.616(D)(2)(I): Universal Newborn Hearing Screening Programs, the birth center", .yes, .no, "submit information regarding the follow-up for hearing screening of newborn infants", [], (.fact "submit information regarding the follow-up for hearing screening of newborn infants"), .review, 38282⟩,
  -- (H) The administration of medications for pregnancy termination or early pregnancy loss, including but not limited to mifepristone and/or misoprostol, to birth center patients is permissible in the birth center.
  ⟨.statement, "", .yes, .no, "(H) The administration of medications for pregnancy termination or early pregnancy loss, including but not limited to mifepristone and/or misoprostol, to birth center patients is permissible in the birth center.", [], (.fact "(H) The administration of medications for pregnancy termination or early pregnancy loss, including but not limited to mifepristone and/or misoprostol, to birth center patients is permissible in the birth center."), .nonoperative, 38283⟩
]
def art2577 : Article := ⟨2577,"105 CMR 140.905",(art2577p0 ++ art2577p1)⟩

-- 105 CMR 140.906 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2578p0 : Array Rule := #[
  -- (A) Surgical procedures shall be limited to those normally accomplished during uncomplicated childbirth, such as episiotomy and repair.
  ⟨.duty, "Surgical procedures", .yes, .no, "be limited to those normally accomplished during uncomplicated childbirth, such as episiotomy and repair", [], (.fact "be limited to those normally accomplished during uncomplicated childbirth, such as episiotomy and repair"), .review, 38284⟩,
  -- (B) The following practices are prohibited in a birth center:
  ⟨.ban, "The following practices", .yes, .no, "in a birth center", [], (.fact "in a birth center"), .review, 38285⟩,
  -- (1) Surgical procedures including, but not limited to, assisted vaginal delivery, tubal ligation, dilation and curettage or Cesarean section.
  ⟨.statement, "", .yes, .no, "(1) Surgical procedures including, but not limited to, assisted vaginal delivery, tubal ligation, dilation and curettage or Cesarean section.", [], (.fact "(1) Surgical procedures including, but not limited to, assisted vaginal delivery, tubal ligation, dilation and curettage or Cesarean section."), .nonoperative, 38286⟩,
  -- (2) Inhibition, stimulation or augmentation of the first or second stage of labor with controlled substances.
  ⟨.statement, "", .yes, .no, "(2) Inhibition, stimulation or augmentation of the first or second stage of labor with controlled substances.", [], (.fact "(2) Inhibition, stimulation or augmentation of the first or second stage of labor with controlled substances."), .nonoperative, 38287⟩,
  -- (3) The use of general or regional anesthesia.
  ⟨.statement, "", .yes, .no, "(3) The use of general or regional anesthesia.", [], (.fact "(3) The use of general or regional anesthesia."), .nonoperative, 38288⟩,
  -- Local anesthesia as clinically appropriate is allowed.
  ⟨.statement, "", .yes, .no, "Local anesthesia as clinically appropriate is allowed.", [], (.fact "Local anesthesia as clinically appropriate is allowed."), .nonoperative, 38289⟩,
  -- (4) The dispensing, other than by immediate administration or in accordance with 105 CMR 700.010: Dispensing and Labeling of Sample Medications by Practitioners, or the provision of controlled substances for self-administration outside of the birth center, unless the clinic is licensed for pharmacy services and is staffed in accordance with 105 CMR 140.000.
  ⟨.statement, "", .yes, .no, "(4) The dispensing, other than by immediate administration or in accordance with 105 CMR 700.010: Dispensing and Labeling of Sample Medications by Practitioners, or the provision of controlled substances for self-administration outside of the birth center, unless the clinic is licensed for pharmacy services and is staffed in accordance with 105 CMR 140.000.", [], (.fact "(4) The dispensing, other than by immediate administration or in accordance with 105 CMR 700.010: Dispensing and Labeling of Sample Medications by Practitioners, or the provision of controlled substances for self-administration outside of the birth center, unless the clinic is licensed for pharmacy services and is staffed in accordance with 105 CMR 140.000."), .nonoperative, 38290⟩
]
def art2578 : Article := ⟨2578,"105 CMR 140.906",art2578p0⟩

-- 105 CMR 140.907 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2579p0 : Array Rule := #[
  -- Each birth center shall make arrangements for the provision of services 24 hours per day.
  ⟨.duty, "Each birth center", .yes, .no, "make arrangements for the provision of services 24 hours per day", [], (.fact "make arrangements for the provision of services 24 hours per day"), .draft, 38291⟩,
  -- These requirements can be met through on call coverage by a certified nurse-midwife or physician on the staff of the birth center.
  ⟨.statement, "", .yes, .no, "These requirements can be met through on call coverage by a certified nurse-midwife or physician on the staff of the birth center.", [], (.fact "These requirements can be met through on call coverage by a certified nurse-midwife or physician on the staff of the birth center."), .nonoperative, 38292⟩,
  -- These arrangements shall be reflected in a written policy available to all the birth center's patients.
  ⟨.duty, "These arrangements", .yes, .no, "be reflected in a written policy available to all the birth center's patients", [], (.fact "be reflected in a written policy available to all the birth center's patients"), .review, 38293⟩
]
def art2579 : Article := ⟨2579,"105 CMR 140.907",art2579p0⟩

-- 105 CMR 140.908 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2580p0 : Array Rule := #[
  -- The birth center shall develop a written policy for the provision of 24-hour consultation, referral and transfer to appropriate hospital facilities for obstetric/newborn care.
  ⟨.duty, "The birth center", .yes, .no, "develop a written policy for the provision of 24-hour consultation, referral and transfer to appropriate hospital facilities for obstetric/newborn care", [], (.fact "develop a written policy for the provision of 24-hour consultation, referral and transfer to appropriate hospital facilities for obstetric/newborn care"), .review, 38294⟩
]
def art2580 : Article := ⟨2580,"105 CMR 140.908",art2580p0⟩

-- 105 CMR 140.909 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2581p0 : Array Rule := #[
  -- (A) Birth centers shall report all births to the Department, and to registrars and city or town clerks, in accordance with M.G.L c. 46.
  ⟨.duty, "Birth centers", .yes, .no, "report all births to the Department, and to registrars and city or town clerks, in accordance with M.G.L c. 46", [], (.fact "report all births to the Department, and to registrars and city or town clerks, in accordance with M.G.L c. 46"), .review, 38295⟩,
  -- (B) Birth centers shall report any child with low birth weight, congenital abnormalities, and other high risk infants in accordance with guidelines as may be established by the Department.
  ⟨.duty, "Birth centers", .yes, .no, "report any child with low birth weight, congenital abnormalities, and other high risk infants in accordance with guidelines as may be established by the Department", [], (.fact "report any child with low birth weight, congenital abnormalities, and other high risk infants in accordance with guidelines as may be established by the Department"), .review, 38296⟩
]
def art2581 : Article := ⟨2581,"105 CMR 140.909",art2581p0⟩

-- 105 CMR 140.911 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2582p0 : Array Rule := #[
  -- (A) In addition to the facilities and equipment specifically required in other applicable sections of 105 CMR 140.000, clinics offering lithotripsy shall provide at least the following in or easily accessible to the lithotripter unit:
  ⟨.duty, "In addition to the facilities and equipment specifically required in other applicable sections of 105 CMR 140.000, clinics offering lithotripsy", .yes, .no, "provide at least the following in or easily accessible to the lithotripter unit", [], (.fact "provide at least the following in or easily accessible to the lithotripter unit"), .review, 38297⟩,
  -- (1) induction/patient preparation room;
  ⟨.statement, "", .yes, .no, "(1) induction/patient preparation room;", [], (.fact "(1) induction/patient preparation room;"), .nonoperative, 38298⟩,
  -- (2) recovery area; (3) oxygen and suction within the unit;
  ⟨.statement, "", .yes, .no, "(2) recovery area; (3) oxygen and suction within the unit;", [], (.fact "(2) recovery area; (3) oxygen and suction within the unit;"), .nonoperative, 38299⟩,
  -- (4) emergency power within the unit;
  ⟨.statement, "", .yes, .no, "(4) emergency power within the unit;", [], (.fact "(4) emergency power within the unit;"), .nonoperative, 38300⟩,
  -- (5) accessibility to emergency response on-site;
  ⟨.statement, "", .yes, .no, "(5) accessibility to emergency response on-site;", [], (.fact "(5) accessibility to emergency response on-site;"), .nonoperative, 38301⟩,
  -- (6) accessibility to intensive care unit services on-site if host location is a licensed hospital;
  ⟨.statement, "", .yes, .no, "(6) accessibility to intensive care unit services on-site if host location is a licensed hospital;", [], (.fact "(6) accessibility to intensive care unit services on-site if host location is a licensed hospital;"), .nonoperative, 38302⟩,
  -- and (7) radiology services including cystoscopy facilities.
  ⟨.statement, "", .yes, .no, "and (7) radiology services including cystoscopy facilities.", [], (.fact "and (7) radiology services including cystoscopy facilities."), .nonoperative, 38303⟩,
  -- (B) A clinic providing lithotripsy under regional or general anesthesia shall meet the provisions included under 105 CMR 140.600 through 140.614.
  ⟨.duty, "A clinic providing lithotripsy under regional or general anesthesia", .yes, .no, "meet the provisions included under 105 CMR 140.600 through 140.614", [], (.fact "meet the provisions included under 105 CMR 140.600 through 140.614"), .review, 38304⟩
]
def art2582 : Article := ⟨2582,"105 CMR 140.911",art2582p0⟩

-- 105 CMR 141.001 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2583p0 : Array Rule := #[
  -- 105 CMR 141.000 sets forth standards for the conduct and licensing of hospice programs.
  ⟨.purpose, "105 CMR 141.000", .yes, .no, "standards for the conduct and licensing of hospice programs", [], (.fact "standards for the conduct and licensing of hospice programs"), .review, 38305⟩
]
def art2583 : Article := ⟨2583,"105 CMR 141.001",art2583p0⟩

-- 105 CMR 141.002 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2584p0 : Array Rule := #[
  -- 141.010: Scope 141.020: Definitions 141.025: Special Projects 141.099: Compliance with Requirements 141.100: Requirement of License 141.101: Application for a License 141.102: Other Licensing Requirements 141.103: Timing of Application 141.104: Transfer of Ownership 141.105: Acceptance of Application 141.106: Updating of Ownership Information 141.107: Evaluation of Application 141.108: Evidence of Responsibility and Suitability 141.109: Right to Visit and Inspect 141.110: Frequency of Inspection 141.111: Deficiency Statements 141.112: Plan of Correction 141.120: Issuance of License 141.121: Period of License 141.122: Posting of License 141.123: Renewal of License 141.130: Suspension of a License 141.131: Denial, Revocation, and Refusal to Renew Licenses 141.140: Closing of a Program 141.141: Temporary Interruption of Service 141.200: Governing Body 141.201: Administration 141.202: Plan of Care/Assessments 141.203: Interdisciplinary Team 141.204: Required Patient Care Services 141.205: Patient Rights and Responsibilities 141.206: Policies and Procedures 141.207: Pharmaceutical Services and Medications 141.208: Admissions 141.209: Clinical Records 141.210: Quality Assurance 141.211: Data Collection 141.212: Contractual Services 141.220: Construction Standards for Inpatient Hospice Facilities 141.230: Operation of Hospice Inpatient Facilities and Residential Hospice Services 141.300: Severability
  ⟨.statement, "", .yes, .no, "141.010: Scope 141.020: Definitions 141.025: Special Projects 141.099: Compliance with Requirements 141.100: Requirement of License 141.101: Application for a License 141.102: Other Licensing Requirements 141.103: Timing of Application 141.104: Transfer of Ownership 141.105: Acceptance of Application 141.106: Updating of Ownership Information 141.107: Evaluation of Application 141.108: Evidence of Responsibility and Suitability 141.109: Right to Visit and Inspect 141.110: Frequency of Inspection 141.111: Deficiency Statements 141.112: Plan of Correction 141.120: Issuance of License 141.121: Period of License 141.122: Posting of License 141.123: Renewal of License 141.130: Suspension of a License 141.131: Denial, Revocation, and Refusal to Renew Licenses 141.140: Closing of a Program 141.141: Temporary Interruption of Service 141.200: Governing Body 141.201: Administration 141.202: Plan of Care/Assessments 141.203: Interdisciplinary Team 141.204: Required Patient Care Services 141.205: Patient Rights and Responsibilities 141.206: Policies and Procedures 141.207: Pharmaceutical Services and Medications 141.208: Admissions 141.209: Clinical Records 141.210: Quality Assurance 141.211: Data Collection 141.212: Contractual Services 141.220: Construction Standards for Inpatient Hospice Facilities 141.230: Operation of Hospice Inpatient Facilities and Residential Hospice Services 141.300: Severability", [], (.fact "141.010: Scope 141.020: Definitions 141.025: Special Projects 141.099: Compliance with Requirements 141.100: Requirement of License 141.101: Application for a License 141.102: Other Licensing Requirements 141.103: Timing of Application 141.104: Transfer of Ownership 141.105: Acceptance of Application 141.106: Updating of Ownership Information 141.107: Evaluation of Application 141.108: Evidence of Responsibility and Suitability 141.109: Right to Visit and Inspect 141.110: Frequency of Inspection 141.111: Deficiency Statements 141.112: Plan of Correction 141.120: Issuance of License 141.121: Period of License 141.122: Posting of License 141.123: Renewal of License 141.130: Suspension of a License 141.131: Denial, Revocation, and Refusal to Renew Licenses 141.140: Closing of a Program 141.141: Temporary Interruption of Service 141.200: Governing Body 141.201: Administration 141.202: Plan of Care/Assessments 141.203: Interdisciplinary Team 141.204: Required Patient Care Services 141.205: Patient Rights and Responsibilities 141.206: Policies and Procedures 141.207: Pharmaceutical Services and Medications 141.208: Admissions 141.209: Clinical Records 141.210: Quality Assurance 141.211: Data Collection 141.212: Contractual Services 141.220: Construction Standards for Inpatient Hospice Facilities 141.230: Operation of Hospice Inpatient Facilities and Residential Hospice Services 141.300: Severability"), .nonoperative, 38306⟩
]
def art2584 : Article := ⟨2584,"105 CMR 141.002",art2584p0⟩

-- 105 CMR 141.010 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2585p0 : Array Rule := #[
  -- 105 CMR 141.000 applies to every hospice subject to licensure under M.G.L. c. 111, § 57D.
  ⟨.scope, "105 CMR 141.000", (.fact "subject to licensure under M.G.L. c. 111, § 57D"), .no, "every hospice", [], (.fact "every hospice"), .review, 38307⟩,
  -- (Mass. Register #1505, 9/29/2023)
  ⟨.statement, "", .yes, .no, "(Mass. Register #1505, 9/29/2023)", [], (.fact "(Mass. Register #1505, 9/29/2023)"), .nonoperative, 38308⟩
]
def art2585 : Article := ⟨2585,"105 CMR 141.010",art2585p0⟩

-- 105 CMR 141.020 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2586p0 : Array Rule := #[
  -- The following terms as used in 105 CMR 141.000 shall be interpreted as follows, unless the context or subject matter clearly requires a different interpretation: Clinical Laboratory Improvement Amendments (CLIA) means the federal requirements governing clinical laboratory testing pursuant to 42 CFR Part 493.
  ⟨.duty, "The following terms as used in 105 CMR 141.000", .yes, (.fact "unless the context or subject matter clearly requires a different interpretation: Clinical Laboratory Improvement Amendments (CLIA) means the federal requirements governing clinical laboratory testing pursuant to 42 CFR Part 493"), "be interpreted as follows", [], (.fact "be interpreted as follows"), .review, 38309⟩,
  -- Commissioner means the Commissioner of Public Health or the Commissioner’s.
  ⟨.definition, "Commissioner", .yes, .no, "the Commissioner of Public Health or the Commissioner’s", [], (.fact "the Commissioner of Public Health or the Commissioner’s"), .review, 38310⟩,
  -- Department means the Massachusetts Department of Public Health.
  ⟨.definition, "Department", .yes, .no, "the Massachusetts Department of Public Health", [], (.fact "the Massachusetts Department of Public Health"), .draft, 38311⟩,
  -- Direct Service Volunteer shall mean a lay or professional person who offers services to a hospice without compensation and whose primary volunteer activities are contact with and support of hospice patients/families.
  ⟨.definition, "Direct Service Volunteer", .yes, .no, "a lay or professional person who offers services to a hospice without compensation and whose primary volunteer activities are contact with and support of hospice patients/families", [], (.fact "a lay or professional person who offers services to a hospice without compensation and whose primary volunteer activities are contact with and support of hospice patients/families"), .review, 38312⟩,
  -- Reimbursement for a volunteer's expenses in providing services shall not be considered compensation.
  ⟨.construction, "Reimbursement for a volunteer's expenses in providing services", .yes, .no, "be considered compensation", [], (.fact "be considered compensation"), .review, 38313⟩,
  -- A direct service volunteer is considered one of the hospice's personnel.
  ⟨.statement, "", .yes, .no, "A direct service volunteer is considered one of the hospice's personnel.", [], (.fact "A direct service volunteer is considered one of the hospice's personnel."), .nonoperative, 38314⟩,
  -- Governing Body shall mean any of the following:
  ⟨.definition, "Governing Body", .yes, .no, "any of the following", [], (.fact "any of the following"), .review, 38315⟩,
  -- (1) The board of directors or trustees of a hospice which is a not-for-profit corporation;
  ⟨.statement, "", .yes, .no, "(1) The board of directors or trustees of a hospice which is a not-for-profit corporation;", [], (.fact "(1) The board of directors or trustees of a hospice which is a not-for-profit corporation;"), .nonoperative, 38316⟩,
  -- (2) The board of directors or trustees of a hospice which is a for-profit corporation;
  ⟨.statement, "", .yes, .no, "(2) The board of directors or trustees of a hospice which is a for-profit corporation;", [], (.fact "(2) The board of directors or trustees of a hospice which is a for-profit corporation;"), .nonoperative, 38317⟩,
  -- (3) The proprietor or owners of a hospice which is a solely owned business or partnership;
  ⟨.statement, "", .yes, .no, "(3) The proprietor or owners of a hospice which is a solely owned business or partnership;", [], (.fact "(3) The proprietor or owners of a hospice which is a solely owned business or partnership;"), .nonoperative, 38318⟩,
  -- or (4) The policy making body of a hospice which is operated by a government agency, or the policy making body or agency head of the government agency.
  ⟨.statement, "", .yes, .no, "or (4) The policy making body of a hospice which is operated by a government agency, or the policy making body or agency head of the government agency.", [], (.fact "or (4) The policy making body of a hospice which is operated by a government agency, or the policy making body or agency head of the government agency."), .nonoperative, 38319⟩,
  -- Hospice or Hospice Program means palliative and supportive care and other services provided by an interdisciplinary team under the direction of an identifiable hospice administration to terminally ill patients with a limited life expectancy and their families.
  ⟨.definition, "Hospice or Hospice Program", .yes, .no, "palliative and supportive care and other services provided by an interdisciplinary team under the direction of an identifiable hospice administration to terminally ill patients with a limited life expectancy and their families", [], (.fact "palliative and supportive care and other services provided by an interdisciplinary team under the direction of an identifiable hospice administration to terminally ill patients with a limited life expectancy and their families"), .review, 38320⟩,
  -- Services shall be provided to meet the physical, emotional, and spiritual needs experienced during the course of their illness, death, and bereavement at home, in the community, and in facilities.
  ⟨.duty, "Services", .yes, .no, "be provided to meet the physical, emotional, and spiritual needs experienced during the course of their illness, death, and bereavement at home, in the community, and in facilities", [], (.fact "be provided to meet the physical, emotional, and spiritual needs experienced during the course of their illness, death, and bereavement at home, in the community, and in facilities"), .review, 38321⟩,
  -- Such services shall include, but not be limited to, physician’s services, nursing care provided by or under the supervision of a registered nurse, social services, volunteer services, and counseling services provided by professional or volunteer staff under professional supervision.
  ⟨.inclusion, "Such services", .yes, .no, "but not be limited to, physician’s services, nursing care provided by or under the supervision of a registered nurse, social services, volunteer services, and counseling services provided by professional or volunteer staff under professional supervision", [], (.fact "but not be limited to, physician’s services, nursing care provided by or under the supervision of a registered nurse, social services, volunteer services, and counseling services provided by professional or volunteer staff under professional supervision"), .review, 38322⟩,
  -- Hospice is a centrally coordinated program that ensures continuity and consistency of care provided by a hospice program directly through an inpatient facility operating under its hospice license or through an agreement.
  ⟨.statement, "", .yes, .no, "Hospice is a centrally coordinated program that ensures continuity and consistency of care provided by a hospice program directly through an inpatient facility operating under its hospice license or through an agreement.", [], (.fact "Hospice is a centrally coordinated program that ensures continuity and consistency of care provided by a hospice program directly through an inpatient facility operating under its hospice license or through an agreement."), .nonoperative, 38323⟩,
  -- For the purposes of 105 CMR 141.000, a hospice program shall not include a hospice program operated by the Commonwealth or the United States government.
  ⟨.ban, "For the purposes of 105 CMR 141.000, a hospice program", .yes, .no, "include a hospice program operated by the Commonwealth or the United States government", [], (.fact "include a hospice program operated by the Commonwealth or the United States government"), .review, 38324⟩,
  -- Hospice Inpatient Facility means a palliative care facility that cares solely for hospice patients requiring short-term, general inpatient or respite care and is owned and operated directly by a hospice program under the license issued to that program pursuant to M.G.L. c. 111, § 57D.
  ⟨.definition, "Hospice Inpatient Facility", .yes, .no, "a palliative care facility that cares solely for hospice patients requiring short-term, general inpatient or respite care and is owned and operated directly by a hospice program under the license issued to that program pursuant to M.G.L. c. 111, § 57D", [], (.fact "a palliative care facility that cares solely for hospice patients requiring short-term, general inpatient or respite care and is owned and operated directly by a hospice program under the license issued to that program pursuant to M.G.L. c. 111, § 57D"), .review, 38325⟩,
  -- Inpatient Care or Services means short-term, general inpatient care provided either through a contract arrangement in a hospital or long term care facility or directly by a hospice program in its hospice inpatient facility to provide pain control and symptom management that cannot be accomplished in the home or community.
  ⟨.definition, "Inpatient Care or Services", .yes, .no, "short-term, general inpatient care provided either through a contract arrangement in a hospital or long term care facility or directly by a hospice program in its hospice inpatient facility to provide pain control and symptom management that cannot be accomplished in the home or community", [], (.fact "short-term, general inpatient care provided either through a contract arrangement in a hospital or long term care facility or directly by a hospice program in its hospice inpatient facility to provide pain control and symptom management that cannot be accomplished in the home or community"), .review, 38326⟩,
  -- Licensee means any person holding a license to operate a hospice.
  ⟨.definition, "Licensee", .yes, .no, "any person holding a license to operate a hospice", [], (.fact "any person holding a license to operate a hospice"), .draft, 38327⟩,
  -- In the case of a licensee which is not a natural person, the term licensee shall also mean any shareholder owning 5% or more of any class of the outstanding stock;
  ⟨.duty, "the term licensee", (.fact "In the case of a licensee which is not a natural person"), .no, "also mean any shareholder owning 5% or more of any class of the outstanding stock", [], (.fact "also mean any shareholder owning 5% or more of any class of the outstanding stock"), .review, 38328⟩,
  -- any limited partner owning 5% or more of the partnership interests and any general partner of a partnership licensee;
  ⟨.statement, "", .yes, .no, "any limited partner owning 5% or more of the partnership interests and any general partner of a partnership licensee;", [], (.fact "any limited partner owning 5% or more of the partnership interests and any general partner of a partnership licensee;"), .nonoperative, 38329⟩,
  -- any trustee of any trust licensee;
  ⟨.statement, "", .yes, .no, "any trustee of any trust licensee;", [], (.fact "any trustee of any trust licensee;"), .nonoperative, 38330⟩,
  -- any sole proprietor of any licensee which is a sole proprietorship;
  ⟨.statement, "", .yes, .no, "any sole proprietor of any licensee which is a sole proprietorship;", [], (.fact "any sole proprietor of any licensee which is a sole proprietorship;"), .nonoperative, 38331⟩,
  -- any mortgagee in possession; and any executor or administrator of any licensee which is an estate.
  ⟨.statement, "", .yes, .no, "any mortgagee in possession; and any executor or administrator of any licensee which is an estate.", [], (.fact "any mortgagee in possession; and any executor or administrator of any licensee which is an estate."), .nonoperative, 38332⟩
]
def art2586p1 : Array Rule := #[
  -- Palliative Care means the care of patients diagnosed with progressive disease for whom the focus is the relief of suffering.
  ⟨.definition, "Palliative Care", .yes, .no, "the care of patients diagnosed with progressive disease for whom the focus is the relief of suffering", [], (.fact "the care of patients diagnosed with progressive disease for whom the focus is the relief of suffering"), .draft, 38333⟩,
  -- Palliative care promotes optimal relief of pain and other physical symptoms and enhances the patient and family’s quality of life through support for emotional, social and spiritual priorities.
  ⟨.statement, "", .yes, .no, "Palliative care promotes optimal relief of pain and other physical symptoms and enhances the patient and family’s quality of life through support for emotional, social and spiritual priorities.", [], (.fact "Palliative care promotes optimal relief of pain and other physical symptoms and enhances the patient and family’s quality of life through support for emotional, social and spiritual priorities."), .nonoperative, 38334⟩,
  -- A hospice inpatient facility shall not directly provide care such as surgery that is commonly considered acute care appropriately provided solely by a hospital licensed to provide medical/surgical services.
  ⟨.ban, "A hospice inpatient facility", .yes, .no, "directly provide care such as surgery that is commonly considered acute care appropriately provided solely by a hospital licensed to provide medical/surgical services", [], (.fact "directly provide care such as surgery that is commonly considered acute care appropriately provided solely by a hospital licensed to provide medical/surgical services"), .draft, 38335⟩,
  -- Patient is an individual in the terminal stage of illness who, alone or in conjunction with a family member or members, has voluntarily requested admission and been accepted into a hospice.
  ⟨.statement, "", .yes, .no, "Patient is an individual in the terminal stage of illness who, alone or in conjunction with a family member or members, has voluntarily requested admission and been accepted into a hospice.", [], (.fact "Patient is an individual in the terminal stage of illness who, alone or in conjunction with a family member or members, has voluntarily requested admission and been accepted into a hospice."), .nonoperative, 38336⟩,
  -- Patient/Family is the unit identified as the recipient of hospice care which consists of the patient and those individuals who are closely linked with the patient including the immediate family, the primary care giver and individuals with significant personal ties.
  ⟨.statement, "", .yes, .no, "Patient/Family is the unit identified as the recipient of hospice care which consists of the patient and those individuals who are closely linked with the patient including the immediate family, the primary care giver and individuals with significant personal ties.", [], (.fact "Patient/Family is the unit identified as the recipient of hospice care which consists of the patient and those individuals who are closely linked with the patient including the immediate family, the primary care giver and individuals with significant personal ties."), .nonoperative, 38337⟩,
  -- Pediatric Patient means a person younger than 19 years old.
  ⟨.definition, "Pediatric Patient", .yes, .no, "a person younger than 19 years old", [], (.fact "a person younger than 19 years old"), .draft, 38338⟩,
  -- Physician means an individual registered by the Board of Registration in Medicine under M.G.L. c.112, § 2 as a qualified physician.
  ⟨.definition, "Physician", .yes, .no, "an individual registered by the Board of Registration in Medicine under M.G.L. c.112, § 2 as a qualified physician", [], (.fact "an individual registered by the Board of Registration in Medicine under M.G.L. c.112, § 2 as a qualified physician"), .draft, 38339⟩,
  -- Primary Care Giver means a person designated by the patient who is responsible for the patient's care and support in the home on a 24-hour basis.
  ⟨.definition, "Primary Care Giver", .yes, .no, "a person designated by the patient who is responsible for the patient's care and support in the home on a 24-hour basis", [], (.fact "a person designated by the patient who is responsible for the patient's care and support in the home on a 24-hour basis"), .review, 38340⟩,
  -- Primary Care Provider means a health care professional qualified to provide general medical care for common health care problems, who supervises, coordinates, prescribes or otherwise provides or proposes health care services, initiates referrals for specialist care and maintains continuity of care within the scope of practice.
  ⟨.definition, "Primary Care Provider", .yes, .no, "a health care professional qualified to provide general medical care for common health care problems, who supervises, coordinates, prescribes or otherwise provides or proposes health care services, initiates referrals for specialist care and maintains continuity of care within the scope of practice", [], (.fact "a health care professional qualified to provide general medical care for common health care problems, who supervises, coordinates, prescribes or otherwise provides or proposes health care services, initiates referrals for specialist care and maintains continuity of care within the scope of practice"), .review, 38341⟩,
  -- Registered Nurse means an individual registered under M.G.L. c. 112, § 74.
  ⟨.definition, "Registered Nurse", .yes, .no, "an individual registered under M.G.L. c. 112, § 74", [], (.fact "an individual registered under M.G.L. c. 112, § 74"), .draft, 38342⟩,
  -- Residential Hospice Services means hospice services provided by a hospice to its patients at a location under the control of the hospice, other than a hospice inpatient facility, or in a patient’s home or nursing home, rest home or hospital licensed by the Department or operated by the Commonwealth.
  ⟨.definition, "Residential Hospice Services", .yes, (.fact "other than a hospice inpatient facility, or in a patient’s home or nursing home, rest home or hospital licensed by the Department or operated by the Commonwealth"), "hospice services provided by a hospice to its patients at a location under the control of the hospice", [], (.fact "hospice services provided by a hospice to its patients at a location under the control of the hospice"), .review, 38343⟩,
  -- Respite Care means hospice services provided in a patient's home, hospital, long term care facility or hospice inpatient facility to relieve temporarily the patient's family or other caregivers from unforeseen emergencies or the daily demands of caring for the patient.
  ⟨.definition, "Respite Care", .yes, .no, "hospice services provided in a patient's home, hospital, long term care facility or hospice inpatient facility to relieve temporarily the patient's family or other caregivers from unforeseen emergencies or the daily demands of caring for the patient", [], (.fact "hospice services provided in a patient's home, hospital, long term care facility or hospice inpatient facility to relieve temporarily the patient's family or other caregivers from unforeseen emergencies or the daily demands of caring for the patient"), .review, 38344⟩,
  -- Social Worker means an individual who is currently licensed to practice social work in Massachusetts pursuant to M.G.L. c. 112, § 131 under the licensure categories of Licensed Independent Practitioner of Clinical Social Work, or Licensed Certified Social Worker or Licensed Social Worker.
  ⟨.definition, "Social Worker", .yes, .no, "an individual who is currently licensed to practice social work in Massachusetts pursuant to M.G.L. c. 112, § 131 under the licensure categories of Licensed Independent Practitioner of Clinical Social Work, or Licensed Certified Social Worker or Licensed Social Worker", [], (.fact "an individual who is currently licensed to practice social work in Massachusetts pursuant to M.G.L. c. 112, § 131 under the licensure categories of Licensed Independent Practitioner of Clinical Social Work, or Licensed Certified Social Worker or Licensed Social Worker"), .review, 38345⟩,
  -- Transfer of Ownership means but is not limited to the following transfers of ownership of a hospice:
  ⟨.definition, "Transfer of Ownership", .yes, .no, "but is not limited to the following transfers of ownership of a hospice", [], (.fact "but is not limited to the following transfers of ownership of a hospice"), .review, 38346⟩,
  -- (1) a transfer of a majority interest in the ownership of a hospice;
  ⟨.statement, "", .yes, .no, "(1) a transfer of a majority interest in the ownership of a hospice;", [], (.fact "(1) a transfer of a majority interest in the ownership of a hospice;"), .nonoperative, 38347⟩,
  -- (2) in the case of a for profit corporation, transfer of a majority of any class of the stock thereof;
  ⟨.statement, "", .yes, .no, "(2) in the case of a for profit corporation, transfer of a majority of any class of the stock thereof;", [], (.fact "(2) in the case of a for profit corporation, transfer of a majority of any class of the stock thereof;"), .nonoperative, 38348⟩,
  -- (3) in the case of a partnership, transfer of a majority of the partnership interest;
  ⟨.statement, "", .yes, .no, "(3) in the case of a partnership, transfer of a majority of the partnership interest;", [], (.fact "(3) in the case of a partnership, transfer of a majority of the partnership interest;"), .nonoperative, 38349⟩,
  -- (4) in the case of a trust, change of the trustee or a majority of trustees;
  ⟨.statement, "", .yes, .no, "(4) in the case of a trust, change of the trustee or a majority of trustees;", [], (.fact "(4) in the case of a trust, change of the trustee or a majority of trustees;"), .nonoperative, 38350⟩,
  -- or (5) in the case of a non-profit corporation, such changes in the corporate membership and/or trustees as the Department determines to constitute a shift in control of the hospice.
  ⟨.statement, "", .yes, .no, "or (5) in the case of a non-profit corporation, such changes in the corporate membership and/or trustees as the Department determines to constitute a shift in control of the hospice.", [], (.fact "or (5) in the case of a non-profit corporation, such changes in the corporate membership and/or trustees as the Department determines to constitute a shift in control of the hospice."), .nonoperative, 38351⟩,
  -- A transfer of ownership shall also be deemed to have occurred where foreclosure proceedings have been instituted by a mortgagee in possession.
  ⟨.duty, "A transfer of ownership", (.fact "where foreclosure proceedings have been instituted by a mortgagee in possession"), .no, "also be deemed to have occurred", [], (.fact "also be deemed to have occurred"), .draft, 38352⟩,
  -- Transfer of Ownership also means any change in the ownership interest or structure of the hospice or the hospice’s organization or parent organization(s) that the Commissioner determines to effect a change in control of the operation of the hospice.
  ⟨.definition, "Transfer of Ownership also", .yes, .no, "any change in the ownership interest or structure of the hospice or the hospice’s organization or parent organization(s) that the Commissioner determines to effect a change in control of the operation of the hospice", [], (.fact "any change in the ownership interest or structure of the hospice or the hospice’s organization or parent organization(s) that the Commissioner determines to effect a change in control of the operation of the hospice"), .review, 38353⟩
]
def art2586 : Article := ⟨2586,"105 CMR 141.020",(art2586p0 ++ art2586p1)⟩

-- 105 CMR 141.025 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2587p0 : Array Rule := #[
  -- The Department will consider proposals for special projects for the innovative delivery of hospice services.
  ⟨.procedure, "The Department", .yes, .no, "consider proposals for special projects for the innovative delivery of hospice services", [], (.fact "consider proposals for special projects for the innovative delivery of hospice services"), .review, 38354⟩,
  -- No such proposal shall be implemented without prior written approval of the Department.
  ⟨.ban, "such proposal", .yes, .no, "be implemented without prior written approval of the Department", [], (.fact "be implemented without prior written approval of the Department"), .review, 38355⟩,
  -- Such plans shall be implemented only on an experimental basis and subject to renewal of the approval by the Department at such periods as the Department shall fix.
  ⟨.duty, "Such plans", (.fact "subject to renewal of the approval by the Department at such periods as the Department shall fix"), .no, "be implemented only on an experimental basis and", [], (.fact "be implemented only on an experimental basis and"), .review, 38356⟩
]
def art2587 : Article := ⟨2587,"105 CMR 141.025",art2587p0⟩

-- 105 CMR 141.099 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2588p0 : Array Rule := #[
  -- (A) Unless otherwise provided, all hospice programs licensed pursuant to this chapter shall meet the requirements set forth in 105 CMR 141.000.
  ⟨.duty, "all hospice programs licensed pursuant to this chapter", .yes, (.fact "Unless otherwise provided"), "meet the requirements set forth in 105 CMR 141.000", [], (.fact "meet the requirements set forth in 105 CMR 141.000"), .review, 38357⟩,
  -- Programs operated by a hospital licensed pursuant to M.G.L. c. 111, § 51 shall meet the requirements of 105 CMR 141.100 and 141.200 through 141.212.
  ⟨.duty, "Programs operated by a hospital licensed pursuant to M.G.L. c. 111, § 51", .yes, .no, "meet the requirements of 105 CMR 141.100 and 141.200 through 141.212", [], (.fact "meet the requirements of 105 CMR 141.100 and 141.200 through 141.212"), .review, 38358⟩,
  -- (B) The Department may waive the applicability to a particular hospice program of one or more of the requirements imposed on hospice programs by 105 CMR 141.000 if:
  ⟨.permission, "The Department", (.fact "if"), .no, "waive the applicability to a particular hospice program of one or more of the requirements imposed on hospice programs by 105 CMR 141.000", [], (.fact "waive the applicability to a particular hospice program of one or more of the requirements imposed on hospice programs by 105 CMR 141.000"), .review, 38359⟩,
  -- (1) the Department finds that: (a) compliance would cause undue hardship to the hospice program;
  ⟨.statement, "", .yes, .no, "(1) the Department finds that: (a) compliance would cause undue hardship to the hospice program;", [], (.fact "(1) the Department finds that: (a) compliance would cause undue hardship to the hospice program;"), .nonoperative, 38360⟩,
  -- (b) the hospice program is in substantial compliance with the requirement;
  ⟨.statement, "", .yes, .no, "(b) the hospice program is in substantial compliance with the requirement;", [], (.fact "(b) the hospice program is in substantial compliance with the requirement;"), .nonoperative, 38361⟩,
  -- and (c) the hospice program's non-compliance does not jeopardize the health or safety of its patients and does not limit the hospice program's capacity to give adequate care;
  ⟨.statement, "", .yes, .no, "and (c) the hospice program's non-compliance does not jeopardize the health or safety of its patients and does not limit the hospice program's capacity to give adequate care;", [], (.fact "and (c) the hospice program's non-compliance does not jeopardize the health or safety of its patients and does not limit the hospice program's capacity to give adequate care;"), .nonoperative, 38362⟩,
  -- and (2) the hospice program provides to the Department written documentation supporting its request for a waiver.
  ⟨.statement, "", .yes, .no, "and (2) the hospice program provides to the Department written documentation supporting its request for a waiver.", [], (.fact "and (2) the hospice program provides to the Department written documentation supporting its request for a waiver."), .nonoperative, 38363⟩
]
def art2588 : Article := ⟨2588,"105 CMR 141.099",art2588p0⟩

-- 105 CMR 141.100 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2589p0 : Array Rule := #[
  -- (A) A hospital licensed pursuant to M.G.L. c. 111, § 51 which intends to operate a hospice program shall obtain approval from the Department indicating that it meets the requirements in 105 CMR 141.099(A) for operating such a program.
  ⟨.duty, "A hospital licensed pursuant to M.G.L. c. 111, § 51", (.fact "which intends to operate a hospice program"), .no, "obtain approval from the Department indicating that it meets the requirements in 105 CMR 141.099(A) for operating such a program", [], (.fact "obtain approval from the Department indicating that it meets the requirements in 105 CMR 141.099(A) for operating such a program"), .review, 38364⟩,
  -- Upon a determination that the hospital meets the relevant requirements, the Department shall issue a license to indicate that the licensee is authorized to operate a hospice program as a specific service of the hospital.
  ⟨.duty, "the Department", (.fact "Upon a determination that the hospital meets the relevant requirements"), .no, "issue a license to indicate that the licensee is authorized to operate a hospice program as a specific service of the hospital", [], (.fact "issue a license to indicate that the licensee is authorized to operate a hospice program as a specific service of the hospital"), .review, 38365⟩,
  -- (B) All other hospice programs shall obtain a license pursuant to M.G.L. c. 111, §§ 3 and 57D and 105 CMR 141.000, said license to be obtained prior to operating such a program except as otherwise provided in 105 CMR 141.103.
  ⟨.duty, "All other hospice programs", .yes, (.fact "except as otherwise provided in 105 CMR 141.103"), "obtain a license pursuant to M.G.L. c. 111, §§ 3 and 57D and 105 CMR 141.000, said license to be obtained prior to operating such a program", [], (.fact "obtain a license pursuant to M.G.L. c. 111, §§ 3 and 57D and 105 CMR 141.000, said license to be obtained prior to operating such a program"), .review, 38366⟩,
  -- (C) A hospice program shall not operate in the Commonwealth or use the word “hospice” or “hospice program” without a hospice license issued by the Department.
  ⟨.ban, "A hospice program", .yes, .no, "operate in the Commonwealth or use the word “hospice” or “hospice program” without a hospice license issued by the Department", [], (.fact "operate in the Commonwealth or use the word “hospice” or “hospice program” without a hospice license issued by the Department"), .review, 38367⟩,
  -- A person not licensed to provide hospice services shall not use the word ‘hospice’ in a title or description of a facility, organization, program, service provider or services or use any words, letters, abbreviations or insignia indicating or implying that the person holds a license to provide hospice services.
  ⟨.ban, "A person not licensed to provide hospice services", .yes, .no, "use the word ‘hospice’ in a title or description of a facility, organization, program, service provider or services or use any words, letters, abbreviations or insignia indicating or implying that the person holds a license to provide hospice services", [], (.fact "use the word ‘hospice’ in a title or description of a facility, organization, program, service provider or services or use any words, letters, abbreviations or insignia indicating or implying that the person holds a license to provide hospice services"), .review, 38368⟩
]
def art2589 : Article := ⟨2589,"105 CMR 141.100",art2589p0⟩

-- 105 CMR 141.101 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2590p0 : Array Rule := #[
  -- (A) Application for original or renewal licensure shall be made on forms prescribed by and available from the Department.
  ⟨.duty, "Application for original or renewal licensure", .yes, .no, "be made on forms prescribed by and available from the Department", [], (.fact "be made on forms prescribed by and available from the Department"), .review, 38369⟩,
  -- Every application shall be signed under the pains and penalties of perjury by the applicant or a person authorized to act on behalf of the applicant.
  ⟨.duty, "Every application", .yes, .no, "be signed under the pains and penalties of perjury by the applicant or a person authorized to act on behalf of the applicant", [], (.fact "be signed under the pains and penalties of perjury by the applicant or a person authorized to act on behalf of the applicant"), .review, 38370⟩,
  -- (B) The Department will accept an application for an inpatient hospice facility only if the applicant is a hospice program that has been licensed pursuant to 105 CMR 141.000 for more than two years.
  ⟨.procedure, "The Department", (.fact "only if the applicant is a hospice program that has been licensed pursuant to 105 CMR 141.000 for more than two years"), .no, "accept an application for an inpatient hospice facility", [], (.fact "accept an application for an inpatient hospice facility"), .review, 38371⟩,
  -- (C) The Department shall determine the number of licensed hospice inpatient facilities in accordance with M.G.L. c. 111, § 57D.
  ⟨.duty, "The Department", .yes, .no, "determine the number of licensed hospice inpatient facilities in accordance with M.G.L. c. 111, § 57D", [], (.fact "determine the number of licensed hospice inpatient facilities in accordance with M.G.L. c. 111, § 57D"), .draft, 38372⟩
]
def art2590 : Article := ⟨2590,"105 CMR 141.101",art2590p0⟩

-- 105 CMR 141.102 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2591p0 : Array Rule := #[
  -- (A) Ownership Interest. An applicant or licensee must be the owner of the premises on which the hospice program administration and any hospice inpatient facility directly operated by the hospice program is operated or lessee of the premises for at least one year.
  ⟨.construction, "Ownership Interest. An applicant or licensee", .yes, .no, "be the owner of the premises on which the hospice program administration and any hospice inpatient facility directly operated by the hospice program is operated or lessee of the premises for at least one year", [⟨"at least one year",.ge,1,1,"year"⟩], (.fact "be the owner of the premises on which the hospice program administration and any hospice inpatient facility directly operated by the hospice program is operated or lessee of the premises for at least one year"), .review, 38373⟩,
  -- (B) Name. Each hospice program applying for a license shall be designated by permanent and distinctive name that shall appear on the application for a license.
  ⟨.duty, "Name. Each hospice program applying for a license", .yes, .no, "be designated by permanent and distinctive name that shall appear on the application for a license", [], (.fact "be designated by permanent and distinctive name that shall appear on the application for a license"), .review, 38374⟩,
  -- To avoid public confusion or misrepresentation, this name shall not be changed without prior approval by the Department.
  ⟨.ban, "To avoid public confusion or misrepresentation, this name", .yes, .no, "be changed without prior approval by the Department", [], (.fact "be changed without prior approval by the Department"), .review, 38375⟩,
  -- (C) Fees. The hospice license fee shall accompany every application and shall be as set by the Executive Office of Administration and Finance.
  ⟨.duty, "Fees. The hospice license fee", .yes, .no, "accompany every application and shall be as set by the Executive Office of Administration and Finance", [], (.both (.fact "accompany every application") (.fact "be as set by the Executive Office of Administration and Finance")), .review, 38376⟩,
  -- Payment of the fee shall be by check or money order payable to the Commonwealth of Massachusetts.
  ⟨.duty, "Payment of the fee", .yes, .no, "be by check or money order payable to the Commonwealth of Massachusetts", [], (.fact "be by check or money order payable to the Commonwealth of Massachusetts"), .review, 38377⟩,
  -- (D) Clinical Laboratory Improvement Amendments (CLIA) Certificate of Waiver.
  ⟨.statement, "", .yes, .no, "(D) Clinical Laboratory Improvement Amendments (CLIA) Certificate of Waiver.", [], (.fact "(D) Clinical Laboratory Improvement Amendments (CLIA) Certificate of Waiver."), .nonoperative, 38378⟩,
  -- If a hospice program intends to perform on its patients any laboratory tests, such as glucose monitoring or fecal occult blood tests, the hospice program must apply for and receive, through the Department’s Clinical Laboratory Program, a CLIA Certificate of Waiver prior to performing these tests.
  ⟨.construction, "such as glucose monitoring or fecal occult blood tests, the hospice program", (.fact "If a hospice program intends to perform on its patients any laboratory tests"), .no, "apply for and receive, through the Department’s Clinical Laboratory Program, a CLIA Certificate of Waiver prior to performing these tests", [], (.fact "apply for and receive, through the Department’s Clinical Laboratory Program, a CLIA Certificate of Waiver prior to performing these tests"), .review, 38379⟩,
  -- (E) Any hospice that is authorized to provide inpatient care directly in a hospice inpatient facility shall, prior to the operation of such facility, and, as a prerequisite for subsequent licensure renewal, submit to the Department the following:
  ⟨.permission, "Any hospice", (.fact "that"), .no, "provide inpatient care directly in a hospice inpatient facility shall, prior to the operation of such facility, and, as a prerequisite for subsequent licensure renewal, submit to the Department the following", [], (.fact "provide inpatient care directly in a hospice inpatient facility shall, prior to the operation of such facility, and, as a prerequisite for subsequent licensure renewal, submit to the Department the following"), .review, 38380⟩,
  -- (1) a certificate of inspection of the egresses, the means of preventing the spread of fire, and the apparatus for extinguishing fire, issued by the Department.
  ⟨.definition, "a certificate of inspection of the egresses, the", .yes, .no, "of preventing the spread of fire, and the apparatus for extinguishing fire, issued by the Department", [], (.fact "of preventing the spread of fire, and the apparatus for extinguishing fire, issued by the Department"), .review, 38381⟩,
  -- (2) a certificate of inspection, issued by the head of the local fire department, certifying compliance with local ordinances.
  ⟨.statement, "", .yes, .no, "(2) a certificate of inspection, issued by the head of the local fire department, certifying compliance with local ordinances.", [], (.fact "(2) a certificate of inspection, issued by the head of the local fire department, certifying compliance with local ordinances."), .nonoperative, 38382⟩,
  -- (3) evidence that the licensee owns the premises on which the facility is operated or has a valid lease agreement.
  ⟨.statement, "", .yes, .no, "(3) evidence that the licensee owns the premises on which the facility is operated or has a valid lease agreement.", [], (.fact "(3) evidence that the licensee owns the premises on which the facility is operated or has a valid lease agreement."), .nonoperative, 38383⟩,
  -- (F) Any hospice that is authorized to provide inpatient care directly in a hospice inpatient facility, must submit and receive the Department’s approval of architectural plans and specifications for the hospice inpatient facility prior to the construction of such facility.
  ⟨.permission, "Any hospice", (.fact "that"), .no, "provide inpatient care directly in a hospice inpatient facility, must submit and receive the Department’s approval of architectural plans and specifications for the hospice inpatient facility prior to the construction of such facility", [], (.fact "provide inpatient care directly in a hospice inpatient facility, must submit and receive the Department’s approval of architectural plans and specifications for the hospice inpatient facility prior to the construction of such facility"), .review, 38384⟩,
  -- In the case of alterations or additions to an existing hospice inpatient facility, or conversion of an existing building, preliminary and final architectural plans and specifications shall be submitted to the Department for approval prior to said alterations or additions or conversion.
  ⟨.duty, "or conversion of an existing building, preliminary and final architectural plans and specifications", (.fact "In the case of alterations or additions to an existing hospice inpatient facility"), .no, "be submitted to the Department for approval prior to said alterations or additions or conversion", [], (.fact "be submitted to the Department for approval prior to said alterations or additions or conversion"), .review, 38385⟩,
  -- (G) Any hospice that is authorized to provide inpatient care directly in a hospice inpatient facility must demonstrate to the satisfaction of the Department that it meets the requirements set forth in 105 CMR 141.204(H)(4).
  ⟨.permission, "Any hospice", (.fact "that"), .no, "provide inpatient care directly in a hospice inpatient facility must demonstrate to the satisfaction of the Department that it meets the requirements set forth in 105 CMR 141.204(H)(4)", [], (.fact "provide inpatient care directly in a hospice inpatient facility must demonstrate to the satisfaction of the Department that it meets the requirements set forth in 105 CMR 141.204(H)(4)"), .review, 38386⟩
]
def art2591 : Article := ⟨2591,"105 CMR 141.102",art2591p0⟩

-- 105 CMR 141.103 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2592p0 : Array Rule := #[
  -- (A) In the case of a transfer of ownership, the application shall be submitted no later than 48 hours following the transfer, provided, however, that the Department will not accept an application from any owner who was not found suitable pursuant to 105 CMR 141.104.
  ⟨.duty, "the application", (.both (.fact "In the case of a transfer of ownership") (.fact "provided, however, that the Department will not accept an application from any owner who was not found suitable pursuant to 105 CMR 141.104")), .no, "be submitted no later than 48 hours following the transfer", [⟨"no later than 48 hours",.le,48,1,"hour"⟩], (.both (.fact "be submitted") (.quantity "elapsed | no later than 48 hours following the transfer" ⟨"no later than 48 hours",.le,48,1,"hour"⟩)), .review, 38387⟩,
  -- (B) In the case of a renewal license, the application shall be submitted at least three months prior to expiration of the license.
  ⟨.duty, "the application", (.fact "In the case of a renewal license"), .no, "be submitted at least three months prior to expiration of the license", [⟨"at least three months",.ge,3,1,"month"⟩], (.fact "be submitted at least three months prior to expiration of the license"), .review, 38388⟩,
  -- (C) An application filed in accordance with the provisions of 105 CMR 141.103(A) or (B) shall have the effect of a license until the application is acted upon by the Department.
  ⟨.duty, "An application filed in accordance with the provisions of 105 CMR 141.103(A) or (B)", (.fact "upon by the Department"), .no, "have the effect of a license until the application is acted", [], (.fact "have the effect of a license until the application is acted"), .review, 38389⟩
]
def art2592 : Article := ⟨2592,"105 CMR 141.103",art2592p0⟩

-- 105 CMR 141.104 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2593p0 : Array Rule := #[
  -- (A) The proposed licensee shall submit a Notice of Intent to acquire a hospice program to the Department at least 30 calendar days in advance of any transfer of ownership.
  ⟨.duty, "The proposed licensee", .yes, .no, "submit a Notice of Intent to acquire a hospice program to the Department at least 30 calendar days in advance of any transfer of ownership", [], (.fact "submit a Notice of Intent to acquire a hospice program to the Department at least 30 calendar days in advance of any transfer of ownership"), .draft, 38390⟩,
  -- The Department shall notify each applicant in writing of the date on which the form is deemed complete.
  ⟨.duty, "The Department", .yes, .no, "notify each applicant in writing of the date on which the form is deemed complete", [], (.fact "notify each applicant in writing of the date on which the form is deemed complete"), .draft, 38391⟩,
  -- Within 30 days of such date, the Department shall complete its suitability review for licensure.
  ⟨.duty, "the Department", (.fact "Within 30 days of such date"), .no, "complete its suitability review for licensure", [⟨"Within 30 days",.le,30,1,"day"⟩], (.fact "complete its suitability review for licensure"), .review, 38392⟩,
  -- With the consent of the applicant, the Department may extend the 30-day suitability determination period for a maximum of 30 days.
  ⟨.permission, "With the consent of the applicant, the Department", .yes, .no, "extend the 30-day suitability determination period for a maximum of 30 days", [], (.fact "extend the 30-day suitability determination period for a maximum of 30 days"), .review, 38393⟩,
  -- In the event that the Department fails to notify the applicant in writing of its decision regarding suitability within the prescribed time period, the applicant shall be deemed responsible and suitable.
  ⟨.construction, "the applicant", (.fact "In the event that the Department fails to notify the applicant in writing of its decision regarding suitability within the prescribed time period"), .no, "shall be deemed responsible and suitable", [], (.fact "shall be deemed responsible and suitable"), .review, 38394⟩,
  -- (B) Any notice of hearing, order or decision which the Department or the Commissioner issues for a hospice program prior to a transfer of ownership shall be effective against the former owner prior to such transfer and, where appropriate, the new owner, following such transfer unless said notice, order or decision is modified or dismissed by the Department or by the Commissioner.
  ⟨.construction, "Any notice of hearing, order or decision", (.both (.fact "where appropriate, the new owner, following such transfer unless said notice, order or decision is modified or dismissed by the Department or by the Commissioner") (.fact "which the Department or the Commissioner issues for a hospice program prior to a transfer of ownership")), .no, "be effective against the former owner prior to such transfer and", [], (.fact "be effective against the former owner prior to such transfer and"), .review, 38395⟩,
  -- (C) A transfer of ownership shall not be recognized and the new owner shall not be considered suitable for licensure when the transfer is proposed or made to circumvent the effect and purpose of 105 CMR 141.000.
  ⟨.ban, "A transfer of ownership", (.fact "when the transfer is proposed or made to circumvent the effect and purpose of 105 CMR 141.000"), .no, "be recognized and the new owner shall not be considered suitable for licensure", [], (.fact "be recognized and the new owner shall not be considered suitable for licensure"), .review, 38396⟩,
  -- The Department shall consider the following factors in determining whether a transfer has been proposed or made to circumvent 105 CMR 141.000:
  ⟨.duty, "The Department", .yes, .no, "consider the following factors in determining whether a transfer has been proposed or made to circumvent 105 CMR 141.000", [], (.fact "consider the following factors in determining whether a transfer has been proposed or made to circumvent 105 CMR 141.000"), .review, 38397⟩,
  -- (1) The transferor's record of compliance with Department licensure laws and regulations;
  ⟨.statement, "", .yes, .no, "(1) The transferor's record of compliance with Department licensure laws and regulations;", [], (.fact "(1) The transferor's record of compliance with Department licensure laws and regulations;"), .nonoperative, 38398⟩,
  -- (2) The transferor's current licensure status;
  ⟨.statement, "", .yes, .no, "(2) The transferor's current licensure status;", [], (.fact "(2) The transferor's current licensure status;"), .nonoperative, 38399⟩,
  -- (3) The transferor's familial, business and/or financial relation to the transferee;
  ⟨.statement, "", .yes, .no, "(3) The transferor's familial, business and/or financial relation to the transferee;", [], (.fact "(3) The transferor's familial, business and/or financial relation to the transferee;"), .nonoperative, 38400⟩,
  -- (4) The terms of the transfer; (5) The consequences of the transfer.
  ⟨.statement, "", .yes, .no, "(4) The terms of the transfer; (5) The consequences of the transfer.", [], (.fact "(4) The terms of the transfer; (5) The consequences of the transfer."), .nonoperative, 38401⟩
]
def art2593 : Article := ⟨2593,"105 CMR 141.104",art2593p0⟩

-- 105 CMR 141.105 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2594p0 : Array Rule := #[
  -- (A) The Department shall not accept an application for an original or renewal license unless:
  ⟨.ban, "The Department", .yes, (.fact "unless"), "accept an application for an original or renewal license", [], (.fact "accept an application for an original or renewal license"), .review, 38402⟩,
  -- (1) The application includes all information required by the Commissioner;
  ⟨.inclusion, "The application", .yes, .no, "all information required by the Commissioner", [], (.fact "all information required by the Commissioner"), .review, 38403⟩,
  -- (2) The application and all required attachments and statements submitted by the applicant meet the requirements of 105 CMR 141.000;
  ⟨.statement, "", .yes, .no, "(2) The application and all required attachments and statements submitted by the applicant meet the requirements of 105 CMR 141.000;", [], (.fact "(2) The application and all required attachments and statements submitted by the applicant meet the requirements of 105 CMR 141.000;"), .nonoperative, 38404⟩,
  -- (3) The applicant has paid all required fees.
  ⟨.statement, "", .yes, .no, "(3) The applicant has paid all required fees.", [], (.fact "(3) The applicant has paid all required fees."), .nonoperative, 38405⟩,
  -- (B) In the case of the transfer of ownership for a hospice program, the application of the new owner for a license shall not have the effect of a license until such time as the Department takes action on the application when the application is not filed in accordance with 105 CMR 141.105(A).
  ⟨.ban, "the application of the new owner for a license", (.both (.fact "In the case of the transfer of ownership for a hospice program") (.fact "when the application is not filed in accordance with 105 CMR 141.105(A)")), .no, "have the effect of a license until such time as the Department takes action on the application", [], (.fact "have the effect of a license until such time as the Department takes action on the application"), .review, 38406⟩
]
def art2594 : Article := ⟨2594,"105 CMR 141.105",art2594p0⟩

-- 105 CMR 141.106 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2595p0 : Array Rule := #[
  -- Each licensee shall notify the Department of any changes to the ownership and control information submitted under the requirements of 105 CMR 141.000 or otherwise required by the Department.
  ⟨.duty, "Each licensee", .yes, .no, "notify the Department of any changes to the ownership and control information submitted under the requirements of 105 CMR 141.000 or otherwise required by the Department", [], (.fact "notify the Department of any changes to the ownership and control information submitted under the requirements of 105 CMR 141.000 or otherwise required by the Department"), .review, 38407⟩,
  -- Any document that amends, supplements, updates or otherwise alters any ownership and control document required to be filed with the Department shall be submitted to the Department within 30 days of the change.
  ⟨.duty, "Any document", (.fact "that amends, supplements, updates or otherwise alters any ownership and control document required to be filed with the Department"), .no, "be submitted to the Department within 30 days of the change", [⟨"within 30 days",.le,30,1,"day"⟩], (.both (.fact "be submitted to the Department") (.quantity "elapsed | within 30 days of the change" ⟨"within 30 days",.le,30,1,"day"⟩)), .review, 38408⟩
]
def art2595 : Article := ⟨2595,"105 CMR 141.106",art2595p0⟩

-- 105 CMR 141.107 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2596p0 : Array Rule := #[
  -- The Department shall not approve an application for original or renewal license unless:
  ⟨.ban, "The Department", .yes, (.fact "unless"), "approve an application for original or renewal license", [], (.fact "approve an application for original or renewal license"), .review, 38409⟩,
  -- (1) The Commissioner has conducted an inspection or other investigation of the hospice program or facility and has determined that the applicant complies with 105 CMR 141.000;
  ⟨.statement, "", .yes, .no, "(1) The Commissioner has conducted an inspection or other investigation of the hospice program or facility and has determined that the applicant complies with 105 CMR 141.000;", [], (.fact "(1) The Commissioner has conducted an inspection or other investigation of the hospice program or facility and has determined that the applicant complies with 105 CMR 141.000;"), .nonoperative, 38410⟩,
  -- (2) The Commissioner has conducted an investigation of the applicant(s) and determined the applicant(s) are responsible and suitable to establish or maintain a hospice program.
  ⟨.statement, "", .yes, .no, "(2) The Commissioner has conducted an investigation of the applicant(s) and determined the applicant(s) are responsible and suitable to establish or maintain a hospice program.", [], (.fact "(2) The Commissioner has conducted an investigation of the applicant(s) and determined the applicant(s) are responsible and suitable to establish or maintain a hospice program."), .nonoperative, 38411⟩
]
def art2596 : Article := ⟨2596,"105 CMR 141.107",art2596p0⟩

-- 105 CMR 141.108 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2597p0 : Array Rule := #[
  -- (A) In determining whether an applicant is responsible and suitable to be granted a hospice license, the Department shall consider all relevant information including, but not limited to, the following:
  ⟨.duty, "In determining whether an applicant is responsible and suitable to be granted a hospice license, the Department", .yes, .no, "consider all relevant information including, but not limited to, the following", [], (.fact "consider all relevant information including, but not limited to, the following"), .review, 38412⟩,
  -- (1) the proposed licensee's history of prior compliance with Massachusetts state laws and regulations governing health facility or services operation.
  ⟨.statement, "", .yes, .no, "(1) the proposed licensee's history of prior compliance with Massachusetts state laws and regulations governing health facility or services operation.", [], (.fact "(1) the proposed licensee's history of prior compliance with Massachusetts state laws and regulations governing health facility or services operation."), .nonoperative, 38413⟩,
  -- Assessment of this factor shall include the ability and willingness of the applicant to take corrective action when notified by the Department of any regulatory violations;
  ⟨.inclusion, "Assessment of this factor", (.fact "when notified by the Department of any regulatory violations"), .no, "the ability and willingness of the applicant to take corrective action", [], (.fact "the ability and willingness of the applicant to take corrective action"), .review, 38414⟩,
  -- (2) the proposed licensee's financial capacity to provide services in compliance with state law and 105 CMR 141.000 as evidenced by sufficiency of present resources and assessment of past history, including financial involvement with health care facilities that have filed petitions for bankruptcy;
  ⟨.statement, "", .yes, .no, "(2) the proposed licensee's financial capacity to provide services in compliance with state law and 105 CMR 141.000 as evidenced by sufficiency of present resources and assessment of past history, including financial involvement with health care facilities that have filed petitions for bankruptcy;", [], (.fact "(2) the proposed licensee's financial capacity to provide services in compliance with state law and 105 CMR 141.000 as evidenced by sufficiency of present resources and assessment of past history, including financial involvement with health care facilities that have filed petitions for bankruptcy;"), .nonoperative, 38415⟩,
  -- (3) the history of criminal conduct of the applicant, and of the hospice administrator, officers and directors as evidenced by criminal proceedings against those individuals that resulted in convictions, or guilty pleas, or pleas of nolo contendere, or admission of sufficient facts;
  ⟨.statement, "", .yes, .no, "(3) the history of criminal conduct of the applicant, and of the hospice administrator, officers and directors as evidenced by criminal proceedings against those individuals that resulted in convictions, or guilty pleas, or pleas of nolo contendere, or admission of sufficient facts;", [], (.fact "(3) the history of criminal conduct of the applicant, and of the hospice administrator, officers and directors as evidenced by criminal proceedings against those individuals that resulted in convictions, or guilty pleas, or pleas of nolo contendere, or admission of sufficient facts;"), .nonoperative, 38416⟩,
  -- and (4) the proposed licensee's history of statutory and regulatory compliance for health care facilities in other jurisdictions, including proceedings in which the applicant was involved which proposed or led to a limitation upon or a suspension, revocation, or refusal to grant or renew a health care facility license or service's license or certification for Medicaid or Medicare to the proposed licensee.
  ⟨.statement, "", .yes, .no, "and (4) the proposed licensee's history of statutory and regulatory compliance for health care facilities in other jurisdictions, including proceedings in which the applicant was involved which proposed or led to a limitation upon or a suspension, revocation, or refusal to grant or renew a health care facility license or service's license or certification for Medicaid or Medicare to the proposed licensee.", [], (.fact "and (4) the proposed licensee's history of statutory and regulatory compliance for health care facilities in other jurisdictions, including proceedings in which the applicant was involved which proposed or led to a limitation upon or a suspension, revocation, or refusal to grant or renew a health care facility license or service's license or certification for Medicaid or Medicare to the proposed licensee."), .nonoperative, 38417⟩,
  -- (B) The Commissioner will consider the evidence produced and make licensure recom- mendations accordingly.
  ⟨.procedure, "The Commissioner", .yes, .no, "consider the evidence produced and make licensure recom- mendations accordingly", [], (.fact "consider the evidence produced and make licensure recom- mendations accordingly"), .review, 38418⟩
]
def art2597 : Article := ⟨2597,"105 CMR 141.108",art2597p0⟩

-- 105 CMR 141.109 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2598p0 : Array Rule := #[
  -- The Department or its agents may visit and inspect a program subject to licensure under M.G.L. c. 111, § 57D at any time without prior notice in order to determine the program's compliance with state law and 105 CMR 141.000.
  ⟨.permission, "The Department or its agents", (.fact "subject to licensure under M.G.L. c. 111, § 57D at any time without prior notice in order to determine the program's compliance with state law and 105 CMR 141.000"), .no, "visit and inspect a program", [], (.fact "visit and inspect a program"), .review, 38419⟩,
  -- All parts of the program, all staff and activities, and all records are subject to such visit and inspection.
  ⟨.scope, "All parts of the program, all staff and activities, and all records", .yes, .no, "such visit and inspection", [], (.fact "such visit and inspection"), .review, 38420⟩
]
def art2598 : Article := ⟨2598,"105 CMR 141.109",art2598p0⟩

-- 105 CMR 141.110 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2599p0 : Array Rule := #[
  -- The Commissioner will inspect a program prior to the issuance of a license.
  ⟨.procedure, "The Commissioner", .yes, .no, "inspect a program prior to the issuance of a license", [], (.fact "inspect a program prior to the issuance of a license"), .review, 38421⟩,
  -- Additional inspections may be made, consistent with the availability of staff, whenever the Commissioner deems it necessary for the enforcement of 105 CMR 141.000.
  ⟨.permission, "Additional inspections", (.fact "whenever the Commissioner deems it necessary for the enforcement of 105 CMR 141.000"), .no, "be made, consistent with the availability of staff", [], (.fact "be made, consistent with the availability of staff"), .review, 38422⟩
]
def art2599 : Article := ⟨2599,"105 CMR 141.110",art2599p0⟩

-- 105 CMR 141.111 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2600p0 : Array Rule := #[
  -- After every inspection in which any violation of 105 CMR 141.000 is observed, the Commissioner shall prepare a deficiency statement citing every violation observed, a copy of which shall be sent to the program.
  ⟨.duty, "the Commissioner", (.fact "After every inspection in which any violation of 105 CMR 141.000 is observed"), .no, "prepare a deficiency statement citing every violation observed, a copy of which shall be sent to the program", [], (.fact "prepare a deficiency statement citing every violation observed, a copy of which shall be sent to the program"), .review, 38423⟩
]
def art2600 : Article := ⟨2600,"105 CMR 141.111",art2600p0⟩

-- 105 CMR 141.112 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2601p0 : Array Rule := #[
  -- (A) A hospice shall submit to the Commissioner a written plan of correction of violations cited in a deficiency statement prepared pursuant to 105 CMR 141.111 within ten days after the deficiency statement is sent.
  ⟨.duty, "A hospice", .yes, .no, "submit to the Commissioner a written plan of correction of violations cited in a deficiency statement prepared pursuant to 105 CMR 141.111 within ten days after the deficiency statement is sent", [⟨"within ten days",.le,10,1,"day"⟩], (.both (.fact "submit to the Commissioner a written plan of correction of violations cited in a deficiency statement prepared pursuant to 105 CMR 141.111") (.quantity "elapsed | within ten days after the deficiency statement is sent" ⟨"within ten days",.le,10,1,"day"⟩)), .review, 38424⟩,
  -- (B) Every plan of correction shall set forth, with respect to each deficiency, the specific corrective step(s) to be taken, a timetable for such steps, and the date by which compliance with 105 CMR 141.000 will be achieved.
  ⟨.duty, "Every plan of correction", .yes, .no, "set forth, with respect to each deficiency, the specific corrective step(s) to be taken, a timetable for such steps, and the date by which compliance with 105 CMR 141.000 will be achieved", [], (.fact "set forth, with respect to each deficiency, the specific corrective step(s) to be taken, a timetable for such steps, and the date by which compliance with 105 CMR 141.000 will be achieved"), .review, 38425⟩,
  -- The timetable and the compliance dates shall be consistent with achievement of compliance in the most expeditious manner possible.
  ⟨.duty, "The timetable and the compliance dates", .yes, .no, "be consistent with achievement of compliance in the most expeditious manner possible", [], (.fact "be consistent with achievement of compliance in the most expeditious manner possible"), .review, 38426⟩,
  -- (C) The Commissioner shall review the plan of correction for compliance with the requirements of 105 CMR 141.000 and will notify the hospice of either the acceptance or rejection of the plan.
  ⟨.duty, "The Commissioner", .yes, .no, "review the plan of correction for compliance with the requirements of 105 CMR 141.000 and will notify the hospice of either the acceptance or rejection of the plan", [], (.fact "review the plan of correction for compliance with the requirements of 105 CMR 141.000 and will notify the hospice of either the acceptance or rejection of the plan"), .review, 38427⟩,
  -- An unacceptable plan must be amended and resubmitted within five days of the date of notice.
  ⟨.duty, "An unacceptable plan", .yes, .no, "be amended and resubmitted within five days of the date of notice", [⟨"within five days",.le,5,1,"day"⟩], (.fact "be amended and resubmitted within five days of the date of notice"), .review, 38428⟩
]
def art2601 : Article := ⟨2601,"105 CMR 141.112",art2601p0⟩

-- 105 CMR 141.120 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2602p0 : Array Rule := #[
  -- Upon the approval of the application for a license the Department shall issue a license to the applicant.
  ⟨.duty, "", (.fact "Upon the approval of the application for a license the Department"), .no, "issue a license to the applicant", [], (.fact "issue a license to the applicant"), .review, 38429⟩,
  -- The license shall not be transferable.
  ⟨.ban, "The license", .yes, .no, "be transferable", [], (.fact "be transferable"), .review, 38430⟩,
  -- The licensee shall be responsible to ensure compliance with all applicable rules and regulations.
  ⟨.duty, "The licensee", .yes, .no, "be responsible to ensure compliance with all applicable rules and regulations", [], (.fact "be responsible to ensure compliance with all applicable rules and regulations"), .review, 38431⟩,
  -- The license shall contain the name and address of the hospice, and, in the case of a hospice authorized to directly own and operate a hospice inpatient facility pursuant to the provisions of 105 CMR 141.102 and 141.204(H), the name and address of any such facility.
  ⟨.duty, "The license", .yes, .no, "contain the name and address of the hospice, and, in the case of a hospice authorized to directly own and operate a hospice inpatient facility pursuant to the provisions of 105 CMR 141.102 and 141.204(H), the name and address of any such facility", [], (.fact "contain the name and address of the hospice, and, in the case of a hospice authorized to directly own and operate a hospice inpatient facility pursuant to the provisions of 105 CMR 141.102 and 141.204(H), the name and address of any such facility"), .review, 38432⟩
]
def art2602 : Article := ⟨2602,"105 CMR 141.120",art2602p0⟩

-- 105 CMR 141.121 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2603p0 : Array Rule := #[
  -- (A) The term of the license shall be, unless otherwise provided in 105 CMR 141.121, for two years from the date of issuance, and any renewals thereof shall also be for two years.
  ⟨.duty, "The term of the license", .yes, (.fact "unless otherwise provided in 105 CMR 141.121, for two years from the date of issuance, and any renewals thereof shall also be for two years"), "be", [], (.fact "be"), .review, 38433⟩,
  -- (B) The Department may issue a provisional license for a period of no more than one year to a hospice program that is not in full compliance with applicable requirements but that the Department finds is in substantial compliance with such requirements and demonstrates potential for achieving full compliance within the provisional licensure period.
  ⟨.permission, "The Department", .yes, .no, "issue a provisional license for a period of no more than one year to a hospice program that is not in full compliance with applicable requirements but that the Department finds is in substantial compliance with such requirements and demonstrates potential for achieving full compliance within the provisional licensure period", [⟨"no more than one year",.le,1,1,"year"⟩], (.fact "issue a provisional license for a period of no more than one year to a hospice program that is not in full compliance with applicable requirements but that the Department finds is in substantial compliance with such requirements and demonstrates potential for achieving full compliance within the provisional licensure period"), .review, 38434⟩,
  -- Consecutive provisional licenses shall not be issued to a hospice.
  ⟨.ban, "Consecutive provisional licenses", .yes, .no, "be issued to a hospice", [], (.fact "be issued to a hospice"), .review, 38435⟩,
  -- (C) Provided a licensed hospice submits a timely application for a renewal license, its previous license shall be valid until the Department acts on its renewal application.
  ⟨.construction, "Provided a licensed hospice submits a timely application for a renewal license, its previous license", .yes, .no, "be valid until the Department acts on its renewal application", [], (.fact "be valid until the Department acts on its renewal application"), .review, 38436⟩
]
def art2603 : Article := ⟨2603,"105 CMR 141.121",art2603p0⟩

-- 105 CMR 141.122 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2604p0 : Array Rule := #[
  -- The hospice shall post the current license from the Department in a conspicuous place on the program office premises and, in the case of a hospice that directly owns and operates a hospice inpatient facility, a copy of the license in a conspicuous place on the hospice inpatient facility premises.
  ⟨.duty, "The hospice", .yes, .no, "post the current license from the Department in a conspicuous place on the program office premises and, in the case of a hospice that directly owns and operates a hospice inpatient facility, a copy of the license in a conspicuous place on the hospice inpatient facility premises", [], (.fact "post the current license from the Department in a conspicuous place on the program office premises and, in the case of a hospice that directly owns and operates a hospice inpatient facility, a copy of the license in a conspicuous place on the hospice inpatient facility premises"), .review, 38437⟩
]
def art2604 : Article := ⟨2604,"105 CMR 141.122",art2604p0⟩

-- 105 CMR 141.123 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2605p0 : Array Rule := #[
  -- (A) The Department shall send each licensee notification of the need to renew its license and the necessary application forms no later than 90 days prior to the expiration of an existing license.
  ⟨.duty, "The Department", .yes, .no, "send each licensee notification of the need to renew its license and the necessary application forms no later than 90 days prior to the expiration of an existing license", [⟨"no later than 90 days",.le,90,1,"day"⟩], (.fact "send each licensee notification of the need to renew its license and the necessary application forms no later than 90 days prior to the expiration of an existing license"), .review, 38438⟩,
  -- (B) The licensee shall complete and return the application form within 30 days of its receipt of notification from the Department, together with such other information and materials as the Department shall deem appropriate.
  ⟨.duty, "The licensee", .yes, .no, "complete and return the application form within 30 days of its receipt of notification from the Department, together with such other information and materials as the Department shall deem appropriate", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "complete and return the application form within 30 days of its receipt of notification from the Department, together with such other information and materials as the Department shall deem appropriate"), .review, 38439⟩
]
def art2605 : Article := ⟨2605,"105 CMR 141.123",art2605p0⟩

-- 105 CMR 141.130 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2606p0 : Array Rule := #[
  -- (A) The Commissioner may, upon finding that continued operation of a hospice poses an imminent risk to the health or safety of the patients, suspend the license of the hospice without a prior hearing.
  ⟨.permission, "The Commissioner", (.fact "upon finding that continued operation of a hospice poses an imminent risk to the health or safety of the patients"), .no, "suspend the license of the hospice without a prior hearing", [], (.fact "suspend the license of the hospice without a prior hearing"), .review, 38440⟩,
  -- (B) Upon suspension, the Commissioner shall give to the program a written notice setting forth the reasons for the suspension.
  ⟨.duty, "the Commissioner", (.fact "Upon suspension"), .no, "give to the program a written notice setting forth the reasons for the suspension", [], (.fact "give to the program a written notice setting forth the reasons for the suspension"), .draft, 38441⟩,
  -- The suspension shall take effect immediately upon issuance of the notice.
  ⟨.construction, "The suspension", (.fact "upon issuance of the notice"), .no, "take effect immediately", [], (.fact "take effect immediately"), .review, 38442⟩,
  -- (C) Within 14 days after receipt of notice that a license has been suspended, the licensee may appeal such suspension by filing a Notice of Claim for an Adjudicatory Proceeding pursuant to 801 CMR 1.00: Standard Adjudicatory Rules of Practice and Procedure.
  ⟨.permission, "the licensee", (.fact "Within 14 days after receipt of notice that a license has been suspended"), .no, "appeal such suspension by filing a Notice of Claim for an Adjudicatory Proceeding pursuant to 801 CMR 1.00: Standard Adjudicatory Rules of Practice and Procedure", [⟨"Within 14 days",.le,14,1,"day"⟩], (.fact "appeal such suspension by filing a Notice of Claim for an Adjudicatory Proceeding pursuant to 801 CMR 1.00: Standard Adjudicatory Rules of Practice and Procedure"), .review, 38443⟩,
  -- After receipt of a Notice of Claim for Adjudicatory Proceeding, the Commissioner shall schedule an adjudicatory hearing for a date as early as is practicable.
  ⟨.duty, "the Commissioner", (.fact "After receipt of a Notice of Claim for Adjudicatory Proceeding"), .no, "schedule an adjudicatory hearing for a date as early as is practicable", [], (.fact "schedule an adjudicatory hearing for a date as early as is practicable"), .review, 38444⟩,
  -- (D) In cases of suspension of a license, the hearing officer shall determine whether the Commissioner has proved by a preponderance of the evidence that there existed, immediately prior to or at the time of the suspension, an imminent risk to the health or safety of the hospice's patients.
  ⟨.duty, "In cases of suspension of a license, the hearing officer", .yes, .no, "determine whether the Commissioner has proved by a preponderance of the evidence that there existed, immediately prior to or at the time of the suspension, an imminent risk to the health or safety of the hospice's patients", [], (.fact "determine whether the Commissioner has proved by a preponderance of the evidence that there existed, immediately prior to or at the time of the suspension, an imminent risk to the health or safety of the hospice's patients"), .review, 38445⟩,
  -- (E) The decision of a hearing officer in any adjudicatory proceeding conducted under 105 CMR 141.130 shall be reviewed by the Commissioner and the Commissioner’s decision upon this review shall constitute final agency action.
  ⟨.duty, "The decision of a hearing officer in any adjudicatory proceeding conducted under 105 CMR 141.130", (.fact "upon this review shall constitute final agency action"), .no, "be reviewed by the Commissioner and the Commissioner’s decision", [], (.fact "be reviewed by the Commissioner and the Commissioner’s decision"), .review, 38446⟩
]
def art2606 : Article := ⟨2606,"105 CMR 141.130",art2606p0⟩

-- 105 CMR 141.131 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2607p0 : Array Rule := #[
  -- (A) A license may be denied, revoked, or refused renewal for cause.
  ⟨.permission, "A license", .yes, .no, "be denied, revoked, or refused renewal for cause", [], (.fact "be denied, revoked, or refused renewal for cause"), .review, 38447⟩,
  -- Cause shall include but not be limited to the following (each of which shall constitute cause in and of itself):
  ⟨.inclusion, "Cause", .yes, .no, "but not be limited to the following (each of which shall constitute cause in and of itself)", [], (.fact "but not be limited to the following (each of which shall constitute cause in and of itself)"), .review, 38448⟩,
  -- (1) Lack of legal capacity to provide the service(s) to be covered by a license as determined pursuant to 105 CMR 141.101 and 141.102;
  ⟨.statement, "", .yes, .no, "(1) Lack of legal capacity to provide the service(s) to be covered by a license as determined pursuant to 105 CMR 141.101 and 141.102;", [], (.fact "(1) Lack of legal capacity to provide the service(s) to be covered by a license as determined pursuant to 105 CMR 141.101 and 141.102;"), .nonoperative, 38449⟩,
  -- (2) Lack of responsibility and suitability to operate a hospice, as determined pursuant to 105 CMR 141.108.
  ⟨.statement, "", .yes, .no, "(2) Lack of responsibility and suitability to operate a hospice, as determined pursuant to 105 CMR 141.108.", [], (.fact "(2) Lack of responsibility and suitability to operate a hospice, as determined pursuant to 105 CMR 141.108."), .nonoperative, 38450⟩,
  -- (3) Failure to submit the required license fee.
  ⟨.statement, "", .yes, .no, "(3) Failure to submit the required license fee.", [], (.fact "(3) Failure to submit the required license fee."), .nonoperative, 38451⟩,
  -- (4) Violation of any state statute pertaining to hospice licensure.
  ⟨.statement, "", .yes, .no, "(4) Violation of any state statute pertaining to hospice licensure.", [], (.fact "(4) Violation of any state statute pertaining to hospice licensure."), .nonoperative, 38452⟩,
  -- (5) Failure to give proper patient care to hospice patients.
  ⟨.statement, "", .yes, .no, "(5) Failure to give proper patient care to hospice patients.", [], (.fact "(5) Failure to give proper patient care to hospice patients."), .nonoperative, 38453⟩,
  -- (6) Violation of any applicable provision of 105 CMR 141.000 and:
  ⟨.statement, "", .yes, .no, "(6) Violation of any applicable provision of 105 CMR 141.000 and:", [], (.fact "(6) Violation of any applicable provision of 105 CMR 141.000 and:"), .nonoperative, 38454⟩,
  -- (a) Failure to submit an acceptable plan of correction pursuant to 105 CMR 141.112 or;
  ⟨.statement, "", .yes, .no, "(a) Failure to submit an acceptable plan of correction pursuant to 105 CMR 141.112 or;", [], (.fact "(a) Failure to submit an acceptable plan of correction pursuant to 105 CMR 141.112 or;"), .nonoperative, 38455⟩,
  -- (b) Failure to remedy or correct a cited violation by the date specified in the plan of correction as accepted or modified by the Department.
  ⟨.statement, "", .yes, .no, "(b) Failure to remedy or correct a cited violation by the date specified in the plan of correction as accepted or modified by the Department.", [], (.fact "(b) Failure to remedy or correct a cited violation by the date specified in the plan of correction as accepted or modified by the Department."), .nonoperative, 38456⟩,
  -- (7) Denial of entry to agents of the Department.
  ⟨.statement, "", .yes, .no, "(7) Denial of entry to agents of the Department.", [], (.fact "(7) Denial of entry to agents of the Department."), .nonoperative, 38457⟩,
  -- (8) Refusal to permit inspection or photocopying by the Department of any records or other information as necessary to determine compliance with 105 CMR 141.000.
  ⟨.statement, "", .yes, .no, "(8) Refusal to permit inspection or photocopying by the Department of any records or other information as necessary to determine compliance with 105 CMR 141.000.", [], (.fact "(8) Refusal to permit inspection or photocopying by the Department of any records or other information as necessary to determine compliance with 105 CMR 141.000."), .nonoperative, 38458⟩,
  -- (9) There is a reasonable basis for the Department to conclude that there is a discrepancy between representations by a program as to the services to be afforded clients and the services actually rendered or to be rendered.
  ⟨.statement, "", .yes, .no, "(9) There is a reasonable basis for the Department to conclude that there is a discrepancy between representations by a program as to the services to be afforded clients and the services actually rendered or to be rendered.", [], (.fact "(9) There is a reasonable basis for the Department to conclude that there is a discrepancy between representations by a program as to the services to be afforded clients and the services actually rendered or to be rendered."), .nonoperative, 38459⟩,
  -- (10) False or fraudulent statements from the Department.
  ⟨.statement, "", .yes, .no, "(10) False or fraudulent statements from the Department.", [], (.fact "(10) False or fraudulent statements from the Department."), .nonoperative, 38460⟩,
  -- (B) Whenever the Commissioner denies an application for initial licensure or determines that a license should be revoked or refused renewal, the Commissioner shall provide written notice thereof to the applicant or licensee.
  ⟨.duty, "the Commissioner", (.fact "Whenever the Commissioner denies an application for initial licensure or determines that a license should be revoked or refused renewal"), .no, "provide written notice thereof to the applicant or licensee", [], (.fact "provide written notice thereof to the applicant or licensee"), .review, 38461⟩,
  -- (C) Within 21 days after receipt of notice that an application for initial licensure has been denied or a determination that a licensee should be revoked or refused renewal, the applicant or licensee may appeal such action by filing a Notice of Claim for an Adjudicatory Proceeding pursuant to 801 CMR 1.00: Standard Adjudicatory Rules of Practice and Procedure.
  ⟨.permission, "the applicant or licensee", (.fact "Within 21 days after receipt of notice that an application for initial licensure has been denied or a determination that a licensee should be revoked or refused renewal"), .no, "appeal such action by filing a Notice of Claim for an Adjudicatory Proceeding pursuant to 801 CMR 1.00: Standard Adjudicatory Rules of Practice and Procedure", [⟨"Within 21 days",.le,21,1,"day"⟩], (.fact "appeal such action by filing a Notice of Claim for an Adjudicatory Proceeding pursuant to 801 CMR 1.00: Standard Adjudicatory Rules of Practice and Procedure"), .review, 38462⟩,
  -- (D) The hearing officer shall determine whether the Commissioner has proved by a preponderance of the evidence that the license should be denied, revoked or refused renewal based on relevant facts as they existed at or prior to the time the Commissioner provided written notice of his action.
  ⟨.duty, "The hearing officer", .yes, .no, "determine whether the Commissioner has proved by a preponderance of the evidence that the license should be denied, revoked or refused renewal based on relevant facts as they existed at or prior to the time the Commissioner provided written notice of his action", [], (.fact "determine whether the Commissioner has proved by a preponderance of the evidence that the license should be denied, revoked or refused renewal based on relevant facts as they existed at or prior to the time the Commissioner provided written notice of his action"), .review, 38463⟩,
  -- (E) The decision of a hearing officer in any adjudicatory proceeding conducted under 105 CMR 141.131 shall be reviewed by the Commissioner and the Commissioner’s decision upon this review shall constitute final agency action.
  ⟨.duty, "The decision of a hearing officer in any adjudicatory proceeding conducted under 105 CMR 141.131", (.fact "upon this review shall constitute final agency action"), .no, "be reviewed by the Commissioner and the Commissioner’s decision", [], (.fact "be reviewed by the Commissioner and the Commissioner’s decision"), .review, 38464⟩
]
def art2607 : Article := ⟨2607,"105 CMR 141.131",art2607p0⟩

-- 105 CMR 141.140 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2608p0 : Array Rule := #[
  -- (A) Approval. If a program intends to cease operation for a period greater than seven consecutive days, written approval for a specified period shall be obtained from the Commissioner.
  ⟨.duty, "Approval. written approval for a specified period", (.fact "If a program intends to cease operation for a period greater than seven consecutive days"), .no, "be obtained from the Commissioner", [], (.fact "be obtained from the Commissioner"), .review, 38465⟩,
  -- The holder of a license shall submit to the Department a Notice of Intent to close the program at least 60 days in advance of the proposed closure.
  ⟨.duty, "The holder of a license", .yes, .no, "submit to the Department a Notice of Intent to close the program at least 60 days in advance of the proposed closure", [⟨"at least 60 days",.ge,60,1,"day"⟩], (.fact "submit to the Department a Notice of Intent to close the program at least 60 days in advance of the proposed closure"), .review, 38466⟩,
  -- Such notice shall be subject to the Commissioner’s approval and shall include a plan for appropriate notice to, and relocation of, the facility’s patients.
  ⟨.status, "Such notice", (.fact "subject to the Commissioner’s approval and shall include a plan for appropriate notice to, and relocation of, the facility’s patients"), .no, "shall be", [], (.fact "shall be"), .review, 38467⟩,
  -- If circumstances are such that it is not possible to obtain approval from the Commissioner prior to closing, such approval shall be obtained within 72 hours of closing.
  ⟨.duty, "such approval", (.fact "If circumstances are such that it is not possible to obtain approval from the Commissioner prior to closing"), .no, "be obtained within 72 hours of closing", [⟨"within 72 hours",.le,72,1,"hour"⟩], (.both (.fact "be obtained") (.quantity "elapsed | within 72 hours of closing" ⟨"within 72 hours",.le,72,1,"hour"⟩)), .review, 38468⟩,
  -- Failure to obtain approval and closure of the program for more than seven days shall constitute abandonment of license.
  ⟨.construction, "Failure to obtain approval and closure of the program for more than seven days", .yes, .no, "constitute abandonment of license", [⟨"more than seven days",.gt,7,1,"day"⟩], (.fact "constitute abandonment of license"), .review, 38469⟩,
  -- (B) Patient Transfer. When a hospice ceases to operate through license denial, refusal to renew, suspension, revocation or closure pursuant to 105 CMR 141.140(A), the licensee will be responsible for the transfer of patients to a suitable program.
  ⟨.procedure, "Patient Transfer. refusal to renew, suspension, revocation or closure pursuant to 105 CMR 141.140(A), the licensee", (.fact "When a hospice ceases to operate through license denial"), .no, "be responsible for the transfer of patients to a suitable program", [], (.fact "be responsible for the transfer of patients to a suitable program"), .review, 38470⟩,
  -- (1) At least 21 days prior to ceasing operation, staff at the hospice program will orally or in writing notify each patient/family that the program will cease operation.
  ⟨.procedure, "staff at the hospice program", (.fact "At least 21 days prior to ceasing operation"), .no, "orally or in writing notify each patient/family that the program will cease operation", [⟨"At least 21 days",.ge,21,1,"day"⟩], (.fact "orally or in writing notify each patient/family that the program will cease operation"), .review, 38471⟩,
  -- Staff will also notify each patient/family of the referral plan to another appropriate program for continuation of services.
  ⟨.procedure, "Staff", .yes, .no, "also notify each patient/family of the referral plan to another appropriate program for continuation of services", [], (.fact "also notify each patient/family of the referral plan to another appropriate program for continuation of services"), .review, 38472⟩,
  -- (2) Staff at the hospice to be closed will be responsible for developing a written referral plan to be placed in the patient record for each ongoing case.
  ⟨.procedure, "Staff at the hospice to be closed", .yes, .no, "be responsible for developing a written referral plan to be placed in the patient record for each ongoing case", [], (.fact "be responsible for developing a written referral plan to be placed in the patient record for each ongoing case"), .review, 38473⟩,
  -- Staff will also refer the patient to a program that will be responsible for continuing service.
  ⟨.procedure, "Staff", .yes, .no, "also refer the patient to a program that will be responsible for continuing service", [], (.fact "also refer the patient to a program that will be responsible for continuing service"), .review, 38474⟩,
  -- (3) Clinical records shall be transferred to the receiving agency provided that a signed authorization to release such records shall be obtained from each patient/family prior to the transfer.
  ⟨.duty, "Clinical records", (.fact "provided that a signed authorization to release such records shall be obtained from each patient/family prior to the transfer"), .no, "be transferred to the receiving agency", [], (.fact "be transferred to the receiving agency"), .review, 38475⟩
]
def art2608 : Article := ⟨2608,"105 CMR 141.140",art2608p0⟩

-- 105 CMR 141.141 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2609p0 : Array Rule := #[
  -- If a hospice finds that any of the services required under 105 CMR 141.000 cannot be provided to patients for a temporary period of time, the hospice shall report such a temporary interruption of service to the Department as soon as the interruption of service is known to the hospice.
  ⟨.ban, "", (.fact "If a hospice finds that any of the services required under 105 CMR 141.000"), .no, "be provided to patients for a temporary period of time, the hospice shall report such a temporary interruption of service to the Department as soon as the interruption of service is known to the hospice", [], (.fact "be provided to patients for a temporary period of time, the hospice shall report such a temporary interruption of service to the Department as soon as the interruption of service is known to the hospice"), .review, 38476⟩
]
def art2609 : Article := ⟨2609,"105 CMR 141.141",art2609p0⟩

-- 105 CMR 141.200 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2610p0 : Array Rule := #[
  -- (A) The hospice shall have a governing body that assures full legal authority and responsibility for determining, implementing and monitoring policies governing the hospice's total operation.
  ⟨.duty, "The hospice", .yes, .no, "have a governing body that assures full legal authority and responsibility for determining, implementing and monitoring policies governing the hospice's total operation", [], (.fact "have a governing body that assures full legal authority and responsibility for determining, implementing and monitoring policies governing the hospice's total operation"), .review, 38477⟩,
  -- (B) The governing body shall designate an administrator who shall be responsible on a day-to- day basis for the management and operation of the hospice program.
  ⟨.duty, "The governing body", .yes, .no, "designate an administrator who shall be responsible on a day-to- day basis for the management and operation of the hospice program", [], (.fact "designate an administrator who shall be responsible on a day-to- day basis for the management and operation of the hospice program"), .review, 38478⟩,
  -- (C) The governing body shall be responsible for:
  ⟨.duty, "The governing body", .yes, .no, "be responsible for", [], (.fact "be responsible for"), .review, 38479⟩,
  -- (1) managing the fiscal affairs and operation of the hospice program;
  ⟨.statement, "", .yes, .no, "(1) managing the fiscal affairs and operation of the hospice program;", [], (.fact "(1) managing the fiscal affairs and operation of the hospice program;"), .nonoperative, 38480⟩,
  -- (2) ensuring quality care and services;
  ⟨.statement, "", .yes, .no, "(2) ensuring quality care and services;", [], (.fact "(2) ensuring quality care and services;"), .nonoperative, 38481⟩,
  -- (3) ensuring compliance of the hospice with all applicable federal, state and local laws, rules and regulations;
  ⟨.statement, "", .yes, .no, "(3) ensuring compliance of the hospice with all applicable federal, state and local laws, rules and regulations;", [], (.fact "(3) ensuring compliance of the hospice with all applicable federal, state and local laws, rules and regulations;"), .nonoperative, 38482⟩,
  -- (4) providing for coordinated, interdisciplinary hospice services available 24 hours a day, seven days a week;
  ⟨.statement, "", .yes, .no, "(4) providing for coordinated, interdisciplinary hospice services available 24 hours a day, seven days a week;", [], (.fact "(4) providing for coordinated, interdisciplinary hospice services available 24 hours a day, seven days a week;"), .nonoperative, 38483⟩,
  -- (5) ensuring adequate staff and resources to provide continuity of care based on the needs of the persons served;
  ⟨.statement, "", .yes, .no, "(5) ensuring adequate staff and resources to provide continuity of care based on the needs of the persons served;", [], (.fact "(5) ensuring adequate staff and resources to provide continuity of care based on the needs of the persons served;"), .nonoperative, 38484⟩,
  -- (6) adopting, amending and implementing by-laws;
  ⟨.statement, "", .yes, .no, "(6) adopting, amending and implementing by-laws;", [], (.fact "(6) adopting, amending and implementing by-laws;"), .nonoperative, 38485⟩,
  -- (7) adopting the hospice budgets and controlling assets and funds;
  ⟨.statement, "", .yes, .no, "(7) adopting the hospice budgets and controlling assets and funds;", [], (.fact "(7) adopting the hospice budgets and controlling assets and funds;"), .nonoperative, 38486⟩,
  -- and (8) establishing committees as appropriate.
  ⟨.statement, "", .yes, .no, "and (8) establishing committees as appropriate.", [], (.fact "and (8) establishing committees as appropriate."), .nonoperative, 38487⟩
]
def art2610 : Article := ⟨2610,"105 CMR 141.200",art2610p0⟩

-- 105 CMR 141.201 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2611p0 : Array Rule := #[
  -- (A) Administrator. (1) Each hospice shall designate a hospice administrator who is responsible to the governing body, either directly or through the governing body's chief executive officer, for the administration and management of the hospice.
  ⟨.duty, "Administrator. (1) Each hospice", .yes, .no, "designate a hospice administrator who is responsible to the governing body, either directly or through the governing body's chief executive officer, for the administration and management of the hospice", [], (.fact "designate a hospice administrator who is responsible to the governing body, either directly or through the governing body's chief executive officer, for the administration and management of the hospice"), .review, 38488⟩,
  -- (2) The hospice administrator shall be a person who has a minimum of two years of relevant experience in the health care, human services or related fields, which shall include at least one year of supervisory/administrative experience.
  ⟨.construction, "The hospice administrator", .yes, .no, "be a person who has a minimum of two years of relevant experience in the health care, human services or related fields, which shall include at least one year of supervisory/administrative experience", [⟨"at least one year",.ge,1,1,"year"⟩], (.fact "be a person who has a minimum of two years of relevant experience in the health care, human services or related fields, which shall include at least one year of supervisory/administrative experience"), .review, 38489⟩,
  -- (3) The duties of the administrator shall include but not be limited to:
  ⟨.inclusion, "The duties of the administrator", .yes, .no, "but not be limited to", [], (.fact "but not be limited to"), .review, 38490⟩,
  -- (a) Directing the hospice and ensuring implementation of policies and procedures regarding all activities and services provided in the hospice, whether provided through staff employed directly by the hospice, by volunteers or through contract arrangement;
  ⟨.statement, "", .yes, .no, "(a) Directing the hospice and ensuring implementation of policies and procedures regarding all activities and services provided in the hospice, whether provided through staff employed directly by the hospice, by volunteers or through contract arrangement;", [], (.fact "(a) Directing the hospice and ensuring implementation of policies and procedures regarding all activities and services provided in the hospice, whether provided through staff employed directly by the hospice, by volunteers or through contract arrangement;"), .nonoperative, 38491⟩,
  -- (b) Designating, in writing, an alternate to act in his or her absence;
  ⟨.statement, "", .yes, .no, "(b) Designating, in writing, an alternate to act in his or her absence;", [], (.fact "(b) Designating, in writing, an alternate to act in his or her absence;"), .nonoperative, 38492⟩,
  -- (c) Implementing administrative and personnel policies;
  ⟨.statement, "", .yes, .no, "(c) Implementing administrative and personnel policies;", [], (.fact "(c) Implementing administrative and personnel policies;"), .nonoperative, 38493⟩,
  -- (d) Implementing an effective budgetary and accounting system;
  ⟨.statement, "", .yes, .no, "(d) Implementing an effective budgetary and accounting system;", [], (.fact "(d) Implementing an effective budgetary and accounting system;"), .nonoperative, 38494⟩,
  -- (e) Implementing a quality assurance mechanism to assess the overall hospice program;
  ⟨.statement, "", .yes, .no, "(e) Implementing a quality assurance mechanism to assess the overall hospice program;", [], (.fact "(e) Implementing a quality assurance mechanism to assess the overall hospice program;"), .nonoperative, 38495⟩,
  -- (f) Keeping the governing body informed of the hospice's operations;
  ⟨.statement, "", .yes, .no, "(f) Keeping the governing body informed of the hospice's operations;", [], (.fact "(f) Keeping the governing body informed of the hospice's operations;"), .nonoperative, 38496⟩,
  -- (g) Appointing qualified hospice staff members when and where appropriate and ensuring adequate staff education and evaluations;
  ⟨.statement, "", .yes, .no, "(g) Appointing qualified hospice staff members when and where appropriate and ensuring adequate staff education and evaluations;", [], (.fact "(g) Appointing qualified hospice staff members when and where appropriate and ensuring adequate staff education and evaluations;"), .nonoperative, 38497⟩,
  -- (h) Developing and proposing an annual budget for adoption by the governing body and managing the financial aspects of the hospice;
  ⟨.statement, "", .yes, .no, "(h) Developing and proposing an annual budget for adoption by the governing body and managing the financial aspects of the hospice;", [], (.fact "(h) Developing and proposing an annual budget for adoption by the governing body and managing the financial aspects of the hospice;"), .nonoperative, 38498⟩,
  -- (i) Ensuring that action is taken to correct problems identified either through patient/ family record reviews, fiscal audits, or as a result of patient/family recommendations;
  ⟨.statement, "", .yes, .no, "(i) Ensuring that action is taken to correct problems identified either through patient/ family record reviews, fiscal audits, or as a result of patient/family recommendations;", [], (.fact "(i) Ensuring that action is taken to correct problems identified either through patient/ family record reviews, fiscal audits, or as a result of patient/family recommendations;"), .nonoperative, 38499⟩,
  -- (j) Ensuring a public education program through contact with community organization to inform consumers about hospice care;
  ⟨.statement, "", .yes, .no, "(j) Ensuring a public education program through contact with community organization to inform consumers about hospice care;", [], (.fact "(j) Ensuring a public education program through contact with community organization to inform consumers about hospice care;"), .nonoperative, 38500⟩,
  -- (k) Ensuring that patient care services are appropriately coordinated;
  ⟨.statement, "", .yes, .no, "(k) Ensuring that patient care services are appropriately coordinated;", [], (.fact "(k) Ensuring that patient care services are appropriately coordinated;"), .nonoperative, 38501⟩,
  -- and (l) Ensuring incident reports are submitted to the Department as required under 105 CMR 141.201(F).
  ⟨.statement, "", .yes, .no, "and (l) Ensuring incident reports are submitted to the Department as required under 105 CMR 141.201(F).", [], (.fact "and (l) Ensuring incident reports are submitted to the Department as required under 105 CMR 141.201(F)."), .nonoperative, 38502⟩,
  -- (B) Clinical Services Coordinator.
  ⟨.statement, "", .yes, .no, "(B) Clinical Services Coordinator.", [], (.fact "(B) Clinical Services Coordinator."), .nonoperative, 38503⟩,
  -- (1) The hospice shall designate an individual to be responsible for coordinating the clinical services provided by the individuals providing care to hospice patients.
  ⟨.duty, "The hospice", .yes, .no, "designate an individual to be responsible for coordinating the clinical services provided by the individuals providing care to hospice patients", [], (.fact "designate an individual to be responsible for coordinating the clinical services provided by the individuals providing care to hospice patients"), .draft, 38504⟩,
  -- Clinical services include at least nursing, medical, social work and counseling.
  ⟨.inclusion, "Clinical services", .yes, .no, "at least nursing, medical, social work and counseling", [], (.fact "at least nursing, medical, social work and counseling"), .review, 38505⟩,
  -- (2) The for clinical services coordinator shall be a health care professional possessing academic training and experience in direct patient care and shall be qualified to coordinate the clinical services provided by the hospice.
  ⟨.construction, "The for clinical services coordinator", .yes, .no, "be a health care professional possessing academic training and experience in direct patient care and shall be qualified to coordinate the clinical services provided by the hospice", [], (.fact "be a health care professional possessing academic training and experience in direct patient care and shall be qualified to coordinate the clinical services provided by the hospice"), .review, 38506⟩,
  -- (3) A staff person serving in another position within the hospice may also be the clinical services coordinator if he or she meets the requirements for both positions and can adequately carry out the duties of both positions.
  ⟨.permission, "A staff person serving in another position within the hospice", (.fact "if he or she meets the requirements for both positions and can adequately carry out the duties of both positions"), .no, "also be the clinical services coordinator", [], (.fact "also be the clinical services coordinator"), .review, 38507⟩,
  -- (C) Personnel Policies. Each hospice shall establish and maintain current written personnel policies and personnel practices and procedures that encourage good patient/family care.
  ⟨.duty, "Personnel Policies. Each hospice", .yes, .no, "establish and maintain current written personnel policies and personnel practices and procedures that encourage good patient/family care", [], (.fact "establish and maintain current written personnel policies and personnel practices and procedures that encourage good patient/family care"), .review, 38508⟩,
  -- These policies and procedures shall be reviewed and updated annually and shall cover at least the following:
  ⟨.duty, "These policies and procedures", .yes, .no, "be reviewed and updated annually and shall cover at least the following", [], (.both (.fact "be reviewed and updated annually") (.fact "cover at least the following")), .review, 38509⟩,
  -- (1) Position descriptions for each category of employee, volunteer, or contracted personnel which clearly identify qualifications, duties, responsibilities and accountability of the individual assuming the position.
  ⟨.statement, "", .yes, .no, "(1) Position descriptions for each category of employee, volunteer, or contracted personnel which clearly identify qualifications, duties, responsibilities and accountability of the individual assuming the position.", [], (.fact "(1) Position descriptions for each category of employee, volunteer, or contracted personnel which clearly identify qualifications, duties, responsibilities and accountability of the individual assuming the position."), .nonoperative, 38510⟩,
  -- Work assignments shall be consistent with job descriptions, qualifications and education.
  ⟨.duty, "Work assignments", .yes, .no, "be consistent with job descriptions, qualifications and education", [], (.fact "be consistent with job descriptions, qualifications and education"), .review, 38511⟩
]
def art2611p1 : Array Rule := #[
  -- (2) Orientation to hospice care for all personnel, including employees of contracting agencies and volunteers.
  ⟨.statement, "", .yes, .no, "(2) Orientation to hospice care for all personnel, including employees of contracting agencies and volunteers.", [], (.fact "(2) Orientation to hospice care for all personnel, including employees of contracting agencies and volunteers."), .nonoperative, 38512⟩,
  -- (3) Organized staff support programs to help staff cope with their job responsibilities.
  ⟨.statement, "", .yes, .no, "(3) Organized staff support programs to help staff cope with their job responsibilities.", [], (.fact "(3) Organized staff support programs to help staff cope with their job responsibilities."), .nonoperative, 38513⟩,
  -- (4) Employee health policies that include, as a minimum, adequate provisions for preventing the transmission of communicable diseases.
  ⟨.inclusion, "Employee health policies", (.fact "that"), .no, "as a minimum, adequate provisions for preventing the transmission of communicable diseases", [], (.fact "as a minimum, adequate provisions for preventing the transmission of communicable diseases"), .review, 38514⟩,
  -- (5) Regular evaluation of staff performance.
  ⟨.statement, "", .yes, .no, "(5) Regular evaluation of staff performance.", [], (.fact "(5) Regular evaluation of staff performance."), .nonoperative, 38515⟩,
  -- (D) Requirement for Personnel to Be Vaccinated against Coronavirus Disease 2019 (COVID-19) Caused by the Virus SARS-CoV-2 and Influenza Virus
  ⟨.statement, "", .yes, .no, "(D) Requirement for Personnel to Be Vaccinated against Coronavirus Disease 2019 (COVID-19) Caused by the Virus SARS-CoV-2 and Influenza Virus", [], (.fact "(D) Requirement for Personnel to Be Vaccinated against Coronavirus Disease 2019 (COVID-19) Caused by the Virus SARS-CoV-2 and Influenza Virus"), .nonoperative, 38516⟩,
  -- (1) Requirement for Personnel to Be Vaccinated against Coronavirus Disease 2019 (COVID-19) Caused by the Virus SARS-CoV-2
  ⟨.statement, "", .yes, .no, "(1) Requirement for Personnel to Be Vaccinated against Coronavirus Disease 2019 (COVID-19) Caused by the Virus SARS-CoV-2", [], (.fact "(1) Requirement for Personnel to Be Vaccinated against Coronavirus Disease 2019 (COVID-19) Caused by the Virus SARS-CoV-2"), .nonoperative, 38517⟩,
  -- (a) Definitions. 1. For purposes of 105 CMR 141.201(D)(1), personnel means: a. an individual or individuals who either work at or come to the hospice inpatient facility and who are employed by or affiliated with the facility, whether directly, by contract with another entity, or as an independent contractor, paid or unpaid including, but not limited to, employees, members of the medical staff, contract employees or staff, students, and volunteers, whether or not such individual(s) provide direct patient care;
  ⟨.definition, "Definitions. 1. For purposes of 105 CMR 141.201(D)(1), personnel", .yes, .no, "a. an individual or individuals who either work at or come to the hospice inpatient facility and who are employed by or affiliated with the facility, whether directly, by contract with another entity, or as an independent contractor, paid or unpaid including, but not limited to, employees, members of the medical staff, contract employees or staff, students, and volunteers, whether or not such individual(s) provide direct patient care", [], (.fact "a. an individual or individuals who either work at or come to the hospice inpatient facility and who are employed by or affiliated with the facility, whether directly, by contract with another entity, or as an independent contractor, paid or unpaid including, but not limited to, employees, members of the medical staff, contract employees or staff, students, and volunteers, whether or not such individual(s) provide direct patient care"), .review, 38518⟩,
  -- or b. an individual or individuals who provides direct patient care and who is employed by or affiliated with a hospice program that provides residential hospice services, whether directly, by contract with another entity, or as an independent contractor, paid or unpaid, including, but not limited to, employees, members of the medical staff, contract employees or staff, students, and volunteers.
  ⟨.statement, "", .yes, .no, "or b. an individual or individuals who provides direct patient care and who is employed by or affiliated with a hospice program that provides residential hospice services, whether directly, by contract with another entity, or as an independent contractor, paid or unpaid, including, but not limited to, employees, members of the medical staff, contract employees or staff, students, and volunteers.", [], (.fact "or b. an individual or individuals who provides direct patient care and who is employed by or affiliated with a hospice program that provides residential hospice services, whether directly, by contract with another entity, or as an independent contractor, paid or unpaid, including, but not limited to, employees, members of the medical staff, contract employees or staff, students, and volunteers."), .nonoperative, 38519⟩,
  -- 2. For purposes of 105 CMR 141.201(D)(1), COVID-19 vaccination means being up to date with COVID-19 vaccines as recommended by the Centers for Disease Control and Prevention (CDC).
  ⟨.definition, "2. For purposes of 105 CMR 141.201(D)(1), COVID-19 vaccination", .yes, .no, "being up to date with COVID-19 vaccines as recommended by the Centers for Disease Control and Prevention (CDC)", [], (.fact "being up to date with COVID-19 vaccines as recommended by the Centers for Disease Control and Prevention (CDC)"), .review, 38520⟩,
  -- 3. For purposes of 105 CMR 141.201(D)(1), mitigation measures mean measures that personnel who are exempt from vaccination must take to prevent viral infection and transmission.
  ⟨.exceptionRule, "3. For purposes of 105 CMR 141.201(D)(1), mitigation measures mean measures", (.fact "that personnel who"), .no, "vaccination must take to prevent viral infection and transmission", [], (.fact "vaccination must take to prevent viral infection and transmission"), .review, 38521⟩,
  -- (b) Each program shall ensure all personnel have received COVID-19 vaccination in the timeframe specified in Department guidelines, unless an individual is exempt from vaccination in accordance with 105 CMR 141.201(D)(1)(e).
  ⟨.duty, "Each program", .yes, (.fact "unless an individual is exempt from vaccination in accordance with 105 CMR 141.201(D)(1)(e)"), "ensure all personnel have received COVID-19 vaccination in the timeframe specified in Department guidelines", [], (.fact "ensure all personnel have received COVID-19 vaccination in the timeframe specified in Department guidelines"), .review, 38522⟩,
  -- (c) Each program shall provide all personnel with information about the risks and benefits of COVID-19 vaccination.
  ⟨.duty, "Each program", .yes, .no, "provide all personnel with information about the risks and benefits of COVID-19 vaccination", [], (.fact "provide all personnel with information about the risks and benefits of COVID-19 vaccination"), .review, 38523⟩,
  -- (d) Each program shall notify all personnel of the COVID-19 vaccination requirements of 105 CMR 141.201(D)(1)(b) and shall, at no cost to any personnel, provide or arrange for vaccination of all personnel who cannot provide proof of current vaccination against COVID-19 unless an individual is exempt from vaccination in accordance with 105 CMR 141.201(D)(1)(e).
  ⟨.duty, "Each program", .yes, (.fact "unless an individual is exempt from vaccination in accordance with 105 CMR 141.201(D)(1)(e)"), "notify all personnel of the COVID-19 vaccination requirements of 105 CMR 141.201(D)(1)(b) and shall, at no cost to any personnel, provide or arrange for vaccination of all personnel who cannot provide proof of current vaccination against COVID-19", [], (.fact "notify all personnel of the COVID-19 vaccination requirements of 105 CMR 141.201(D)(1)(b) and shall, at no cost to any personnel, provide or arrange for vaccination of all personnel who cannot provide proof of current vaccination against COVID-19"), .review, 38524⟩,
  -- (e) Exemptions. 1. Subject to the provisions set forth in 105 CMR 141.201(D)(1)(e)(ii), a program shall not require an individual to receive a COVID-19 vaccine pursuant to 105 CMR 141.201(D)(1)(b) if the individual declines the vaccine.
  ⟨.ban, "Exemptions. 1. a program", (.both (.fact "Subject to the provisions set forth in 105 CMR 141.201(D)(1)(e)(ii)") (.fact "if the individual declines the vaccine")), .no, "require an individual to receive a COVID-19 vaccine pursuant to 105 CMR 141.201(D)(1)(b)", [], (.fact "require an individual to receive a COVID-19 vaccine pursuant to 105 CMR 141.201(D)(1)(b)"), .review, 38525⟩,
  -- 2. For any individual subject to the exemption, a program shall require such individual take mitigation measures, consistent with guidance from the Department.
  ⟨.duty, "2. For any individual a program", (.fact "subject to the exemption"), .no, "require such individual take mitigation measures, consistent with guidance from the Department", [], (.fact "require such individual take mitigation measures, consistent with guidance from the Department"), .review, 38526⟩,
  -- 3. An individual who is exempt from vaccination shall sign a statement certifying that they are exempt from vaccination and they received information about the risks and benefits of COVID-19 vaccine.
  ⟨.exceptionRule, "3. An individual", (.fact "who"), .no, "vaccination shall sign a statement certifying that they are exempt from vaccination and they received information about the risks and benefits of COVID-19 vaccine", [], (.fact "vaccination shall sign a statement certifying that they are exempt from vaccination and they received information about the risks and benefits of COVID-19 vaccine"), .review, 38527⟩,
  -- (f) Unavailability of Vaccine. A program shall not be required to provide or arrange for COVID-19 vaccination during such times the vaccine is unavailable for purchase, shipment, distribution, or administration by a third party or when complying with an order of the Commissioner restricting the use of the vaccine.
  ⟨.ban, "Unavailability of Vaccine. A program", (.fact "when complying with an order of the Commissioner restricting the use of the vaccine"), .no, "be required to provide or arrange for COVID-19 vaccination during such times the vaccine is unavailable for purchase, shipment, distribution, or administration by a third party or", [], (.fact "be required to provide or arrange for COVID-19 vaccination during such times the vaccine is unavailable for purchase, shipment, distribution, or administration by a third party or"), .review, 38528⟩,
  -- A program shall obtain and administer COVID-19 vaccine in accordance with 105 CMR 141.201(D)(1) as soon as vaccine becomes available.
  ⟨.duty, "A program", .yes, .no, "obtain and administer COVID-19 vaccine in accordance with 105 CMR 141.201(D)(1) as soon as vaccine becomes available", [], (.fact "obtain and administer COVID-19 vaccine in accordance with 105 CMR 141.201(D)(1) as soon as vaccine becomes available"), .review, 38529⟩,
  -- (g) Documentation. 1. A program shall require and maintain for each individual proof of current vaccination against COVID-19 virus pursuant to 105 CMR 141.201(D)(1)(b) or the individual's exemption statement pursuant to 105 CMR 141.201(D)(1)(e).
  ⟨.duty, "Documentation. 1. A program", .yes, .no, "require and maintain for each individual proof of current vaccination against COVID-19 virus pursuant to 105 CMR 141.201(D)(1)(b) or the individual's exemption statement pursuant to 105 CMR 141.201(D)(1)(e)", [], (.fact "require and maintain for each individual proof of current vaccination against COVID-19 virus pursuant to 105 CMR 141.201(D)(1)(b) or the individual's exemption statement pursuant to 105 CMR 141.201(D)(1)(e)"), .review, 38530⟩,
  -- 2. Each program shall maintain a central system to track the vaccination status of all personnel.
  ⟨.duty, "2. Each program", .yes, .no, "maintain a central system to track the vaccination status of all personnel", [], (.fact "maintain a central system to track the vaccination status of all personnel"), .review, 38531⟩,
  -- 3. If a program is unable to provide or arrange for COVID-19 vaccination for any individual, it shall document the reasons such vaccination could not be provided or arranged for.
  ⟨.duty, "3. it", (.fact "If a program is unable to provide or arrange for COVID-19 vaccination for any individual"), .no, "document the reasons such vaccination could not be provided or arranged for", [], (.fact "document the reasons such vaccination could not be provided or arranged for"), .review, 38532⟩,
  -- (h) Reporting and Data Collection.
  ⟨.statement, "", .yes, .no, "(h) Reporting and Data Collection.", [], (.fact "(h) Reporting and Data Collection."), .nonoperative, 38533⟩,
  -- Each program shall report information to the Department documenting the program's compliance with the personnel vaccination requirements of 105 CMR 141.201(D)(1) in accordance with reporting and data collection guidelines of the Commissioner.
  ⟨.duty, "Each program", .yes, .no, "report information to the Department documenting the program's compliance with the personnel vaccination requirements of 105 CMR 141.201(D)(1) in accordance with reporting and data collection guidelines of the Commissioner", [], (.fact "report information to the Department documenting the program's compliance with the personnel vaccination requirements of 105 CMR 141.201(D)(1) in accordance with reporting and data collection guidelines of the Commissioner"), .review, 38534⟩,
  -- (i) 105 CMR 141.201(D)(1) establishes requirements for COVID-19 vaccination of hospice program personnel.
  ⟨.purpose, "105 CMR 141.201(D)(1)", .yes, .no, "requirements for COVID-19 vaccination of hospice program personnel", [], (.fact "requirements for COVID-19 vaccination of hospice program personnel"), .review, 38535⟩
]
def art2611p2 : Array Rule := #[
  -- Nothing in 105 CMR 141.000 shall be read to prohibit hospice programs from establishing policies and procedures for COVID-19 vaccination of personnel that exceed the requirements set forth in 105 CMR 141.201(D)(1).
  ⟨.duty, "Nothing in 105 CMR 141.000", .yes, .no, "be read to prohibit hospice programs from establishing policies and procedures for COVID-19 vaccination of personnel that exceed the requirements set forth in 105 CMR 141.201(D)(1)", [], (.fact "be read to prohibit hospice programs from establishing policies and procedures for COVID-19 vaccination of personnel that exceed the requirements set forth in 105 CMR 141.201(D)(1)"), .review, 38536⟩,
  -- (2) Requirement for Personnel to Be Vaccinated against Influenza Virus.
  ⟨.statement, "", .yes, .no, "(2) Requirement for Personnel to Be Vaccinated against Influenza Virus.", [], (.fact "(2) Requirement for Personnel to Be Vaccinated against Influenza Virus."), .nonoperative, 38537⟩,
  -- (a) Definitions. 1. For purposes of 105 CMR 141.201(D)(2), personnel means: a. an individual or individuals who either work at or come to the hospice inpatient facility and who are employed by or affiliated with the facility, whether directly, by contract with another entity, or as an independent contractor, paid or unpaid including, but not limited to, employees, members of the medical staff, contract employees or staff, students, and volunteers, whether or not such individual(s) provide direct patient care;
  ⟨.definition, "Definitions. 1. For purposes of 105 CMR 141.201(D)(2), personnel", .yes, .no, "a. an individual or individuals who either work at or come to the hospice inpatient facility and who are employed by or affiliated with the facility, whether directly, by contract with another entity, or as an independent contractor, paid or unpaid including, but not limited to, employees, members of the medical staff, contract employees or staff, students, and volunteers, whether or not such individual(s) provide direct patient care", [], (.fact "a. an individual or individuals who either work at or come to the hospice inpatient facility and who are employed by or affiliated with the facility, whether directly, by contract with another entity, or as an independent contractor, paid or unpaid including, but not limited to, employees, members of the medical staff, contract employees or staff, students, and volunteers, whether or not such individual(s) provide direct patient care"), .review, 38538⟩,
  -- or b. an individual or individuals who provide direct patient care and who is employed by or affiliated with a hospice program that provides residential hospice services, whether directly, by contract with another entity, or as an independent contractor, paid or unpaid including, but not limited to, employees, members of the medical staff, contract employees or staff, students, and volunteers.
  ⟨.statement, "", .yes, .no, "or b. an individual or individuals who provide direct patient care and who is employed by or affiliated with a hospice program that provides residential hospice services, whether directly, by contract with another entity, or as an independent contractor, paid or unpaid including, but not limited to, employees, members of the medical staff, contract employees or staff, students, and volunteers.", [], (.fact "or b. an individual or individuals who provide direct patient care and who is employed by or affiliated with a hospice program that provides residential hospice services, whether directly, by contract with another entity, or as an independent contractor, paid or unpaid including, but not limited to, employees, members of the medical staff, contract employees or staff, students, and volunteers."), .nonoperative, 38539⟩,
  -- 2. For purposes of 105 CMR 141.201(D)(2), the requirement for influenza vaccine or vaccination means immunization by either influenza vaccine, inactivated or live;
  ⟨.definition, "2. For purposes of 105 CMR 141.201(D)(2), the requirement for influenza vaccine or vaccination", .yes, .no, "immunization by either influenza vaccine, inactivated or live", [], (.fact "immunization by either influenza vaccine, inactivated or live"), .review, 38540⟩,
  -- attenuated influenza vaccine including seasonal influenza vaccine pursuant to 105 CMR 141.201(D)(2)(b) and/or other influenza vaccine pursuant to 105 CMR 141.201(D)(2)(c).
  ⟨.statement, "", .yes, .no, "attenuated influenza vaccine including seasonal influenza vaccine pursuant to 105 CMR 141.201(D)(2)(b) and/or other influenza vaccine pursuant to 105 CMR 141.201(D)(2)(c).", [], (.fact "attenuated influenza vaccine including seasonal influenza vaccine pursuant to 105 CMR 141.201(D)(2)(b) and/or other influenza vaccine pursuant to 105 CMR 141.201(D)(2)(c)."), .nonoperative, 38541⟩,
  -- 3. For purposes of 105 CMR 141.201(D)(2), mitigation measures mean measures that personnel who are exempt from vaccination must take to prevent viral infection and transmission.
  ⟨.exceptionRule, "3. For purposes of 105 CMR 141.201(D)(2), mitigation measures mean measures", (.fact "that personnel who"), .no, "vaccination must take to prevent viral infection and transmission", [], (.fact "vaccination must take to prevent viral infection and transmission"), .review, 38542⟩,
  -- (b) Each program shall ensure all personnel are vaccinated annually with seasonal influenza vaccine, consistent with any guidelines of the Commissioner, unless an individual is exempt from vaccination in accordance with 105 CMR 141.201(D)(2)(f).
  ⟨.duty, "Each program", .yes, (.fact "unless an individual is exempt from vaccination in accordance with 105 CMR 141.201(D)(2)(f)"), "ensure all personnel are vaccinated annually with seasonal influenza vaccine, consistent with any guidelines of the Commissioner", [], (.fact "ensure all personnel are vaccinated annually with seasonal influenza vaccine, consistent with any guidelines of the Commissioner"), .review, 38543⟩,
  -- (c) Each program also shall ensure all personnel are vaccinated against other pandemic or novel influenza virus(es) as specified in guidelines of the Commissioner, unless an individual is exempt from vaccination in accordance with 105 CMR 141.201(D)(2)(f).
  ⟨.duty, "Each program also", .yes, (.fact "unless an individual is exempt from vaccination in accordance with 105 CMR 141.201(D)(2)(f)"), "ensure all personnel are vaccinated against other pandemic or novel influenza virus(es) as specified in guidelines of the Commissioner", [], (.fact "ensure all personnel are vaccinated against other pandemic or novel influenza virus(es) as specified in guidelines of the Commissioner"), .review, 38544⟩,
  -- Such guidelines may specify: 1. The categories of personnel to be vaccinated and the order of priority of vaccination of personnel, with priority for personnel with responsibility for direct care;
  ⟨.permission, "Such guidelines", .yes, .no, "specify: 1. The categories of personnel to be vaccinated and the order of priority of vaccination of personnel, with priority for personnel with responsibility for direct care", [], (.fact "specify: 1. The categories of personnel to be vaccinated and the order of priority of vaccination of personnel, with priority for personnel with responsibility for direct care"), .review, 38545⟩,
  -- 2. The influenza vaccine(s) to be administered;
  ⟨.statement, "", .yes, .no, "2. The influenza vaccine(s) to be administered;", [], (.fact "2. The influenza vaccine(s) to be administered;"), .nonoperative, 38546⟩,
  -- 3. The dates by which personnel must be vaccinated;
  ⟨.duty, "3. The dates by", (.fact "which personnel"), .no, "be vaccinated", [], (.fact "be vaccinated"), .review, 38547⟩,
  -- and 4. Any required reporting and data collection relating to the personnel vaccination requirement of 105 CMR 141.201(D)(2).
  ⟨.statement, "", .yes, .no, "and 4. Any required reporting and data collection relating to the personnel vaccination requirement of 105 CMR 141.201(D)(2).", [], (.fact "and 4. Any required reporting and data collection relating to the personnel vaccination requirement of 105 CMR 141.201(D)(2)."), .nonoperative, 38548⟩,
  -- (d) Each program shall provide all personnel with information about the risks and benefits of influenza vaccine.
  ⟨.duty, "Each program", .yes, .no, "provide all personnel with information about the risks and benefits of influenza vaccine", [], (.fact "provide all personnel with information about the risks and benefits of influenza vaccine"), .review, 38549⟩,
  -- (e) Each program shall notify all personnel of the influenza vaccination requirements of 105 CMR 141.201(D)(2) and shall, at no cost to any personnel, provide or arrange for vaccination of all personnel who cannot provide proof of current immunization against influenza unless an individual is exempt from vaccination in accordance with 105 CMR 141.201(D)(2)(f).
  ⟨.duty, "Each program", .yes, (.fact "unless an individual is exempt from vaccination in accordance with 105 CMR 141.201(D)(2)(f)"), "notify all personnel of the influenza vaccination requirements of 105 CMR 141.201(D)(2) and shall, at no cost to any personnel, provide or arrange for vaccination of all personnel who cannot provide proof of current immunization against influenza", [], (.fact "notify all personnel of the influenza vaccination requirements of 105 CMR 141.201(D)(2) and shall, at no cost to any personnel, provide or arrange for vaccination of all personnel who cannot provide proof of current immunization against influenza"), .review, 38550⟩,
  -- (f) Exemptions. 1. Subject to the provisions set forth in 105 CMR 141.201(D)(2)(f)(ii), a program shall not require an individual to receive an influenza vaccine pursuant to 105 CMR 141.201(D)(2)(b) or (c) if the individual declines the vaccine.
  ⟨.ban, "Exemptions. 1. a program", (.both (.fact "Subject to the provisions set forth in 105 CMR 141.201(D)(2)(f)(ii)") (.fact "if the individual declines the vaccine")), .no, "require an individual to receive an influenza vaccine pursuant to 105 CMR 141.201(D)(2)(b) or (c)", [], (.fact "require an individual to receive an influenza vaccine pursuant to 105 CMR 141.201(D)(2)(b) or (c)"), .review, 38551⟩,
  -- 2. For any individual subject to the exemption, a program shall require such individual take mitigation measures, consistent with guidance from the Department.
  ⟨.duty, "2. For any individual a program", (.fact "subject to the exemption"), .no, "require such individual take mitigation measures, consistent with guidance from the Department", [], (.fact "require such individual take mitigation measures, consistent with guidance from the Department"), .review, 38552⟩,
  -- 3. An individual who is exempt from vaccination shall sign a statement certifying that they are exempt from vaccination and they received information about the risks and benefits of influenza vaccine.
  ⟨.exceptionRule, "3. An individual", (.fact "who"), .no, "vaccination shall sign a statement certifying that they are exempt from vaccination and they received information about the risks and benefits of influenza vaccine", [], (.fact "vaccination shall sign a statement certifying that they are exempt from vaccination and they received information about the risks and benefits of influenza vaccine"), .review, 38553⟩,
  -- (g) Unavailability of Vaccine. A program shall not be required to provide or arrange for influenza vaccination during such times the vaccine is unavailable for purchase, shipment, distribution or administration by a third-party or when complying with an order of the Commissioner restricting the use of the vaccine.
  ⟨.ban, "Unavailability of Vaccine. A program", (.fact "when complying with an order of the Commissioner restricting the use of the vaccine"), .no, "be required to provide or arrange for influenza vaccination during such times the vaccine is unavailable for purchase, shipment, distribution or administration by a third-party or", [], (.fact "be required to provide or arrange for influenza vaccination during such times the vaccine is unavailable for purchase, shipment, distribution or administration by a third-party or"), .review, 38554⟩,
  -- A program shall obtain and administer influenza vaccine in accordance with 105 CMR 141.201(D)(2) as soon as vaccine becomes available.
  ⟨.duty, "A program", .yes, .no, "obtain and administer influenza vaccine in accordance with 105 CMR 141.201(D)(2) as soon as vaccine becomes available", [], (.fact "obtain and administer influenza vaccine in accordance with 105 CMR 141.201(D)(2) as soon as vaccine becomes available"), .review, 38555⟩,
  -- (h) Documentation. 1. A program shall require and maintain for each individual proof of current vaccination against influenza virus pursuant to 105 CMR 141.201(D)(2)(b) or (c) or the individual's exemption statement pursuant to 105 CMR 141.201(D)(2)(f).
  ⟨.duty, "Documentation. 1. A program", .yes, .no, "require and maintain for each individual proof of current vaccination against influenza virus pursuant to 105 CMR 141.201(D)(2)(b) or (c) or the individual's exemption statement pursuant to 105 CMR 141.201(D)(2)(f)", [], (.fact "require and maintain for each individual proof of current vaccination against influenza virus pursuant to 105 CMR 141.201(D)(2)(b) or (c) or the individual's exemption statement pursuant to 105 CMR 141.201(D)(2)(f)"), .review, 38556⟩,
  -- 2. Each program shall maintain a central system to track the vaccination status of all personnel.
  ⟨.duty, "2. Each program", .yes, .no, "maintain a central system to track the vaccination status of all personnel", [], (.fact "maintain a central system to track the vaccination status of all personnel"), .review, 38557⟩,
  -- 3. If a program is unable to provide or arrange for influenza vaccination for any individual, it shall document the reasons such vaccination could not be provided or arranged for.
  ⟨.duty, "3. it", (.fact "If a program is unable to provide or arrange for influenza vaccination for any individual"), .no, "document the reasons such vaccination could not be provided or arranged for", [], (.fact "document the reasons such vaccination could not be provided or arranged for"), .review, 38558⟩,
  -- (i) Reporting and Data Collection.
  ⟨.statement, "", .yes, .no, "(i) Reporting and Data Collection.", [], (.fact "(i) Reporting and Data Collection."), .nonoperative, 38559⟩
]
def art2611p3 : Array Rule := #[
  -- Each program shall report information to the Department documenting the facility's compliance with the personnel vaccination requirements of105 CMR 141.201(D)(2), in accordance with reporting and data collection guidelines of the Commissioner.
  ⟨.duty, "Each program", .yes, .no, "report information to the Department documenting the facility's compliance with the personnel vaccination requirements of105 CMR 141.201(D)(2), in accordance with reporting and data collection guidelines of the Commissioner", [], (.fact "report information to the Department documenting the facility's compliance with the personnel vaccination requirements of105 CMR 141.201(D)(2), in accordance with reporting and data collection guidelines of the Commissioner"), .review, 38560⟩,
  -- (j) 105 CMR 141.201(D)(2) establishes requirements for influenza vaccination of hospice program personnel.
  ⟨.purpose, "105 CMR 141.201(D)(2)", .yes, .no, "requirements for influenza vaccination of hospice program personnel", [], (.fact "requirements for influenza vaccination of hospice program personnel"), .review, 38561⟩,
  -- Nothing in 105 CMR 141.000 shall be read to prohibit hospice programs from establishing policies and procedures for influenza vaccination of personnel that exceed the requirements set forth in 105 CMR 141.201(D)(2).
  ⟨.duty, "Nothing in 105 CMR 141.000", .yes, .no, "be read to prohibit hospice programs from establishing policies and procedures for influenza vaccination of personnel that exceed the requirements set forth in 105 CMR 141.201(D)(2)", [], (.fact "be read to prohibit hospice programs from establishing policies and procedures for influenza vaccination of personnel that exceed the requirements set forth in 105 CMR 141.201(D)(2)"), .review, 38562⟩,
  -- (E) Administrative Records. (1) Each hospice shall maintain current, complete and accurate administrative records.
  ⟨.duty, "Administrative Records. (1) Each hospice", .yes, .no, "maintain current, complete and accurate administrative records", [], (.fact "maintain current, complete and accurate administrative records"), .review, 38563⟩,
  -- The hospice shall make all administrative records available promptly to any agent of the Department seeking to determine compliance with 105 CMR 141.000.
  ⟨.duty, "The hospice", .yes, .no, "make all administrative records available promptly to any agent of the Department seeking to determine compliance with 105 CMR 141.000", [], (.fact "make all administrative records available promptly to any agent of the Department seeking to determine compliance with 105 CMR 141.000"), .review, 38564⟩,
  -- (2) Administrative records shall include:
  ⟨.inclusion, "Administrative records", .yes, .no, "(2) Administrative records shall include:", [], (.fact "(2) Administrative records shall include:"), .review, 38565⟩,
  -- (a) updated articles of organization and by-laws;
  ⟨.statement, "", .yes, .no, "(a) updated articles of organization and by-laws;", [], (.fact "(a) updated articles of organization and by-laws;"), .nonoperative, 38566⟩,
  -- (b) minutes of the meetings of the governing body;
  ⟨.statement, "", .yes, .no, "(b) minutes of the meetings of the governing body;", [], (.fact "(b) minutes of the meetings of the governing body;"), .nonoperative, 38567⟩,
  -- (c) an organizational chart; and (d) personnel records for each employee, including evidence of any required license or registration number, documentation of any specialty certification, documentation of initial training and ongoing annual training on dementia care consistent with the requirements of 105 CMR 150.024 and 150.025 for employees providing direct care to nursing home residents, education and job experience.
  ⟨.statement, "", .yes, .no, "(c) an organizational chart; and (d) personnel records for each employee, including evidence of any required license or registration number, documentation of any specialty certification, documentation of initial training and ongoing annual training on dementia care consistent with the requirements of 105 CMR 150.024 and 150.025 for employees providing direct care to nursing home residents, education and job experience.", [], (.fact "(c) an organizational chart; and (d) personnel records for each employee, including evidence of any required license or registration number, documentation of any specialty certification, documentation of initial training and ongoing annual training on dementia care consistent with the requirements of 105 CMR 150.024 and 150.025 for employees providing direct care to nursing home residents, education and job experience."), .nonoperative, 38568⟩,
  -- A hospice agency is not required to train an employee, consistent with the requirements of 105 CMR 150.024: Staff Qualifications and Training and 105 CMR 150.025: Content of Training, if the employee has completed the required training at a different location, provided the initial training and any ongoing training is documented in the personnel record.
  ⟨.statement, "", .yes, .no, "A hospice agency is not required to train an employee, consistent with the requirements of 105 CMR 150.024: Staff Qualifications and Training and 105 CMR 150.025: Content of Training, if the employee has completed the required training at a different location, provided the initial training and any ongoing training is documented in the personnel record.", [], (.fact "A hospice agency is not required to train an employee, consistent with the requirements of 105 CMR 150.024: Staff Qualifications and Training and 105 CMR 150.025: Content of Training, if the employee has completed the required training at a different location, provided the initial training and any ongoing training is documented in the personnel record."), .nonoperative, 38569⟩,
  -- (F) Incident Reporting. (1) All incidents seriously affecting the health or safety of patients resulting from acts or omissions of hospice program employees, including those working for the hospice through a contract arrangement with another organization, and volunteers shall be recorded and reported accurately to the Department within seven days of the occurrence.
  ⟨.duty, "Incident Reporting. (1) All incidents seriously affecting the health or safety of patients resulting from acts or omissions of hospice program employees, including those working for the hospice through a contract arrangement with another organization, and volunteers", .yes, .no, "be recorded and reported accurately to the Department within seven days of the occurrence", [⟨"within seven days",.le,7,1,"day"⟩], (.fact "be recorded and reported accurately to the Department within seven days of the occurrence"), .review, 38570⟩,
  -- Such reports shall be made in a format prescribed by the Department.
  ⟨.duty, "Such reports", .yes, .no, "be made in a format prescribed by the Department", [], (.fact "be made in a format prescribed by the Department"), .review, 38571⟩,
  -- (2) A hospice inpatient facility shall also report immediately any of the following which occurs on premises covered by its license:
  ⟨.duty, "A hospice inpatient facility", .yes, .no, "also report immediately any of the following which occurs on premises covered by its license", [], (.fact "also report immediately any of the following which occurs on premises covered by its license"), .review, 38572⟩,
  -- (a) death that is unanticipated, not related to the natural course of the patient’s illness or underlying condition, or that is the result of an error or other incident as specified in guidelines of the Department;
  ⟨.statement, "", .yes, .no, "(a) death that is unanticipated, not related to the natural course of the patient’s illness or underlying condition, or that is the result of an error or other incident as specified in guidelines of the Department;", [], (.fact "(a) death that is unanticipated, not related to the natural course of the patient’s illness or underlying condition, or that is the result of an error or other incident as specified in guidelines of the Department;"), .nonoperative, 38573⟩,
  -- (b) full or partial evacuation of the facility for any reason;
  ⟨.statement, "", .yes, .no, "(b) full or partial evacuation of the facility for any reason;", [], (.fact "(b) full or partial evacuation of the facility for any reason;"), .nonoperative, 38574⟩,
  -- (c) fire; (d) suicide; (e) serious criminal acts;
  ⟨.statement, "", .yes, .no, "(c) fire; (d) suicide; (e) serious criminal acts;", [], (.fact "(c) fire; (d) suicide; (e) serious criminal acts;"), .nonoperative, 38575⟩,
  -- (f) pending or actual strike action by its employees, and contingency plans for operation of the program or facility;
  ⟨.statement, "", .yes, .no, "(f) pending or actual strike action by its employees, and contingency plans for operation of the program or facility;", [], (.fact "(f) pending or actual strike action by its employees, and contingency plans for operation of the program or facility;"), .nonoperative, 38576⟩,
  -- or (g) any other serious incident or accident as specified in guidelines of the Department.
  ⟨.statement, "", .yes, .no, "or (g) any other serious incident or accident as specified in guidelines of the Department.", [], (.fact "or (g) any other serious incident or accident as specified in guidelines of the Department."), .nonoperative, 38577⟩,
  -- (3) A hospice program shall make available to the Department all information that may be relevant to the Department’s investigation of any incident or complaint, regardless of how reported to the Department.
  ⟨.duty, "A hospice program", .yes, .no, "make available to the Department all information that may be relevant to the Department’s investigation of any incident or complaint, regardless of how reported to the Department", [], (.fact "make available to the Department all information that may be relevant to the Department’s investigation of any incident or complaint, regardless of how reported to the Department"), .review, 38578⟩,
  -- (4) A hospice program shall make all reasonable efforts to facilitate the Department’s attempts to interview any and all potential witnesses who may have information relevant to the Department’s investigation of any incident or complaint, regardless of how reported to the Department.
  ⟨.duty, "A hospice program", .yes, .no, "make all reasonable efforts to facilitate the Department’s attempts to interview any and all potential witnesses who may have information relevant to the Department’s investigation of any incident or complaint, regardless of how reported to the Department", [], (.fact "make all reasonable efforts to facilitate the Department’s attempts to interview any and all potential witnesses who may have information relevant to the Department’s investigation of any incident or complaint, regardless of how reported to the Department"), .review, 38579⟩,
  -- (G) Patient Abuse, Mistreatment, Neglect or Misappropriation of Property.
  ⟨.statement, "", .yes, .no, "(G) Patient Abuse, Mistreatment, Neglect or Misappropriation of Property.", [], (.fact "(G) Patient Abuse, Mistreatment, Neglect or Misappropriation of Property."), .nonoperative, 38580⟩,
  -- In accordance with 105 CMR 155.000: Patient and Resident Abuse Prevention, Reporting, Investigation, Penalties and Registry, hospice administrators and workers shall immediately report to the Department any suspected instance(s) of hospice patient abuse, mistreatment, neglect or misappropriation of hospice patient property.
  ⟨.duty, "In accordance with 105 CMR 155.000: Patient and Resident Abuse Prevention, Reporting, Investigation, Penalties and Registry, hospice administrators and workers", .yes, .no, "immediately report to the Department any suspected instance(s) of hospice patient abuse, mistreatment, neglect or misappropriation of hospice patient property", [], (.fact "immediately report to the Department any suspected instance(s) of hospice patient abuse, mistreatment, neglect or misappropriation of hospice patient property"), .review, 38581⟩,
  -- (H) Grievance Procedure. (1) The hospice patient has the right to voice grievances without discrimination or reprisal.
  ⟨.right, "Grievance Procedure. (1) The hospice patient", .yes, .no, "voice grievances without discrimination or reprisal", [], (.fact "voice grievances without discrimination or reprisal"), .review, 38582⟩,
  -- Such grievances include those with respect to treatment that has been furnished as well as that which has not been furnished.
  ⟨.inclusion, "Such grievances", .yes, .no, "those with respect to treatment that has been furnished as well as that which has not been furnished", [], (.fact "those with respect to treatment that has been furnished as well as that which has not been furnished"), .review, 38583⟩
]
def art2611p4 : Array Rule := #[
  -- (2) The hospice program must promptly acknowledge and actively work to resolve all oral and written patient grievances.
  ⟨.duty, "The hospice program", .yes, .no, "promptly acknowledge and actively work to resolve all oral and written patient grievances", [], (.fact "promptly acknowledge and actively work to resolve all oral and written patient grievances"), .review, 38584⟩
]
def art2611 : Article := ⟨2611,"105 CMR 141.201",((art2611p0 ++ art2611p1) ++ (art2611p2 ++ (art2611p3 ++ art2611p4)))⟩

-- 105 CMR 141.202 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2612p0 : Array Rule := #[
  -- (A) The hospice shall develop a comprehensive written plan of care by an interdisciplinary hospice care team and if applicable, the patient's attending physician or primary care provider, prior to provision of services.
  ⟨.duty, "The hospice", (.fact "if applicable, the patient's attending physician or primary care provider, prior to provision of services"), .no, "develop a comprehensive written plan of care by an interdisciplinary hospice care team and", [], (.fact "develop a comprehensive written plan of care by an interdisciplinary hospice care team and"), .review, 38585⟩,
  -- The initial plan of care shall be developed within three days of admission by at least three members of the interdisciplinary team as defined by 105 CMR 141.203, including a registered nurse and the medical director.
  ⟨.duty, "The initial plan of care", .yes, .no, "be developed within three days of admission by at least three members of the interdisciplinary team as defined by 105 CMR 141.203, including a registered nurse and the medical director", [⟨"within three days",.le,3,1,"day"⟩], (.fact "be developed within three days of admission by at least three members of the interdisciplinary team as defined by 105 CMR 141.203, including a registered nurse and the medical director"), .review, 38586⟩,
  -- The initial plan of care shall be reviewed and ratified by the full interdisciplinary team at their next scheduled meeting.
  ⟨.duty, "The initial plan of care", .yes, .no, "be reviewed and ratified by the full interdisciplinary team at their next scheduled meeting", [], (.fact "be reviewed and ratified by the full interdisciplinary team at their next scheduled meeting"), .review, 38587⟩,
  -- (B) The patient/family shall be permitted and encouraged to actively participate in the care planning process and the provision of care.
  ⟨.duty, "The patient/family", .yes, .no, "be permitted and encouraged to actively participate in the care planning process and the provision of care", [], (.fact "be permitted and encouraged to actively participate in the care planning process and the provision of care"), .review, 38588⟩,
  -- Such participation shall be documented in the patient/ family record.
  ⟨.duty, "Such participation", .yes, .no, "be documented in the patient/ family record", [], (.fact "be documented in the patient/ family record"), .review, 38589⟩,
  -- (C) The plan of care shall include, but not be limited to:
  ⟨.inclusion, "The plan of care", .yes, .no, "but not be limited to", [], (.fact "but not be limited to"), .review, 38590⟩,
  -- (1) pertinent diagnosis and prognosis;
  ⟨.statement, "", .yes, .no, "(1) pertinent diagnosis and prognosis;", [], (.fact "(1) pertinent diagnosis and prognosis;"), .nonoperative, 38591⟩,
  -- (2) identification of the physical, psychological, social, economic and spiritual status of the patient/family;
  ⟨.statement, "", .yes, .no, "(2) identification of the physical, psychological, social, economic and spiritual status of the patient/family;", [], (.fact "(2) identification of the physical, psychological, social, economic and spiritual status of the patient/family;"), .nonoperative, 38592⟩,
  -- (3) need for inpatient care (respite or general), nutritional needs, medication needs, need for management of discomfort and symptom control, and need for management of grief;
  ⟨.statement, "", .yes, .no, "(3) need for inpatient care (respite or general), nutritional needs, medication needs, need for management of discomfort and symptom control, and need for management of grief;", [], (.fact "(3) need for inpatient care (respite or general), nutritional needs, medication needs, need for management of discomfort and symptom control, and need for management of grief;"), .nonoperative, 38593⟩,
  -- (4) plan to address identified needs including scope of services required;
  ⟨.statement, "", .yes, .no, "(4) plan to address identified needs including scope of services required;", [], (.fact "(4) plan to address identified needs including scope of services required;"), .nonoperative, 38594⟩,
  -- (5) identification of anticipated frequency of services needed;
  ⟨.statement, "", .yes, .no, "(5) identification of anticipated frequency of services needed;", [], (.fact "(5) identification of anticipated frequency of services needed;"), .nonoperative, 38595⟩,
  -- (6) designation of the primary care giver or alternate plan to provide 24-hour care and support in the patient's home;
  ⟨.statement, "", .yes, .no, "(6) designation of the primary care giver or alternate plan to provide 24-hour care and support in the patient's home;", [], (.fact "(6) designation of the primary care giver or alternate plan to provide 24-hour care and support in the patient's home;"), .nonoperative, 38596⟩,
  -- (7) identification of the person responsible for coordinating care;
  ⟨.statement, "", .yes, .no, "(7) identification of the person responsible for coordinating care;", [], (.fact "(7) identification of the person responsible for coordinating care;"), .nonoperative, 38597⟩,
  -- (8) plans instructing the patient/family or designated caregiver in patient care;
  ⟨.statement, "", .yes, .no, "(8) plans instructing the patient/family or designated caregiver in patient care;", [], (.fact "(8) plans instructing the patient/family or designated caregiver in patient care;"), .nonoperative, 38598⟩,
  -- (9) plans for support and care at the time of death;
  ⟨.statement, "", .yes, .no, "(9) plans for support and care at the time of death;", [], (.fact "(9) plans for support and care at the time of death;"), .nonoperative, 38599⟩,
  -- and (10) plans for providing bereavement care to family.
  ⟨.statement, "", .yes, .no, "and (10) plans for providing bereavement care to family.", [], (.fact "and (10) plans for providing bereavement care to family."), .nonoperative, 38600⟩,
  -- (D) The comprehensive plan of care shall reflect the changing care needs of the patient/family, and be reviewed and revised as necessary, but at least twice a month by the interdisciplinary care team.
  ⟨.duty, "The comprehensive plan of care", .yes, .no, "reflect the changing care needs of the patient/family, and be reviewed and revised as necessary, but at least twice a month by the interdisciplinary care team", [], (.fact "reflect the changing care needs of the patient/family, and be reviewed and revised as necessary, but at least twice a month by the interdisciplinary care team"), .review, 38601⟩,
  -- These reviews shall be documented in the patient/family record.
  ⟨.duty, "These reviews", .yes, .no, "be documented in the patient/family record", [], (.fact "be documented in the patient/family record"), .review, 38602⟩
]
def art2612 : Article := ⟨2612,"105 CMR 141.202",art2612p0⟩

-- 105 CMR 141.203 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2613p0 : Array Rule := #[
  -- (A) The hospice shall establish an interdisciplinary care team(s) that includes, but is not limited to:
  ⟨.duty, "The hospice", .yes, .no, "establish an interdisciplinary care team(s) that includes, but is not limited to", [], (.fact "establish an interdisciplinary care team(s) that includes, but is not limited to"), .review, 38603⟩,
  -- (1) medical director (2) registered nurse
  ⟨.statement, "", .yes, .no, "(1) medical director (2) registered nurse", [], (.fact "(1) medical director (2) registered nurse"), .nonoperative, 38604⟩,
  -- (3) coordinator of volunteers (4) social worker
  ⟨.statement, "", .yes, .no, "(3) coordinator of volunteers (4) social worker", [], (.fact "(3) coordinator of volunteers (4) social worker"), .nonoperative, 38605⟩,
  -- (5) spiritual or other counselor (6) bereavement coordinator A team member may serve more than one role on the team.
  ⟨.permission, "spiritual or other counselor (6) bereavement coordinator A team member", .yes, .no, "serve more than one role on the team", [], (.fact "serve more than one role on the team"), .draft, 38606⟩,
  -- (B) The interdisciplinary team's responsibilities shall include, but not be limited to:
  ⟨.inclusion, "The interdisciplinary team's responsibilities", .yes, .no, "but not be limited to", [], (.fact "but not be limited to"), .review, 38607⟩,
  -- (1) establishing a plan of care for each patient/family.
  ⟨.statement, "", .yes, .no, "(1) establishing a plan of care for each patient/family.", [], (.fact "(1) establishing a plan of care for each patient/family."), .nonoperative, 38608⟩,
  -- (2) conducting regularly scheduled meetings to review the plan of care as needed but at least twice monthly for each patient/family receiving hospice services
  ⟨.statement, "", .yes, .no, "(2) conducting regularly scheduled meetings to review the plan of care as needed but at least twice monthly for each patient/family receiving hospice services", [], (.fact "(2) conducting regularly scheduled meetings to review the plan of care as needed but at least twice monthly for each patient/family receiving hospice services"), .nonoperative, 38609⟩,
  -- (3) encouraging active involvement of the patient/family in development and implemen- tation of plan of care
  ⟨.statement, "", .yes, .no, "(3) encouraging active involvement of the patient/family in development and implemen- tation of plan of care", [], (.fact "(3) encouraging active involvement of the patient/family in development and implemen- tation of plan of care"), .nonoperative, 38610⟩,
  -- (4) providing or supervising the provision of hospice care and services
  ⟨.statement, "", .yes, .no, "(4) providing or supervising the provision of hospice care and services", [], (.fact "(4) providing or supervising the provision of hospice care and services"), .nonoperative, 38611⟩,
  -- (5) implementing written policies governing the day-to-day provision and evaluation of hospice care and services
  ⟨.statement, "", .yes, .no, "(5) implementing written policies governing the day-to-day provision and evaluation of hospice care and services", [], (.fact "(5) implementing written policies governing the day-to-day provision and evaluation of hospice care and services"), .nonoperative, 38612⟩,
  -- (6) monitoring continuity of care across all settings
  ⟨.statement, "", .yes, .no, "(6) monitoring continuity of care across all settings", [], (.fact "(6) monitoring continuity of care across all settings"), .nonoperative, 38613⟩,
  -- (C) The hospice shall designate one member of the interdisciplinary team as coordinator of a patient's care who shall be responsible for coordinating the implementation of the plan of care for that particular patient and assuring that all services required for the particular patient's care are in place.
  ⟨.duty, "The hospice", .yes, .no, "designate one member of the interdisciplinary team as coordinator of a patient's care who shall be responsible for coordinating the implementation of the plan of care for that particular patient and assuring that all services required for the particular patient's care are in place", [], (.fact "designate one member of the interdisciplinary team as coordinator of a patient's care who shall be responsible for coordinating the implementation of the plan of care for that particular patient and assuring that all services required for the particular patient's care are in place"), .review, 38614⟩
]
def art2613 : Article := ⟨2613,"105 CMR 141.203",art2613p0⟩

-- 105 CMR 141.204 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2614p0 : Array Rule := #[
  -- (A) A hospice shall provide directly or arrange, pursuant to a written agreement, for the provision of each of the following services at home, in the community and in inpatient facilities: physician services, nursing services, social services, direct service volunteer services, counseling services, and inpatient care for palliative reasons.
  ⟨.duty, "A hospice", .yes, .no, "provide directly or arrange, pursuant to a written agreement, for the provision of each of the following services at home, in the community and in inpatient facilities: physician services, nursing services, social services, direct service volunteer services, counseling services, and inpatient care for palliative reasons", [], (.fact "provide directly or arrange, pursuant to a written agreement, for the provision of each of the following services at home, in the community and in inpatient facilities: physician services, nursing services, social services, direct service volunteer services, counseling services, and inpatient care for palliative reasons"), .review, 38615⟩,
  -- (B) As needed, the hospice shall provide or arrange for the following services:
  ⟨.duty, "As needed, the hospice", .yes, .no, "provide or arrange for the following services", [], (.fact "provide or arrange for the following services"), .review, 38616⟩,
  -- (1) personal care homemaker; (2) home health aide;
  ⟨.statement, "", .yes, .no, "(1) personal care homemaker; (2) home health aide;", [], (.fact "(1) personal care homemaker; (2) home health aide;"), .nonoperative, 38617⟩,
  -- (3) therapeutic (dietary, occupational therapy, physical therapy, speech, hearing, respiratory therapy);
  ⟨.statement, "", .yes, .no, "(3) therapeutic (dietary, occupational therapy, physical therapy, speech, hearing, respiratory therapy);", [], (.fact "(3) therapeutic (dietary, occupational therapy, physical therapy, speech, hearing, respiratory therapy);"), .nonoperative, 38618⟩,
  -- (4) medical supplies and appliances;
  ⟨.statement, "", .yes, .no, "(4) medical supplies and appliances;", [], (.fact "(4) medical supplies and appliances;"), .nonoperative, 38619⟩,
  -- (5) pharmaceutical; and (6) respite services.
  ⟨.statement, "", .yes, .no, "(5) pharmaceutical; and (6) respite services.", [], (.fact "(5) pharmaceutical; and (6) respite services."), .nonoperative, 38620⟩,
  -- (C) Physician Services. (1) Each hospice shall designate a physician to serve as Medical Director.
  ⟨.duty, "Physician Services. (1) Each hospice", .yes, .no, "designate a physician to serve as Medical Director", [], (.fact "designate a physician to serve as Medical Director"), .draft, 38621⟩,
  -- The medical director shall have overall responsibility for the medical component of patient care and for ensuring achievement and maintenance of quality standards of professional medical care.
  ⟨.duty, "The medical director", .yes, .no, "have overall responsibility for the medical component of patient care and for ensuring achievement and maintenance of quality standards of professional medical care", [], (.fact "have overall responsibility for the medical component of patient care and for ensuring achievement and maintenance of quality standards of professional medical care"), .review, 38622⟩,
  -- (2) The duties of the medical director shall include but need not be limited to:
  ⟨.inclusion, "The duties of the medical director", .yes, .no, "but need not be limited to", [], (.fact "but need not be limited to"), .review, 38623⟩,
  -- (a) Designating another physician to serve as medical director in his or her absence.
  ⟨.statement, "", .yes, .no, "(a) Designating another physician to serve as medical director in his or her absence.", [], (.fact "(a) Designating another physician to serve as medical director in his or her absence."), .nonoperative, 38624⟩,
  -- (b) Consulting and cooperating with the primary care provider or team maintaining the primary responsibility for the patient care pursuant to 105 CMR 141.204(C)(3).
  ⟨.statement, "", .yes, .no, "(b) Consulting and cooperating with the primary care provider or team maintaining the primary responsibility for the patient care pursuant to 105 CMR 141.204(C)(3).", [], (.fact "(b) Consulting and cooperating with the primary care provider or team maintaining the primary responsibility for the patient care pursuant to 105 CMR 141.204(C)(3)."), .nonoperative, 38625⟩,
  -- (c) Reviewing clinical material of the referring care provider to document: basic disease process;
  ⟨.statement, "", .yes, .no, "(c) Reviewing clinical material of the referring care provider to document: basic disease process;", [], (.fact "(c) Reviewing clinical material of the referring care provider to document: basic disease process;"), .nonoperative, 38626⟩,
  -- the drug regimen; and assessment of patient's health and prognosis at time of admission.
  ⟨.statement, "", .yes, .no, "the drug regimen; and assessment of patient's health and prognosis at time of admission.", [], (.fact "the drug regimen; and assessment of patient's health and prognosis at time of admission."), .nonoperative, 38627⟩,
  -- (d) Performing an admission history and physical for each patient who has no other primary care provider.
  ⟨.statement, "", .yes, .no, "(d) Performing an admission history and physical for each patient who has no other primary care provider.", [], (.fact "(d) Performing an admission history and physical for each patient who has no other primary care provider."), .nonoperative, 38628⟩,
  -- (e) Maintaining liaison with the patient's primary care provider or team and encouraging the patient's primary care provider or team to provide primary care to his or her patient in collaboration with the inter-disciplinary team.
  ⟨.statement, "", .yes, .no, "(e) Maintaining liaison with the patient's primary care provider or team and encouraging the patient's primary care provider or team to provide primary care to his or her patient in collaboration with the inter-disciplinary team.", [], (.fact "(e) Maintaining liaison with the patient's primary care provider or team and encouraging the patient's primary care provider or team to provide primary care to his or her patient in collaboration with the inter-disciplinary team."), .nonoperative, 38629⟩,
  -- (f) Assisting in developing the plan of care for each patient/family with the coordination of the patient's primary care provider or team.
  ⟨.statement, "", .yes, .no, "(f) Assisting in developing the plan of care for each patient/family with the coordination of the patient's primary care provider or team.", [], (.fact "(f) Assisting in developing the plan of care for each patient/family with the coordination of the patient's primary care provider or team."), .nonoperative, 38630⟩,
  -- (g) Attending and actively participating in interdisciplinary team meetings.
  ⟨.statement, "", .yes, .no, "(g) Attending and actively participating in interdisciplinary team meetings.", [], (.fact "(g) Attending and actively participating in interdisciplinary team meetings."), .nonoperative, 38631⟩,
  -- (h) Reviewing the medical care provided in patients' homes, and in inpatient and outpatient health care facilities as applicable.
  ⟨.statement, "", .yes, .no, "(h) Reviewing the medical care provided in patients' homes, and in inpatient and outpatient health care facilities as applicable.", [], (.fact "(h) Reviewing the medical care provided in patients' homes, and in inpatient and outpatient health care facilities as applicable."), .nonoperative, 38632⟩,
  -- (i) Maintaining 24 hour, seven days a week medical coverage when primary care providers are unavailable.
  ⟨.statement, "", .yes, .no, "(i) Maintaining 24 hour, seven days a week medical coverage when primary care providers are unavailable.", [], (.fact "(i) Maintaining 24 hour, seven days a week medical coverage when primary care providers are unavailable."), .nonoperative, 38633⟩,
  -- (j) Acting as a consultant to patient's primary care provider and members of the interdisciplinary team;
  ⟨.statement, "", .yes, .no, "(j) Acting as a consultant to patient's primary care provider and members of the interdisciplinary team;", [], (.fact "(j) Acting as a consultant to patient's primary care provider and members of the interdisciplinary team;"), .nonoperative, 38634⟩,
  -- helping to develop and review patient/family care policies and procedures;
  ⟨.statement, "", .yes, .no, "helping to develop and review patient/family care policies and procedures;", [], (.fact "helping to develop and review patient/family care policies and procedures;"), .nonoperative, 38635⟩,
  -- serving on the interdisciplinary care team;
  ⟨.statement, "", .yes, .no, "serving on the interdisciplinary care team;", [], (.fact "serving on the interdisciplinary care team;"), .nonoperative, 38636⟩,
  -- and reporting to the administrator regarding medical care delivered to the hospice patient.
  ⟨.statement, "", .yes, .no, "and reporting to the administrator regarding medical care delivered to the hospice patient.", [], (.fact "and reporting to the administrator regarding medical care delivered to the hospice patient."), .nonoperative, 38637⟩,
  -- (k) Participating in establishing written programmatic guidelines for symptom control (e.g., pain, nausea, vomiting, or other symptoms.)
  ⟨.statement, "", .yes, .no, "(k) Participating in establishing written programmatic guidelines for symptom control (e.g., pain, nausea, vomiting, or other symptoms.)", [], (.fact "(k) Participating in establishing written programmatic guidelines for symptom control (e.g., pain, nausea, vomiting, or other symptoms.)"), .nonoperative, 38638⟩
]
def art2614p1 : Array Rule := #[
  -- (3) A hospice must ensure that each patient has a physician, or a medical team, who maintains the primary responsibility for the patient's medical care.
  ⟨.duty, "A hospice", .yes, .no, "ensure that each patient has a physician, or a medical team, who maintains the primary responsibility for the patient's medical care", [], (.fact "ensure that each patient has a physician, or a medical team, who maintains the primary responsibility for the patient's medical care"), .review, 38639⟩,
  -- The physician may be the patient's attending physician or may be a physician, including the medical director, selected by the hospice.
  ⟨.permission, "The physician", .yes, .no, "be the patient's attending physician or may be a physician, including the medical director, selected by the hospice", [], (.fact "be the patient's attending physician or may be a physician, including the medical director, selected by the hospice"), .review, 38640⟩,
  -- (4) Each patient's medical record shall clearly indicate the name of the physician or medical team who maintain the primary responsibility for the patient's medical care.
  ⟨.duty, "Each patient's medical record", .yes, .no, "clearly indicate the name of the physician or medical team who maintain the primary responsibility for the patient's medical care", [], (.fact "clearly indicate the name of the physician or medical team who maintain the primary responsibility for the patient's medical care"), .review, 38641⟩,
  -- (D) Nursing Services. (1) The hospice shall provide nursing services under the direction and supervision of a designated registered nurse qualified by education and experience to direct hospice nursing care.
  ⟨.duty, "Nursing Services. (1) The hospice", .yes, .no, "provide nursing services under the direction and supervision of a designated registered nurse qualified by education and experience to direct hospice nursing care", [], (.fact "provide nursing services under the direction and supervision of a designated registered nurse qualified by education and experience to direct hospice nursing care"), .review, 38642⟩,
  -- (2) Nursing services, including the services of a registered nurse, shall be available seven days a week, 24 hours a day.
  ⟨.duty, "Nursing services, including the services of a registered nurse", .yes, .no, "be available seven days a week, 24 hours a day", [], (.fact "be available seven days a week, 24 hours a day"), .review, 38643⟩,
  -- (3) The designated registered nurse responsible for supervising nursing services shall work in cooperation with the administrator and with the individual responsible for clinical services coordination in order to:
  ⟨.duty, "The designated registered nurse responsible for supervising nursing services", .yes, .no, "work in cooperation with the administrator and with the individual responsible for clinical services coordination in order to", [], (.fact "work in cooperation with the administrator and with the individual responsible for clinical services coordination in order to"), .review, 38644⟩,
  -- (a) develop and implement nursing objectives, policies and procedures;
  ⟨.statement, "", .yes, .no, "(a) develop and implement nursing objectives, policies and procedures;", [], (.fact "(a) develop and implement nursing objectives, policies and procedures;"), .nonoperative, 38645⟩,
  -- (b) develop job descriptions for all nursing personnel;
  ⟨.statement, "", .yes, .no, "(b) develop job descriptions for all nursing personnel;", [], (.fact "(b) develop job descriptions for all nursing personnel;"), .nonoperative, 38646⟩,
  -- (c) establish staffing and on-call schedules to meet patient/family needs;
  ⟨.statement, "", .yes, .no, "(c) establish staffing and on-call schedules to meet patient/family needs;", [], (.fact "(c) establish staffing and on-call schedules to meet patient/family needs;"), .nonoperative, 38647⟩,
  -- (d) develop and implement orientation programs.
  ⟨.statement, "", .yes, .no, "(d) develop and implement orientation programs.", [], (.fact "(d) develop and implement orientation programs."), .nonoperative, 38648⟩,
  -- (4) A registered nurse shall assess, identify, plan, and evaluate care for the patient/family based on nursing needs.
  ⟨.duty, "A registered nurse", .yes, .no, "assess, identify, plan, and evaluate care for the patient/family based on nursing needs", [], (.fact "assess, identify, plan, and evaluate care for the patient/family based on nursing needs"), .review, 38649⟩,
  -- (a) For hospice programs admitting pediatric patients, a registered nurse with clinical pediatric training and experience shall coordinate the implementation of the plan of care for each pediatric patient.
  ⟨.duty, "For hospice programs admitting pediatric patients, a registered nurse with clinical pediatric training and experience", .yes, .no, "coordinate the implementation of the plan of care for each pediatric patient", [], (.fact "coordinate the implementation of the plan of care for each pediatric patient"), .draft, 38650⟩,
  -- (5) Nursing care shall be provided in accordance with recognized standards of nursing practice.
  ⟨.duty, "Nursing care", .yes, .no, "be provided in accordance with recognized standards of nursing practice", [], (.fact "be provided in accordance with recognized standards of nursing practice"), .review, 38651⟩,
  -- (6) All nursing services shall be documented in the patient/family record.
  ⟨.duty, "All nursing services", .yes, .no, "be documented in the patient/family record", [], (.fact "be documented in the patient/family record"), .review, 38652⟩,
  -- (E) Social Work Services. (1) The hospice shall provide social work services to the patient and family.
  ⟨.duty, "Social Work Services. (1) The hospice", .yes, .no, "provide social work services to the patient and family", [], (.fact "provide social work services to the patient and family"), .review, 38653⟩,
  -- (2) Social work services shall be directed by and shall be provided under the supervision of a licensed certified social worker with an MSW or a licensed independent clinical social worker.
  ⟨.duty, "Social work services", .yes, .no, "be directed by and shall be provided under the supervision of a licensed certified social worker with an MSW or a licensed independent clinical social worker", [], (.both (.fact "be directed by") (.fact "be provided under the supervision of a licensed certified social worker with an MSW or a licensed independent clinical social worker")), .review, 38654⟩,
  -- (3) Social work services shall be provided by a licensed social worker qualified by education and experience.
  ⟨.duty, "Social work services", .yes, .no, "be provided by a licensed social worker qualified by education and experience", [], (.fact "be provided by a licensed social worker qualified by education and experience"), .review, 38655⟩,
  -- (4) If social work services are provided solely by one individual, that individual shall be a licensed certified social worker with a MSW or a licensed independent clinical social worker.
  ⟨.construction, "that individual", (.fact "If social work services are provided solely by one individual"), .no, "be a licensed certified social worker with a MSW or a licensed independent clinical social worker", [], (.fact "be a licensed certified social worker with a MSW or a licensed independent clinical social worker"), .review, 38656⟩,
  -- (5) The individual responsible for directing and supervising hospice social work services shall work in cooperation with the administrator and the individual responsible for clinical services coordination to:
  ⟨.duty, "The individual responsible for directing and supervising hospice social work services", .yes, .no, "work in cooperation with the administrator and the individual responsible for clinical services coordination to", [], (.fact "work in cooperation with the administrator and the individual responsible for clinical services coordination to"), .review, 38657⟩,
  -- (a) develop and implement social work objectives, policies and procedures;
  ⟨.statement, "", .yes, .no, "(a) develop and implement social work objectives, policies and procedures;", [], (.fact "(a) develop and implement social work objectives, policies and procedures;"), .nonoperative, 38658⟩,
  -- (b) develop job descriptions for all social work personnel;
  ⟨.statement, "", .yes, .no, "(b) develop job descriptions for all social work personnel;", [], (.fact "(b) develop job descriptions for all social work personnel;"), .nonoperative, 38659⟩,
  -- (c) develop staffing and on-call schedules to meet patient/family needs;
  ⟨.statement, "", .yes, .no, "(c) develop staffing and on-call schedules to meet patient/family needs;", [], (.fact "(c) develop staffing and on-call schedules to meet patient/family needs;"), .nonoperative, 38660⟩,
  -- (d) develop and implement orientation programs.
  ⟨.statement, "", .yes, .no, "(d) develop and implement orientation programs.", [], (.fact "(d) develop and implement orientation programs."), .nonoperative, 38661⟩,
  -- (6) A social worker shall assess the patient/family and identify psychosocial needs.
  ⟨.duty, "A social worker", .yes, .no, "assess the patient/family and identify psychosocial needs", [], (.fact "assess the patient/family and identify psychosocial needs"), .review, 38662⟩
]
def art2614p2 : Array Rule := #[
  -- (7) Social work services shall be available seven days a week, as needed.
  ⟨.duty, "Social work services", .yes, .no, "be available seven days a week, as needed", [], (.fact "be available seven days a week, as needed"), .review, 38663⟩,
  -- (8) Social work services shall be delivered consistent with the patient/family care plan.
  ⟨.duty, "Social work services", .yes, .no, "be delivered consistent with the patient/family care plan", [], (.fact "be delivered consistent with the patient/family care plan"), .review, 38664⟩,
  -- (9) All social work services shall be documented in the patient/family record.
  ⟨.duty, "All social work services", .yes, .no, "be documented in the patient/family record", [], (.fact "be documented in the patient/family record"), .review, 38665⟩,
  -- (10) Social work services shall be provided in accordance with recognized standards of social work practice.
  ⟨.duty, "Social work services", .yes, .no, "be provided in accordance with recognized standards of social work practice", [], (.fact "be provided in accordance with recognized standards of social work practice"), .review, 38666⟩,
  -- (F) Direct Service Volunteer Services.
  ⟨.statement, "", .yes, .no, "(F) Direct Service Volunteer Services.", [], (.fact "(F) Direct Service Volunteer Services."), .nonoperative, 38667⟩,
  -- (1) The hospice shall provide direct service volunteer services.
  ⟨.duty, "The hospice", .yes, .no, "provide direct service volunteer services", [], (.fact "provide direct service volunteer services"), .draft, 38668⟩,
  -- (2) The hospice shall designate a coordinator of volunteer services who shall develop and implement a direct service volunteer program, coordinate the orientation, education, support and supervision of direct service volunteers, define the roles and responsibilities of direct service volunteers, and coordinate the utilization of direct service volunteers with other hospice staff.
  ⟨.duty, "The hospice", .yes, .no, "designate a coordinator of volunteer services who shall develop and implement a direct service volunteer program, coordinate the orientation, education, support and supervision of direct service volunteers, define the roles and responsibilities of direct service volunteers, and coordinate the utilization of direct service volunteers with other hospice staff", [], (.fact "designate a coordinator of volunteer services who shall develop and implement a direct service volunteer program, coordinate the orientation, education, support and supervision of direct service volunteers, define the roles and responsibilities of direct service volunteers, and coordinate the utilization of direct service volunteers with other hospice staff"), .review, 38669⟩,
  -- (3) The coordinator of volunteer services shall document successful completion of a training and orientation program for all direct service volunteers.
  ⟨.duty, "The coordinator of volunteer services", .yes, .no, "document successful completion of a training and orientation program for all direct service volunteers", [], (.fact "document successful completion of a training and orientation program for all direct service volunteers"), .review, 38670⟩,
  -- (4) The orientation and training program for direct service volunteers shall address at least the following:
  ⟨.duty, "The orientation and training program for direct service volunteers", .yes, .no, "address at least the following", [], (.fact "address at least the following"), .review, 38671⟩,
  -- (a) the hospice program's goals and services;
  ⟨.statement, "", .yes, .no, "(a) the hospice program's goals and services;", [], (.fact "(a) the hospice program's goals and services;"), .nonoperative, 38672⟩,
  -- (b) confidentiality and protection of patients/families rights;
  ⟨.statement, "", .yes, .no, "(b) confidentiality and protection of patients/families rights;", [], (.fact "(b) confidentiality and protection of patients/families rights;"), .nonoperative, 38673⟩,
  -- (c) procedures for responding to such situations as medical emergencies or deaths;
  ⟨.statement, "", .yes, .no, "(c) procedures for responding to such situations as medical emergencies or deaths;", [], (.fact "(c) procedures for responding to such situations as medical emergencies or deaths;"), .nonoperative, 38674⟩,
  -- (d) the physiological and psychological aspects of terminal disease;
  ⟨.statement, "", .yes, .no, "(d) the physiological and psychological aspects of terminal disease;", [], (.fact "(d) the physiological and psychological aspects of terminal disease;"), .nonoperative, 38675⟩,
  -- (e) family dynamics, coping mechanisms, and psychosocial and spiritual issues surrounding terminal disease, death and bereavement;
  ⟨.statement, "", .yes, .no, "(e) family dynamics, coping mechanisms, and psychosocial and spiritual issues surrounding terminal disease, death and bereavement;", [], (.fact "(e) family dynamics, coping mechanisms, and psychosocial and spiritual issues surrounding terminal disease, death and bereavement;"), .nonoperative, 38676⟩,
  -- (f) general communication skills.
  ⟨.statement, "", .yes, .no, "(f) general communication skills.", [], (.fact "(f) general communication skills."), .nonoperative, 38677⟩,
  -- (5) A direct service volunteer shall be informed of a patient's condition and treatment to the extent necessary to carry out his functions.
  ⟨.duty, "A direct service volunteer", .yes, .no, "be informed of a patient's condition and treatment to the extent necessary to carry out his functions", [], (.fact "be informed of a patient's condition and treatment to the extent necessary to carry out his functions"), .review, 38678⟩,
  -- (6) Services provided by direct service volunteers shall be in accordance with the written plan of care and shall be documented in the clinical record.
  ⟨.duty, "Services provided by direct service volunteers", .yes, .no, "be in accordance with the written plan of care and shall be documented in the clinical record", [], (.both (.fact "be in accordance with the written plan of care") (.fact "be documented in the clinical record")), .review, 38679⟩,
  -- (7) Direct service volunteers shall have the necessary qualifications and skills to provide the prescribed service.
  ⟨.duty, "Direct service volunteers", .yes, .no, "have the necessary qualifications and skills to provide the prescribed service", [], (.fact "have the necessary qualifications and skills to provide the prescribed service"), .review, 38680⟩,
  -- (8) Any volunteer functioning in a professional capacity shall meet the standards of the appropriate profession.
  ⟨.duty, "Any volunteer functioning in a professional capacity", .yes, .no, "meet the standards of the appropriate profession", [], (.fact "meet the standards of the appropriate profession"), .draft, 38681⟩,
  -- (9) The hospice shall have available direct service volunteers sufficient to meet the needs of patients/families.
  ⟨.duty, "The hospice", .yes, .no, "have available direct service volunteers sufficient to meet the needs of patients/families", [], (.fact "have available direct service volunteers sufficient to meet the needs of patients/families"), .draft, 38682⟩,
  -- (G) Counseling Services. (1) The hospice shall provide counseling services to assist patients and families as needed and in accordance with the plan of care.
  ⟨.duty, "Counseling Services. (1) The hospice", .yes, .no, "provide counseling services to assist patients and families as needed and in accordance with the plan of care", [], (.fact "provide counseling services to assist patients and families as needed and in accordance with the plan of care"), .review, 38683⟩,
  -- (2) Counseling services shall be provided by professional staff or by volunteer staff under the professional supervision of a qualified counselor.
  ⟨.duty, "Counseling services", .yes, .no, "be provided by professional staff or by volunteer staff under the professional supervision of a qualified counselor", [], (.fact "be provided by professional staff or by volunteer staff under the professional supervision of a qualified counselor"), .review, 38684⟩,
  -- (3) Bereavement Counseling. (a) The hospice shall provide bereavement services to the family following the patient's death.
  ⟨.duty, "Bereavement Counseling. (a) The hospice", .yes, .no, "provide bereavement services to the family following the patient's death", [], (.fact "provide bereavement services to the family following the patient's death"), .review, 38685⟩,
  -- (b) Bereavement services shall provide support to enable an individual/family to adjust to experiences associated with death.
  ⟨.duty, "Bereavement services", .yes, .no, "provide support to enable an individual/family to adjust to experiences associated with death", [], (.fact "provide support to enable an individual/family to adjust to experiences associated with death"), .draft, 38686⟩
]
def art2614p3 : Array Rule := #[
  -- (c) Bereavement services shall be available to the family for up to one year following the death of the patient.
  ⟨.duty, "Bereavement services", .yes, .no, "be available to the family for up to one year following the death of the patient", [], (.fact "be available to the family for up to one year following the death of the patient"), .review, 38687⟩,
  -- (d) Bereavement services shall be delivered consistent with the bereavement plan of care and with criteria for termination of such services and/or referral of the family to other agencies or providers.
  ⟨.duty, "Bereavement services", .yes, .no, "be delivered consistent with the bereavement plan of care and with criteria for termination of such services and/or referral of the family to other agencies or providers", [], (.fact "be delivered consistent with the bereavement plan of care and with criteria for termination of such services and/or referral of the family to other agencies or providers"), .review, 38688⟩,
  -- (e) Bereavement services shall be coordinated with other community resources judged by the interdisciplinary team to be useful to the family.
  ⟨.duty, "Bereavement services", .yes, .no, "be coordinated with other community resources judged by the interdisciplinary team to be useful to the family", [], (.fact "be coordinated with other community resources judged by the interdisciplinary team to be useful to the family"), .review, 38689⟩,
  -- (f) Bereavement services shall be under the direction and supervision of a person qualified by training and experience for the development, implementation and assessment of a plan of care to meet the needs of the bereaved.
  ⟨.duty, "Bereavement services", .yes, .no, "be under the direction and supervision of a person qualified by training and experience for the development, implementation and assessment of a plan of care to meet the needs of the bereaved", [], (.fact "be under the direction and supervision of a person qualified by training and experience for the development, implementation and assessment of a plan of care to meet the needs of the bereaved"), .review, 38690⟩,
  -- (g) All bereavement services provided shall be documented in the patient/family record.
  ⟨.duty, "All bereavement services provided", .yes, .no, "be documented in the patient/family record", [], (.fact "be documented in the patient/family record"), .review, 38691⟩,
  -- (4) Spiritual Counseling. (a) When spiritual counseling is provided to a patient/family by a hospice it shall be provided by a qualified interdisciplinary team member and/or through an arrangement with clergy and/or other spiritual counselors in the community.
  ⟨.duty, "Spiritual Counseling. (a)", (.fact "When spiritual counseling is provided to a patient/family by a hospice it"), .no, "be provided by a qualified interdisciplinary team member and/or through an arrangement with clergy and/or other spiritual counselors in the community", [], (.fact "be provided by a qualified interdisciplinary team member and/or through an arrangement with clergy and/or other spiritual counselors in the community"), .review, 38692⟩,
  -- (b) Hospice spiritual services shall be provided as desired by the patient/family and shall include but need not be limited to the following: 1. spiritual counseling in keeping with the patients/family beliefs;
  ⟨.duty, "Hospice spiritual services", .yes, .no, "be provided as desired by the patient/family and shall include but need not be limited to the following: 1. spiritual counseling in keeping with the patients/family beliefs", [], (.both (.fact "be provided as desired by the patient/family") (.fact "include but need not be limited to the following: 1. spiritual counseling in keeping with the patients/family beliefs")), .review, 38693⟩,
  -- 2. communication with and support of appropriate clergy or other spiritual counselors in the community;
  ⟨.statement, "", .yes, .no, "2. communication with and support of appropriate clergy or other spiritual counselors in the community;", [], (.fact "2. communication with and support of appropriate clergy or other spiritual counselors in the community;"), .nonoperative, 38694⟩,
  -- 3. consultation and education to patients/families and interdisciplinary team members.
  ⟨.statement, "", .yes, .no, "3. consultation and education to patients/families and interdisciplinary team members.", [], (.fact "3. consultation and education to patients/families and interdisciplinary team members."), .nonoperative, 38695⟩,
  -- (c) When hospice spiritual services are provided through an arrangement with clergy or other spiritual counselors in the community there shall be documentation of ongoing communication between the clergy or other spiritual counselors and the interdisciplinary team members.
  ⟨.duty, "", (.fact "When hospice spiritual services are provided through an arrangement with clergy or other spiritual counselors in the community there"), .no, "be documentation of ongoing communication between the clergy or other spiritual counselors and the interdisciplinary team members", [], (.fact "be documentation of ongoing communication between the clergy or other spiritual counselors and the interdisciplinary team members"), .review, 38696⟩,
  -- (d) The hospice shall make reasonable efforts to arrange for visits of clergy or other spiritual counselors in the community to patients who request such visits and shall advise patient families of this opportunity.
  ⟨.duty, "The hospice", .yes, .no, "make reasonable efforts to arrange for visits of clergy or other spiritual counselors in the community to patients who request such visits and shall advise patient families of this opportunity", [], (.both (.fact "make reasonable efforts to arrange for visits of clergy or other spiritual counselors in the community to patients who request such visits") (.fact "advise patient families of this opportunity")), .review, 38697⟩,
  -- (e) Spiritual services shall be provided consistent with the plan of care and with criteria for termination of such services and/or referral to other agencies or providers.
  ⟨.duty, "Spiritual services", .yes, .no, "be provided consistent with the plan of care and with criteria for termination of such services and/or referral to other agencies or providers", [], (.fact "be provided consistent with the plan of care and with criteria for termination of such services and/or referral to other agencies or providers"), .review, 38698⟩,
  -- (f) Spiritual services provided shall be documented in the patient/family record.
  ⟨.duty, "Spiritual services provided", .yes, .no, "be documented in the patient/family record", [], (.fact "be documented in the patient/family record"), .review, 38699⟩,
  -- (5) Psychosocial/Supportive Counseling.
  ⟨.statement, "", .yes, .no, "(5) Psychosocial/Supportive Counseling.", [], (.fact "(5) Psychosocial/Supportive Counseling."), .nonoperative, 38700⟩,
  -- (a) When psychosocial/supportive counseling is provided by the hospice, it shall be provided by qualified counselors who are licensed, if applicable.
  ⟨.duty, "it", (.both (.fact "When psychosocial/supportive counseling is provided by the hospice") (.fact "if applicable")), .no, "be provided by qualified counselors who are licensed", [], (.fact "be provided by qualified counselors who are licensed"), .review, 38701⟩,
  -- (b) A qualified counselor is an individual with an advanced degree in social work, psychology, mental health counseling, psychiatry or psychiatric nursing or the documented equivalent in education, training and/or experience and who has clinical experience appropriate to the counseling and casework needs of hospice patients/families.
  ⟨.statement, "", .yes, .no, "(b) A qualified counselor is an individual with an advanced degree in social work, psychology, mental health counseling, psychiatry or psychiatric nursing or the documented equivalent in education, training and/or experience and who has clinical experience appropriate to the counseling and casework needs of hospice patients/families.", [], (.fact "(b) A qualified counselor is an individual with an advanced degree in social work, psychology, mental health counseling, psychiatry or psychiatric nursing or the documented equivalent in education, training and/or experience and who has clinical experience appropriate to the counseling and casework needs of hospice patients/families."), .nonoperative, 38702⟩,
  -- (H) Inpatient Care. (1) The hospice shall provide or arrange for short-term inpatient care for the control of pain and management of acute and severe clinical problems that cannot be managed in a home setting.
  ⟨.duty, "Inpatient Care. (1) The hospice", .yes, .no, "provide or arrange for short-term inpatient care for the control of pain and management of acute and severe clinical problems that cannot be managed in a home setting", [], (.fact "provide or arrange for short-term inpatient care for the control of pain and management of acute and severe clinical problems that cannot be managed in a home setting"), .review, 38703⟩,
  -- (2) Inpatient care shall be provided in hospitals licensed pursuant to M.G.L. c. 111, § 51 or long term care facilities licensed pursuant to M.G.L. c. 111, § 71 with whom the hospice has entered into a written contract, or hospice inpatient facilities directly owned and operated by a hospice program licensed pursuant to M.G.L. c.111, §57D.
  ⟨.duty, "Inpatient care", .yes, .no, "be provided in hospitals licensed pursuant to M.G.L. c. 111, § 51 or long term care facilities licensed pursuant to M.G.L. c. 111, § 71 with whom the hospice has entered into a written contract, or hospice inpatient facilities directly owned and operated by a hospice program licensed pursuant to M.G.L. c.111, §57D", [], (.fact "be provided in hospitals licensed pursuant to M.G.L. c. 111, § 51 or long term care facilities licensed pursuant to M.G.L. c. 111, § 71 with whom the hospice has entered into a written contract, or hospice inpatient facilities directly owned and operated by a hospice program licensed pursuant to M.G.L. c.111, §57D"), .review, 38704⟩,
  -- (3) Contracts for inpatient care shall, in addition to the provisions of 105 CMR 141.212, include, at a minimum, the following mutually agreed upon terms:
  ⟨.duty, "Contracts for inpatient care", (.fact "upon terms"), .no, "in addition to the provisions of 105 CMR 141.212, include, at a minimum, the following mutually agreed", [], (.fact "in addition to the provisions of 105 CMR 141.212, include, at a minimum, the following mutually agreed"), .review, 38705⟩,
  -- (a) that the inpatient provider has established policies consistent with those of the hospice program and that the inpatient care facility agrees to abide by the patient care plan and protocol established by the hospice program;
  ⟨.procedure, "that the inpatient provider has established policies consistent with those of the hospice program and that the inpatient care facility", .yes, .no, "abide by the patient care plan and protocol established by the hospice program", [], (.fact "abide by the patient care plan and protocol established by the hospice program"), .review, 38706⟩,
  -- (b) that the hospital or long term care facility will provide the hospice with a copy of the discharge summary and, if requested, a copy of the entire medical record;
  ⟨.procedure, "that the hospital or long term care facility", (.fact "if requested, a copy of the entire medical record"), .no, "provide the hospice with a copy of the discharge summary and", [], (.fact "provide the hospice with a copy of the discharge summary and"), .review, 38707⟩,
  -- and (c) that the hospice program shall make available appropriate hospice care training of hospital or long term care facility personnel who provide care under the agreement including staff orientation.
  ⟨.duty, "and (c)", (.fact "that the hospice program"), .no, "make available appropriate hospice care training of hospital or long term care facility personnel who provide care under the agreement including staff orientation", [], (.fact "make available appropriate hospice care training of hospital or long term care facility personnel who provide care under the agreement including staff orientation"), .review, 38708⟩,
  -- (4) The hospice, with respect to the hospice inpatient facility directly owned and operated by the hospice program, shall:
  ⟨.duty, "The hospice, with respect to the hospice inpatient facility directly owned and operated by the hospice program", .yes, .no, "(4) The hospice, with respect to the hospice inpatient facility directly owned and operated by the hospice program, shall:", [], (.fact "(4) The hospice, with respect to the hospice inpatient facility directly owned and operated by the hospice program, shall:"), .review, 38709⟩,
  -- (a) meet the requirements of the federal Medicare Conditions of Participation for hospices that provide inpatient care directly (42 CFR 418.100);
  ⟨.statement, "", .yes, .no, "(a) meet the requirements of the federal Medicare Conditions of Participation for hospices that provide inpatient care directly (42 CFR 418.100);", [], (.fact "(a) meet the requirements of the federal Medicare Conditions of Participation for hospices that provide inpatient care directly (42 CFR 418.100);"), .nonoperative, 38710⟩
]
def art2614p4 : Array Rule := #[
  -- (b) meet at least the building and physical plant requirements set out at 105 CMR 141.220 and additional physical plant requirements set forth in the federal Medicare Conditions of Participation for hospices that provide inpatient care directly (42 CFR 418.110).
  ⟨.statement, "", .yes, .no, "(b) meet at least the building and physical plant requirements set out at 105 CMR 141.220 and additional physical plant requirements set forth in the federal Medicare Conditions of Participation for hospices that provide inpatient care directly (42 CFR 418.110).", [], (.fact "(b) meet at least the building and physical plant requirements set out at 105 CMR 141.220 and additional physical plant requirements set forth in the federal Medicare Conditions of Participation for hospices that provide inpatient care directly (42 CFR 418.110)."), .nonoperative, 38711⟩,
  -- 1. The space that constitutes a hospice inpatient facility shall be contiguous space.
  ⟨.duty, "1. The space", (.fact "that constitutes a hospice inpatient facility"), .no, "be contiguous space", [], (.fact "be contiguous space"), .review, 38712⟩,
  -- 2. If a hospice inpatient facility is located in a building that also houses other entities, the hospice inpatient facility shall not be used as a thoroughfare.
  ⟨.ban, "2. the hospice inpatient facility", (.fact "If a hospice inpatient facility is located in a building that also houses other entities"), .no, "be used as a thoroughfare", [], (.fact "be used as a thoroughfare"), .review, 38713⟩,
  -- (c) provide nursing services directly and meet the following additional nursing staffing requirements: 1.
  ⟨.statement, "", .yes, .no, "(c) provide nursing services directly and meet the following additional nursing staffing requirements: 1.", [], (.fact "(c) provide nursing services directly and meet the following additional nursing staffing requirements: 1."), .nonoperative, 38714⟩,
  -- A registered nurse shall be designated as director of nursing (or equivalent title).
  ⟨.duty, "A registered nurse", .yes, .no, "be designated as director of nursing (or equivalent title)", [], (.fact "be designated as director of nursing (or equivalent title)"), .review, 38715⟩,
  -- He or she shall be a qualified registered nurse who has administrative authority, responsibility and accountability for the functions, activities and training of nursing services staff.
  ⟨.construction, "He or she", .yes, .no, "be a qualified registered nurse who has administrative authority, responsibility and accountability for the functions, activities and training of nursing services staff", [], (.fact "be a qualified registered nurse who has administrative authority, responsibility and accountability for the functions, activities and training of nursing services staff"), .review, 38716⟩,
  -- 2. A registered nurse shall be on duty in the hospice inpatient facility to supervise nursing care and nursing personnel 24 hours a day.
  ⟨.duty, "2. A registered nurse", .yes, .no, "be on duty in the hospice inpatient facility to supervise nursing care and nursing personnel 24 hours a day", [], (.fact "be on duty in the hospice inpatient facility to supervise nursing care and nursing personnel 24 hours a day"), .review, 38717⟩,
  -- 3. One registered nurse may serve as both director of nursing and day shift nursing supervisor if he or she can carry out adequately the responsibilities of both positions.
  ⟨.permission, "3. One registered nurse", (.fact "if he or she can carry out adequately the responsibilities of both positions"), .no, "serve as both director of nursing and day shift nursing supervisor", [], (.fact "serve as both director of nursing and day shift nursing supervisor"), .review, 38718⟩,
  -- 4. Additional licensed nursing and other staff shall be provided to meet each patient's total care needs 24 hours a day.
  ⟨.duty, "4. Additional licensed nursing and other staff", .yes, .no, "be provided to meet each patient's total care needs 24 hours a day", [], (.fact "be provided to meet each patient's total care needs 24 hours a day"), .review, 38719⟩,
  -- (d) develop written policies and procedures governing infection control.
  ⟨.statement, "", .yes, .no, "(d) develop written policies and procedures governing infection control.", [], (.fact "(d) develop written policies and procedures governing infection control."), .nonoperative, 38720⟩,
  -- 1. Such policies shall provide for the proper disposal of infectious waste as required by 105 CMR 480.000: Storage and Disposal of Infectious or Physically Dangerous Medical or Biological Waste State Sanitary Code Chapter VIII;
  ⟨.duty, "1. Such policies", .yes, .no, "provide for the proper disposal of infectious waste as required by 105 CMR 480.000: Storage and Disposal of Infectious or Physically Dangerous Medical or Biological Waste State Sanitary Code Chapter VIII", [], (.fact "provide for the proper disposal of infectious waste as required by 105 CMR 480.000: Storage and Disposal of Infectious or Physically Dangerous Medical or Biological Waste State Sanitary Code Chapter VIII"), .review, 38721⟩,
  -- 2. If a hospice inpatient facility with an isolation room does not provide the mechanical exhaust ventilation in accordance with plans approved through standards set under 105 CMR 141.220, the facility’s policies must outline procedures for the transfer to a more appropriate facility of patients found to have any infectious disease transmitted by airborne pathogens.
  ⟨.duty, "2. the facility’s policies", (.fact "If a hospice inpatient facility with an isolation room does not provide the mechanical exhaust ventilation in accordance with plans approved through standards set under 105 CMR 141.220"), .no, "outline procedures for the transfer to a more appropriate facility of patients found to have any infectious disease transmitted by airborne pathogens", [], (.fact "outline procedures for the transfer to a more appropriate facility of patients found to have any infectious disease transmitted by airborne pathogens"), .review, 38722⟩,
  -- The hospice inpatient facility’s admission policies shall preclude the admission of patients with known infectious diseases transmitted by airborne pathogens if the facility’s isolation room does not meet the mechanical exhaust requirements in accordance with said standards.
  ⟨.duty, "The hospice inpatient facility’s admission policies", (.fact "if the facility’s isolation room does not meet the mechanical exhaust requirements in accordance with said standards"), .no, "preclude the admission of patients with known infectious diseases transmitted by airborne pathogens", [], (.fact "preclude the admission of patients with known infectious diseases transmitted by airborne pathogens"), .draft, 38723⟩,
  -- (e) meet the following dietary services requirements: 1.
  ⟨.statement, "", .yes, .no, "(e) meet the following dietary services requirements: 1.", [], (.fact "(e) meet the following dietary services requirements: 1."), .nonoperative, 38724⟩,
  -- All hospice inpatient facilities shall provide adequate dietary services to meet the daily dietary needs of patients in accordance with written dietary policies and procedures.
  ⟨.duty, "All hospice inpatient facilities", .yes, .no, "provide adequate dietary services to meet the daily dietary needs of patients in accordance with written dietary policies and procedures", [], (.fact "provide adequate dietary services to meet the daily dietary needs of patients in accordance with written dietary policies and procedures"), .review, 38725⟩,
  -- 2. All hospice inpatient facilities shall have sufficient numbers of adequately trained personnel to plan, prepare and serve the proper diets to patients.
  ⟨.duty, "2. All hospice inpatient facilities", .yes, .no, "have sufficient numbers of adequately trained personnel to plan, prepare and serve the proper diets to patients", [], (.fact "have sufficient numbers of adequately trained personnel to plan, prepare and serve the proper diets to patients"), .review, 38726⟩,
  -- 3. All food service personnel shall be in good health, shall practice hygienic food handling techniques and shall comply with 105 CMR 590.000: State Sanitary Code Article X - Minimum Sanitation Standards for Food Service Establishments.
  ⟨.duty, "3. All food service personnel", .yes, .no, "be in good health, shall practice hygienic food handling techniques and shall comply with 105 CMR 590.000: State Sanitary Code Article X - Minimum Sanitation Standards for Food Service Establishments", [], (.fact "be in good health, shall practice hygienic food handling techniques and shall comply with 105 CMR 590.000: State Sanitary Code Article X - Minimum Sanitation Standards for Food Service Establishments"), .review, 38727⟩,
  -- 4. All hospice inpatient facilities that admit patients in need of a special or therapeutic diet shall provide for such diets to be planned, prepared and served as prescribed by the patient’s physician or primary care provider.
  ⟨.duty, "4. All hospice inpatient facilities", (.fact "that admit patients in need of a special or therapeutic diet"), .no, "provide for such diets to be planned, prepared and served as prescribed by the patient’s physician or primary care provider", [], (.fact "provide for such diets to be planned, prepared and served as prescribed by the patient’s physician or primary care provider"), .review, 38728⟩,
  -- All therapeutic diets shall be planned, prepared and served with consultation by a dietician.
  ⟨.duty, "All therapeutic diets", .yes, .no, "be planned, prepared and served with consultation by a dietician", [], (.fact "be planned, prepared and served with consultation by a dietician"), .review, 38729⟩,
  -- 5. All meals and snacks shall conform to the quality standards of 105 CMR 590.000: The State Sanitary Code. a.
  ⟨.duty, "5. All meals and snacks", .yes, .no, "conform to the quality standards of 105 CMR 590.000: The State Sanitary Code. a", [], (.fact "conform to the quality standards of 105 CMR 590.000: The State Sanitary Code. a"), .review, 38730⟩,
  -- All food shall be maintained at safe temperatures.
  ⟨.duty, "All food", .yes, .no, "be maintained at safe temperatures", [], (.fact "be maintained at safe temperatures"), .review, 38731⟩,
  -- Food that is stored in a freezer shall be wrapped, identified and labeled with the date received and shall be used within the safe storage time appropriate to the type of food and the storage temperature.
  ⟨.duty, "Food", (.fact "that is stored in a freezer"), .no, "be wrapped, identified and labeled with the date received and shall be used within the safe storage time appropriate to the type of food and the storage temperature", [], (.both (.fact "be wrapped, identified and labeled with the date received") (.fact "be used within the safe storage time appropriate to the type of food and the storage temperature")), .review, 38732⟩,
  -- If not used within an appropriate time limit, the food shall be discarded. b.
  ⟨.duty, "the food", (.fact "If not used within an appropriate time limit"), .no, "be discarded. b", [], (.fact "be discarded. b"), .review, 38733⟩,
  -- Equipment shall be provided and procedures established to maintain food at a proper temperature during serving and transportation.
  ⟨.duty, "Equipment", .yes, .no, "be provided and procedures established to maintain food at a proper temperature during serving and transportation", [], (.fact "be provided and procedures established to maintain food at a proper temperature during serving and transportation"), .review, 38734⟩
]
def art2614p5 : Array Rule := #[
  -- Hot foods shall be hot and cold foods shall be cold when they reach the patients.
  ⟨.duty, "Hot foods", (.fact "when they reach the patients"), .no, "be hot and cold foods shall be cold", [], (.fact "be hot and cold foods shall be cold"), .review, 38735⟩,
  -- 6. All utensils, equipment, methods of cleaning and sanitizing, storage of equipment or food, the habits and procedures of food handlers, rubbish and waste disposal, toilet facilities and other aspects of maintaining healthful, sanitary and safe conditions relative to food storage, preparation and distribution of food shall be in compliance with local health codes and 105 CMR 590.000: State Sanitary Code Article X - Minimum Sanitation Standards for Food Service Establishments.
  ⟨.duty, "6. All utensils, equipment, methods of cleaning and sanitizing, storage of equipment or food, the habits and procedures of food handlers, rubbish and waste disposal, toilet facilities and other aspects of maintaining healthful, sanitary and safe conditions relative to food storage, preparation and distribution of food", .yes, .no, "be in compliance with local health codes and 105 CMR 590.000: State Sanitary Code Article X - Minimum Sanitation Standards for Food Service Establishments", [], (.fact "be in compliance with local health codes and 105 CMR 590.000: State Sanitary Code Article X - Minimum Sanitation Standards for Food Service Establishments"), .review, 38736⟩,
  -- (f) The medical director or physician designee shall conduct regular onsite visits to the inpatient facility, including daily visits if necessary to assess patient conditions and reevaluate medical orders of unstable patients.
  ⟨.duty, "The medical director or physician designee", (.fact "if necessary to assess patient conditions and reevaluate medical orders of unstable patients"), .no, "conduct regular onsite visits to the inpatient facility, including daily visits", [], (.fact "conduct regular onsite visits to the inpatient facility, including daily visits"), .review, 38737⟩
]
def art2614 : Article := ⟨2614,"105 CMR 141.204",((art2614p0 ++ (art2614p1 ++ art2614p2)) ++ (art2614p3 ++ (art2614p4 ++ art2614p5)))⟩

-- 105 CMR 141.205 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2615p0 : Array Rule := #[
  -- (A) Each hospice shall have written policies and procedures that protect the rights of all patients/families.
  ⟨.duty, "Each hospice", .yes, .no, "have written policies and procedures that protect the rights of all patients/families", [], (.fact "have written policies and procedures that protect the rights of all patients/families"), .review, 38738⟩,
  -- Rights shall include but need not be limited to:
  ⟨.inclusion, "Rights", .yes, .no, "but need not be limited to", [], (.fact "but need not be limited to"), .review, 38739⟩,
  -- (1) the right to be informed of the hospice philosophy and concept, admission criteria, services to be provided, any third party coverage and personal charges, and any sliding fee scale associated with services provided;
  ⟨.statement, "", .yes, .no, "(1) the right to be informed of the hospice philosophy and concept, admission criteria, services to be provided, any third party coverage and personal charges, and any sliding fee scale associated with services provided;", [], (.fact "(1) the right to be informed of the hospice philosophy and concept, admission criteria, services to be provided, any third party coverage and personal charges, and any sliding fee scale associated with services provided;"), .nonoperative, 38740⟩,
  -- (2) the right to confidentiality of all records and communications;
  ⟨.statement, "", .yes, .no, "(2) the right to confidentiality of all records and communications;", [], (.fact "(2) the right to confidentiality of all records and communications;"), .nonoperative, 38741⟩,
  -- (3) the right to informed consent;
  ⟨.statement, "", .yes, .no, "(3) the right to informed consent;", [], (.fact "(3) the right to informed consent;"), .nonoperative, 38742⟩,
  -- (4) the right to participate in developing the patient care plan;
  ⟨.statement, "", .yes, .no, "(4) the right to participate in developing the patient care plan;", [], (.fact "(4) the right to participate in developing the patient care plan;"), .nonoperative, 38743⟩,
  -- and (5) the right to refuse service or withdraw from the program at anytime.
  ⟨.statement, "", .yes, .no, "and (5) the right to refuse service or withdraw from the program at anytime.", [], (.fact "and (5) the right to refuse service or withdraw from the program at anytime."), .nonoperative, 38744⟩,
  -- (B) A copy of patient/family rights and a statement of patient/family financial responsibilities shall be provided to the patient/family and shall be signed by the patient and family upon admission.
  ⟨.duty, "A copy of patient/family rights and a statement of patient/family financial responsibilities", (.fact "upon admission"), .no, "be provided to the patient/family and shall be signed by the patient and family", [], (.both (.fact "be provided to the patient/family") (.fact "be signed by the patient and family")), .review, 38745⟩,
  -- If the patient has no family the copy of patient/family rights shall be signed by the patient and the primary care giver, if the hospice's admission criteria require a primary care giver.
  ⟨.duty, "", (.both (.fact "If the patient has no family the copy of patient/family rights") (.fact "if the hospice's admission criteria require a primary care giver")), .no, "be signed by the patient and the primary care giver", [], (.fact "be signed by the patient and the primary care giver"), .review, 38746⟩,
  -- (C) If the hospice provides any services under contract agreements, each patient/family shall be provided upon request with written information that clearly defines the services provided under contract and identifies the contracted individual(s) or organization(s).
  ⟨.duty, "each patient/family", (.both (.fact "If the hospice provides any services under contract agreements") (.fact "upon request with written information that clearly defines the services provided under contract and identifies the contracted individual(s) or organization(s)")), .no, "be provided", [], (.fact "be provided"), .review, 38747⟩,
  -- (D) Each patient/family seeking services shall receive a written explanation of the third party benefits available to the patient/family through the hospice, including any restrictions.
  ⟨.duty, "Each patient/family seeking services", .yes, .no, "receive a written explanation of the third party benefits available to the patient/family through the hospice, including any restrictions", [], (.fact "receive a written explanation of the third party benefits available to the patient/family through the hospice, including any restrictions"), .draft, 38748⟩
]
def art2615 : Article := ⟨2615,"105 CMR 141.205",art2615p0⟩

-- 105 CMR 141.206 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2616p0 : Array Rule := #[
  -- (A) The hospice shall develop and implement written policies and procedures to coordinate an interdisciplinary program of hospice care services.
  ⟨.duty, "The hospice", .yes, .no, "develop and implement written policies and procedures to coordinate an interdisciplinary program of hospice care services", [], (.fact "develop and implement written policies and procedures to coordinate an interdisciplinary program of hospice care services"), .review, 38749⟩,
  -- (B) These policies and procedures shall be reviewed and approved by the governing body at least annually.
  ⟨.duty, "These policies and procedures", .yes, .no, "be reviewed and approved by the governing body at least annually", [], (.fact "be reviewed and approved by the governing body at least annually"), .review, 38750⟩,
  -- (C) The policies and procedures shall include but need not be limited to:
  ⟨.inclusion, "The policies and procedures", .yes, .no, "but need not be limited to", [], (.fact "but need not be limited to"), .review, 38751⟩,
  -- (1) philosophy, objectives and goals of the hospice;
  ⟨.statement, "", .yes, .no, "(1) philosophy, objectives and goals of the hospice;", [], (.fact "(1) philosophy, objectives and goals of the hospice;"), .nonoperative, 38752⟩,
  -- (2) the services to be provided and record keeping requirements for clinical records;
  ⟨.statement, "", .yes, .no, "(2) the services to be provided and record keeping requirements for clinical records;", [], (.fact "(2) the services to be provided and record keeping requirements for clinical records;"), .nonoperative, 38753⟩,
  -- (3) criteria for the selection, admission, discharge and transfer of terminally ill patients/ families;
  ⟨.statement, "", .yes, .no, "(3) criteria for the selection, admission, discharge and transfer of terminally ill patients/ families;", [], (.fact "(3) criteria for the selection, admission, discharge and transfer of terminally ill patients/ families;"), .nonoperative, 38754⟩,
  -- (4) affiliation or and referral arrangements with community and other health care facilities or agencies to assure continuity of patient/family care;
  ⟨.statement, "", .yes, .no, "(4) affiliation or and referral arrangements with community and other health care facilities or agencies to assure continuity of patient/family care;", [], (.fact "(4) affiliation or and referral arrangements with community and other health care facilities or agencies to assure continuity of patient/family care;"), .nonoperative, 38755⟩,
  -- (5) the hospice's professional management responsibilities for overseeing services provided under contractual arrangements;
  ⟨.statement, "", .yes, .no, "(5) the hospice's professional management responsibilities for overseeing services provided under contractual arrangements;", [], (.fact "(5) the hospice's professional management responsibilities for overseeing services provided under contractual arrangements;"), .nonoperative, 38756⟩,
  -- (6) patient/family consent and involvement in the development of a care plan;
  ⟨.statement, "", .yes, .no, "(6) patient/family consent and involvement in the development of a care plan;", [], (.fact "(6) patient/family consent and involvement in the development of a care plan;"), .nonoperative, 38757⟩,
  -- (7) patient/family education; (8) plans and arrangements for the patient's death whether at home or in an institution;
  ⟨.statement, "", .yes, .no, "(7) patient/family education; (8) plans and arrangements for the patient's death whether at home or in an institution;", [], (.fact "(7) patient/family education; (8) plans and arrangements for the patient's death whether at home or in an institution;"), .nonoperative, 38758⟩,
  -- (9) community education; (10) patient and family rights;
  ⟨.statement, "", .yes, .no, "(9) community education; (10) patient and family rights;", [], (.fact "(9) community education; (10) patient and family rights;"), .nonoperative, 38759⟩,
  -- (11) review of the quality and utilization of hospice services;
  ⟨.statement, "", .yes, .no, "(11) review of the quality and utilization of hospice services;", [], (.fact "(11) review of the quality and utilization of hospice services;"), .nonoperative, 38760⟩,
  -- (12) resuscitation practices; and
  ⟨.statement, "", .yes, .no, "(12) resuscitation practices; and", [], (.fact "(12) resuscitation practices; and"), .nonoperative, 38761⟩,
  -- (13) infection control.
  ⟨.statement, "", .yes, .no, "(13) infection control.", [], (.fact "(13) infection control."), .nonoperative, 38762⟩
]
def art2616 : Article := ⟨2616,"105 CMR 141.206",art2616p0⟩

-- 105 CMR 141.207 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2617p0 : Array Rule := #[
  -- (A) All hospices shall maintain current written policies and procedures regarding the administration and recording of drugs and biologicals.
  ⟨.duty, "All hospices", .yes, .no, "maintain current written policies and procedures regarding the administration and recording of drugs and biologicals", [], (.fact "maintain current written policies and procedures regarding the administration and recording of drugs and biologicals"), .review, 38763⟩,
  -- (B) Hospices shall comply with all federal and state laws and regulations (including 105 CMR 700.000: Implementation of M.G.L. c. 94C) relating to the procurement, storage, dispensing, administration, recording and disposal of drugs.
  ⟨.duty, "Hospices", .yes, .no, "comply with all federal and state laws and regulations (including 105 CMR 700.000: Implementation of M.G.L. c. 94C) relating to the procurement, storage, dispensing, administration, recording and disposal of drugs", [], (.fact "comply with all federal and state laws and regulations (including 105 CMR 700.000: Implementation of M.G.L. c. 94C) relating to the procurement, storage, dispensing, administration, recording and disposal of drugs"), .review, 38764⟩,
  -- (C) No drug or medication that has been removed from the market by the Food and Drug Administration shall be stocked or administered by a hospice.
  ⟨.ban, "drug or medication", (.fact "that has been removed from the market by the Food and Drug Administration"), .no, "be stocked or administered by a hospice", [], (.fact "be stocked or administered by a hospice"), .review, 38765⟩,
  -- (D) The hospice shall make arrangements for 24-hour availability of medications.
  ⟨.duty, "The hospice", .yes, .no, "make arrangements for 24-hour availability of medications", [], (.fact "make arrangements for 24-hour availability of medications"), .draft, 38766⟩,
  -- If the hospice program admits pediatric patients, it shall provide age and size appropriate drug administration and dosing.
  ⟨.duty, "it", (.fact "If the hospice program admits pediatric patients"), .no, "provide age and size appropriate drug administration and dosing", [], (.fact "provide age and size appropriate drug administration and dosing"), .review, 38767⟩,
  -- (E) There shall be a current written order by a physician, nurse practitioner or physician assistant in the patient’s clinical record for all medications or drugs administered by hospice staff to the patient.
  ⟨.construction, "There", .yes, .no, "be a current written order by a physician, nurse practitioner or physician assistant in the patient’s clinical record for all medications or drugs administered by hospice staff to the patient", [], (.fact "be a current written order by a physician, nurse practitioner or physician assistant in the patient’s clinical record for all medications or drugs administered by hospice staff to the patient"), .review, 38768⟩,
  -- All drugs and medications the patient receives shall be recorded on a profile sheet which shall be kept as part of the patient's clinical record.
  ⟨.duty, "All drugs and medications the patient receives", .yes, .no, "be recorded on a profile sheet which shall be kept as part of the patient's clinical record", [], (.fact "be recorded on a profile sheet which shall be kept as part of the patient's clinical record"), .review, 38769⟩,
  -- (1) Verbal or telephone orders shall be given only to a licensed nurse and shall be immediately recorded in writing in the patient's clinical record and signed by the same nurse.
  ⟨.duty, "Verbal or telephone orders", .yes, .no, "be given only to a licensed nurse and shall be immediately recorded in writing in the patient's clinical record and signed by the same nurse", [], (.both (.fact "be given only to a licensed nurse") (.fact "be immediately recorded in writing in the patient's clinical record and signed by the same nurse")), .review, 38770⟩,
  -- All verbal or telephone orders shall be countersigned by a physician, physician assistant or nurse practitioner within 21 days.
  ⟨.duty, "All verbal or telephone orders", .yes, .no, "be countersigned by a physician, physician assistant or nurse practitioner within 21 days", [⟨"within 21 days",.le,21,1,"day"⟩], (.fact "be countersigned by a physician, physician assistant or nurse practitioner within 21 days"), .review, 38771⟩,
  -- (2) If medications for a patient are ordered by a physician assistant or nurse practitioner, there shall be a general review of medications by the physician assistant or nurse practitioner and the supervising physician as specified in 105 CMR 700.000: Implementation of M.G.L. c. 94C.
  ⟨.construction, "there", (.fact "If medications for a patient are ordered by a physician assistant or nurse practitioner"), .no, "be a general review of medications by the physician assistant or nurse practitioner and the supervising physician as specified in 105 CMR 700.000: Implementation of M.G.L. c. 94C", [], (.fact "be a general review of medications by the physician assistant or nurse practitioner and the supervising physician as specified in 105 CMR 700.000: Implementation of M.G.L. c. 94C"), .review, 38772⟩,
  -- (3) Orders for medication and treatments shall be in effect for the specific number of days indicated by the physician, physician assistant or nurse practitioner.
  ⟨.duty, "Orders for medication and treatments", .yes, .no, "be in effect for the specific number of days indicated by the physician, physician assistant or nurse practitioner", [], (.fact "be in effect for the specific number of days indicated by the physician, physician assistant or nurse practitioner"), .review, 38773⟩,
  -- (4) Hospice staff administering drugs shall be appropriately licensed to carry out this function.
  ⟨.duty, "Hospice staff administering drugs", .yes, .no, "be appropriately licensed to carry out this function", [], (.fact "be appropriately licensed to carry out this function"), .review, 38774⟩,
  -- (F) The Primary Care Givers and each drug and biological they are instructed to administer must be specified in the patient's plan of care.
  ⟨.duty, "The Primary Care Givers and each drug and biological they are instructed to administer", .yes, .no, "be specified in the patient's plan of care", [], (.fact "be specified in the patient's plan of care"), .review, 38775⟩,
  -- (G) All medications administered by the hospice staff shall be accurately recorded in the patient's clinical record with the signature of the person administering the medication.
  ⟨.duty, "All medications administered by the hospice staff", .yes, .no, "be accurately recorded in the patient's clinical record with the signature of the person administering the medication", [], (.fact "be accurately recorded in the patient's clinical record with the signature of the person administering the medication"), .review, 38776⟩,
  -- (H) Hospice staff, patients/families and Primary Care Givers shall be made aware of the signs and symptoms, of the side effects of drug therapy.
  ⟨.duty, "Hospice staff, patients/families and Primary Care Givers", .yes, .no, "be made aware of the signs and symptoms, of the side effects of drug therapy", [], (.fact "be made aware of the signs and symptoms, of the side effects of drug therapy"), .review, 38777⟩,
  -- (I) Hospice staff shall have access to references for drug interaction and drug dosing.
  ⟨.duty, "Hospice staff", .yes, .no, "have access to references for drug interaction and drug dosing", [], (.fact "have access to references for drug interaction and drug dosing"), .review, 38778⟩
]
def art2617 : Article := ⟨2617,"105 CMR 141.207",art2617p0⟩

-- 105 CMR 141.208 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2618p0 : Array Rule := #[
  -- (A) The hospice shall establish written admission criteria and policies which shall include an assessment of the patient's/family's desire and need for hospice service, and any eligibility limitations of a patient who does not have a designated primary care giver.
  ⟨.duty, "The hospice", .yes, .no, "establish written admission criteria and policies which shall include an assessment of the patient's/family's desire and need for hospice service, and any eligibility limitations of a patient who does not have a designated primary care giver", [], (.fact "establish written admission criteria and policies which shall include an assessment of the patient's/family's desire and need for hospice service, and any eligibility limitations of a patient who does not have a designated primary care giver"), .review, 38779⟩,
  -- (B) Admission to a hospice shall be limited to patients
  ⟨.duty, "Admission to a hospice", .yes, .no, "be limited to patients", [], (.fact "be limited to patients"), .review, 38780⟩,
  -- (1) who are terminally ill with a limited life expectancy,
  ⟨.statement, "", .yes, .no, "(1) who are terminally ill with a limited life expectancy,", [], (.fact "(1) who are terminally ill with a limited life expectancy,"), .nonoperative, 38781⟩,
  -- (2) who are no longer receiving treatment for cure,
  ⟨.statement, "", .yes, .no, "(2) who are no longer receiving treatment for cure,", [], (.fact "(2) who are no longer receiving treatment for cure,"), .nonoperative, 38782⟩,
  -- (3) who along with the physician and family agree that palliative care is appropriate, and
  ⟨.statement, "", .yes, .no, "(3) who along with the physician and family agree that palliative care is appropriate, and", [], (.fact "(3) who along with the physician and family agree that palliative care is appropriate, and"), .nonoperative, 38783⟩,
  -- (4) who have elected to receive hospice care.
  ⟨.statement, "", .yes, .no, "(4) who have elected to receive hospice care.", [], (.fact "(4) who have elected to receive hospice care."), .nonoperative, 38784⟩,
  -- (C) Each hospice shall define in writing the term "limited life expectancy" in its admission policies.
  ⟨.duty, "Each hospice", .yes, .no, "define in writing the term \"limited life expectancy\" in its admission policies", [], (.fact "define in writing the term \"limited life expectancy\" in its admission policies"), .draft, 38785⟩,
  -- (D) The patient, or a representative of the patient's family unit if the patient is not able, must sign an informed consent agreement.
  ⟨.duty, "The patient, or a representative of the patient's family unit", (.fact "if the patient is not able"), .no, "sign an informed consent agreement", [], (.fact "sign an informed consent agreement"), .review, 38786⟩
]
def art2618 : Article := ⟨2618,"105 CMR 141.208",art2618p0⟩

-- 105 CMR 141.209 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2619p0 : Array Rule := #[
  -- (A) The hospice shall maintain in a centralized location at the hospice administrative office an accurate clinical record for every individual receiving care and services.
  ⟨.duty, "The hospice", .yes, .no, "maintain in a centralized location at the hospice administrative office an accurate clinical record for every individual receiving care and services", [], (.fact "maintain in a centralized location at the hospice administrative office an accurate clinical record for every individual receiving care and services"), .review, 38787⟩,
  -- When a hospice patient is admitted to a hospice inpatient facility, a copy of the patient's plan of care and sufficient relevant supporting documentation to ensure coordination of care shall be transmitted to the inpatient facility.
  ⟨.duty, "a copy of the patient's plan of care and sufficient relevant supporting documentation to ensure coordination of care", (.fact "When a hospice patient is admitted to a hospice inpatient facility"), .no, "be transmitted to the inpatient facility", [], (.fact "be transmitted to the inpatient facility"), .review, 38788⟩,
  -- When the patient is discharged from the hospice inpatient facility, a medical record and discharge summary shall be transmitted to the hospice administrative office to be included in the patient's clinical record.
  ⟨.duty, "a medical record and discharge summary", (.fact "When the patient is discharged from the hospice inpatient facility"), .no, "be transmitted to the hospice administrative office to be included in the patient's clinical record", [], (.fact "be transmitted to the hospice administrative office to be included in the patient's clinical record"), .review, 38789⟩,
  -- (B) The record shall be complete, promptly and accurately documented, readily accessible and systematically organized to facilitate retrieval.
  ⟨.duty, "The record", .yes, .no, "be complete, promptly and accurately documented, readily accessible and systematically organized to facilitate retrieval", [], (.fact "be complete, promptly and accurately documented, readily accessible and systematically organized to facilitate retrieval"), .review, 38790⟩,
  -- The refusal of services shall also be documented.
  ⟨.duty, "The refusal of services", .yes, .no, "also be documented", [], (.fact "also be documented"), .draft, 38791⟩,
  -- (C) Record entries shall be made and signed by the person providing the service for all services provided.
  ⟨.duty, "Record entries", .yes, .no, "be made and signed by the person providing the service for all services provided", [], (.fact "be made and signed by the person providing the service for all services provided"), .review, 38792⟩,
  -- (D) The record shall include documentation of all services whether furnished directly or under arrangements made by the hospice.
  ⟨.inclusion, "The record", .yes, .no, "documentation of all services whether furnished directly or under arrangements made by the hospice", [], (.fact "documentation of all services whether furnished directly or under arrangements made by the hospice"), .review, 38793⟩,
  -- (E) Each individual's record shall include:
  ⟨.duty, "Each individual's record", .yes, .no, "include (E) Each individual's record shall include:", [], (.fact "include (E) Each individual's record shall include:"), .review, 38794⟩,
  -- (1) the initial and subsequent assessments;
  ⟨.statement, "", .yes, .no, "(1) the initial and subsequent assessments;", [], (.fact "(1) the initial and subsequent assessments;"), .nonoperative, 38795⟩,
  -- (2) the plan of care; (3) identification data;
  ⟨.statement, "", .yes, .no, "(2) the plan of care; (3) identification data;", [], (.fact "(2) the plan of care; (3) identification data;"), .nonoperative, 38796⟩,
  -- (4) consent forms; (5) pertinent medical history;
  ⟨.statement, "", .yes, .no, "(4) consent forms; (5) pertinent medical history;", [], (.fact "(4) consent forms; (5) pertinent medical history;"), .nonoperative, 38797⟩,
  -- (6) complete documentation of all services and events (including evaluations, treatments, progress notes etc.);
  ⟨.statement, "", .yes, .no, "(6) complete documentation of all services and events (including evaluations, treatments, progress notes etc.);", [], (.fact "(6) complete documentation of all services and events (including evaluations, treatments, progress notes etc.);"), .nonoperative, 38798⟩,
  -- (7) primary care providers’ orders;
  ⟨.statement, "", .yes, .no, "(7) primary care providers’ orders;", [], (.fact "(7) primary care providers’ orders;"), .nonoperative, 38799⟩,
  -- (8) medication records; (9) discharge/transfer records;
  ⟨.statement, "", .yes, .no, "(8) medication records; (9) discharge/transfer records;", [], (.fact "(8) medication records; (9) discharge/transfer records;"), .nonoperative, 38800⟩,
  -- (10) all pertinent diagnoses; (11) the patient's prognosis;
  ⟨.statement, "", .yes, .no, "(10) all pertinent diagnoses; (11) the patient's prognosis;", [], (.fact "(10) all pertinent diagnoses; (11) the patient's prognosis;"), .nonoperative, 38801⟩,
  -- (12) designation of the attending physician or medical team;
  ⟨.statement, "", .yes, .no, "(12) designation of the attending physician or medical team;", [], (.fact "(12) designation of the attending physician or medical team;"), .nonoperative, 38802⟩,
  -- (13) a bereavement assessment and plan for intervention, if any;
  ⟨.statement, "", .yes, .no, "(13) a bereavement assessment and plan for intervention, if any;", [], (.fact "(13) a bereavement assessment and plan for intervention, if any;"), .nonoperative, 38803⟩,
  -- and (14) instructions to the family concerning care if patient is discharged.
  ⟨.statement, "", .yes, .no, "and (14) instructions to the family concerning care if patient is discharged.", [], (.fact "and (14) instructions to the family concerning care if patient is discharged."), .nonoperative, 38804⟩,
  -- (F) The hospice shall safeguard the clinical records against loss, destruction and unauthorized use.
  ⟨.duty, "The hospice", .yes, .no, "safeguard the clinical records against loss, destruction and unauthorized use", [], (.fact "safeguard the clinical records against loss, destruction and unauthorized use"), .review, 38805⟩,
  -- (G) All records shall be maintained for a period of seven years after death or discharge.
  ⟨.duty, "All records", .yes, .no, "be maintained for a period of seven years after death or discharge", [], (.fact "be maintained for a period of seven years after death or discharge"), .review, 38806⟩,
  -- (H) Each hospice shall establish policies and procedures to govern the use, removal and, permanent disposition of records and determine the conditions of release of information in accordance with maintaining confidentiality.
  ⟨.duty, "Each hospice", .yes, .no, "establish policies and procedures to govern the use, removal and, permanent disposition of records and determine the conditions of release of information in accordance with maintaining confidentiality", [], (.fact "establish policies and procedures to govern the use, removal and, permanent disposition of records and determine the conditions of release of information in accordance with maintaining confidentiality"), .review, 38807⟩
]
def art2619 : Article := ⟨2619,"105 CMR 141.209",art2619p0⟩

-- 105 CMR 141.210 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2620p0 : Array Rule := #[
  -- (A) The hospice shall develop and implement, through an interdisciplinary committee, an ongoing quality assurance program.
  ⟨.duty, "The hospice", .yes, .no, "develop and implement, through an interdisciplinary committee, an ongoing quality assurance program", [], (.fact "develop and implement, through an interdisciplinary committee, an ongoing quality assurance program"), .review, 38808⟩,
  -- One member of the committee shall be designated to be responsible for coordinating quality assurance.
  ⟨.duty, "One member of the committee", .yes, .no, "be designated to be responsible for coordinating quality assurance", [], (.fact "be designated to be responsible for coordinating quality assurance"), .review, 38809⟩,
  -- (B) The quality assurance program shall include an evaluation of all services, including any services provided to patients under contractual arrangements.
  ⟨.inclusion, "The quality assurance program", .yes, .no, "an evaluation of all services, including any services provided to patients under contractual arrangements", [], (.fact "an evaluation of all services, including any services provided to patients under contractual arrangements"), .draft, 38810⟩,
  -- The hospice shall offer contracted hospice providers the opportunity to participate in the quality assurance program.
  ⟨.duty, "The hospice", .yes, .no, "offer contracted hospice providers the opportunity to participate in the quality assurance program", [], (.fact "offer contracted hospice providers the opportunity to participate in the quality assurance program"), .draft, 38811⟩,
  -- (C) Each hospice shall establish a written quality assurance plan for review of services delivered.
  ⟨.duty, "Each hospice", .yes, .no, "establish a written quality assurance plan for review of services delivered", [], (.fact "establish a written quality assurance plan for review of services delivered"), .draft, 38812⟩,
  -- The plan shall include: (1) A procedure for evaluating care provided on individual cases.
  ⟨.inclusion, "The plan", .yes, .no, "(1) A procedure for evaluating care provided on individual cases", [], (.fact "(1) A procedure for evaluating care provided on individual cases"), .review, 38813⟩,
  -- At least quarterly, members of professional disciplines representing at least the scope of the hospice program shall review a 10% sample of both active and inactive clinical records of care delivered to hospice patients and families.
  ⟨.duty, "members of professional disciplines representing at least the scope of the hospice program", (.fact "At least quarterly"), .no, "review a 10% sample of both active and inactive clinical records of care delivered to hospice patients and families", [], (.fact "review a 10% sample of both active and inactive clinical records of care delivered to hospice patients and families"), .review, 38814⟩,
  -- A written summary shall be prepared for each individual review commenting on the amount and kind of care delivered and including statements addressing any unmet needs.
  ⟨.duty, "A written summary", .yes, .no, "be prepared for each individual review commenting on the amount and kind of care delivered and including statements addressing any unmet needs", [], (.fact "be prepared for each individual review commenting on the amount and kind of care delivered and including statements addressing any unmet needs"), .review, 38815⟩,
  -- (2) A process for program evaluation and the identification of problems.
  ⟨.statement, "", .yes, .no, "(2) A process for program evaluation and the identification of problems.", [], (.fact "(2) A process for program evaluation and the identification of problems."), .nonoperative, 38816⟩,
  -- At least quarterly, all summaries of individual reviews shall be reviewed by the person responsible for coordinating quality assurance.
  ⟨.duty, "all summaries of individual reviews", (.fact "At least quarterly"), .no, "be reviewed by the person responsible for coordinating quality assurance", [], (.fact "be reviewed by the person responsible for coordinating quality assurance"), .review, 38817⟩,
  -- A written report will be prepared addressing any identified problems with care, treatment, services, availability of services, and methods of care delivery.
  ⟨.procedure, "A written report", .yes, .no, "be prepared addressing any identified problems with care, treatment, services, availability of services, and methods of care delivery", [], (.fact "be prepared addressing any identified problems with care, treatment, services, availability of services, and methods of care delivery"), .review, 38818⟩,
  -- (3) A system to report to the governing body the findings and recommendations for improving the quality of care delivered.
  ⟨.statement, "", .yes, .no, "(3) A system to report to the governing body the findings and recommendations for improving the quality of care delivered.", [], (.fact "(3) A system to report to the governing body the findings and recommendations for improving the quality of care delivered."), .nonoperative, 38819⟩,
  -- The quality assurance reports shall be submitted to the hospice administrator and governing body.
  ⟨.duty, "The quality assurance reports", .yes, .no, "be submitted to the hospice administrator and governing body", [], (.fact "be submitted to the hospice administrator and governing body"), .review, 38820⟩,
  -- There shall be evidence in the governing body's meeting minutes that the reports have been reviewed by the governing body at least annually.
  ⟨.duty, "There", .yes, .no, "be evidence in the governing body's meeting minutes that the reports have been reviewed by the governing body at least annually", [], (.fact "be evidence in the governing body's meeting minutes that the reports have been reviewed by the governing body at least annually"), .review, 38821⟩
]
def art2620 : Article := ⟨2620,"105 CMR 141.210",art2620p0⟩

-- 105 CMR 141.211 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2621p0 : Array Rule := #[
  -- (A) Each hospice shall establish and maintain records and data in such a manner as to make uniform a system of periodic reporting.
  ⟨.duty, "Each hospice", .yes, .no, "establish and maintain records and data in such a manner as to make uniform a system of periodic reporting", [], (.fact "establish and maintain records and data in such a manner as to make uniform a system of periodic reporting"), .review, 38822⟩,
  -- The manner in which the requirements of 105 CMR 141.000 shall be met as may be prescribed from time to time in directives developed by the Department.
  ⟨.duty, "The manner in", (.fact "which the requirements of 105 CMR 141.000"), .no, "be met as may be prescribed from time to time in directives developed by the Department", [], (.fact "be met as may be prescribed from time to time in directives developed by the Department"), .review, 38823⟩,
  -- (B) Each hospice shall maintain statistical data pertaining to its operation and services including demographic and service utilization data.
  ⟨.duty, "Each hospice", .yes, .no, "maintain statistical data pertaining to its operation and services including demographic and service utilization data", [], (.fact "maintain statistical data pertaining to its operation and services including demographic and service utilization data"), .review, 38824⟩,
  -- Such reports and data shall be made available to the Department upon request.
  ⟨.duty, "Such reports and data", (.fact "upon request"), .no, "be made available to the Department", [], (.fact "be made available to the Department"), .review, 38825⟩
]
def art2621 : Article := ⟨2621,"105 CMR 141.211",art2621p0⟩

-- 105 CMR 141.212 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2622p0 : Array Rule := #[
  -- (A) A hospice may contract with other health care providers for the provision of all required services.
  ⟨.permission, "A hospice", .yes, .no, "contract with other health care providers for the provision of all required services", [], (.fact "contract with other health care providers for the provision of all required services"), .draft, 38826⟩,
  -- (B) All contracted services shall meet the applicable provisions of 105 CMR 141.000.
  ⟨.duty, "All contracted services", .yes, .no, "meet the applicable provisions of 105 CMR 141.000", [], (.fact "meet the applicable provisions of 105 CMR 141.000"), .review, 38827⟩,
  -- (C) The hospice program shall assure continuity of patient/family care in home, outpatient and inpatient settings.
  ⟨.duty, "The hospice program", .yes, .no, "assure continuity of patient/family care in home, outpatient and inpatient settings", [], (.fact "assure continuity of patient/family care in home, outpatient and inpatient settings"), .review, 38828⟩,
  -- (D) The hospice program shall retain professional management responsibility for contracted services and ensure they are furnished in a safe and effective manner by qualified personnel in accordance with the patient’s plan of care.
  ⟨.duty, "The hospice program", .yes, .no, "retain professional management responsibility for contracted services and ensure they are furnished in a safe and effective manner by qualified personnel in accordance with the patient’s plan of care", [], (.fact "retain professional management responsibility for contracted services and ensure they are furnished in a safe and effective manner by qualified personnel in accordance with the patient’s plan of care"), .review, 38829⟩,
  -- (E) When services are not provided directly by a hospice a written agreement shall define the scope of contracted services and the manner of maintaining continuity of care between contracted services and those services provided directly by the hospice.
  ⟨.duty, "", (.fact "When services are not provided directly by a hospice a written agreement"), .no, "define the scope of contracted services and the manner of maintaining continuity of care between contracted services and those services provided directly by the hospice", [], (.fact "define the scope of contracted services and the manner of maintaining continuity of care between contracted services and those services provided directly by the hospice"), .review, 38830⟩,
  -- The agreement shall at a minimum specify the following:
  ⟨.duty, "The agreement", .yes, .no, "at a minimum specify the following", [], (.fact "at a minimum specify the following"), .review, 38831⟩,
  -- (1) the services to be provided; (2) the duties and responsibilities of each of the contracting parties for the coordination and supervision of care, including delineation of the role(s) of the hospice and contractor in the admission process, patient/family assessment and the interdisciplinary group care conferences;
  ⟨.statement, "", .yes, .no, "(1) the services to be provided; (2) the duties and responsibilities of each of the contracting parties for the coordination and supervision of care, including delineation of the role(s) of the hospice and contractor in the admission process, patient/family assessment and the interdisciplinary group care conferences;", [], (.fact "(1) the services to be provided; (2) the duties and responsibilities of each of the contracting parties for the coordination and supervision of care, including delineation of the role(s) of the hospice and contractor in the admission process, patient/family assessment and the interdisciplinary group care conferences;"), .nonoperative, 38832⟩,
  -- (3) the stipulation that the hospice is responsible for all hospice services whether or not the services are furnished under contract and may only be provided with the express authorization of the hospice;
  ⟨.permission, "the stipulation", (.fact "that the hospice is responsible for all hospice services whether or not the services are furnished under contract and"), .no, "only be provided with the express authorization of the hospice", [], (.fact "only be provided with the express authorization of the hospice"), .review, 38833⟩,
  -- (4) the financial and reimbursement arrangements, including any arrangements for donated services;
  ⟨.statement, "", .yes, .no, "(4) the financial and reimbursement arrangements, including any arrangements for donated services;", [], (.fact "(4) the financial and reimbursement arrangements, including any arrangements for donated services;"), .nonoperative, 38834⟩,
  -- (5) the manner in which contract services shall be coordinated, supervised, and evaluated by the hospice program;
  ⟨.duty, "the manner in", (.fact "which contract services"), .no, "be coordinated, supervised, and evaluated by the hospice program", [], (.fact "be coordinated, supervised, and evaluated by the hospice program"), .review, 38835⟩,
  -- (6) requirements for documenting that services are furnished in accordance with the agreement;
  ⟨.statement, "", .yes, .no, "(6) requirements for documenting that services are furnished in accordance with the agreement;", [], (.fact "(6) requirements for documenting that services are furnished in accordance with the agreement;"), .nonoperative, 38836⟩,
  -- and (7) qualifications of the personnel providing the services.
  ⟨.statement, "", .yes, .no, "and (7) qualifications of the personnel providing the services.", [], (.fact "and (7) qualifications of the personnel providing the services."), .nonoperative, 38837⟩,
  -- (F) Contracts shall be dated and signed by an authorized agent of the hospice and the contracting agency.
  ⟨.duty, "Contracts", .yes, .no, "be dated and signed by an authorized agent of the hospice and the contracting agency", [], (.fact "be dated and signed by an authorized agent of the hospice and the contracting agency"), .review, 38838⟩,
  -- (G) All contracts shall be reviewed and/or revised by the hospice on an annual basis.
  ⟨.duty, "All contracts", .yes, .no, "be reviewed and/or revised by the hospice on an annual basis", [], (.fact "be reviewed and/or revised by the hospice on an annual basis"), .review, 38839⟩,
  -- (H) The quality of the contracted services shall be regularly evaluated by the hospice as specified in 105 CMR 141.210.
  ⟨.duty, "The quality of the contracted services", .yes, .no, "be regularly evaluated by the hospice as specified in 105 CMR 141.210", [], (.fact "be regularly evaluated by the hospice as specified in 105 CMR 141.210"), .review, 38840⟩
]
def art2622 : Article := ⟨2622,"105 CMR 141.212",art2622p0⟩

-- 105 CMR 141.220 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2623p0 : Array Rule := #[
  -- In the case of new construction of a hospice inpatient facility, or in the case of alterations or additions to an existing hospice inpatient facility, the hospice must submit preliminary architectural plans and final architectural plans and specifications to the Department for written approval prior to beginning new construction or alterations or additions.
  ⟨.duty, "or in the case of alterations or additions to an existing hospice inpatient facility, the hospice", (.fact "In the case of new construction of a hospice inpatient facility"), .no, "submit preliminary architectural plans and final architectural plans and specifications to the Department for written approval prior to beginning new construction or alterations or additions", [], (.fact "submit preliminary architectural plans and final architectural plans and specifications to the Department for written approval prior to beginning new construction or alterations or additions"), .review, 38841⟩,
  -- The Department shall establish standards for review and approval of plans as administrative guidelines, based on guidelines for design and construction of health care facilities of the Facility Guidelines Institute.
  ⟨.duty, "The Department", .yes, .no, "establish standards for review and approval of plans as administrative guidelines, based on guidelines for design and construction of health care facilities of the Facility Guidelines Institute", [], (.fact "establish standards for review and approval of plans as administrative guidelines, based on guidelines for design and construction of health care facilities of the Facility Guidelines Institute"), .review, 38842⟩
]
def art2623 : Article := ⟨2623,"105 CMR 141.220",art2623p0⟩

-- 105 CMR 141.230 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2624p0 : Array Rule := #[
  -- (A) Policies and Procedures. An applicant for the approval of a hospice inpatient facility shall develop, through an interdisciplinary team, and adopt written policies and procedures to ensure the safe and effective operation of the facility to meet the needs of its patients prior to submitting an application for approval.
  ⟨.duty, "Policies and Procedures. An applicant for the approval of a hospice inpatient facility", .yes, .no, "develop, through an interdisciplinary team, and adopt written policies and procedures to ensure the safe and effective operation of the facility to meet the needs of its patients prior to submitting an application for approval", [], (.fact "develop, through an interdisciplinary team, and adopt written policies and procedures to ensure the safe and effective operation of the facility to meet the needs of its patients prior to submitting an application for approval"), .review, 38843⟩,
  -- A licensed hospice shall implement, and review and revise through an interdisciplinary team as needed but not less than once a year, its written policies and procedures to operate a hospice inpatient facility or provide residential hospice services in a safe, effective manner that meets the needs of its patients.
  ⟨.duty, "A licensed hospice", .yes, .no, "implement, and review and revise through an interdisciplinary team as needed but not less than once a year, its written policies and procedures to operate a hospice inpatient facility or provide residential hospice services in a safe, effective manner that meets the needs of its patients", [], (.fact "implement, and review and revise through an interdisciplinary team as needed but not less than once a year, its written policies and procedures to operate a hospice inpatient facility or provide residential hospice services in a safe, effective manner that meets the needs of its patients"), .review, 38844⟩,
  -- A hospice shall ensure that all staff, including temporary staff and volunteers, are trained and determined to be competent as needed for their duties on the policies and procedures developed by the facility.
  ⟨.duty, "A hospice", .yes, .no, "ensure that all staff, including temporary staff and volunteers, are trained and determined to be competent as needed for their duties on the policies and procedures developed by the facility", [], (.fact "ensure that all staff, including temporary staff and volunteers, are trained and determined to be competent as needed for their duties on the policies and procedures developed by the facility"), .review, 38845⟩,
  -- (B) Environment. A hospice operating a hospice inpatient facility or providing residential hospice services shall ensure that all patient areas are properly maintained, free from hazards, and meet the needs of its patients;
  ⟨.duty, "Environment. A hospice operating a hospice inpatient facility or providing residential hospice services", .yes, .no, "ensure that all patient areas are properly maintained, free from hazards, and meet the needs of its patients", [], (.fact "ensure that all patient areas are properly maintained, free from hazards, and meet the needs of its patients"), .review, 38846⟩,
  -- and that temperatures are maintained within a comfortable range for patients.
  ⟨.statement, "", .yes, .no, "and that temperatures are maintained within a comfortable range for patients.", [], (.fact "and that temperatures are maintained within a comfortable range for patients."), .nonoperative, 38847⟩,
  -- A hospice inpatient facility or a location in which residential hospice services are provided shall comply with all local and state building codes.
  ⟨.duty, "A hospice inpatient facility or a location in", (.fact "which residential hospice services are provided"), .no, "comply with all local and state building codes", [], (.fact "comply with all local and state building codes"), .review, 38848⟩,
  -- (C) Equipment. A hospice operating a hospice inpatient facility or providing residential hospice services shall ensure that appropriate and necessary equipment is available at all times, and properly maintained to meet the needs of its patients, including patients with disabilities and pediatric patients.
  ⟨.duty, "Equipment. A hospice operating a hospice inpatient facility or providing residential hospice services", .yes, .no, "ensure that appropriate and necessary equipment is available at all times, and properly maintained to meet the needs of its patients, including patients with disabilities and pediatric patients", [], (.fact "ensure that appropriate and necessary equipment is available at all times, and properly maintained to meet the needs of its patients, including patients with disabilities and pediatric patients"), .review, 38849⟩,
  -- (D) Meals and Nourishment. A hospice operating a hospice inpatient facility or providing residential hospice services shall ensure that meals and nourishments are provided appropriate to the needs of patients;
  ⟨.duty, "Meals and Nourishment. A hospice operating a hospice inpatient facility or providing residential hospice services", .yes, .no, "ensure that meals and nourishments are provided appropriate to the needs of patients", [], (.fact "ensure that meals and nourishments are provided appropriate to the needs of patients"), .review, 38850⟩,
  -- and obtained only from sources approved or considered satisfactory by federal, state or local authorities, and store, prepare, distribute and serve food under sanitary conditions.
  ⟨.statement, "", .yes, .no, "and obtained only from sources approved or considered satisfactory by federal, state or local authorities, and store, prepare, distribute and serve food under sanitary conditions.", [], (.fact "and obtained only from sources approved or considered satisfactory by federal, state or local authorities, and store, prepare, distribute and serve food under sanitary conditions."), .nonoperative, 38851⟩,
  -- (E) Linen and Laundry. A hospice operating a hospice inpatient facility or providing residential hospice services shall ensure that sufficient linen is available at all times, and that linen and personal laundry is handled, washed and stored in a sanitary manner.
  ⟨.duty, "Linen and Laundry. A hospice operating a hospice inpatient facility or providing residential hospice services", .yes, .no, "ensure that sufficient linen is available at all times, and that linen and personal laundry is handled, washed and stored in a sanitary manner", [], (.fact "ensure that sufficient linen is available at all times, and that linen and personal laundry is handled, washed and stored in a sanitary manner"), .review, 38852⟩,
  -- (F) Staffing. A hospice operating a hospice inpatient facility or providing residential hospice services shall ensure that sufficient qualified and trained staff are available at all times to meet the needs of its patients.
  ⟨.duty, "Staffing. A hospice operating a hospice inpatient facility or providing residential hospice services", .yes, .no, "ensure that sufficient qualified and trained staff are available at all times to meet the needs of its patients", [], (.fact "ensure that sufficient qualified and trained staff are available at all times to meet the needs of its patients"), .review, 38853⟩
]
def art2624 : Article := ⟨2624,"105 CMR 141.230",art2624p0⟩

-- 105 CMR 141.300 https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
def art2625p0 : Array Rule := #[
  -- The provisions of 105 CMR 141.000 are severable.
  ⟨.construction, "The provisions of 105 CMR 141.000", .yes, .no, "The provisions of 105 CMR 141.000 are severable.", [], (.fact "The provisions of 105 CMR 141.000 are severable."), .review, 38854⟩,
  -- If any provision herein is declared unconstitutional or invalid by a court of competent jurisdiction, the validity of the remaining portions shall not be so affected.
  ⟨.ban, "the validity of the remaining portions", (.fact "If any provision herein is declared unconstitutional or invalid by a court of competent jurisdiction"), .no, "be so affected", [], (.fact "be so affected"), .review, 38855⟩,
  -- REGULATORY AUTHORITY 105 CMR 141.00: M.G.L. c. 111, §§ 3 and 57D.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 105 CMR 141.00: M.G.L. c. 111, §§ 3 and 57D.", [], (.fact "REGULATORY AUTHORITY 105 CMR 141.00: M.G.L. c. 111, §§ 3 and 57D."), .nonoperative, 38856⟩,
  -- (PAGES 687 THROUGH 694 ARE RESERVED FOR FUTURE USE.)
  ⟨.statement, "", .yes, .no, "(PAGES 687 THROUGH 694 ARE RESERVED FOR FUTURE USE.)", [], (.fact "(PAGES 687 THROUGH 694 ARE RESERVED FOR FUTURE USE.)"), .nonoperative, 38857⟩
]
def art2625 : Article := ⟨2625,"105 CMR 141.300",art2625p0⟩

-- 105 CMR 143.001 https://www.mass.gov/regulations/105-CMR-14300-standards-governing-cardiac-rehabilitation-treatment
def art2626p0 : Array Rule := #[
  -- St. 1985, c. 628 requires certain health insurance plans to provide benefits for the expense of cardiac rehabilitation treatment.
  ⟨.statement, "", .yes, .no, "St. 1985, c. 628 requires certain health insurance plans to provide benefits for the expense of cardiac rehabilitation treatment.", [], (.fact "St. 1985, c. 628 requires certain health insurance plans to provide benefits for the expense of cardiac rehabilitation treatment."), .nonoperative, 38858⟩,
  -- St. 1985, c. 628 also provides that, in order to be included in such mandatory coverage, cardiac rehabilitation treatment must meet standards promulgated by the Commissioner of Public Health.
  ⟨.duty, "St. 1985, c. 628 also provides", (.fact "that, in order to be included in such mandatory coverage, cardiac rehabilitation treatment"), .no, "meet standards promulgated by the Commissioner of Public Health", [], (.fact "meet standards promulgated by the Commissioner of Public Health"), .review, 38859⟩,
  -- The purpose of105 CMR 143.000 is to set forth the standards which cardiac rehabilitation treatment must meet under St. 1985, c. 628.
  ⟨.duty, "The purpose of105 CMR 143.000 is to set forth the standards", (.fact "which cardiac rehabilitation treatment"), .no, "meet under St. 1985, c. 628", [], (.fact "meet under St. 1985, c. 628"), .review, 38860⟩,
  -- The standards are intended to prescribe the basic programcomponents for cardiac rehabilitation, including the baseline characteristics of candidates for cardiac rehabilitation.
  ⟨.statement, "", .yes, .no, "The standards are intended to prescribe the basic programcomponents for cardiac rehabilitation, including the baseline characteristics of candidates for cardiac rehabilitation.", [], (.fact "The standards are intended to prescribe the basic programcomponents for cardiac rehabilitation, including the baseline characteristics of candidates for cardiac rehabilitation."), .nonoperative, 38861⟩,
  -- They do not prescribe a set course of treatment to individual patients nor do they define the medical necessity of the treatment for individual patients.
  ⟨.statement, "", .yes, .no, "They do not prescribe a set course of treatment to individual patients nor do they define the medical necessity of the treatment for individual patients.", [], (.fact "They do not prescribe a set course of treatment to individual patients nor do they define the medical necessity of the treatment for individual patients."), .nonoperative, 38862⟩,
  -- Those aspects of cardiac rehabilitation are properly in the realm of the patient's physician and the program's professional staff, as well as any additional standards which third party payors may set.
  ⟨.permission, "Those aspects of cardiac rehabilitation are properly in the realm of the patient's physician and the program's professional staff, as well as any additional standards", (.fact "which third party payors"), .no, "set", [], (.fact "set"), .review, 38863⟩
]
def art2626 : Article := ⟨2626,"105 CMR 143.001",art2626p0⟩

-- 105 CMR 143.002 https://www.mass.gov/regulations/105-CMR-14300-standards-governing-cardiac-rehabilitation-treatment
def art2627p0 : Array Rule := #[
  -- 105 CMR 143.000 is adopted under the authority of St. 1985, c. 628.
  ⟨.statement, "", .yes, .no, "105 CMR 143.000 is adopted under the authority of St. 1985, c. 628.", [], (.fact "105 CMR 143.000 is adopted under the authority of St. 1985, c. 628."), .nonoperative, 38864⟩
]
def art2627 : Article := ⟨2627,"105 CMR 143.002",art2627p0⟩

-- 105 CMR 143.003 https://www.mass.gov/regulations/105-CMR-14300-standards-governing-cardiac-rehabilitation-treatment
def art2628p0 : Array Rule := #[
  -- 105 CMR 143.000 shall be known and may be cited as 105 CMR 143.000: Standards Governing Cardiac Rehabilitation Treatment.
  ⟨.construction, "105 CMR 143.000", .yes, .no, "be known and may be cited as 105 CMR 143.000: Standards Governing Cardiac Rehabilitation Treatment", [], (.fact "be known and may be cited as 105 CMR 143.000: Standards Governing Cardiac Rehabilitation Treatment"), .review, 38865⟩
]
def art2628 : Article := ⟨2628,"105 CMR 143.003",art2628p0⟩

-- 105 CMR 143.004 https://www.mass.gov/regulations/105-CMR-14300-standards-governing-cardiac-rehabilitation-treatment
def art2629p0 : Array Rule := #[
  -- Physician shall mean a doctor of medicine or doctor of osteopathy who is registered to practice medicine in Massachusetts pursuant to M.G.L. c. 112, § 2.
  ⟨.definition, "Physician", .yes, .no, "a doctor of medicine or doctor of osteopathy who is registered to practice medicine in Massachusetts pursuant to M.G.L. c. 112, § 2", [], (.fact "a doctor of medicine or doctor of osteopathy who is registered to practice medicine in Massachusetts pursuant to M.G.L. c. 112, § 2"), .review, 38866⟩,
  -- Registered Nurse shall mean an individual registered under M.G.L. c. 112, § 74.
  ⟨.definition, "Registered Nurse", .yes, .no, "an individual registered under M.G.L. c. 112, § 74", [], (.fact "an individual registered under M.G.L. c. 112, § 74"), .draft, 38867⟩
]
def art2629 : Article := ⟨2629,"105 CMR 143.004",art2629p0⟩

-- 105 CMR 143.005 https://www.mass.gov/regulations/105-CMR-14300-standards-governing-cardiac-rehabilitation-treatment
def art2630p0 : Array Rule := #[
  -- For the purposes of St. 1985, c. 628, cardiac rehabilitation treatment must be provided by a "cardiac rehabilitationprogram"whichmeets the requirements set forth hereafter in 105 CMR 143.000.
  ⟨.duty, "For the purposes of St. 1985, c. 628, cardiac rehabilitation treatment", .yes, .no, "be provided by a \"cardiac rehabilitationprogram\"whichmeets the requirements set forth hereafter in 105 CMR 143.000", [], (.fact "be provided by a \"cardiac rehabilitationprogram\"whichmeets the requirements set forth hereafter in 105 CMR 143.000"), .review, 38868⟩,
  -- A "cardiac rehabilitation program" or "CRP" shall mean the Phase II and Phase III program components of a multiphasic program of medically necessary treatment that is designed to restore and maintain the individual with documented cardiovascular disease to optimal physiological and psychosocial health.
  ⟨.definition, "A \"cardiac rehabilitation program\" or \"CRP\"", .yes, .no, "the Phase II and Phase III program components of a multiphasic program of medically necessary treatment that is designed to restore and maintain the individual with documented cardiovascular disease to optimal physiological and psychosocial health", [], (.fact "the Phase II and Phase III program components of a multiphasic program of medically necessary treatment that is designed to restore and maintain the individual with documented cardiovascular disease to optimal physiological and psychosocial health"), .review, 38869⟩,
  -- Cardiac rehabilitation treatment shall be initiated within 26 weeks after the diagnosis of or an event related to cardiovascular disease.
  ⟨.duty, "Cardiac rehabilitation treatment", .yes, .no, "be initiated within 26 weeks after the diagnosis of or an event related to cardiovascular disease", [⟨"within 26 weeks",.le,26,1,"week"⟩], (.fact "be initiated within 26 weeks after the diagnosis of or an event related to cardiovascular disease"), .review, 38870⟩,
  -- For the purposes of this section, event related to cardiovascular disease shall at a minimum include angioplasty, cardiovascular surgery and myocardial infarction.
  ⟨.duty, "For the purposes of this section, event related to cardiovascular disease", .yes, .no, "at a minimum include angioplasty, cardiovascular surgery and myocardial infarction", [], (.fact "at a minimum include angioplasty, cardiovascular surgery and myocardial infarction"), .review, 38871⟩,
  -- Phase II shall mean the outpatient convalescent phase of a multiphasic cardiac rehabilitation program that begins subsequent to hospital discharge and usually extends for three to 12 weeks.
  ⟨.definition, "Phase II", .yes, .no, "the outpatient convalescent phase of a multiphasic cardiac rehabilitation program that begins subsequent to hospital discharge and usually extends for three to 12 weeks", [], (.fact "the outpatient convalescent phase of a multiphasic cardiac rehabilitation program that begins subsequent to hospital discharge and usually extends for three to 12 weeks"), .review, 38872⟩,
  -- Phase III shall mean the outpatient phase of a multiphasic cardiac rehabilitation program that addresses multiple risk reduction, adjustment to illness and therapeutic exercise, follows the convalescent phase and usually extends for a period of 12 to 26 weeks.
  ⟨.definition, "Phase III", .yes, .no, "the outpatient phase of a multiphasic cardiac rehabilitation program that addresses multiple risk reduction, adjustment to illness and therapeutic exercise, follows the convalescent phase and usually extends for a period of 12 to 26 weeks", [], (.fact "the outpatient phase of a multiphasic cardiac rehabilitation program that addresses multiple risk reduction, adjustment to illness and therapeutic exercise, follows the convalescent phase and usually extends for a period of 12 to 26 weeks"), .review, 38873⟩,
  -- For the purposes of105 CMR 143.000, "cardiac rehabilitation program" does not include Phase I (the in-patient phase of a multiphasic cardiac rehabilitation program beginning at the time of the cardiac event and continuing until the time of hospital discharge) and Phase IV, (that phase of a multiphasic cardiac rehabilitation program that begins followingcompletionofPhase III and is designed to maintain the patients' rehabilitated cardiovascular health).
  ⟨.exclusion, "For the purposes of105 CMR 143.000, \"cardiac rehabilitation program\"", .yes, .no, "Phase I (the in-patient phase of a multiphasic cardiac rehabilitation program beginning at the time of the cardiac event and continuing until the time of hospital discharge) and Phase IV, (that phase of a multiphasic cardiac rehabilitation program that begins followingcompletionofPhase III and is designed to maintain the patients' rehabilitated cardiovascular health)", [], (.fact "Phase I (the in-patient phase of a multiphasic cardiac rehabilitation program beginning at the time of the cardiac event and continuing until the time of hospital discharge) and Phase IV, (that phase of a multiphasic cardiac rehabilitation program that begins followingcompletionofPhase III and is designed to maintain the patients' rehabilitated cardiovascular health)"), .review, 38874⟩
]
def art2630 : Article := ⟨2630,"105 CMR 143.005",art2630p0⟩

-- 105 CMR 143.006 https://www.mass.gov/regulations/105-CMR-14300-standards-governing-cardiac-rehabilitation-treatment
def art2631p0 : Array Rule := #[
  -- (A) All individuals shall enter the cardiac rehabilitation program through a referral from a physician responsible for the individual's care.
  ⟨.duty, "All individuals", .yes, .no, "enter the cardiac rehabilitation program through a referral from a physician responsible for the individual's care", [], (.fact "enter the cardiac rehabilitation program through a referral from a physician responsible for the individual's care"), .draft, 38875⟩,
  -- (B) Participants in the cardiac rehabilitation program shall be post-operative cardiovascular surgery patients, or shall have documented coronary artery disease verified by a positive exercise tolerance test, thallium scan or coronary angiography, or shall have a documented myocardial infarction.
  ⟨.duty, "Participants in the cardiac rehabilitation program", .yes, .no, "be post-operative cardiovascular surgery patients, or shall have documented coronary artery disease verified by a positive exercise tolerance test, thallium scan or coronary angiography, or shall have a documented myocardial infarction", [], (.fact "be post-operative cardiovascular surgery patients, or shall have documented coronary artery disease verified by a positive exercise tolerance test, thallium scan or coronary angiography, or shall have a documented myocardial infarction"), .review, 38876⟩,
  -- (C) Each CRP shall develop written admission policies that clearly state admission criteria.
  ⟨.duty, "Each CRP", .yes, .no, "develop written admission policies that clearly state admission criteria", [], (.fact "develop written admission policies that clearly state admission criteria"), .draft, 38877⟩,
  -- Such policies shall specifically define contraindications to admission and shall be approved by the Medical Director.
  ⟨.duty, "Such policies", .yes, .no, "specifically define contraindications to admission and shall be approved by the Medical Director", [], (.both (.fact "specifically define contraindications to admission") (.fact "be approved by the Medical Director")), .review, 38878⟩,
  -- (D) Each CRP shalldevelopwritten policies that clearly specify the conditions which exclude a patient from engaging in the therapeutic exercise.
  ⟨.statement, "", .yes, .no, "(D) Each CRP shalldevelopwritten policies that clearly specify the conditions which exclude a patient from engaging in the therapeutic exercise.", [], (.fact "(D) Each CRP shalldevelopwritten policies that clearly specify the conditions which exclude a patient from engaging in the therapeutic exercise."), .nonoperative, 38879⟩,
  -- Such policies shall be approved by the Medical Director.
  ⟨.duty, "Such policies", .yes, .no, "be approved by the Medical Director", [], (.fact "be approved by the Medical Director"), .review, 38880⟩
]
def art2631 : Article := ⟨2631,"105 CMR 143.006",art2631p0⟩

-- 105 CMR 143.007 https://www.mass.gov/regulations/105-CMR-14300-standards-governing-cardiac-rehabilitation-treatment
def art2632p0 : Array Rule := #[
  -- (A) Each program shall maintain and have available current, complete, and accurate administrative records in a safe location.
  ⟨.duty, "Each program", .yes, .no, "maintain and have available current, complete, and accurate administrative records in a safe location", [], (.fact "maintain and have available current, complete, and accurate administrative records in a safe location"), .review, 38881⟩,
  -- (B) Administrative records shall include:
  ⟨.inclusion, "Administrative records", .yes, .no, "(B) Administrative records shall include:", [], (.fact "(B) Administrative records shall include:"), .review, 38882⟩,
  -- (1) Updated articles of organization and by-laws, partnership agreement or trust instrument. as appropriate.
  ⟨.statement, "", .yes, .no, "(1) Updated articles of organization and by-laws, partnership agreement or trust instrument. as appropriate.", [], (.fact "(1) Updated articles of organization and by-laws, partnership agreement or trust instrument. as appropriate."), .nonoperative, 38883⟩,
  -- The documents shall specify the organizational structure of the governing body and the methods of the selection of its members.
  ⟨.duty, "The documents", .yes, .no, "specify the organizational structure of the governing body and the methods of the selection of its members", [], (.fact "specify the organizational structure of the governing body and the methods of the selection of its members"), .review, 38884⟩,
  -- (2) Minutes of meetings of the governing body and of the members.
  ⟨.statement, "", .yes, .no, "(2) Minutes of meetings of the governing body and of the members.", [], (.fact "(2) Minutes of meetings of the governing body and of the members."), .nonoperative, 38885⟩,
  -- (3) An organizational chart for the entire organization.
  ⟨.statement, "", .yes, .no, "(3) An organizational chart for the entire organization.", [], (.fact "(3) An organizational chart for the entire organization."), .nonoperative, 38886⟩,
  -- (4) Written policies and procedures designed to safeguard the health and safety of patients and staff.
  ⟨.purpose, "Written policies and procedures", .yes, .no, "safeguard the health and safety of patients and staff", [], (.fact "safeguard the health and safety of patients and staff"), .review, 38887⟩,
  -- These policies and procedures shall be reviewed and updated annually.
  ⟨.duty, "These policies and procedures", .yes, .no, "be reviewed and updated annually", [], (.fact "be reviewed and updated annually"), .review, 38888⟩,
  -- At a minimum the policies shall address:
  ⟨.duty, "At a minimum the policies", .yes, .no, "address", [], (.fact "address"), .review, 38889⟩,
  -- (a) Selection of personnel and the qualifications for each position.
  ⟨.statement, "", .yes, .no, "(a) Selection of personnel and the qualifications for each position.", [], (.fact "(a) Selection of personnel and the qualifications for each position."), .nonoperative, 38890⟩,
  -- A job description for each position must be included in the administrative records.
  ⟨.duty, "A job description for each position", .yes, .no, "be included in the administrative records", [], (.fact "be included in the administrative records"), .review, 38891⟩,
  -- (b) Employee health policies that assure employees are free of communicable disease.
  ⟨.statement, "", .yes, .no, "(b) Employee health policies that assure employees are free of communicable disease.", [], (.fact "(b) Employee health policies that assure employees are free of communicable disease."), .nonoperative, 38892⟩,
  -- (c) Release of information to another facility, agency, or health care provider.
  ⟨.statement, "", .yes, .no, "(c) Release of information to another facility, agency, or health care provider.", [], (.fact "(c) Release of information to another facility, agency, or health care provider."), .nonoperative, 38893⟩,
  -- (d) Obtaining informed consent. (e) Services which the program provides.
  ⟨.statement, "", .yes, .no, "(d) Obtaining informed consent. (e) Services which the program provides.", [], (.fact "(d) Obtaining informed consent. (e) Services which the program provides."), .nonoperative, 38894⟩,
  -- (f) Smoking on the premises. Such policies shall assure the comfort of all patients including patients in waiting areas.
  ⟨.duty, "Smoking on the premises. Such policies", .yes, .no, "assure the comfort of all patients including patients in waiting areas", [], (.fact "assure the comfort of all patients including patients in waiting areas"), .review, 38895⟩,
  -- In the case of a program operated by a health care facility licensed by the Department, said program shall comply with any regulations concerning smoking that are applicable to such facility.
  ⟨.duty, "said program", (.fact "In the case of a program operated by a health care facility licensed by the Department"), .no, "comply with any regulations concerning smoking that are applicable to such facility", [], (.fact "comply with any regulations concerning smoking that are applicable to such facility"), .review, 38896⟩,
  -- (g) Informing patients of the admission criteria, services available. and third party coverage and personal charges.
  ⟨.statement, "", .yes, .no, "(g) Informing patients of the admission criteria, services available. and third party coverage and personal charges.", [], (.fact "(g) Informing patients of the admission criteria, services available. and third party coverage and personal charges."), .nonoperative, 38897⟩,
  -- (5) Personnel records for each employee, including evidence of any required license or registration number;
  ⟨.statement, "", .yes, .no, "(5) Personnel records for each employee, including evidence of any required license or registration number;", [], (.fact "(5) Personnel records for each employee, including evidence of any required license or registration number;"), .nonoperative, 38898⟩,
  -- documentation of any specialty certification, education and job experience.
  ⟨.statement, "", .yes, .no, "documentation of any specialty certification, education and job experience.", [], (.fact "documentation of any specialty certification, education and job experience."), .nonoperative, 38899⟩
]
def art2632 : Article := ⟨2632,"105 CMR 143.007",art2632p0⟩

-- 105 CMR 143.008 https://www.mass.gov/regulations/105-CMR-14300-standards-governing-cardiac-rehabilitation-treatment
def art2633p0 : Array Rule := #[
  -- (A) Each program shall have a written plan and procedure for the emergency transfer including the transport of patients.
  ⟨.duty, "Each program", .yes, .no, "have a written plan and procedure for the emergency transfer including the transport of patients", [], (.fact "have a written plan and procedure for the emergency transfer including the transport of patients"), .review, 38900⟩,
  -- (B) Whenever a program refers a patient to another facility, agency, or health care provider, with the written consent of the patient, it shall send a copy of relevant portions ofthe program's record on the patient to such facility, agency, or provider.
  ⟨.duty, "agency, or health care provider, with the written consent of the patient, it", (.fact "Whenever a program refers a patient to another facility"), .no, "send a copy of relevant portions ofthe program's record on the patient to such facility, agency, or provider", [], (.fact "send a copy of relevant portions ofthe program's record on the patient to such facility, agency, or provider"), .review, 38901⟩
]
def art2633 : Article := ⟨2633,"105 CMR 143.008",art2633p0⟩

-- 105 CMR 143.009 https://www.mass.gov/regulations/105-CMR-14300-standards-governing-cardiac-rehabilitation-treatment
def art2634p0 : Array Rule := #[
  -- (A) Staff Responsibilities and Qualifications.
  ⟨.statement, "", .yes, .no, "(A) Staff Responsibilities and Qualifications.", [], (.fact "(A) Staff Responsibilities and Qualifications."), .nonoperative, 38902⟩,
  -- (1) Medical Director. (a) Each program shall employ, or otherwise retain through a written agreement for services, a physician to serve as medical director.
  ⟨.duty, "Medical Director. (a) Each program", .yes, .no, "employ, or otherwise retain through a written agreement for services, a physician to serve as medical director", [], (.fact "employ, or otherwise retain through a written agreement for services, a physician to serve as medical director"), .review, 38903⟩,
  -- The medical director shall be responsible for establishing all medical protocols, policies and procedures, ensuring the achievement and maintenance of quality standards of medical care, foroverallpatient care including participation inpatient treatment planning meetings and for consultationwithprogrampersonneland referring physicians.
  ⟨.duty, "The medical director", .yes, .no, "be responsible for establishing all medical protocols, policies and procedures, ensuring the achievement and maintenance of quality standards of medical care, foroverallpatient care including participation inpatient treatment planning meetings and for consultationwithprogrampersonneland referring physicians", [], (.fact "be responsible for establishing all medical protocols, policies and procedures, ensuring the achievement and maintenance of quality standards of medical care, foroverallpatient care including participation inpatient treatment planning meetings and for consultationwithprogrampersonneland referring physicians"), .review, 38904⟩,
  -- (b) The medical director shall be a physician who is a board certified cardiologist or is board certified ininternalmedicineor family practice and shall have recent clinical experience in caring for cardiac patients and experience in exercise testing and cardiac rehabilitation.
  ⟨.construction, "The medical director", .yes, .no, "be a physician who is a board certified cardiologist or is board certified ininternalmedicineor family practice and shall have recent clinical experience in caring for cardiac patients and experience in exercise testing and cardiac rehabilitation", [], (.fact "be a physician who is a board certified cardiologist or is board certified ininternalmedicineor family practice and shall have recent clinical experience in caring for cardiac patients and experience in exercise testing and cardiac rehabilitation"), .review, 38905⟩,
  -- (c) The medical director shall be currently certified in advanced cardiac life support by the American Heart Association.
  ⟨.duty, "The medical director", .yes, .no, "be currently certified in advanced cardiac life support by the American Heart Association", [], (.fact "be currently certified in advanced cardiac life support by the American Heart Association"), .review, 38906⟩,
  -- (2) Registered Nurse. (a) Each program shall employ a registered nurse who shall collaborate with the Medical Director and Program Director in the operational and clinical aspects of the program.
  ⟨.duty, "Registered Nurse. (a) Each program", .yes, .no, "employ a registered nurse who shall collaborate with the Medical Director and Program Director in the operational and clinical aspects of the program", [], (.fact "employ a registered nurse who shall collaborate with the Medical Director and Program Director in the operational and clinical aspects of the program"), .review, 38907⟩,
  -- (b) Primary responsibilities of the registered nurse shall include, but not be limited to: functional assessment of patients, patient education, participationinestablishing and monitoring exercise therapy, EKG telemetry monitoring, provision of emergency care and maintenanceof, regular, ongoing communication with the patient's referring physician.
  ⟨.inclusion, "Primary responsibilities of the registered nurse", .yes, .no, "but not be limited to: functional assessment of patients, patient education, participationinestablishing and monitoring exercise therapy, EKG telemetry monitoring, provision of emergency care and maintenanceof, regular, ongoing communication with the patient's referring physician", [], (.fact "but not be limited to: functional assessment of patients, patient education, participationinestablishing and monitoring exercise therapy, EKG telemetry monitoring, provision of emergency care and maintenanceof, regular, ongoing communication with the patient's referring physician"), .review, 38908⟩,
  -- (c) The registered nurse shall hold a baccalaureate degree or higher in nursing.
  ⟨.duty, "The registered nurse", .yes, .no, "hold a baccalaureate degree or higher in nursing", [], (.fact "hold a baccalaureate degree or higher in nursing"), .review, 38909⟩,
  -- This nurse shall have experience in cardiac intensive care or other intensive care and in cardiac risk factor interventionand exercise prescription and exercise testing.
  ⟨.duty, "This nurse", .yes, .no, "have experience in cardiac intensive care or other intensive care and in cardiac risk factor interventionand exercise prescription and exercise testing", [], (.fact "have experience in cardiac intensive care or other intensive care and in cardiac risk factor interventionand exercise prescription and exercise testing"), .review, 38910⟩,
  -- He/she shall be currentlycertified in advanced cardiac life support by the American Heart Association.
  ⟨.duty, "He/she", .yes, .no, "be currentlycertified in advanced cardiac life support by the American Heart Association", [], (.fact "be currentlycertified in advanced cardiac life support by the American Heart Association"), .review, 38911⟩,
  -- The requirement for the baccalaureate degree shall be waived for any person functioning in a cardiac rehabilitation program on the effective date of these standards.
  ⟨.duty, "The requirement for the baccalaureate degree", .yes, .no, "be waived for any person functioning in a cardiac rehabilitation program on the effective date of these standards", [], (.fact "be waived for any person functioning in a cardiac rehabilitation program on the effective date of these standards"), .review, 38912⟩,
  -- (3) Program Director. (a) Eachprogramshalldesignate a programdirector who shall be responsible for the clinical services provided by the program, including the accurate implementation of medical policies and procedures with emphasis on close adherence to exercise prescription and maintenance of safety standards;
  ⟨.duty, "Program Director. (a) Eachprogramshalldesignate a programdirector", (.fact "who"), .no, "be responsible for the clinical services provided by the program, including the accurate implementation of medical policies and procedures with emphasis on close adherence to exercise prescription and maintenance of safety standards", [], (.fact "be responsible for the clinical services provided by the program, including the accurate implementation of medical policies and procedures with emphasis on close adherence to exercise prescription and maintenance of safety standards"), .review, 38913⟩,
  -- who supervises the staff and directs all facets of the program, coordinates patient care and who is responsible for the administration aspects of the program.
  ⟨.statement, "", .yes, .no, "who supervises the staff and directs all facets of the program, coordinates patient care and who is responsible for the administration aspects of the program.", [], (.fact "who supervises the staff and directs all facets of the program, coordinates patient care and who is responsible for the administration aspects of the program."), .nonoperative, 38914⟩,
  -- (b) The programdirector shall either be a physician meeting the qualifications of the Medical Director as prescribed above or a registered nurse meeting the qualifications of the Registered Nurse as prescribed above except that such nurse shall hold a baccalaureate or higher degree in nursing, or an individual who hold a baccalaureate or higher degree in an allied health field.
  ⟨.duty, "The programdirector", .yes, (.fact "except that such nurse shall hold a baccalaureate or higher degree in nursing, or an individual who hold a baccalaureate or higher degree in an allied health field"), "either be a physician meeting the qualifications of the Medical Director as prescribed above or a registered nurse meeting the qualifications of the Registered Nurse as prescribed above", [], (.fact "either be a physician meeting the qualifications of the Medical Director as prescribed above or a registered nurse meeting the qualifications of the Registered Nurse as prescribed above"), .review, 38915⟩,
  -- The Medical Director or the Registered Nurse may also serve as the Program Director if he/she canadequatelycarryout the duties of both positions.
  ⟨.permission, "The Medical Director or the Registered Nurse", (.fact "if he/she canadequatelycarryout the duties of both positions"), .no, "also serve as the Program Director", [], (.fact "also serve as the Program Director"), .draft, 38916⟩,
  -- The program director shallhave recent previous experience or education in the organization and administration of a cardiac rehabilitation program.
  ⟨.statement, "", .yes, .no, "The program director shallhave recent previous experience or education in the organization and administration of a cardiac rehabilitation program.", [], (.fact "The program director shallhave recent previous experience or education in the organization and administration of a cardiac rehabilitation program."), .nonoperative, 38917⟩,
  -- (4) Exercise Therapist. (a) Each program shall employ, or retain through a written agreement for services, an exercise therapist.
  ⟨.duty, "Exercise Therapist. (a) Each program", .yes, .no, "employ, or retain through a written agreement for services, an exercise therapist", [], (.fact "employ, or retain through a written agreement for services, an exercise therapist"), .review, 38918⟩,
  -- The exercise therapist shall be responsible forprovidingconsultationto program staff and advising and/or implementing the exercise component of the program and participating in the patient/family education program services.
  ⟨.duty, "The exercise therapist", .yes, .no, "be responsible forprovidingconsultationto program staff and advising and/or implementing the exercise component of the program and participating in the patient/family education program services", [], (.fact "be responsible forprovidingconsultationto program staff and advising and/or implementing the exercise component of the program and participating in the patient/family education program services"), .review, 38919⟩,
  -- (b) The exercise therapist shall be a registered physical therapist or an individual who holds a baccalaureate or higher degree in anexercise science.
  ⟨.construction, "The exercise therapist", .yes, .no, "be a registered physical therapist or an individual who holds a baccalaureate or higher degree in anexercise science", [], (.fact "be a registered physical therapist or an individual who holds a baccalaureate or higher degree in anexercise science"), .review, 38920⟩,
  -- Such individuals shall have experience in cardiac rehabilitation, EKG monitoring, exercise prescription and exercise testing.
  ⟨.duty, "Such individuals", .yes, .no, "have experience in cardiac rehabilitation, EKG monitoring, exercise prescription and exercise testing", [], (.fact "have experience in cardiac rehabilitation, EKG monitoring, exercise prescription and exercise testing"), .review, 38921⟩,
  -- (c) The exercise therapist shall be currently certified in basic life support by the American Heart Association or the American Red Cross.
  ⟨.duty, "The exercise therapist", .yes, .no, "be currently certified in basic life support by the American Heart Association or the American Red Cross", [], (.fact "be currently certified in basic life support by the American Heart Association or the American Red Cross"), .review, 38922⟩,
  -- (5) Dietitian. (a) Eachprogramshall employ, or otherwise retain through a written agreement for services, a dietitianwho shall provide or supervise nutritional counseling services to the patient/familyand assist program staff in monitoring patient progress towards nutritional goals.
  ⟨.duty, "Dietitian. (a) Eachprogramshall employ, or otherwise retain through a written agreement for services, a dietitianwho", .yes, .no, "provide or supervise nutritional counseling services to the patient/familyand assist program staff in monitoring patient progress towards nutritional goals", [], (.fact "provide or supervise nutritional counseling services to the patient/familyand assist program staff in monitoring patient progress towards nutritional goals"), .review, 38923⟩,
  -- (b) A dietitian responsible for nutritional counseling services shallbe registered or eligible for registration by the American Dietetic Association.
  ⟨.statement, "", .yes, .no, "(b) A dietitian responsible for nutritional counseling services shallbe registered or eligible for registration by the American Dietetic Association.", [], (.fact "(b) A dietitian responsible for nutritional counseling services shallbe registered or eligible for registration by the American Dietetic Association."), .nonoperative, 38924⟩,
  -- (6) Counselors. (a) The cardiac rehabilitation program shall employ, or otherwise retain through a written agreement for services, at least one psycho/social counselor.
  ⟨.duty, "Counselors. (a) The cardiac rehabilitation program", .yes, .no, "employ, or otherwise retain through a written agreement for services, at least one psycho/social counselor", [], (.fact "employ, or otherwise retain through a written agreement for services, at least one psycho/social counselor"), .review, 38925⟩
]
def art2634p1 : Array Rule := #[
  -- Counseling services shall assist patients in adjusting to illness.
  ⟨.duty, "Counseling services", .yes, .no, "assist patients in adjusting to illness", [], (.fact "assist patients in adjusting to illness"), .draft, 38926⟩,
  -- (b) Counseling services shall be provided by qualified professional staff who have experience working in a medical care setting and who are licensed and/or registered in accordance with state law.
  ⟨.duty, "Counseling services", .yes, .no, "be provided by qualified professional staff who have experience working in a medical care setting and who are licensed and/or registered in accordance with state law", [], (.fact "be provided by qualified professional staff who have experience working in a medical care setting and who are licensed and/or registered in accordance with state law"), .review, 38927⟩,
  -- (7) Occupational Therapist. (a) If occupational therapy services are provided, the services shall be provided by and supervised by a registered occupational therapist.
  ⟨.duty, "Occupational Therapist. (a) the services", (.fact "If occupational therapy services are provided"), .no, "be provided by and supervised by a registered occupational therapist", [], (.fact "be provided by and supervised by a registered occupational therapist"), .review, 38928⟩,
  -- Occupational therapy services not directly provided by a registered occupational therapist shall be provided by certified occupational therapy assistants.
  ⟨.duty, "Occupational therapy services not directly provided by a registered occupational therapist", .yes, .no, "be provided by certified occupational therapy assistants", [], (.fact "be provided by certified occupational therapy assistants"), .review, 38929⟩,
  -- (b) Responsibilities of the occupational therapist may include but not be limited to: instruction in energy conservation, activity guidelines, pacing and development of coping strategies for stress management.
  ⟨.permission, "Responsibilities of the occupational therapist", .yes, .no, "include but not be limited to: instruction in energy conservation, activity guidelines, pacing and development of coping strategies for stress management", [], (.fact "include but not be limited to: instruction in energy conservation, activity guidelines, pacing and development of coping strategies for stress management"), .review, 38930⟩,
  -- (8) Pharmacist. Each program shall have available at least on a consultant basis the services of a registered pharmacist to advise program staff on drug usage. dosage and effects.
  ⟨.duty, "Pharmacist. Each program", .yes, .no, "have available at least on a consultant basis the services of a registered pharmacist to advise program staff on drug usage. dosage and effects", [], (.fact "have available at least on a consultant basis the services of a registered pharmacist to advise program staff on drug usage. dosage and effects"), .review, 38931⟩,
  -- (B) Health Care Staff. Each program shall retain sufficient qualified professional health care staff to render adequately and appropriately to each patient's needs the services the program holds itself out as providing.
  ⟨.duty, "Health Care Staff. Each program", .yes, .no, "retain sufficient qualified professional health care staff to render adequately and appropriately to each patient's needs the services the program holds itself out as providing", [], (.fact "retain sufficient qualified professional health care staff to render adequately and appropriately to each patient's needs the services the program holds itself out as providing"), .review, 38932⟩,
  -- Professional health care staff shall be registered or licensed as required by law.
  ⟨.duty, "Professional health care staff", .yes, .no, "be registered or licensed as required by law", [], (.fact "be registered or licensed as required by law"), .review, 38933⟩,
  -- They shall comply with the regulations of their registration or licensing boards.
  ⟨.duty, "They", .yes, .no, "comply with the regulations of their registration or licensing boards", [], (.fact "comply with the regulations of their registration or licensing boards"), .review, 38934⟩
]
def art2634 : Article := ⟨2634,"105 CMR 143.009",(art2634p0 ++ art2634p1)⟩

-- 105 CMR 143.010 https://www.mass.gov/regulations/105-CMR-14300-standards-governing-cardiac-rehabilitation-treatment
def art2635p0 : Array Rule := #[
  -- (A) A written treatment plan based on subjective and objective evaluations as documented in the patient record shall be developed for each patient by a multidisciplinary team of staff involved in the patient's care including the registered nurse and medical director.
  ⟨.duty, "A written treatment plan based on subjective and objective evaluations as documented in the patient record", .yes, .no, "be developed for each patient by a multidisciplinary team of staff involved in the patient's care including the registered nurse and medical director", [], (.fact "be developed for each patient by a multidisciplinary team of staff involved in the patient's care including the registered nurse and medical director"), .review, 38935⟩,
  -- (B) The treatment plan shall include a problem list and established patient goals that are based on the individual patient's risk factor profile, functional capacity, potential for improvement and the patient's personal goals.
  ⟨.inclusion, "The treatment plan", .yes, .no, "a problem list and established patient goals that are based on the individual patient's risk factor profile, functional capacity, potential for improvement and the patient's personal goals", [], (.fact "a problem list and established patient goals that are based on the individual patient's risk factor profile, functional capacity, potential for improvement and the patient's personal goals"), .review, 38936⟩,
  -- (C) The written plan to achieve goals shall include the specific intervention for each risk factor, and specific exercise prescription based on recent symptom-limited exercise tolerance test.
  ⟨.inclusion, "The written plan to achieve goals", .yes, .no, "the specific intervention for each risk factor, and specific exercise prescription based on recent symptom-limited exercise tolerance test", [], (.fact "the specific intervention for each risk factor, and specific exercise prescription based on recent symptom-limited exercise tolerance test"), .review, 38937⟩,
  -- (D) Treatment plans shall be reevaluated as necessary but at least prior to advancement to Phase III.
  ⟨.duty, "Treatment plans", .yes, .no, "be reevaluated as necessary but at least prior to advancement to Phase III", [], (.fact "be reevaluated as necessary but at least prior to advancement to Phase III"), .review, 38938⟩,
  -- (E) Upon completion of the Phase III Cardiac Rehabilitation component, a discharge evaluation of the patient shall be made by the nurse and/or program coordinator with the participation of the patient.
  ⟨.duty, "a discharge evaluation of the patient", (.fact "Upon completion of the Phase III Cardiac Rehabilitation component"), .no, "be made by the nurse and/or program coordinator with the participation of the patient", [], (.fact "be made by the nurse and/or program coordinator with the participation of the patient"), .review, 38939⟩,
  -- The discharge evaluation shall be based on subjective and objective measurements, as documented in the patient's record. to identify progress towards goals and to establish ongoing maintenance goals.
  ⟨.duty, "The discharge evaluation", .yes, .no, "be based on subjective and objective measurements, as documented in the patient's record. to identify progress towards goals and to establish ongoing maintenance goals", [], (.fact "be based on subjective and objective measurements, as documented in the patient's record. to identify progress towards goals and to establish ongoing maintenance goals"), .review, 38940⟩
]
def art2635 : Article := ⟨2635,"105 CMR 143.010",art2635p0⟩

-- 105 CMR 143.011 https://www.mass.gov/regulations/105-CMR-14300-standards-governing-cardiac-rehabilitation-treatment
def art2636p0 : Array Rule := #[
  -- The following components/services shall be available to a cardiac rehabilitation participant either in a group or individual format and, where possible and appropriate, the family shall be included:
  ⟨.duty, "The following components/services", (.fact "where possible and appropriate, the family shall be included"), .no, "be available to a cardiac rehabilitation participant either in a group or individual format and", [], (.fact "be available to a cardiac rehabilitation participant either in a group or individual format and"), .review, 38941⟩,
  -- (A) Participant/Family Education Program Services.
  ⟨.statement, "", .yes, .no, "(A) Participant/Family Education Program Services.", [], (.fact "(A) Participant/Family Education Program Services."), .nonoperative, 38942⟩,
  -- (1) Educational programs shall be developed that address: - The nature of cardiovascular disease - Management of cardiovascular disease - Prevention of cardiovascular disease
  ⟨.duty, "Educational programs", .yes, .no, "be developed that address: - The nature of cardiovascular disease - Management of cardiovascular disease - Prevention of cardiovascular disease", [], (.fact "be developed that address: - The nature of cardiovascular disease - Management of cardiovascular disease - Prevention of cardiovascular disease"), .review, 38943⟩,
  -- (2) All educational program offerings shall have an established curriculum developed by a multi-disciplinary team comprised of the appropriate professionals.
  ⟨.duty, "All educational program offerings", .yes, .no, "have an established curriculum developed by a multi-disciplinary team comprised of the appropriate professionals", [], (.fact "have an established curriculum developed by a multi-disciplinary team comprised of the appropriate professionals"), .draft, 38944⟩,
  -- The curriculum shall include objectives, program outline, and plan for program evaluation.
  ⟨.inclusion, "The curriculum", .yes, .no, "objectives, program outline, and plan for program evaluation", [], (.fact "objectives, program outline, and plan for program evaluation"), .review, 38945⟩,
  -- (3) The education components/services shall be based on the participant's problems and goals for the program.
  ⟨.duty, "The education components/services", .yes, .no, "be based on the participant's problems and goals for the program", [], (.fact "be based on the participant's problems and goals for the program"), .review, 38946⟩,
  -- (4) The program shall emphasize self-assessment skills and self-help strategies.
  ⟨.duty, "The program", .yes, .no, "emphasize self-assessment skills and self-help strategies", [], (.fact "emphasize self-assessment skills and self-help strategies"), .review, 38947⟩,
  -- (B) Risk Factor/Lifestyle Modification Program Services.
  ⟨.statement, "", .yes, .no, "(B) Risk Factor/Lifestyle Modification Program Services.", [], (.fact "(B) Risk Factor/Lifestyle Modification Program Services."), .nonoperative, 38948⟩,
  -- (1) Risk factor/lifestyle modification programs shall be developed for each of the following risk factors that have been identified for the patient: - Smoking - Hypertension - Abnormal lipid profile - Obesity - Stress - Sedentary lifestyle - Glucose Intolerance
  ⟨.duty, "Risk factor/lifestyle modification programs", .yes, .no, "be developed for each of the following risk factors that have been identified for the patient: - Smoking - Hypertension - Abnormal lipid profile - Obesity - Stress - Sedentary lifestyle - Glucose Intolerance", [], (.fact "be developed for each of the following risk factors that have been identified for the patient: - Smoking - Hypertension - Abnormal lipid profile - Obesity - Stress - Sedentary lifestyle - Glucose Intolerance"), .review, 38949⟩,
  -- (2) All risk factor/lifestyle modification program offerings shall have an established curriculum developed bya multi-disciplinaryteam comprised of the appropriate professionals.
  ⟨.duty, "All risk factor/lifestyle modification program offerings", .yes, .no, "have an established curriculum developed bya multi-disciplinaryteam comprised of the appropriate professionals", [], (.fact "have an established curriculum developed bya multi-disciplinaryteam comprised of the appropriate professionals"), .draft, 38950⟩,
  -- The curriculum shall include objectives, program outline, and plan for program evaluation.
  ⟨.inclusion, "The curriculum", .yes, .no, "objectives, program outline, and plan for program evaluation", [], (.fact "objectives, program outline, and plan for program evaluation"), .review, 38951⟩,
  -- (3) The programs shall address the necessary knowledge, attitude and skills to facilitate behavior change.
  ⟨.duty, "The programs", .yes, .no, "address the necessary knowledge, attitude and skills to facilitate behavior change", [], (.fact "address the necessary knowledge, attitude and skills to facilitate behavior change"), .review, 38952⟩,
  -- (C) Therapeutic Exercise Program Services.
  ⟨.statement, "", .yes, .no, "(C) Therapeutic Exercise Program Services.", [], (.fact "(C) Therapeutic Exercise Program Services."), .nonoperative, 38953⟩,
  -- (1) The therapeutic exercise shall be based on a physician's written exercise prescription and shall be approved by the medical director or other physician designated by the medical director.
  ⟨.duty, "The therapeutic exercise", .yes, .no, "be based on a physician's written exercise prescription and shall be approved by the medical director or other physician designated by the medical director", [], (.both (.fact "be based on a physician's written exercise prescription") (.fact "be approved by the medical director or other physician designated by the medical director")), .review, 38954⟩,
  -- The physician's prescription shall specify exercise intensity.
  ⟨.duty, "The physician's prescription", .yes, .no, "specify exercise intensity", [], (.fact "specify exercise intensity"), .draft, 38955⟩,
  -- The exercise sessions shall include: - Warm up - Aerobic exercise - Cool down
  ⟨.inclusion, "The exercise sessions", .yes, .no, "- Warm up - Aerobic exercise - Cool down", [], (.fact "- Warm up - Aerobic exercise - Cool down"), .draft, 38956⟩,
  -- (2) All patients shall have an individualized written exercise program of activity which includes: - Type of exercise - Intensity - Duration - Frequency - Progression of home activity and exercise.
  ⟨.duty, "All patients", .yes, .no, "have an individualized written exercise program of activity which includes: - Type of exercise - Intensity - Duration - Frequency - Progression of home activity and exercise", [], (.fact "have an individualized written exercise program of activity which includes: - Type of exercise - Intensity - Duration - Frequency - Progression of home activity and exercise"), .review, 38957⟩,
  -- (3) Phase II exercise shall be aimed at the prevention of deconditioning until such time as a symptom limited exercise tolerance test can be safely performed.
  ⟨.duty, "Phase II exercise", .yes, .no, "be aimed at the prevention of deconditioning until such time as a symptom limited exercise tolerance test can be safely performed", [], (.fact "be aimed at the prevention of deconditioning until such time as a symptom limited exercise tolerance test can be safely performed"), .review, 38958⟩,
  -- (4) Phase III exercise shall address exercise conditioning and shall be based on an exercise prescription established from a symptom-limited exercise tolerance test.
  ⟨.duty, "Phase III exercise", .yes, .no, "address exercise conditioning and shall be based on an exercise prescription established from a symptom-limited exercise tolerance test", [], (.both (.fact "address exercise conditioning") (.fact "be based on an exercise prescription established from a symptom-limited exercise tolerance test")), .review, 38959⟩,
  -- (D) Counseling Services. (1) Psychosocial support and vocationalcounselingservices shallbe available on site or through an affiliation agreement.
  ⟨.statement, "", .yes, .no, "(D) Counseling Services. (1) Psychosocial support and vocationalcounselingservices shallbe available on site or through an affiliation agreement.", [], (.fact "(D) Counseling Services. (1) Psychosocial support and vocationalcounselingservices shallbe available on site or through an affiliation agreement."), .nonoperative, 38960⟩,
  -- As appropriate, patients shall be referred for therapeutic mental health services.
  ⟨.duty, "As appropriate, patients", .yes, .no, "be referred for therapeutic mental health services", [], (.fact "be referred for therapeutic mental health services"), .review, 38961⟩,
  -- (2) In addition, the program shall maintain a resource manual of available community counseling services.
  ⟨.duty, "In addition, the program", .yes, .no, "maintain a resource manual of available community counseling services", [], (.fact "maintain a resource manual of available community counseling services"), .draft, 38962⟩
]
def art2636 : Article := ⟨2636,"105 CMR 143.011",art2636p0⟩

-- 105 CMR 143.012 https://www.mass.gov/regulations/105-CMR-14300-standards-governing-cardiac-rehabilitation-treatment
def art2637p0 : Array Rule := #[
  -- (A) Each program shall keep in one centralized location on its premises records indicating all the services rendered to patients.
  ⟨.duty, "Each program", .yes, .no, "keep in one centralized location on its premises records indicating all the services rendered to patients", [], (.fact "keep in one centralized location on its premises records indicating all the services rendered to patients"), .draft, 38963⟩,
  -- Records shall contain sufficient information to justify the services and to document the results accurately.
  ⟨.duty, "Records", .yes, .no, "contain sufficient information to justify the services and to document the results accurately", [], (.fact "contain sufficient information to justify the services and to document the results accurately"), .review, 38964⟩,
  -- (B) Each patient shall have a single integrated record.
  ⟨.duty, "Each patient", .yes, .no, "have a single integrated record", [], (.fact "have a single integrated record"), .draft, 38965⟩,
  -- Each entry into each patient record shall be dated and authenticated by the staff member making the entry, indicating name and title.
  ⟨.duty, "Each entry into each patient record", .yes, .no, "be dated and authenticated by the staff member making the entry, indicating name and title", [], (.fact "be dated and authenticated by the staff member making the entry, indicating name and title"), .review, 38966⟩,
  -- Each page of each patient's record shall have two unique forms of identification.
  ⟨.duty, "Each page of each patient's record", .yes, .no, "have two unique forms of identification", [], (.fact "have two unique forms of identification"), .draft, 38967⟩,
  -- The record with respect to each patient shall include the following:
  ⟨.inclusion, "The record with respect to each patient", .yes, .no, "the following", [], (.fact "the following"), .review, 38968⟩,
  -- (1) Patient's name, date of birth, sex, home address and telephone number;
  ⟨.statement, "", .yes, .no, "(1) Patient's name, date of birth, sex, home address and telephone number;", [], (.fact "(1) Patient's name, date of birth, sex, home address and telephone number;"), .nonoperative, 38969⟩,
  -- name, address and telephone number of referring physician and sponsor or responsible party, if any.
  ⟨.statement, "", .yes, .no, "name, address and telephone number of referring physician and sponsor or responsible party, if any.", [], (.fact "name, address and telephone number of referring physician and sponsor or responsible party, if any."), .nonoperative, 38970⟩,
  -- (2) Physician referral. (3) Report of medical history and physical examination upon initiation of therapeutic exercise program component.
  ⟨.statement, "", .yes, .no, "(2) Physician referral. (3) Report of medical history and physical examination upon initiation of therapeutic exercise program component.", [], (.fact "(2) Physician referral. (3) Report of medical history and physical examination upon initiation of therapeutic exercise program component."), .nonoperative, 38971⟩,
  -- (4) Assessments, i.e. nursing assessment, psychosocial assessment. nutritional assessment and musculo/skeletal assessments.
  ⟨.statement, "", .yes, .no, "(4) Assessments, i.e. nursing assessment, psychosocial assessment. nutritional assessment and musculo/skeletal assessments.", [], (.fact "(4) Assessments, i.e. nursing assessment, psychosocial assessment. nutritional assessment and musculo/skeletal assessments."), .nonoperative, 38972⟩,
  -- (5) Report of any diagnostic tests (exercise tolerance test, Holter, echocardiogram. coronary catherization, blood tests. etc.
  ⟨.statement, "", .yes, .no, "(5) Report of any diagnostic tests (exercise tolerance test, Holter, echocardiogram. coronary catherization, blood tests. etc.", [], (.fact "(5) Report of any diagnostic tests (exercise tolerance test, Holter, echocardiogram. coronary catherization, blood tests. etc."), .nonoperative, 38973⟩,
  -- (6) Discharge summary from most recent hospitalization.
  ⟨.statement, "", .yes, .no, "(6) Discharge summary from most recent hospitalization.", [], (.fact "(6) Discharge summary from most recent hospitalization."), .nonoperative, 38974⟩,
  -- (7) Report of most recent electrocardiogram.
  ⟨.statement, "", .yes, .no, "(7) Report of most recent electrocardiogram.", [], (.fact "(7) Report of most recent electrocardiogram."), .nonoperative, 38975⟩,
  -- (8) Informed consent for treatment.
  ⟨.statement, "", .yes, .no, "(8) Informed consent for treatment.", [], (.fact "(8) Informed consent for treatment."), .nonoperative, 38976⟩,
  -- (9) Date of each patient visit with program staff.
  ⟨.statement, "", .yes, .no, "(9) Date of each patient visit with program staff.", [], (.fact "(9) Date of each patient visit with program staff."), .nonoperative, 38977⟩,
  -- (10) Progress notes which include documentation of progress toward goals of the treatment plan.
  ⟨.inclusion, "Progress notes", (.fact "which"), .no, "documentation of progress toward goals of the treatment plan", [], (.fact "documentation of progress toward goals of the treatment plan"), .review, 38978⟩,
  -- (11) Documentation that progress reports were communicated to the referring physician on a regular basis.
  ⟨.statement, "", .yes, .no, "(11) Documentation that progress reports were communicated to the referring physician on a regular basis.", [], (.fact "(11) Documentation that progress reports were communicated to the referring physician on a regular basis."), .nonoperative, 38979⟩,
  -- (12) Orders for any medication, test, or treatment.
  ⟨.statement, "", .yes, .no, "(12) Orders for any medication, test, or treatment.", [], (.fact "(12) Orders for any medication, test, or treatment."), .nonoperative, 38980⟩,
  -- (13) Records of any administration of medications, treatment, or therapy.
  ⟨.statement, "", .yes, .no, "(13) Records of any administration of medications, treatment, or therapy.", [], (.fact "(13) Records of any administration of medications, treatment, or therapy."), .nonoperative, 38981⟩,
  -- (14) Maximal symptom limited exercise tolerance test prior to Phase III.
  ⟨.statement, "", .yes, .no, "(14) Maximal symptom limited exercise tolerance test prior to Phase III.", [], (.fact "(14) Maximal symptom limited exercise tolerance test prior to Phase III."), .nonoperative, 38982⟩,
  -- (15) Discharge evaluation. (C) Each program shall maintain patient records under lock or code and use them in a manner to protect the confidentiality of the information contained therein.
  ⟨.duty, "Discharge evaluation. (C) Each program", .yes, .no, "maintain patient records under lock or code and use them in a manner to protect the confidentiality of the information contained therein", [], (.fact "maintain patient records under lock or code and use them in a manner to protect the confidentiality of the information contained therein"), .review, 38983⟩,
  -- Printed copies of electronically stored records shall be disposed of in a manner which assures the confidentiality of patient information.
  ⟨.duty, "Printed copies of electronically stored records", .yes, .no, "be disposed of in a manner which assures the confidentiality of patient information", [], (.fact "be disposed of in a manner which assures the confidentiality of patient information"), .review, 38984⟩
]
def art2637 : Article := ⟨2637,"105 CMR 143.012",art2637p0⟩

-- 105 CMR 143.013 https://www.mass.gov/regulations/105-CMR-14300-standards-governing-cardiac-rehabilitation-treatment
def art2638p0 : Array Rule := #[
  -- III Programs Facilities and equipment necessary for the delivery of Phase II and Phase III components of the cardiac rehabilitation program shall be readily available for use.
  ⟨.duty, "III Programs Facilities and equipment necessary for the delivery of Phase II and Phase III components of the cardiac rehabilitation program", .yes, .no, "be readily available for use", [], (.fact "be readily available for use"), .review, 38985⟩,
  -- (A) Monitoring During Exercise Therapy Sessions During Phase II and Phase III Programs.
  ⟨.statement, "", .yes, .no, "(A) Monitoring During Exercise Therapy Sessions During Phase II and Phase III Programs.", [], (.fact "(A) Monitoring During Exercise Therapy Sessions During Phase II and Phase III Programs."), .nonoperative, 38986⟩,
  -- (1) Continuous electrocardiographic monitoring equipment shall be available for use with new participants and for periodic checks as deemed necessary by the supervising personnel.
  ⟨.duty, "Continuous electrocardiographic monitoring equipment", .yes, .no, "be available for use with new participants and for periodic checks as deemed necessary by the supervising personnel", [], (.fact "be available for use with new participants and for periodic checks as deemed necessary by the supervising personnel"), .review, 38987⟩,
  -- (2) The medical director or his/her designated physician shall be present on the premises during exercise therapysessionsunlessthe premises is covered by a licensed hospital's medicalemergency response team.
  ⟨.duty, "The medical director or his/her designated physician", .yes, .no, "be present on the premises during exercise therapysessionsunlessthe premises is covered by a licensed hospital's medicalemergency response team", [], (.fact "be present on the premises during exercise therapysessionsunlessthe premises is covered by a licensed hospital's medicalemergency response team"), .review, 38988⟩,
  -- The designated physician shall be qualified to respond to cardiac emergencies and be currently certified by the American Heart Association in Advanced Cardiac Life Support
  ⟨.duty, "The designated physician", .yes, .no, "be qualified to respond to cardiac emergencies and be currently certified by the American Heart Association in Advanced Cardiac Life Support", [], (.fact "be qualified to respond to cardiac emergencies and be currently certified by the American Heart Association in Advanced Cardiac Life Support"), .review, 38989⟩,
  -- (ACLS). (3) At least one R.N. certified in Advanced Cardiac Life Support by the American Heart Association shall be in attendance at each exercise session in order to monitor patients.
  ⟨.duty, "(3) At least one R.N. certified in Advanced Cardiac Life Support by the American Heart Association", .yes, .no, "be in attendance at each exercise session in order to monitor patients", [], (.fact "be in attendance at each exercise session in order to monitor patients"), .review, 38990⟩,
  -- (4) Where Phase III patients are exercising there shall be in attendance a minimum ratio of one professional staff member to five patients and at least two staff members on the premises.
  ⟨.duty, "", (.fact "Where Phase III patients are exercising there"), .no, "be in attendance a minimum ratio of one professional staff member to five patients and at least two staff members on the premises", [], (.fact "be in attendance a minimum ratio of one professional staff member to five patients and at least two staff members on the premises"), .review, 38991⟩,
  -- (5) Participants shall be instructed in a method to monitor their own exercise intensity (heart rate, perceived exertion, symptoms).
  ⟨.duty, "Participants", .yes, .no, "be instructed in a method to monitor their own exercise intensity (heart rate, perceived exertion, symptoms)", [], (.fact "be instructed in a method to monitor their own exercise intensity (heart rate, perceived exertion, symptoms)"), .review, 38992⟩,
  -- (B) Emergencies/Cardiopulmonary Resuscitation.
  ⟨.statement, "", .yes, .no, "(B) Emergencies/Cardiopulmonary Resuscitation.", [], (.fact "(B) Emergencies/Cardiopulmonary Resuscitation."), .nonoperative, 38993⟩,
  -- (1) All health care personnel in attendance at the exercise sessions shall be certified in Basic Life Support by the American Heart Association.
  ⟨.duty, "All health care personnel in attendance at the exercise sessions", .yes, .no, "be certified in Basic Life Support by the American Heart Association", [], (.fact "be certified in Basic Life Support by the American Heart Association"), .review, 38994⟩,
  -- (2) There shall be a written protocol for medical emergencies.
  ⟨.construction, "There", .yes, .no, "be a written protocol for medical emergencies", [], (.fact "be a written protocol for medical emergencies"), .review, 38995⟩,
  -- There shall be periodic review and drill of this protocol by the stafffrequentlyenoughto maintain proficiency during emergencies and in all instances at least on a quarterly basis.
  ⟨.duty, "There", .yes, .no, "be periodic review and drill of this protocol by the stafffrequentlyenoughto maintain proficiency during emergencies and in all instances at least on a quarterly basis", [], (.fact "be periodic review and drill of this protocol by the stafffrequentlyenoughto maintain proficiency during emergencies and in all instances at least on a quarterly basis"), .review, 38996⟩,
  -- A written record of the drills shall be maintained.
  ⟨.duty, "A written record of the drills", .yes, .no, "be maintained", [], (.fact "be maintained"), .review, 38997⟩,
  -- (3) Emergency instructions shall be posted in the exercise area.
  ⟨.duty, "Emergency instructions", .yes, .no, "be posted in the exercise area", [], (.fact "be posted in the exercise area"), .review, 38998⟩,
  -- (4) Emergency drugs and equipment for initiation of Advanced Cardiac Life Support (as stipulated by the program's policy) shall be readily available on-site during all exercise sessions.
  ⟨.duty, "Emergency drugs and equipment for initiation of Advanced Cardiac Life Support (as stipulated by the program's policy)", .yes, .no, "be readily available on-site during all exercise sessions", [], (.fact "be readily available on-site during all exercise sessions"), .review, 38999⟩,
  -- Such drugs shall be accessible only to authorized persons.
  ⟨.duty, "Such drugs", .yes, .no, "be accessible only to authorized persons", [], (.fact "be accessible only to authorized persons"), .review, 39000⟩,
  -- Expired drugs and sterile supplies shall be removed from storage.
  ⟨.duty, "Expired drugs and sterile supplies", .yes, .no, "be removed from storage", [], (.fact "be removed from storage"), .review, 39001⟩,
  -- At a minimum emergency supplies shall include:
  ⟨.inclusion, "At a minimum emergency supplies", .yes, .no, "At a minimum emergency supplies shall include:", [], (.fact "At a minimum emergency supplies shall include:"), .review, 39002⟩,
  -- (a) Portable defibrillator with "quick" look capabilities
  ⟨.statement, "", .yes, .no, "(a) Portable defibrillator with \"quick\" look capabilities", [], (.fact "(a) Portable defibrillator with \"quick\" look capabilities"), .nonoperative, 39003⟩,
  -- (b) Oxygen tank with regulator and mask
  ⟨.statement, "", .yes, .no, "(b) Oxygen tank with regulator and mask", [], (.fact "(b) Oxygen tank with regulator and mask"), .nonoperative, 39004⟩,
  -- (c) Suction and intubation equipment
  ⟨.statement, "", .yes, .no, "(c) Suction and intubation equipment", [], (.fact "(c) Suction and intubation equipment"), .nonoperative, 39005⟩,
  -- (d) Emergency drugs and intravenous equipment
  ⟨.statement, "", .yes, .no, "(d) Emergency drugs and intravenous equipment", [], (.fact "(d) Emergency drugs and intravenous equipment"), .nonoperative, 39006⟩,
  -- (e) Blood pressure cuff and stethoscope
  ⟨.statement, "", .yes, .no, "(e) Blood pressure cuff and stethoscope", [], (.fact "(e) Blood pressure cuff and stethoscope"), .nonoperative, 39007⟩,
  -- (f) Sublingual nitroglycerin (g) Timing device which times to the second
  ⟨.statement, "", .yes, .no, "(f) Sublingual nitroglycerin (g) Timing device which times to the second", [], (.fact "(f) Sublingual nitroglycerin (g) Timing device which times to the second"), .nonoperative, 39008⟩
]
def art2638p1 : Array Rule := #[
  -- (C) Environmental and Physical Plant Considerations.
  ⟨.statement, "", .yes, .no, "(C) Environmental and Physical Plant Considerations.", [], (.fact "(C) Environmental and Physical Plant Considerations."), .nonoperative, 39009⟩,
  -- (1) Each program shall maintain its physical facilities in good repair, in a safe. comfortable and sanitary state, free from dirt, vermin, solid waste and objectionable odors.
  ⟨.duty, "Each program", .yes, .no, "maintain its physical facilities in good repair, in a safe. comfortable and sanitary state, free from dirt, vermin, solid waste and objectionable odors", [], (.fact "maintain its physical facilities in good repair, in a safe. comfortable and sanitary state, free from dirt, vermin, solid waste and objectionable odors"), .review, 39010⟩,
  -- (2) Environmental conditions shall be consistent with written protocols established by the program that reflect safe environmental conditions.
  ⟨.duty, "Environmental conditions", .yes, .no, "be consistent with written protocols established by the program that reflect safe environmental conditions", [], (.fact "be consistent with written protocols established by the program that reflect safe environmental conditions"), .review, 39011⟩,
  -- (3) Drinking water shall be readily available at exercise sessions.
  ⟨.duty, "Drinking water", .yes, .no, "be readily available at exercise sessions", [], (.fact "be readily available at exercise sessions"), .review, 39012⟩,
  -- (4) Each program shall provide adequate space and equipment for reception and waiting areas, for administrative staff offices, and for the storage of patient records.
  ⟨.duty, "Each program", .yes, .no, "provide adequate space and equipment for reception and waiting areas, for administrative staff offices, and for the storage of patient records", [], (.fact "provide adequate space and equipment for reception and waiting areas, for administrative staff offices, and for the storage of patient records"), .review, 39013⟩,
  -- (5) Each program shall provide conveniently located handwashing and toilet facilities adequate for patients and personnel.
  ⟨.duty, "Each program", .yes, .no, "provide conveniently located handwashing and toilet facilities adequate for patients and personnel", [], (.fact "provide conveniently located handwashing and toilet facilities adequate for patients and personnel"), .review, 39014⟩,
  -- A soap dispenser disposable towels or electronic hand dryers, and a waste receptacle shall be provided at each handwashing sink.
  ⟨.duty, "A soap dispenser disposable towels or electronic hand dryers, and a waste receptacle", .yes, .no, "be provided at each handwashing sink", [], (.fact "be provided at each handwashing sink"), .review, 39015⟩,
  -- (6) Each program shall provide all rooms which do not have direct access to the outside, with satisfactory mechanical ventilation.
  ⟨.duty, "Each program", .yes, .no, "provide all rooms which do not have direct access to the outside, with satisfactory mechanical ventilation", [], (.fact "provide all rooms which do not have direct access to the outside, with satisfactory mechanical ventilation"), .draft, 39016⟩,
  -- (7) Each program shall provide storage space adequate and suitable forequipment and bulk office supplies.
  ⟨.duty, "Each program", .yes, .no, "provide storage space adequate and suitable forequipment and bulk office supplies", [], (.fact "provide storage space adequate and suitable forequipment and bulk office supplies"), .review, 39017⟩,
  -- (D) Preventive Maintenance. (1) A written preventive maintenance program shall be established and implemented to insure that all equipment is maintained in safe and proper working order.
  ⟨.duty, "Preventive Maintenance. (1) A written preventive maintenance program", .yes, .no, "be established and implemented to insure that all equipment is maintained in safe and proper working order", [], (.fact "be established and implemented to insure that all equipment is maintained in safe and proper working order"), .review, 39018⟩,
  -- (2) A maintenance check shall be regularly performed on all mechanical and electronic medical equipment.
  ⟨.duty, "A maintenance check", .yes, .no, "be regularly performed on all mechanical and electronic medical equipment", [], (.fact "be regularly performed on all mechanical and electronic medical equipment"), .review, 39019⟩,
  -- (3) Electronic equipment shall be properly grounded and calibrated consistent with manufacturer's recommendations or other generally accepted standards.
  ⟨.duty, "Electronic equipment", .yes, .no, "be properly grounded and calibrated consistent with manufacturer's recommendations or other generally accepted standards", [], (.fact "be properly grounded and calibrated consistent with manufacturer's recommendations or other generally accepted standards"), .review, 39020⟩
]
def art2638 : Article := ⟨2638,"105 CMR 143.013",(art2638p0 ++ art2638p1)⟩

-- 105 CMR 143.014 https://www.mass.gov/regulations/105-CMR-14300-standards-governing-cardiac-rehabilitation-treatment
def art2639p0 : Array Rule := #[
  -- Each program shall develop a written procedure that assures prompt and complete investigations of all serious complaints which are filed.
  ⟨.duty, "Each program", .yes, .no, "develop a written procedure that assures prompt and complete investigations of all serious complaints which are filed", [], (.fact "develop a written procedure that assures prompt and complete investigations of all serious complaints which are filed"), .review, 39021⟩,
  -- The procedure shall include, at a minimum, the following provisions:
  ⟨.inclusion, "The procedure", .yes, .no, "at a minimum, the following provisions", [], (.fact "at a minimum, the following provisions"), .review, 39022⟩,
  -- (A) Designation of a member ofthe program's administration as the person responsible for overseeing the investigation of serious complaints lodged;
  ⟨.statement, "", .yes, .no, "(A) Designation of a member ofthe program's administration as the person responsible for overseeing the investigation of serious complaints lodged;", [], (.fact "(A) Designation of a member ofthe program's administration as the person responsible for overseeing the investigation of serious complaints lodged;"), .nonoperative, 39023⟩,
  -- (B) Establishment of a reporting procedure which assures that the designated administrator will receive within one day from staff, in writing, reports of serious complaints;
  ⟨.procedure, "Establishment of a reporting procedure", (.fact "which assures that the designated administrator"), .no, "receive within one day from staff, in writing, reports of serious complaints", [⟨"within one day",.le,1,1,"day"⟩], (.fact "receive within one day from staff, in writing, reports of serious complaints"), .review, 39024⟩,
  -- (C) Development by the designated administrator of a written process of investigation which shall include the following:
  ⟨.inclusion, "Development by the designated administrator of a written process of investigation", (.fact "which"), .no, "the following", [], (.fact "the following"), .review, 39025⟩,
  -- (1) A process of fact-gathering that he will utilize, includingprovisionfor interviewingofa patient complainant;
  ⟨.procedure, "A process of fact-gathering", (.fact "that he"), .no, "utilize, includingprovisionfor interviewingofa patient complainant", [], (.fact "utilize, includingprovisionfor interviewingofa patient complainant"), .review, 39026⟩,
  -- (2) Creation of a complaint file that includes the original report of complaint, progress reports as investigation is carried out and outcome of investigation including action taken, if any;
  ⟨.inclusion, "Creation of a complaint file", (.both (.fact "if any") (.fact "that")), .no, "the original report of complaint, progress reports as investigation is carried out and outcome of investigation including action taken", [], (.fact "the original report of complaint, progress reports as investigation is carried out and outcome of investigation including action taken"), .review, 39027⟩,
  -- (3) Notification of the complainant of the outcome of the investigation.
  ⟨.statement, "", .yes, .no, "(3) Notification of the complainant of the outcome of the investigation.", [], (.fact "(3) Notification of the complainant of the outcome of the investigation."), .nonoperative, 39028⟩
]
def art2639 : Article := ⟨2639,"105 CMR 143.014",art2639p0⟩

-- 105 CMR 143.015 https://www.mass.gov/regulations/105-CMR-14300-standards-governing-cardiac-rehabilitation-treatment
def art2640p0 : Array Rule := #[
  -- (A) Each program shall establish an organized, comprehensive quality assurance program that is adequate to regularly review and evaluate the quality and appropriateness of care provided.
  ⟨.duty, "Each program", .yes, .no, "establish an organized, comprehensive quality assurance program that is adequate to regularly review and evaluate the quality and appropriateness of care provided", [], (.fact "establish an organized, comprehensive quality assurance program that is adequate to regularly review and evaluate the quality and appropriateness of care provided"), .review, 39029⟩,
  -- The quality assurance program shall:
  ⟨.duty, "The quality assurance program", .yes, .no, "The quality assurance program shall:", [], (.fact "The quality assurance program shall:"), .review, 39030⟩,
  -- (1) be defined in writing; (2) identify an individual to be responsible for the implementation and continuityof the program;
  ⟨.statement, "", .yes, .no, "(1) be defined in writing; (2) identify an individual to be responsible for the implementation and continuityof the program;", [], (.fact "(1) be defined in writing; (2) identify an individual to be responsible for the implementation and continuityof the program;"), .nonoperative, 39031⟩,
  -- (3) be re-evaluated at least annually;
  ⟨.statement, "", .yes, .no, "(3) be re-evaluated at least annually;", [], (.fact "(3) be re-evaluated at least annually;"), .nonoperative, 39032⟩,
  -- and (4) describe the mechanisms in effect to identify and resolve problems.
  ⟨.statement, "", .yes, .no, "and (4) describe the mechanisms in effect to identify and resolve problems.", [], (.fact "and (4) describe the mechanisms in effect to identify and resolve problems."), .nonoperative, 39033⟩,
  -- (B) The findings of the program shall, as appropriate, be utilized in the revision of program policies and procedures.
  ⟨.duty, "The findings of the program", .yes, .no, "as appropriate, be utilized in the revision of program policies and procedures", [], (.fact "as appropriate, be utilized in the revision of program policies and procedures"), .review, 39034⟩,
  -- (C) The medical director and rehabilitation team members shall participate in the review process.
  ⟨.duty, "The medical director and rehabilitation team members", .yes, .no, "participate in the review process", [], (.fact "participate in the review process"), .draft, 39035⟩,
  -- (D) Each program shall maintain program statistics.
  ⟨.duty, "Each program", .yes, .no, "maintain program statistics", [], (.fact "maintain program statistics"), .draft, 39036⟩
]
def art2640 : Article := ⟨2640,"105 CMR 143.015",art2640p0⟩

-- 105 CMR 143.016 https://www.mass.gov/regulations/105-CMR-14300-standards-governing-cardiac-rehabilitation-treatment
def art2641p0 : Array Rule := #[
  -- Cardiac rehabilitation programs that conduct exercise tolerance testing directly shall meet the minimum standards for exercise testing laboratories developed by the American Heart Association.
  ⟨.duty, "Cardiac rehabilitation programs", (.fact "that conduct exercise tolerance testing directly"), .no, "meet the minimum standards for exercise testing laboratories developed by the American Heart Association", [], (.fact "meet the minimum standards for exercise testing laboratories developed by the American Heart Association"), .review, 39037⟩,
  -- REGULATORY AUTHORITY 105 CMR 143.000: M.G.L. c. 175, § 47D;
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 105 CMR 143.000: M.G.L. c. 175, § 47D;", [], (.fact "REGULATORY AUTHORITY 105 CMR 143.000: M.G.L. c. 175, § 47D;"), .nonoperative, 39038⟩,
  -- M.G.L. c. 176A, § 76; M.G.L. c. 176B, § 4F;
  ⟨.statement, "", .yes, .no, "M.G.L. c. 176A, § 76; M.G.L. c. 176B, § 4F;", [], (.fact "M.G.L. c. 176A, § 76; M.G.L. c. 176B, § 4F;"), .nonoperative, 39039⟩,
  -- M.G.L. c. 176G, § 4.
  ⟨.statement, "", .yes, .no, "M.G.L. c. 176G, § 4.", [], (.fact "M.G.L. c. 176G, § 4."), .nonoperative, 39040⟩
]
def art2641 : Article := ⟨2641,"105 CMR 143.016",art2641p0⟩

-- 105 CMR 145.001 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2642p0 : Array Rule := #[
  -- The purpose of 105 CMR 145.000 is to provide for the protection of the health and safety of individuals receiving dialysis in out-of-hospital dialysis units.
  ⟨.purpose, "The", .yes, .no, "105 CMR 145.000 is to provide for the protection of the health and safety of individuals receiving dialysis in out-of-hospital dialysis units", [], (.fact "105 CMR 145.000 is to provide for the protection of the health and safety of individuals receiving dialysis in out-of-hospital dialysis units"), .review, 39041⟩
]
def art2642 : Article := ⟨2642,"105 CMR 145.001",art2642p0⟩

-- 105 CMR 145.010 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2643p0 : Array Rule := #[
  -- (A) Procedures Permitted in an Out-of-Hospital Dialysis Unit.
  ⟨.statement, "", .yes, .no, "(A) Procedures Permitted in an Out-of-Hospital Dialysis Unit.", [], (.fact "(A) Procedures Permitted in an Out-of-Hospital Dialysis Unit."), .nonoperative, 39042⟩,
  -- The unit shall provide dialysis and/or home training on the premises as set forth in 105 CMR 145.050 through 145.980 and, also if permitted under the terms of its license, a home dialysis program as set forth in 105 CMR 145.800 through 145.850.
  ⟨.duty, "The unit", (.fact "if permitted under the terms of its license, a home dialysis program as set forth in 105 CMR 145.800 through 145.850"), .no, "provide dialysis and/or home training on the premises as set forth in 105 CMR 145.050 through 145.980 and, also", [], (.fact "provide dialysis and/or home training on the premises as set forth in 105 CMR 145.050 through 145.980 and, also"), .review, 39043⟩,
  -- Each Out-of-hospital Dialysis Unit shall comply with all applicable state and federal statutes and regulations pertaining to health care facilities.
  ⟨.duty, "Each Out-of-hospital Dialysis Unit", .yes, .no, "comply with all applicable state and federal statutes and regulations pertaining to health care facilities", [], (.fact "comply with all applicable state and federal statutes and regulations pertaining to health care facilities"), .review, 39044⟩,
  -- (B) Procedures Not Permitted in an Out-of-hospital Dialysis Unit.
  ⟨.statement, "", .yes, .no, "(B) Procedures Not Permitted in an Out-of-hospital Dialysis Unit.", [], (.fact "(B) Procedures Not Permitted in an Out-of-hospital Dialysis Unit."), .nonoperative, 39045⟩,
  -- No unit shall provide acute dialysis or any other service which under 105 CMR 130.000 may be provided only at a hospital, nor shall any unit engage in any activity that is permitted only at long-term care facilities or duties under 105 CMR 150.000.
  ⟨.ban, "unit", .yes, .no, "provide acute dialysis or any other service which under 105 CMR 130.000 may be provided only at a hospital, nor shall any unit engage in any activity that is permitted only at long-term care facilities or duties under 105 CMR 150.000", [], (.fact "provide acute dialysis or any other service which under 105 CMR 130.000 may be provided only at a hospital, nor shall any unit engage in any activity that is permitted only at long-term care facilities or duties under 105 CMR 150.000"), .review, 39046⟩
]
def art2643 : Article := ⟨2643,"105 CMR 145.010",art2643p0⟩

-- 105 CMR 145.020 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2644p0 : Array Rule := #[
  -- Back-up Dialysis means dialysis given to a patient in a situation other than the patient's usual dialysis environment.
  ⟨.definition, "Back-up Dialysis", .yes, (.fact "other than the patient's usual dialysis environment"), "dialysis given to a patient in a situation", [], (.fact "dialysis given to a patient in a situation"), .draft, 39047⟩,
  -- Chronic Maintenance Dialysis means the usual periodic dialysis treatments of a patient who has chronic renal disease.
  ⟨.definition, "Chronic Maintenance Dialysis", .yes, .no, "the usual periodic dialysis treatments of a patient who has chronic renal disease", [], (.fact "the usual periodic dialysis treatments of a patient who has chronic renal disease"), .draft, 39048⟩,
  -- Commissioner means the Commissioner of Public Health or his or her designee.
  ⟨.definition, "Commissioner", .yes, .no, "the Commissioner of Public Health or his or her designee", [], (.fact "the Commissioner of Public Health or his or her designee"), .review, 39049⟩,
  -- Department means the Department of Public Health.
  ⟨.definition, "Department", .yes, .no, "the Department of Public Health", [], (.fact "the Department of Public Health"), .draft, 39050⟩,
  -- Direct Care Staff means registered nurses, licensed practical nurses, and trained dialysis technicians who provide direct care to patients undergoing dialysis in the unit.
  ⟨.definition, "Direct Care Staff", .yes, .no, "registered nurses, licensed practical nurses, and trained dialysis technicians who provide direct care to patients undergoing dialysis in the unit", [], (.fact "registered nurses, licensed practical nurses, and trained dialysis technicians who provide direct care to patients undergoing dialysis in the unit"), .review, 39051⟩,
  -- Direct care staff may include charge nurses, but shall not include the nurse manager, nurses assigned to dialysis training, or technicians assigned to dialyzer preparation or reuse, equipment maintenance, and water testing and purification.
  ⟨.permission, "Direct care staff", .yes, .no, "include charge nurses, but shall not include the nurse manager, nurses assigned to dialysis training, or technicians assigned to dialyzer preparation or reuse, equipment maintenance, and water testing and purification", [], (.fact "include charge nurses, but shall not include the nurse manager, nurses assigned to dialysis training, or technicians assigned to dialyzer preparation or reuse, equipment maintenance, and water testing and purification"), .review, 39052⟩,
  -- Governing Body means, in the case of a corporation, the board of directors, or an executive committee thereof empowered under the bylaws of the corporation to supervise the operation of the unit;
  ⟨.definition, "Governing Body", .yes, .no, "in the case of a corporation, the board of directors, or an executive committee thereof empowered under the bylaws of the corporation to supervise the operation of the unit", [], (.fact "in the case of a corporation, the board of directors, or an executive committee thereof empowered under the bylaws of the corporation to supervise the operation of the unit"), .review, 39053⟩,
  -- or in every other case, the owner and such other individuals as are associated with the owner in the management of the unit.
  ⟨.statement, "", .yes, .no, "or in every other case, the owner and such other individuals as are associated with the owner in the management of the unit.", [], (.fact "or in every other case, the owner and such other individuals as are associated with the owner in the management of the unit."), .nonoperative, 39054⟩,
  -- Healthcare-associated Infection (HAl) means a localized or systemic condition that results from an adverse reaction to the presence of an infectious agent or its toxins that:
  ⟨.definition, "Healthcare-associated Infection (HAl)", .yes, .no, "a localized or systemic condition that results from an adverse reaction to the presence of an infectious agent or its toxins that", [], (.fact "a localized or systemic condition that results from an adverse reaction to the presence of an infectious agent or its toxins that"), .review, 39055⟩,
  -- (1) occurs in a patient in an out-of-hospital dialysis unit;
  ⟨.statement, "", .yes, .no, "(1) occurs in a patient in an out-of-hospital dialysis unit;", [], (.fact "(1) occurs in a patient in an out-of-hospital dialysis unit;"), .nonoperative, 39056⟩,
  -- and (2) was not present or incubating at the time of the admission during which the reaction occurs;
  ⟨.statement, "", .yes, .no, "and (2) was not present or incubating at the time of the admission during which the reaction occurs;", [], (.fact "and (2) was not present or incubating at the time of the admission during which the reaction occurs;"), .nonoperative, 39057⟩,
  -- (3) meets the criteria for a specific infection as defined by the federal Centers for Disease Control and Prevention and its National Healthcare Safety Network;
  ⟨.statement, "", .yes, .no, "(3) meets the criteria for a specific infection as defined by the federal Centers for Disease Control and Prevention and its National Healthcare Safety Network;", [], (.fact "(3) meets the criteria for a specific infection as defined by the federal Centers for Disease Control and Prevention and its National Healthcare Safety Network;"), .nonoperative, 39058⟩,
  -- and (4) any additional elements as set forth in administrative guidelines of the Department based on the National Healthcare Safety Network.
  ⟨.statement, "", .yes, .no, "and (4) any additional elements as set forth in administrative guidelines of the Department based on the National Healthcare Safety Network.", [], (.fact "and (4) any additional elements as set forth in administrative guidelines of the Department based on the National Healthcare Safety Network."), .nonoperative, 39059⟩,
  -- Home Hemodialysis means chronic maintenance dialysis performed at home by a trained patient with the assistance of a trained partner.
  ⟨.definition, "Home Hemodialysis", .yes, .no, "chronic maintenance dialysis performed at home by a trained patient with the assistance of a trained partner", [], (.fact "chronic maintenance dialysis performed at home by a trained patient with the assistance of a trained partner"), .draft, 39060⟩,
  -- Home Peritoneal Dialysis means chronic maintenance dialysis performed at home by a trained patient with or without the assistance of a trained partner.
  ⟨.definition, "Home Peritoneal Dialysis", .yes, .no, "chronic maintenance dialysis performed at home by a trained patient with or without the assistance of a trained partner", [], (.fact "chronic maintenance dialysis performed at home by a trained patient with or without the assistance of a trained partner"), .review, 39061⟩,
  -- Licensed or Approved Hospital means any hospital licensed under M.G.L. c. 111, § 51.
  ⟨.definition, "Licensed or Approved Hospital", .yes, .no, "any hospital licensed under M.G.L. c. 111, § 51", [], (.fact "any hospital licensed under M.G.L. c. 111, § 51"), .draft, 39062⟩,
  -- Licensed Practical Nurse means an individual who is currently licensed pursuant to M.G.L. c. 112, § 74A, to practice practical nursing in Massachusetts.
  ⟨.definition, "Licensed Practical Nurse", .yes, .no, "an individual who is currently licensed pursuant to M.G.L. c. 112, § 74A, to practice practical nursing in Massachusetts", [], (.fact "an individual who is currently licensed pursuant to M.G.L. c. 112, § 74A, to practice practical nursing in Massachusetts"), .review, 39063⟩,
  -- National Healthcare Safety Network NHSN means the HAI tracking system by the federal Centers for Disease Control and Prevention.
  ⟨.definition, "National Healthcare Safety Network NHSN", .yes, .no, "the HAI tracking system by the federal Centers for Disease Control and Prevention", [], (.fact "the HAI tracking system by the federal Centers for Disease Control and Prevention"), .review, 39064⟩,
  -- Nurse Practitioner means a nurse who is authorized to practice advanced practice registered nursing as a nurse practitioner by the Board of Registration in Nursing.
  ⟨.definition, "Nurse Practitioner", .yes, .no, "a nurse who is authorized to practice advanced practice registered nursing as a nurse practitioner by the Board of Registration in Nursing", [], (.fact "a nurse who is authorized to practice advanced practice registered nursing as a nurse practitioner by the Board of Registration in Nursing"), .review, 39065⟩,
  -- Original License means the first license issued to a person to maintain the premises named therein, whether upon the initial establishment of the unit or subsequently upon the relocation or transfer of ownership of the unit.
  ⟨.definition, "Original License", (.fact "upon the initial establishment of the unit or subsequently upon the relocation or transfer of ownership of the unit"), .no, "the first license issued to a person to maintain the premises named therein, whether", [], (.fact "the first license issued to a person to maintain the premises named therein, whether"), .review, 39066⟩,
  -- Out-of-hospital Dialysis Unit or Unit means a unit, however named, maintained separate from a licensed or approved hospital or license issued thereto, whether conducted for charity or for profit, for the purpose of providing chronic maintenance dialysis to persons suffering from chronic renal disease and other dialysis as permitted by law.
  ⟨.definition, "Out-of-hospital Dialysis Unit or Unit", .yes, .no, "a unit, however named, maintained separate from a licensed or approved hospital or license issued thereto, whether conducted for charity or for profit, for the purpose of providing chronic maintenance dialysis to persons suffering from chronic renal disease and other dialysis as permitted by law", [], (.fact "a unit, however named, maintained separate from a licensed or approved hospital or license issued thereto, whether conducted for charity or for profit, for the purpose of providing chronic maintenance dialysis to persons suffering from chronic renal disease and other dialysis as permitted by law"), .review, 39067⟩,
  -- It shall not include a dialysis unit maintained as part of a licensed or approved hospital.
  ⟨.ban, "It", .yes, .no, "include a dialysis unit maintained as part of a licensed or approved hospital", [], (.fact "include a dialysis unit maintained as part of a licensed or approved hospital"), .review, 39068⟩,
  -- Person means any individual or his estate upon his death;
  ⟨.definition, "Person", (.fact "upon his death"), .no, "any individual or his estate", [], (.fact "any individual or his estate"), .review, 39069⟩,
  -- or a partnership, corporation, or trust or other unincorporated association;
  ⟨.statement, "", .yes, .no, "or a partnership, corporation, or trust or other unincorporated association;", [], (.fact "or a partnership, corporation, or trust or other unincorporated association;"), .nonoperative, 39070⟩
]
def art2644p1 : Array Rule := #[
  -- or any receiver, trustee, or other liquidating agent of any of the foregoing while acting in such capacity.
  ⟨.statement, "", .yes, .no, "or any receiver, trustee, or other liquidating agent of any of the foregoing while acting in such capacity.", [], (.fact "or any receiver, trustee, or other liquidating agent of any of the foregoing while acting in such capacity."), .nonoperative, 39071⟩,
  -- Physician means an individual who is currently licensed pursuant to M.G.L. c. 112, § 2, to practice medicine or osteopathy in Massachusetts.
  ⟨.definition, "Physician", .yes, .no, "an individual who is currently licensed pursuant to M.G.L. c. 112, § 2, to practice medicine or osteopathy in Massachusetts", [], (.fact "an individual who is currently licensed pursuant to M.G.L. c. 112, § 2, to practice medicine or osteopathy in Massachusetts"), .review, 39072⟩,
  -- Physician Assistant means a person who is licensed by the Board of Registration of Physician Assistants.
  ⟨.definition, "Physician Assistant", .yes, .no, "a person who is licensed by the Board of Registration of Physician Assistants", [], (.fact "a person who is licensed by the Board of Registration of Physician Assistants"), .draft, 39073⟩,
  -- Registered Nurse means an individual who is currently registered pursuant to M.G.L. c. 112, § 74, to practice professional nursing in Massachusetts.
  ⟨.definition, "Registered Nurse", .yes, .no, "an individual who is currently registered pursuant to M.G.L. c. 112, § 74, to practice professional nursing in Massachusetts", [], (.fact "an individual who is currently registered pursuant to M.G.L. c. 112, § 74, to practice professional nursing in Massachusetts"), .review, 39074⟩,
  -- Renewal License means the first and each subsequent renewal of the original license to maintain premises named therein as an out-of-hospital dialysis unit.
  ⟨.definition, "Renewal License", .yes, .no, "the first and each subsequent renewal of the original license to maintain premises named therein as an out-of-hospital dialysis unit", [], (.fact "the first and each subsequent renewal of the original license to maintain premises named therein as an out-of-hospital dialysis unit"), .review, 39075⟩,
  -- Transfer of Ownership includes, in the case of a partnership, any change in partners, and, in the case of a corporation, any transfer of 50% or more of the outstanding shares of stock in such corporation.
  ⟨.inclusion, "Transfer of Ownership", .yes, .no, "in the case of a partnership, any change in partners, and, in the case of a corporation, any transfer of 50% or more of the outstanding shares of stock in such corporation", [], (.fact "in the case of a partnership, any change in partners, and, in the case of a corporation, any transfer of 50% or more of the outstanding shares of stock in such corporation"), .review, 39076⟩
]
def art2644 : Article := ⟨2644,"105 CMR 145.020",(art2644p0 ++ art2644p1)⟩

-- 105 CMR 145.025 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2645p0 : Array Rule := #[
  -- The Department will consider proposals for special projects for the innovative delivery of dialysis services.
  ⟨.procedure, "The Department", .yes, .no, "consider proposals for special projects for the innovative delivery of dialysis services", [], (.fact "consider proposals for special projects for the innovative delivery of dialysis services"), .review, 39077⟩,
  -- No such proposal shall be implemented without prior written approval of the Department.
  ⟨.ban, "such proposal", .yes, .no, "be implemented without prior written approval of the Department", [], (.fact "be implemented without prior written approval of the Department"), .review, 39078⟩,
  -- The Department may impose conditions on special projects as necessary.
  ⟨.permission, "The Department", .yes, .no, "impose conditions on special projects as necessary", [], (.fact "impose conditions on special projects as necessary"), .draft, 39079⟩
]
def art2645 : Article := ⟨2645,"105 CMR 145.025",art2645p0⟩

-- 105 CMR 145.099 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2646p0 : Array Rule := #[
  -- The Department may waive the applicability to a particular unit of one or more of the requirements set forth in 105 CMR 145.000 if:
  ⟨.permission, "The Department", (.fact "if"), .no, "waive the applicability to a particular unit of one or more of the requirements set forth in 105 CMR 145.000", [], (.fact "waive the applicability to a particular unit of one or more of the requirements set forth in 105 CMR 145.000"), .review, 39080⟩,
  -- (A) the Department finds that: (1) compliance would cause undue hardship to the unit;
  ⟨.statement, "", .yes, .no, "(A) the Department finds that: (1) compliance would cause undue hardship to the unit;", [], (.fact "(A) the Department finds that: (1) compliance would cause undue hardship to the unit;"), .nonoperative, 39081⟩,
  -- (2) the unit is in substantial compliance with the spirit of the requirement;
  ⟨.statement, "", .yes, .no, "(2) the unit is in substantial compliance with the spirit of the requirement;", [], (.fact "(2) the unit is in substantial compliance with the spirit of the requirement;"), .nonoperative, 39082⟩,
  -- and (3) the unit's non-compliance does not jeopardize the health or safety of its patients and does not limit the unit's capacity to give adequate care;
  ⟨.statement, "", .yes, .no, "and (3) the unit's non-compliance does not jeopardize the health or safety of its patients and does not limit the unit's capacity to give adequate care;", [], (.fact "and (3) the unit's non-compliance does not jeopardize the health or safety of its patients and does not limit the unit's capacity to give adequate care;"), .nonoperative, 39083⟩,
  -- and (B) the unit provides to the Department written documentation supporting its request for a waiver.
  ⟨.statement, "", .yes, .no, "and (B) the unit provides to the Department written documentation supporting its request for a waiver.", [], (.fact "and (B) the unit provides to the Department written documentation supporting its request for a waiver."), .nonoperative, 39084⟩
]
def art2646 : Article := ⟨2646,"105 CMR 145.099",art2646p0⟩

-- 105 CMR 145.100 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2647p0 : Array Rule := #[
  -- The unit shall have an effective governing body or designated person or persons with full legal authority and responsibility for the governance and operation of the unit;
  ⟨.duty, "The unit", .yes, .no, "have an effective governing body or designated person or persons with full legal authority and responsibility for the governance and operation of the unit", [], (.fact "have an effective governing body or designated person or persons with full legal authority and responsibility for the governance and operation of the unit"), .review, 39085⟩,
  -- establishing and implementing policies regarding management and operations;
  ⟨.statement, "", .yes, .no, "establishing and implementing policies regarding management and operations;", [], (.fact "establishing and implementing policies regarding management and operations;"), .nonoperative, 39086⟩,
  -- oversight and accountability for the quality assessment and performance improvement program;
  ⟨.statement, "", .yes, .no, "oversight and accountability for the quality assessment and performance improvement program;", [], (.fact "oversight and accountability for the quality assessment and performance improvement program;"), .nonoperative, 39087⟩,
  -- and the appointment of a qualified administrator reporting to the governing body who shall be responsible for the day-to­ day operations.
  ⟨.duty, "and the appointment of a qualified administrator reporting to the governing body", (.fact "who"), .no, "be responsible for the day-to­ day operations", [], (.fact "be responsible for the day-to­ day operations"), .review, 39088⟩
]
def art2647 : Article := ⟨2647,"105 CMR 145.100",art2647p0⟩

-- 105 CMR 145.110 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2648p0 : Array Rule := #[
  -- There shall be an administrator responsible for the administration of the unit.
  ⟨.construction, "There", .yes, .no, "be an administrator responsible for the administration of the unit", [], (.fact "be an administrator responsible for the administration of the unit"), .review, 39089⟩,
  -- The administrator must be physically present in the unit as necessary to perform the duties of his or her position.
  ⟨.duty, "The administrator", .yes, .no, "be physically present in the unit as necessary to perform the duties of his or her position", [], (.fact "be physically present in the unit as necessary to perform the duties of his or her position"), .review, 39090⟩
]
def art2648 : Article := ⟨2648,"105 CMR 145.110",art2648p0⟩

-- 105 CMR 145.120 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2649p0 : Array Rule := #[
  -- There shall be a medical director who shall be responsible for planning, organizing, coordinating and directing the unit's professional services and for liaison with the affiliated institutions.
  ⟨.construction, "There", .yes, .no, "be a medical director who shall be responsible for planning, organizing, coordinating and directing the unit's professional services and for liaison with the affiliated institutions", [], (.fact "be a medical director who shall be responsible for planning, organizing, coordinating and directing the unit's professional services and for liaison with the affiliated institutions"), .review, 39091⟩,
  -- The medical director shall be physically present in the unit as necessary to carry out these responsibilities.
  ⟨.duty, "The medical director", .yes, .no, "be physically present in the unit as necessary to carry out these responsibilities", [], (.fact "be physically present in the unit as necessary to carry out these responsibilities"), .review, 39092⟩
]
def art2649 : Article := ⟨2649,"105 CMR 145.120",art2649p0⟩

-- 105 CMR 145.121 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2650p0 : Array Rule := #[
  -- The medical director shall be a physician who is certified, or is an active candidate for certification, by the American Board of Internal Medicine, and who has had at least one year of formal training in chronic renal disease patient care or at least two years of experience in such care.
  ⟨.construction, "The medical director", .yes, .no, "be a physician who is certified, or is an active candidate for certification, by the American Board of Internal Medicine, and who has had at least one year of formal training in chronic renal disease patient care or at least two years of experience in such care", [⟨"at least one year",.ge,1,1,"year"⟩, ⟨"at least two years",.ge,2,1,"year"⟩], (.fact "be a physician who is certified, or is an active candidate for certification, by the American Board of Internal Medicine, and who has had at least one year of formal training in chronic renal disease patient care or at least two years of experience in such care"), .review, 39093⟩,
  -- In either case, a significant portion of the required time shall have been spent working in a dialysis unit that provides maintenance dialysis to patients with chronic renal disease.
  ⟨.duty, "In either case, a significant portion of the required time", .yes, .no, "have been spent working in a dialysis unit that provides maintenance dialysis to patients with chronic renal disease", [], (.fact "have been spent working in a dialysis unit that provides maintenance dialysis to patients with chronic renal disease"), .review, 39094⟩
]
def art2650 : Article := ⟨2650,"105 CMR 145.121",art2650p0⟩

-- 105 CMR 145.122 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2651p0 : Array Rule := #[
  -- The medical director is not required to be a full time employee;
  ⟨.statement, "", .yes, .no, "The medical director is not required to be a full time employee;", [], (.fact "The medical director is not required to be a full time employee;"), .nonoperative, 39095⟩,
  -- provided that he or she devotes sufficient time to ensure the proper provision of professional services in accordance with the unit's by-laws and 105 CMR 145.000.
  ⟨.statement, "", .yes, .no, "provided that he or she devotes sufficient time to ensure the proper provision of professional services in accordance with the unit's by-laws and 105 CMR 145.000.", [], (.fact "provided that he or she devotes sufficient time to ensure the proper provision of professional services in accordance with the unit's by-laws and 105 CMR 145.000."), .nonoperative, 39096⟩
]
def art2651 : Article := ⟨2651,"105 CMR 145.122",art2651p0⟩

-- 105 CMR 145.123 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2652p0 : Array Rule := #[
  -- The position of administrator and medical director may be held by the same person;
  ⟨.permission, "The position of administrator and medical director", .yes, .no, "be held by the same person", [], (.fact "be held by the same person"), .review, 39097⟩,
  -- provided, that such a person is able to carry out both responsibilities.
  ⟨.statement, "", .yes, .no, "provided, that such a person is able to carry out both responsibilities.", [], (.fact "provided, that such a person is able to carry out both responsibilities."), .nonoperative, 39098⟩
]
def art2652 : Article := ⟨2652,"105 CMR 145.123",art2652p0⟩

-- 105 CMR 145.124 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2653p0 : Array Rule := #[
  -- The medical director, with the governing body, shall establish criteria for granting privileges to licensed physicians or other providers.
  ⟨.duty, "The medical director, with the governing body", .yes, .no, "establish criteria for granting privileges to licensed physicians or other providers", [], (.fact "establish criteria for granting privileges to licensed physicians or other providers"), .review, 39099⟩,
  -- The medical director shall review credentials of candidates for medical staff membership and make recommendations to the governing body on the initial appointment of candidates.
  ⟨.duty, "The medical director", .yes, .no, "review credentials of candidates for medical staff membership and make recommendations to the governing body on the initial appointment of candidates", [], (.both (.fact "review credentials of candidates for medical staff membership") (.fact "make recommendations to the governing body on the initial appointment of candidates")), .draft, 39100⟩,
  -- The medical director must periodically conduct appraisals of the members and make recommendations to the governing body for reappointment of medical staff.
  ⟨.duty, "The medical director", .yes, .no, "periodically conduct appraisals of the members and make recommendations to the governing body for reappointment of medical staff", [], (.fact "periodically conduct appraisals of the members and make recommendations to the governing body for reappointment of medical staff"), .review, 39101⟩
]
def art2653 : Article := ⟨2653,"105 CMR 145.124",art2653p0⟩

-- 105 CMR 145.125 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2654p0 : Array Rule := #[
  -- The medical staff must operate pursuant to by-laws and rules approved by the governing body.
  ⟨.duty, "The medical staff", .yes, .no, "operate pursuant to by-laws and rules approved by the governing body", [], (.fact "operate pursuant to by-laws and rules approved by the governing body"), .review, 39102⟩,
  -- The by-laws must describe the organization of the medical staff and set forth rules for its operation.
  ⟨.duty, "The by-laws", .yes, .no, "describe the organization of the medical staff and set forth rules for its operation", [], (.fact "describe the organization of the medical staff and set forth rules for its operation"), .review, 39103⟩,
  -- The by-laws must describe the procedure for applying for medical staff privileges, and the qualifications to be met by a candidate in order for the candidate to be appointed and/or reappointed to the medical staff by the governing body.
  ⟨.duty, "The by-laws", .yes, .no, "describe the procedure for applying for medical staff privileges, and the qualifications to be met by a candidate in order for the candidate to be appointed and/or reappointed to the medical staff by the governing body", [], (.fact "describe the procedure for applying for medical staff privileges, and the qualifications to be met by a candidate in order for the candidate to be appointed and/or reappointed to the medical staff by the governing body"), .review, 39104⟩
]
def art2654 : Article := ⟨2654,"105 CMR 145.125",art2654p0⟩

-- 105 CMR 145.130 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2655p0 : Array Rule := #[
  -- Whenever patients are undergoing treatment in the unit, a physician, physician assistant or nurse practitioner shall be available on-call to provide medical consultation and treatment of patients as needed.
  ⟨.duty, "a physician, physician assistant or nurse practitioner", (.fact "Whenever patients are undergoing treatment in the unit"), .no, "be available on-call to provide medical consultation and treatment of patients as needed", [], (.fact "be available on-call to provide medical consultation and treatment of patients as needed"), .review, 39105⟩,
  -- This practitioner must be on the staff of the unit and must meet such requirements for practice at the unit as the governing body may set forth in the unit by-laws.
  ⟨.duty, "This practitioner", .yes, .no, "be on the staff of the unit and must meet such requirements for practice at the unit as the governing body may set forth in the unit by-laws", [], (.both (.fact "be on the staff of the unit") (.fact "meet such requirements for practice at the unit as the governing body may set forth in the unit by-laws")), .review, 39106⟩,
  -- The medical director may serve in this capacity when on the premises.
  ⟨.permission, "The medical director", (.fact "when on the premises"), .no, "serve in this capacity", [], (.fact "serve in this capacity"), .draft, 39107⟩
]
def art2655 : Article := ⟨2655,"105 CMR 145.130",art2655p0⟩

-- 105 CMR 145.140 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2656p0 : Array Rule := #[
  -- Each unit shall have a nurse manager, who shall direct the nursing staff in the provision of nursing services to patients.
  ⟨.duty, "Each unit", .yes, .no, "have a nurse manager, who shall direct the nursing staff in the provision of nursing services to patients", [], (.fact "have a nurse manager, who shall direct the nursing staff in the provision of nursing services to patients"), .review, 39108⟩
]
def art2656 : Article := ⟨2656,"105 CMR 145.140",art2656p0⟩

-- 105 CMR 145.141 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2657p0 : Array Rule := #[
  -- The nurse manager shall be a registered nurse with at least 12 months experience as a registered nurse and at least six months of experience in dialysis treatment and chronic renal disease patient care.
  ⟨.construction, "The nurse manager", .yes, .no, "be a registered nurse with at least 12 months experience as a registered nurse and at least six months of experience in dialysis treatment and chronic renal disease patient care", [⟨"at least 12 months",.ge,12,1,"month"⟩, ⟨"at least six months",.ge,6,1,"month"⟩], (.fact "be a registered nurse with at least 12 months experience as a registered nurse and at least six months of experience in dialysis treatment and chronic renal disease patient care"), .review, 39109⟩
]
def art2657 : Article := ⟨2657,"105 CMR 145.141",art2657p0⟩

-- 105 CMR 145.142 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2658p0 : Array Rule := #[
  -- The nurse manager shall be a full-time employee of the unit.
  ⟨.construction, "The nurse manager", .yes, .no, "be a full-time employee of the unit", [], (.fact "be a full-time employee of the unit"), .review, 39110⟩
]
def art2658 : Article := ⟨2658,"105 CMR 145.142",art2658p0⟩

-- 105 CMR 145.150 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2659p0 : Array Rule := #[
  -- The unit shall have on duty sufficient direct care nursing personnel to ensure that all patients undergoing dialysis have nursing care, provided by registered nurses or licensed practical nurses trained in chronic dialysis, available at all times at a ratio of at least one direct care staff member to every three patients.
  ⟨.duty, "The unit", .yes, .no, "have on duty sufficient direct care nursing personnel to ensure that all patients undergoing dialysis have nursing care, provided by registered nurses or licensed practical nurses trained in chronic dialysis, available at all times at a ratio of at least one direct care staff member to every three patients", [], (.fact "have on duty sufficient direct care nursing personnel to ensure that all patients undergoing dialysis have nursing care, provided by registered nurses or licensed practical nurses trained in chronic dialysis, available at all times at a ratio of at least one direct care staff member to every three patients"), .review, 39111⟩,
  -- If dialysis is performed in more than one room of the unit, at least one nursing staff member shall be present at all times in each room in which a patient is undergoing dialysis.
  ⟨.duty, "at least one nursing staff member", (.fact "If dialysis is performed in more than one room of the unit"), .no, "be present at all times in each room in which a patient is undergoing dialysis", [], (.fact "be present at all times in each room in which a patient is undergoing dialysis"), .review, 39112⟩
]
def art2659 : Article := ⟨2659,"105 CMR 145.150",art2659p0⟩

-- 105 CMR 145.151 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2660p0 : Array Rule := #[
  -- There shall be at least one registered nurse other than the nurse manager on duty whenever patients are undergoing dialysis in the unit and appropriately trained licensed nursing staff sufficient to meet the needs of the patients.
  ⟨.duty, "There", .yes, (.fact "other than the nurse manager on duty whenever patients are undergoing dialysis in the unit and appropriately trained licensed nursing staff sufficient to meet the needs of the patients"), "be at least one registered nurse", [], (.fact "be at least one registered nurse"), .review, 39113⟩,
  -- A registered nurse may give direct patient care provided that he or she is also available to all patients for provision of any nursing care that must by law be provided by a registered nurse.
  ⟨.permission, "A registered nurse", (.fact "provided that he or she is also available to all patients for provision of any nursing care that must by law be provided by a registered nurse"), .no, "give direct patient care", [], (.fact "give direct patient care"), .review, 39114⟩
]
def art2660 : Article := ⟨2660,"105 CMR 145.151",art2660p0⟩

-- 105 CMR 145.152 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2661p0 : Array Rule := #[
  -- Nursing staff shall have training or experience in chronic maintenance dialysis appropriate to their duties.
  ⟨.duty, "Nursing staff", .yes, .no, "have training or experience in chronic maintenance dialysis appropriate to their duties", [], (.fact "have training or experience in chronic maintenance dialysis appropriate to their duties"), .review, 39115⟩
]
def art2661 : Article := ⟨2661,"105 CMR 145.152",art2661p0⟩

-- 105 CMR 145.153 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2662p0 : Array Rule := #[
  -- Clinical hemodialysis technicians trained in chronic dialysis may assist the licensed nursing staff and be given responsibilities appropriate to their training and experience.
  ⟨.permission, "Clinical hemodialysis technicians trained in chronic dialysis", .yes, .no, "assist the licensed nursing staff and be given responsibilities appropriate to their training and experience", [], (.fact "assist the licensed nursing staff and be given responsibilities appropriate to their training and experience"), .review, 39116⟩,
  -- Such responsibilities may include starting and ending dialysis, maintenance and use of dialysis equipment, surveillance of the patient's condition during dialysis, and administration of agents prescribed for regulation of blood clotting mechanisms as part of the dialysis process.
  ⟨.permission, "Such responsibilities", .yes, .no, "include starting and ending dialysis, maintenance and use of dialysis equipment, surveillance of the patient's condition during dialysis, and administration of agents prescribed for regulation of blood clotting mechanisms as part of the dialysis process", [], (.fact "include starting and ending dialysis, maintenance and use of dialysis equipment, surveillance of the patient's condition during dialysis, and administration of agents prescribed for regulation of blood clotting mechanisms as part of the dialysis process"), .review, 39117⟩
]
def art2662 : Article := ⟨2662,"105 CMR 145.153",art2662p0⟩

-- 105 CMR 145.160 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2663p0 : Array Rule := #[
  -- The unit shall make available to each patient, when needed, either through its own resources or through affiliations under 105 CMR 145.300, or through another institution or agency under written agreement, the following professional services: social services, dietary counseling, mental health services and vocational counseling.
  ⟨.duty, "The unit", (.fact "when needed, either through its own resources or through affiliations under 105 CMR 145.300, or through another institution or agency under written agreement, the following professional services: social services, dietary counseling, mental health services and vocational counseling"), .no, "make available to each patient", [], (.fact "make available to each patient"), .review, 39118⟩
]
def art2663 : Article := ⟨2663,"105 CMR 145.160",art2663p0⟩

-- 105 CMR 145.200 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2664p0 : Array Rule := #[
  -- The dialysis area shall be separate from other patient care and administrative activities and shall not be located in an area that provides access to such other areas.
  ⟨.duty, "The dialysis area", .yes, .no, "be separate from other patient care and administrative activities and shall not be located in an area that provides access to such other areas", [], (.fact "be separate from other patient care and administrative activities and shall not be located in an area that provides access to such other areas"), .review, 39119⟩
]
def art2664 : Article := ⟨2664,"105 CMR 145.200",art2664p0⟩

-- 105 CMR 145.210 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2665p0 : Array Rule := #[
  -- There shall be space between beds, in addition to that necessary for associated equipment, sufficient to allow access to provide needed care and services, prevent cross contamination, and to accommodate medical emergency equipment and staff access to the patient by at least two persons.
  ⟨.duty, "There", .yes, .no, "be space between beds, in addition to that necessary for associated equipment, sufficient to allow access to provide needed care and services, prevent cross contamination, and to accommodate medical emergency equipment and staff access to the patient by at least two persons", [⟨"at least two persons",.ge,2,1,"person"⟩], (.fact "be space between beds, in addition to that necessary for associated equipment, sufficient to allow access to provide needed care and services, prevent cross contamination, and to accommodate medical emergency equipment and staff access to the patient by at least two persons"), .review, 39120⟩
]
def art2665 : Article := ⟨2665,"105 CMR 145.210",art2665p0⟩

-- 105 CMR 145.220 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2666p0 : Array Rule := #[
  -- A room shall be provided for isolation of potentially infectious patients which shall be physically separated from any other dialysis area, and shall be used in accordance with written policies approved by the medical director and nurse manger that provide for infection control procedures.
  ⟨.duty, "A room", .yes, .no, "be provided for isolation of potentially infectious patients which shall be physically separated from any other dialysis area, and shall be used in accordance with written policies approved by the medical director and nurse manger that provide for infection control procedures", [], (.fact "be provided for isolation of potentially infectious patients which shall be physically separated from any other dialysis area, and shall be used in accordance with written policies approved by the medical director and nurse manger that provide for infection control procedures"), .review, 39121⟩,
  -- The isolation room must be at least 110 square feet and must be equipped with a handwashing sink.
  ⟨.duty, "The isolation room", .yes, .no, "be at least 110 square feet and must be equipped with a handwashing sink", [], (.both (.fact "be at least 110 square feet") (.fact "be equipped with a handwashing sink")), .review, 39122⟩
]
def art2666 : Article := ⟨2666,"105 CMR 145.220",art2666p0⟩

-- 105 CMR 145.225 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2667p0 : Array Rule := #[
  -- If home training is provided in the dialysis unit, a private treatment area of at least 120 square feet shall be provided for patients who are being trained to use dialysis equipment at home.
  ⟨.duty, "a private treatment area of at least 120 square feet", (.fact "If home training is provided in the dialysis unit"), .no, "be provided for patients who are being trained to use dialysis equipment at home", [], (.fact "be provided for patients who are being trained to use dialysis equipment at home"), .review, 39123⟩,
  -- The home training room must contain a work counter, handwashing facilities and a separate drain for fluid disposal.
  ⟨.duty, "The home training room", .yes, .no, "contain a work counter, handwashing facilities and a separate drain for fluid disposal", [], (.fact "contain a work counter, handwashing facilities and a separate drain for fluid disposal"), .review, 39124⟩
]
def art2667 : Article := ⟨2667,"105 CMR 145.225",art2667p0⟩

-- 105 CMR 145.230 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2668p0 : Array Rule := #[
  -- There shall be adequate provision for the following support spaces in conveniently accessible locations:
  ⟨.duty, "There", .yes, .no, "be adequate provision for the following support spaces in conveniently accessible locations", [], (.fact "be adequate provision for the following support spaces in conveniently accessible locations"), .review, 39125⟩,
  -- (A) Space for patients’ belongings;
  ⟨.statement, "", .yes, .no, "(A) Space for patients’ belongings;", [], (.fact "(A) Space for patients’ belongings;"), .nonoperative, 39126⟩,
  -- (B) Toilet and handwashing facilities for patients;
  ⟨.statement, "", .yes, .no, "(B) Toilet and handwashing facilities for patients;", [], (.fact "(B) Toilet and handwashing facilities for patients;"), .nonoperative, 39127⟩,
  -- (C) Toilet and handwashing facilities for staff;
  ⟨.statement, "", .yes, .no, "(C) Toilet and handwashing facilities for staff;", [], (.fact "(C) Toilet and handwashing facilities for staff;"), .nonoperative, 39128⟩,
  -- (D) Examination room with handwashing facilities;
  ⟨.statement, "", .yes, .no, "(D) Examination room with handwashing facilities;", [], (.fact "(D) Examination room with handwashing facilities;"), .nonoperative, 39129⟩,
  -- (E) Medication station with work counter and handwashing facilities;
  ⟨.statement, "", .yes, .no, "(E) Medication station with work counter and handwashing facilities;", [], (.fact "(E) Medication station with work counter and handwashing facilities;"), .nonoperative, 39130⟩,
  -- (F) Clean supply storage room; (G) Soiled workroom equipped with flushing rim sink, handwashing facilities, work counter, storage cabinets, waste receptacles, and soiled linen receptacle;
  ⟨.statement, "", .yes, .no, "(F) Clean supply storage room; (G) Soiled workroom equipped with flushing rim sink, handwashing facilities, work counter, storage cabinets, waste receptacles, and soiled linen receptacle;", [], (.fact "(F) Clean supply storage room; (G) Soiled workroom equipped with flushing rim sink, handwashing facilities, work counter, storage cabinets, waste receptacles, and soiled linen receptacle;"), .nonoperative, 39131⟩,
  -- (H) Housekeeping room with floor receptor sink;
  ⟨.statement, "", .yes, .no, "(H) Housekeeping room with floor receptor sink;", [], (.fact "(H) Housekeeping room with floor receptor sink;"), .nonoperative, 39132⟩,
  -- and (I) Reprocessing room. If dialyzers are reused, the unit must contain a reprocessing room sized to perform the required functions.
  ⟨.duty, "and (I) Reprocessing room. the unit", (.fact "If dialyzers are reused"), .no, "contain a reprocessing room sized to perform the required functions", [], (.fact "contain a reprocessing room sized to perform the required functions"), .review, 39133⟩,
  -- The reprocessing room must provide for one-way flow of materials from soiled to clean.
  ⟨.duty, "The reprocessing room", .yes, .no, "provide for one-way flow of materials from soiled to clean", [], (.fact "provide for one-way flow of materials from soiled to clean"), .draft, 39134⟩,
  -- The reprocessing room must have provisions for refrigeration for temporary storage of dialyzers, decontamination/cleaning areas, sinks, a packaging area, and dialyzer storage cabinets.
  ⟨.duty, "The reprocessing room", .yes, .no, "have provisions for refrigeration for temporary storage of dialyzers, decontamination/cleaning areas, sinks, a packaging area, and dialyzer storage cabinets", [], (.fact "have provisions for refrigeration for temporary storage of dialyzers, decontamination/cleaning areas, sinks, a packaging area, and dialyzer storage cabinets"), .review, 39135⟩
]
def art2668 : Article := ⟨2668,"105 CMR 145.230",art2668p0⟩

-- 105 CMR 145.240 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2669p0 : Array Rule := #[
  -- The unit shall provide sufficient sinks with warm water and soap available in the treatment area to facilitate handwashing.
  ⟨.duty, "The unit", .yes, .no, "provide sufficient sinks with warm water and soap available in the treatment area to facilitate handwashing", [], (.fact "provide sufficient sinks with warm water and soap available in the treatment area to facilitate handwashing"), .review, 39136⟩
]
def art2669 : Article := ⟨2669,"105 CMR 145.240",art2669p0⟩

-- 105 CMR 145.245 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2670p0 : Array Rule := #[
  -- The unit shall provide all rooms that do not have direct access to the outside with satisfactory mechanical ventilation.
  ⟨.duty, "The unit", .yes, .no, "provide all rooms that do not have direct access to the outside with satisfactory mechanical ventilation", [], (.fact "provide all rooms that do not have direct access to the outside with satisfactory mechanical ventilation"), .draft, 39137⟩,
  -- The unit shall provide mechanical exhaust ventilation in the isolation room, toilet rooms, soiled workroom, housekeeping room and reprocessing room.
  ⟨.duty, "The unit", .yes, .no, "provide mechanical exhaust ventilation in the isolation room, toilet rooms, soiled workroom, housekeeping room and reprocessing room", [], (.fact "provide mechanical exhaust ventilation in the isolation room, toilet rooms, soiled workroom, housekeeping room and reprocessing room"), .review, 39138⟩
]
def art2670 : Article := ⟨2670,"105 CMR 145.245",art2670p0⟩

-- 105 CMR 145.250 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2671p0 : Array Rule := #[
  -- The premises shall be maintained in good repair and in compliance with 105 CMR 410.000: Minimum Standards of Fitness for Human Habitation (State Sanitary Code: Chapter II) at all times.
  ⟨.duty, "The premises", .yes, .no, "be maintained in good repair and in compliance with 105 CMR 410.000: Minimum Standards of Fitness for Human Habitation (State Sanitary Code: Chapter II) at all times", [], (.fact "be maintained in good repair and in compliance with 105 CMR 410.000: Minimum Standards of Fitness for Human Habitation (State Sanitary Code: Chapter II) at all times"), .review, 39139⟩
]
def art2671 : Article := ⟨2671,"105 CMR 145.250",art2671p0⟩

-- 105 CMR 145.260 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2672p0 : Array Rule := #[
  -- The unit shall make arrangements for the cleaning of linen unless only disposable linen is used.
  ⟨.duty, "The unit", .yes, (.fact "unless only disposable linen is used"), "make arrangements for the cleaning of linen", [], (.fact "make arrangements for the cleaning of linen"), .draft, 39140⟩,
  -- Space and equipment shall be provided for the handling and separate storage of soiled and clean linen.
  ⟨.duty, "Space and equipment", .yes, .no, "be provided for the handling and separate storage of soiled and clean linen", [], (.fact "be provided for the handling and separate storage of soiled and clean linen"), .review, 39141⟩
]
def art2672 : Article := ⟨2672,"105 CMR 145.260",art2672p0⟩

-- 105 CMR 145.270 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2673p0 : Array Rule := #[
  -- Water and equipment used for dialysis must meet the water and dialysate quality standards and equipment requirements as issued by the Department in guidelines, based on standards issued by the Association for the Advancement of Medical Instrumentation (AAMI).
  ⟨.duty, "Water and equipment used for dialysis", .yes, .no, "meet the water and dialysate quality standards and equipment requirements as issued by the Department in guidelines, based on standards issued by the Association for the Advancement of Medical Instrumentation (AAMI)", [], (.fact "meet the water and dialysate quality standards and equipment requirements as issued by the Department in guidelines, based on standards issued by the Association for the Advancement of Medical Instrumentation (AAMI)"), .review, 39142⟩,
  -- (A) Non-municipal Water System. Where the water supply is not the municipal water system, the unit must obtain written approval of the source of the water supply from the local Board of Health.
  ⟨.duty, "Non-municipal Water System. the unit", (.fact "Where the water supply is not the municipal water system"), .no, "obtain written approval of the source of the water supply from the local Board of Health", [], (.fact "obtain written approval of the source of the water supply from the local Board of Health"), .review, 39143⟩,
  -- (B) Connections to Other Piping. The water system shall have no connection to another piping system or to any fixture that presents a foreseeable risk of contamination of the water supply.
  ⟨.duty, "Connections to Other Piping. The water system", .yes, .no, "have no connection to another piping system or to any fixture that presents a foreseeable risk of contamination of the water supply", [], (.fact "have no connection to another piping system or to any fixture that presents a foreseeable risk of contamination of the water supply"), .review, 39144⟩
]
def art2673 : Article := ⟨2673,"105 CMR 145.270",art2673p0⟩

-- 105 CMR 145.280 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2674p0 : Array Rule := #[
  -- The unit shall provide appropriate equipment and employ sanitary procedures for the collection, storage, and disposal of all solid wastes, including garbage, rubbish and other refuse, biological wastes and infectious materials.
  ⟨.duty, "The unit", .yes, .no, "provide appropriate equipment and employ sanitary procedures for the collection, storage, and disposal of all solid wastes, including garbage, rubbish and other refuse, biological wastes and infectious materials", [], (.fact "provide appropriate equipment and employ sanitary procedures for the collection, storage, and disposal of all solid wastes, including garbage, rubbish and other refuse, biological wastes and infectious materials"), .review, 39145⟩,
  -- (A) Disposal of Infectious and Contaminated Waste.
  ⟨.statement, "", .yes, .no, "(A) Disposal of Infectious and Contaminated Waste.", [], (.fact "(A) Disposal of Infectious and Contaminated Waste."), .nonoperative, 39146⟩,
  -- The unit shall dispose of infectious or physically dangerous medical or biological waste in accordance with 105 CMR 480.000: Minimum Requirements for the Management of Medical or Biological Waste (State Sanitary Code Chapter VIII).
  ⟨.duty, "The unit", .yes, .no, "dispose of infectious or physically dangerous medical or biological waste in accordance with 105 CMR 480.000: Minimum Requirements for the Management of Medical or Biological Waste (State Sanitary Code Chapter VIII)", [], (.fact "dispose of infectious or physically dangerous medical or biological waste in accordance with 105 CMR 480.000: Minimum Requirements for the Management of Medical or Biological Waste (State Sanitary Code Chapter VIII)"), .review, 39147⟩,
  -- The unit is responsible for the disposal of medical or biological waste generated on its licensed premises and for any such waste generated at any home dialysis program for which the unit provides supplies and services pursuant to 105 CMR 145.825 and 105 CMR 145.830.
  ⟨.statement, "", .yes, .no, "The unit is responsible for the disposal of medical or biological waste generated on its licensed premises and for any such waste generated at any home dialysis program for which the unit provides supplies and services pursuant to 105 CMR 145.825 and 105 CMR 145.830.", [], (.fact "The unit is responsible for the disposal of medical or biological waste generated on its licensed premises and for any such waste generated at any home dialysis program for which the unit provides supplies and services pursuant to 105 CMR 145.825 and 105 CMR 145.830."), .nonoperative, 39148⟩,
  -- (B) Disposal of Non-contaminated Solid Wastes.
  ⟨.statement, "", .yes, .no, "(B) Disposal of Non-contaminated Solid Wastes.", [], (.fact "(B) Disposal of Non-contaminated Solid Wastes."), .nonoperative, 39149⟩,
  -- Non-contaminated solid wastes shall be collected, stored, and disposed of in a manner that will prevent the transmission of disease, not to create a nuisance or fire hazard and not to provide a breeding place for insects or rodents.
  ⟨.duty, "Non-contaminated solid wastes", .yes, .no, "be collected, stored, and disposed of in a manner that will prevent the transmission of disease, not to create a nuisance or fire hazard and not to provide a breeding place for insects or rodents", [], (.fact "be collected, stored, and disposed of in a manner that will prevent the transmission of disease, not to create a nuisance or fire hazard and not to provide a breeding place for insects or rodents"), .review, 39150⟩,
  -- Such solid wastes shall be stored, either indoors or out-doors, in a sanitary rodent-proof, fire-proof, non-absorbent, water-tight container.
  ⟨.duty, "Such solid wastes", .yes, .no, "be stored, either indoors or out-doors, in a sanitary rodent-proof, fire-proof, non-absorbent, water-tight container", [], (.fact "be stored, either indoors or out-doors, in a sanitary rodent-proof, fire-proof, non-absorbent, water-tight container"), .review, 39151⟩,
  -- (C) Containers for Waste Disposal.
  ⟨.statement, "", .yes, .no, "(C) Containers for Waste Disposal.", [], (.fact "(C) Containers for Waste Disposal."), .nonoperative, 39152⟩,
  -- Containers used to collect or store solid wastes shall be emptied and cleaned as necessary to maintain a sanitary environment.
  ⟨.duty, "Containers used to collect or store solid wastes", .yes, .no, "be emptied and cleaned as necessary to maintain a sanitary environment", [], (.fact "be emptied and cleaned as necessary to maintain a sanitary environment"), .review, 39153⟩
]
def art2674 : Article := ⟨2674,"105 CMR 145.280",art2674p0⟩

-- 105 CMR 145.290 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2675p0 : Array Rule := #[
  -- (A) The unit shall have and must follow written policies and procedures approved by the medical director and nurse manager for infection control within the unit.
  ⟨.duty, "The unit", .yes, .no, "have and must follow written policies and procedures approved by the medical director and nurse manager for infection control within the unit", [], (.both (.fact "have") (.fact "follow written policies and procedures approved by the medical director and nurse manager for infection control within the unit")), .review, 39154⟩,
  -- (B) Such policies and procedures shall include, but need not be limited to the following:
  ⟨.inclusion, "Such policies and procedures", .yes, .no, "but need not be limited to the following", [], (.fact "but need not be limited to the following"), .review, 39155⟩,
  -- (1) Standards and procedures for housekeeping and sanitation;
  ⟨.statement, "", .yes, .no, "(1) Standards and procedures for housekeeping and sanitation;", [], (.fact "(1) Standards and procedures for housekeeping and sanitation;"), .nonoperative, 39156⟩,
  -- (2) Standards and procedures for aseptic techniques to be used;
  ⟨.statement, "", .yes, .no, "(2) Standards and procedures for aseptic techniques to be used;", [], (.fact "(2) Standards and procedures for aseptic techniques to be used;"), .nonoperative, 39157⟩,
  -- (3) Procedures for surveillance, reporting, evaluating, and keeping records of infections among patients and personnel, with particular emphasis on sub-clinical hepatitis;
  ⟨.statement, "", .yes, .no, "(3) Procedures for surveillance, reporting, evaluating, and keeping records of infections among patients and personnel, with particular emphasis on sub-clinical hepatitis;", [], (.fact "(3) Procedures for surveillance, reporting, evaluating, and keeping records of infections among patients and personnel, with particular emphasis on sub-clinical hepatitis;"), .nonoperative, 39158⟩,
  -- (4) A definition of hepatitis infection for the purpose of such surveillance, and specific indications of the need for and procedures to be used in isolation;
  ⟨.purpose, "A definition of hepatitis infection for the", .yes, .no, "such surveillance, and specific indications of the need for and procedures to be used in isolation", [], (.fact "such surveillance, and specific indications of the need for and procedures to be used in isolation"), .review, 39159⟩,
  -- and (5) A policy pertaining to eating and drinking in the dialysis area or areas.
  ⟨.statement, "", .yes, .no, "and (5) A policy pertaining to eating and drinking in the dialysis area or areas.", [], (.fact "and (5) A policy pertaining to eating and drinking in the dialysis area or areas."), .nonoperative, 39160⟩
]
def art2675 : Article := ⟨2675,"105 CMR 145.290",art2675p0⟩

-- 105 CMR 145.291 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2676p0 : Array Rule := #[
  -- (A) An emergency source of electrical power shall be provided on the premises of the dialysis facility.
  ⟨.duty, "An emergency source of electrical power", .yes, .no, "be provided on the premises of the dialysis facility", [], (.fact "be provided on the premises of the dialysis facility"), .review, 39161⟩,
  -- (B) The source of the emergency electrical service shall be as follows: an emergency electrical generating set, including prime mover and generator, equipped with an automatic transfer switch, which will transfer within ten seconds, and shall be reserved exclusively for supplying the emergency electrical system.
  ⟨.duty, "The source of the emergency electrical service", .yes, .no, "be as follows: an emergency electrical generating set, including prime mover and generator, equipped with an automatic transfer switch, which will transfer within ten seconds, and shall be reserved exclusively for supplying the emergency electrical system", [], (.both (.fact "be as follows: an emergency electrical generating set, including prime mover and generator, equipped with an automatic transfer switch, which will transfer within ten seconds,") (.fact "be reserved exclusively for supplying the emergency electrical system")), .review, 39162⟩,
  -- The generator set(s) shall have sufficient capacity and proper rating to meet the maximum expected demand of the Essential Electrical System at any one time.
  ⟨.duty, "The generator set(s)", .yes, .no, "have sufficient capacity and proper rating to meet the maximum expected demand of the Essential Electrical System at any one time", [], (.fact "have sufficient capacity and proper rating to meet the maximum expected demand of the Essential Electrical System at any one time"), .review, 39163⟩,
  -- (C) The emergency electrical services shall be provided to circuits as follows:
  ⟨.duty, "The emergency electrical services", .yes, .no, "be provided to circuits as follows", [], (.fact "be provided to circuits as follows"), .review, 39164⟩,
  -- (1) Lighting. (a) All task lighting, exitways, exit signs, exit directional signs, exit doorways, stairways, corridors, and lobby.
  ⟨.statement, "", .yes, .no, "(1) Lighting. (a) All task lighting, exitways, exit signs, exit directional signs, exit doorways, stairways, corridors, and lobby.", [], (.fact "(1) Lighting. (a) All task lighting, exitways, exit signs, exit directional signs, exit doorways, stairways, corridors, and lobby."), .nonoperative, 39165⟩,
  -- (b) Patient treatment rooms/cubicles, nursing station, medication preparation area, clean workroom, soiled workroom, equipment storage room, mechanical rooms and patient lounge area.
  ⟨.statement, "", .yes, .no, "(b) Patient treatment rooms/cubicles, nursing station, medication preparation area, clean workroom, soiled workroom, equipment storage room, mechanical rooms and patient lounge area.", [], (.fact "(b) Patient treatment rooms/cubicles, nursing station, medication preparation area, clean workroom, soiled workroom, equipment storage room, mechanical rooms and patient lounge area."), .nonoperative, 39166⟩,
  -- (c) Generator set location and switch gear location.
  ⟨.statement, "", .yes, .no, "(c) Generator set location and switch gear location.", [], (.fact "(c) Generator set location and switch gear location."), .nonoperative, 39167⟩,
  -- (2) Equipment. (a) Dialysis distribution systems and related equipment, and, if provided, the water treatment system.
  ⟨.statement, "", .yes, .no, "(2) Equipment. (a) Dialysis distribution systems and related equipment, and, if provided, the water treatment system.", [], (.fact "(2) Equipment. (a) Dialysis distribution systems and related equipment, and, if provided, the water treatment system."), .nonoperative, 39168⟩,
  -- (b) A minimum of one duplex receptacle on each side of patient bed or chair.
  ⟨.statement, "", .yes, .no, "(b) A minimum of one duplex receptacle on each side of patient bed or chair.", [], (.fact "(b) A minimum of one duplex receptacle on each side of patient bed or chair."), .nonoperative, 39169⟩,
  -- (c) One duplex receptacle in the equipment breakdown room.
  ⟨.statement, "", .yes, .no, "(c) One duplex receptacle in the equipment breakdown room.", [], (.fact "(c) One duplex receptacle in the equipment breakdown room."), .nonoperative, 39170⟩,
  -- (d) Corridor receptacles in the patient treatment area.
  ⟨.statement, "", .yes, .no, "(d) Corridor receptacles in the patient treatment area.", [], (.fact "(d) Corridor receptacles in the patient treatment area."), .nonoperative, 39171⟩,
  -- (e) Essential refrigerators. (f) Telephone equipment, nurses call and intercom systems that depend on electrical power supplied by the facility.
  ⟨.statement, "", .yes, .no, "(e) Essential refrigerators. (f) Telephone equipment, nurses call and intercom systems that depend on electrical power supplied by the facility.", [], (.fact "(e) Essential refrigerators. (f) Telephone equipment, nurses call and intercom systems that depend on electrical power supplied by the facility."), .nonoperative, 39172⟩,
  -- (g) Central batch delivery equipment and related systems, if provided.
  ⟨.statement, "", .yes, .no, "(g) Central batch delivery equipment and related systems, if provided.", [], (.fact "(g) Central batch delivery equipment and related systems, if provided."), .nonoperative, 39173⟩,
  -- (h) HVAC systems. (i) Fire alarm and extinguishing systems.
  ⟨.statement, "", .yes, .no, "(h) HVAC systems. (i) Fire alarm and extinguishing systems.", [], (.fact "(h) HVAC systems. (i) Fire alarm and extinguishing systems."), .nonoperative, 39174⟩,
  -- (D) The generator must be checked at least quarterly under the operating load to ensure its proper operation.
  ⟨.duty, "The generator", .yes, .no, "be checked at least quarterly under the operating load to ensure its proper operation", [], (.fact "be checked at least quarterly under the operating load to ensure its proper operation"), .review, 39175⟩,
  -- (E) Records of routine tests as well as periodic maintenance checks must be maintained in the facility's files and be available for review.
  ⟨.duty, "Records of routine tests as well as periodic maintenance checks", .yes, .no, "be maintained in the facility's files and be available for review", [], (.fact "be maintained in the facility's files and be available for review"), .review, 39176⟩
]
def art2676 : Article := ⟨2676,"105 CMR 145.291",art2676p0⟩

-- 105 CMR 145.300 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2677p0 : Array Rule := #[
  -- The unit shall affiliate with licensed or approved hospitals, other institutions, and agencies in such a manner as to ensure that its patients, whether dialyzed at the unit or at home, can receive inpatient care, routine and emergency dialysis and other hospital services, and emergency medical care 24 hours a day, seven days a week.
  ⟨.duty, "The unit", .yes, .no, "affiliate with licensed or approved hospitals, other institutions, and agencies in such a manner as to ensure that its patients, whether dialyzed at the unit or at home, can receive inpatient care, routine and emergency dialysis and other hospital services, and emergency medical care 24 hours a day, seven days a week", [], (.fact "affiliate with licensed or approved hospitals, other institutions, and agencies in such a manner as to ensure that its patients, whether dialyzed at the unit or at home, can receive inpatient care, routine and emergency dialysis and other hospital services, and emergency medical care 24 hours a day, seven days a week"), .review, 39177⟩,
  -- The agreement must ensure that hospital services are available promptly to the unit’s patients when needed and include reasonable assurances that patients from the unit are accepted and treated in emergencies.
  ⟨.duty, "The agreement", (.fact "when needed and include reasonable assurances that patients from the unit are accepted and treated in emergencies"), .no, "ensure that hospital services are available promptly to the unit’s patients", [], (.fact "ensure that hospital services are available promptly to the unit’s patients"), .review, 39178⟩
]
def art2677 : Article := ⟨2677,"105 CMR 145.300",art2677p0⟩

-- 105 CMR 145.330 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2678p0 : Array Rule := #[
  -- The unit shall have an affiliation agreement with at least one hospital for kidney transplantation services, including:
  ⟨.duty, "The unit", .yes, .no, "have an affiliation agreement with at least one hospital for kidney transplantation services, including", [], (.fact "have an affiliation agreement with at least one hospital for kidney transplantation services, including"), .review, 39179⟩,
  -- (A) Tissue typing and matching, surgical transplant capability, kidney perfusion or other storage devices, immunology services directly or by affiliation;
  ⟨.statement, "", .yes, .no, "(A) Tissue typing and matching, surgical transplant capability, kidney perfusion or other storage devices, immunology services directly or by affiliation;", [], (.fact "(A) Tissue typing and matching, surgical transplant capability, kidney perfusion or other storage devices, immunology services directly or by affiliation;"), .nonoperative, 39180⟩,
  -- (B) Availability of surgeons qualified by skill or training in the transplantation of kidneys;
  ⟨.statement, "", .yes, .no, "(B) Availability of surgeons qualified by skill or training in the transplantation of kidneys;", [], (.fact "(B) Availability of surgeons qualified by skill or training in the transplantation of kidneys;"), .nonoperative, 39181⟩,
  -- (C) Availability of physicians qualified by skill or training in the management of post transplant patients.
  ⟨.statement, "", .yes, .no, "(C) Availability of physicians qualified by skill or training in the management of post transplant patients.", [], (.fact "(C) Availability of physicians qualified by skill or training in the management of post transplant patients."), .nonoperative, 39182⟩
]
def art2678 : Article := ⟨2678,"105 CMR 145.330",art2678p0⟩

-- 105 CMR 145.340 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2679p0 : Array Rule := #[
  -- The unit shall have an affiliation agreement with at least one hospital or out-of-hospital dialysis unit for provision of home dialysis training program conforming to 105 CMR 145.800 through 145.850 if such a program is not provided by the unit.
  ⟨.duty, "The unit", (.fact "if such a program is not provided by the unit"), .no, "have an affiliation agreement with at least one hospital or out-of-hospital dialysis unit for provision of home dialysis training program conforming to 105 CMR 145.800 through 145.850", [], (.fact "have an affiliation agreement with at least one hospital or out-of-hospital dialysis unit for provision of home dialysis training program conforming to 105 CMR 145.800 through 145.850"), .review, 39183⟩
]
def art2679 : Article := ⟨2679,"105 CMR 145.340",art2679p0⟩

-- 105 CMR 145.360 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2680p0 : Array Rule := #[
  -- Every affiliation agreement shall be in writing and shall set forth the policies and procedures that will govern the referral and transfer of patients between the unit and the licensed or approved hospital affiliated institution or agency, including patient care referral information.
  ⟨.duty, "Every affiliation agreement", .yes, .no, "be in writing and shall set forth the policies and procedures that will govern the referral and transfer of patients between the unit and the licensed or approved hospital affiliated institution or agency, including patient care referral information", [], (.both (.fact "be in writing") (.fact "set forth the policies and procedures that will govern the referral and transfer of patients between the unit and the licensed or approved hospital affiliated institution or agency, including patient care referral information")), .review, 39184⟩
]
def art2680 : Article := ⟨2680,"105 CMR 145.360",art2680p0⟩

-- 105 CMR 145.370 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2681p0 : Array Rule := #[
  -- Units near to or accessible to hospitals in other states may maintain affiliation with those hospitals for purposes of 105 CMR 145.310, 145.320, and 145.330 provided, that those hospitals have been approved to provide chronic maintenance dialysis or transplantation services by the respective state's designated authority or the federal government.
  ⟨.permission, "Units near to or accessible to hospitals in other states", .yes, .no, "maintain affiliation with those hospitals for purposes of 105 CMR 145.310, 145.320, and 145.330 provided, that those hospitals have been approved to provide chronic maintenance dialysis or transplantation services by the respective state's designated authority or the federal government", [], (.fact "maintain affiliation with those hospitals for purposes of 105 CMR 145.310, 145.320, and 145.330 provided, that those hospitals have been approved to provide chronic maintenance dialysis or transplantation services by the respective state's designated authority or the federal government"), .review, 39185⟩
]
def art2681 : Article := ⟨2681,"105 CMR 145.370",art2681p0⟩

-- 105 CMR 145.400 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2682p0 : Array Rule := #[
  -- A patient beginning dialysis or transferring from another dialysis unit shall be admitted to the unit only after completion of a written evaluation by a physician on staff at the out-of­ hospital dialysis unit.
  ⟨.duty, "A patient beginning dialysis or transferring from another dialysis unit", .yes, .no, "be admitted to the unit only after completion of a written evaluation by a physician on staff at the out-of­ hospital dialysis unit", [], (.fact "be admitted to the unit only after completion of a written evaluation by a physician on staff at the out-of­ hospital dialysis unit"), .review, 39186⟩,
  -- Written admission criteria must be developed to identify patients who require initiation of dialysis in a hospital, prior to transfer to an out-of-hospital dialysis unit.
  ⟨.duty, "Written admission criteria", .yes, .no, "be developed to identify patients who require initiation of dialysis in a hospital, prior to transfer to an out-of-hospital dialysis unit", [], (.fact "be developed to identify patients who require initiation of dialysis in a hospital, prior to transfer to an out-of-hospital dialysis unit"), .review, 39187⟩
]
def art2682 : Article := ⟨2682,"105 CMR 145.400",art2682p0⟩

-- 105 CMR 145.410 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2683p0 : Array Rule := #[
  -- The care of each patient at the unit shall be under the supervision of a qualified physician, physician assistant, or nurse practitioner of the patient's choice or acceptable to the patient.
  ⟨.duty, "The care of each patient at the unit", .yes, .no, "be under the supervision of a qualified physician, physician assistant, or nurse practitioner of the patient's choice or acceptable to the patient", [], (.fact "be under the supervision of a qualified physician, physician assistant, or nurse practitioner of the patient's choice or acceptable to the patient"), .review, 39188⟩,
  -- This practitioner must be on the staff of the unit and must meet such requirements for practice at the unit as the governing body may set forth in the unit by-laws.
  ⟨.duty, "This practitioner", .yes, .no, "be on the staff of the unit and must meet such requirements for practice at the unit as the governing body may set forth in the unit by-laws", [], (.both (.fact "be on the staff of the unit") (.fact "meet such requirements for practice at the unit as the governing body may set forth in the unit by-laws")), .review, 39189⟩
]
def art2683 : Article := ⟨2683,"105 CMR 145.410",art2683p0⟩

-- 105 CMR 145.420 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2684p0 : Array Rule := #[
  -- Each patient shall be evaluated at least annually by an interdisciplinary team composed of a physician, nurse, social worker, dietician or others involved in the care of the patient as to the appropriateness and effectiveness of the treatment received and the need for continuation of or change in treatment.
  ⟨.duty, "Each patient", .yes, .no, "be evaluated at least annually by an interdisciplinary team composed of a physician, nurse, social worker, dietician or others involved in the care of the patient as to the appropriateness and effectiveness of the treatment received and the need for continuation of or change in treatment", [], (.fact "be evaluated at least annually by an interdisciplinary team composed of a physician, nurse, social worker, dietician or others involved in the care of the patient as to the appropriateness and effectiveness of the treatment received and the need for continuation of or change in treatment"), .review, 39190⟩,
  -- Such consideration shall include evaluation of the appropriateness of at least home dialysis, self-dialysis and transplantation.
  ⟨.inclusion, "Such consideration", .yes, .no, "evaluation of the appropriateness of at least home dialysis, self-dialysis and transplantation", [], (.fact "evaluation of the appropriateness of at least home dialysis, self-dialysis and transplantation"), .review, 39191⟩,
  -- A record of each evaluation is to be made part of the patient’s clinical record.
  ⟨.statement, "", .yes, .no, "A record of each evaluation is to be made part of the patient’s clinical record.", [], (.fact "A record of each evaluation is to be made part of the patient’s clinical record."), .nonoperative, 39192⟩
]
def art2684 : Article := ⟨2684,"105 CMR 145.420",art2684p0⟩

-- 105 CMR 145.430 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2685p0 : Array Rule := #[
  -- All patients shall have access to alternative methods of treatment of chronic renal disease such as home dialysis or transplantation.
  ⟨.duty, "All patients", .yes, .no, "have access to alternative methods of treatment of chronic renal disease such as home dialysis or transplantation", [], (.fact "have access to alternative methods of treatment of chronic renal disease such as home dialysis or transplantation"), .review, 39193⟩,
  -- Evidence of such access shall be available in the contents of the written agreements with hospitals and the unit's own policies, including written criteria for selection of patients for home dialysis.
  ⟨.duty, "Evidence of such access", .yes, .no, "be available in the contents of the written agreements with hospitals and the unit's own policies, including written criteria for selection of patients for home dialysis", [], (.fact "be available in the contents of the written agreements with hospitals and the unit's own policies, including written criteria for selection of patients for home dialysis"), .review, 39194⟩
]
def art2685 : Article := ⟨2685,"105 CMR 145.430",art2685p0⟩

-- 105 CMR 145.440 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2686p0 : Array Rule := #[
  -- (A) Each free-standing dialysis unit shall:
  ⟨.duty, "Each free-standing dialysis unit", .yes, .no, "(A) Each free-standing dialysis unit shall:", [], (.fact "(A) Each free-standing dialysis unit shall:"), .review, 39195⟩,
  -- (1) register with the NHSN; and (2) grant access to the Department, in accordance with guidelines of the Department, to healthcare associated infection data elements reportable to the NHSN.
  ⟨.statement, "", .yes, .no, "(1) register with the NHSN; and (2) grant access to the Department, in accordance with guidelines of the Department, to healthcare associated infection data elements reportable to the NHSN.", [], (.fact "(1) register with the NHSN; and (2) grant access to the Department, in accordance with guidelines of the Department, to healthcare associated infection data elements reportable to the NHSN."), .nonoperative, 39196⟩,
  -- (B) Each free-standing dialysis unit shall collect and submit to the NHSN, and then grant access, as provided under 105 CMR 145.440(A), to the Department, to healthcare-associated infection data elements.
  ⟨.duty, "Each free-standing dialysis unit", .yes, .no, "collect and submit to the NHSN, and then grant access, as provided under 105 CMR 145.440(A), to the Department, to healthcare-associated infection data elements", [], (.fact "collect and submit to the NHSN, and then grant access, as provided under 105 CMR 145.440(A), to the Department, to healthcare-associated infection data elements"), .review, 39197⟩,
  -- (C) Each free-standing dialysis unit shall collect and submit to the Department other data related to infection control, including process measures, in accordance with guidelines of the Department.
  ⟨.duty, "Each free-standing dialysis unit", .yes, .no, "collect and submit to the Department other data related to infection control, including process measures, in accordance with guidelines of the Department", [], (.fact "collect and submit to the Department other data related to infection control, including process measures, in accordance with guidelines of the Department"), .review, 39198⟩
]
def art2686 : Article := ⟨2686,"105 CMR 145.440",art2686p0⟩

-- 105 CMR 145.450 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2687p0 : Array Rule := #[
  -- Each unit shall develop a written procedure that ensures prompt and complete investigations of all serious complaints that are filed against the unit, employees of the unit or members of its professional staff.
  ⟨.duty, "Each unit", .yes, .no, "develop a written procedure that ensures prompt and complete investigations of all serious complaints that are filed against the unit, employees of the unit or members of its professional staff", [], (.fact "develop a written procedure that ensures prompt and complete investigations of all serious complaints that are filed against the unit, employees of the unit or members of its professional staff"), .review, 39199⟩,
  -- The procedure shall include, at a minimum, the following provisions:
  ⟨.inclusion, "The procedure", .yes, .no, "at a minimum, the following provisions", [], (.fact "at a minimum, the following provisions"), .review, 39200⟩,
  -- (A) Designation of a senior member of the unit administration as the person responsible for overseeing the investigation of serious complaints lodged against the unit, an employee, or a member of the professional staff;
  ⟨.statement, "", .yes, .no, "(A) Designation of a senior member of the unit administration as the person responsible for overseeing the investigation of serious complaints lodged against the unit, an employee, or a member of the professional staff;", [], (.fact "(A) Designation of a senior member of the unit administration as the person responsible for overseeing the investigation of serious complaints lodged against the unit, an employee, or a member of the professional staff;"), .nonoperative, 39201⟩,
  -- (B) Establishment of a reporting procedure that ensures that the designated administrator will receive reports of serious complaints within one day from unit staff, in writing;
  ⟨.procedure, "Establishment of a reporting procedure", (.fact "that ensures that the designated administrator"), .no, "receive reports of serious complaints within one day from unit staff, in writing", [⟨"within one day",.le,1,1,"day"⟩], (.fact "receive reports of serious complaints within one day from unit staff, in writing"), .review, 39202⟩,
  -- (C) Development by the designated administrator of a written process for investigation, which must include the following:
  ⟨.duty, "Development by the designated administrator of a written process for investigation", (.fact "which"), .no, "include the following", [], (.fact "include the following"), .review, 39203⟩,
  -- (1) A process of fact-gathering that he or she will utilize, including provision for interviewing of the complainant, patient, and relevant witnesses;
  ⟨.procedure, "A process of fact-gathering", (.fact "that he or she"), .no, "utilize, including provision for interviewing of the complainant, patient, and relevant witnesses", [], (.fact "utilize, including provision for interviewing of the complainant, patient, and relevant witnesses"), .review, 39204⟩,
  -- (2) Creation of a complaint file that includes the original report of complaint, progress reports as investigation is carried out and outcome of investigation including action taken, if any;
  ⟨.inclusion, "Creation of a complaint file", (.both (.fact "if any") (.fact "that")), .no, "the original report of complaint, progress reports as investigation is carried out and outcome of investigation including action taken", [], (.fact "the original report of complaint, progress reports as investigation is carried out and outcome of investigation including action taken"), .review, 39205⟩,
  -- and (3) Notification of the complainant of the outcome of the investigation.
  ⟨.statement, "", .yes, .no, "and (3) Notification of the complainant of the outcome of the investigation.", [], (.fact "and (3) Notification of the complainant of the outcome of the investigation."), .nonoperative, 39206⟩,
  -- (D) The complaint files shall be available for inspection by agents of the Department.
  ⟨.duty, "The complaint files", .yes, .no, "be available for inspection by agents of the Department", [], (.fact "be available for inspection by agents of the Department"), .review, 39207⟩
]
def art2687 : Article := ⟨2687,"105 CMR 145.450",art2687p0⟩

-- 105 CMR 145.455 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2688p0 : Array Rule := #[
  -- (A) A unit shall immediately report to the Department, pursuant to Department guidelines, any of the following that occurs on premises covered by its license:
  ⟨.duty, "A unit", .yes, .no, "immediately report to the Department, pursuant to Department guidelines, any of the following that occurs on premises covered by its license", [], (.fact "immediately report to the Department, pursuant to Department guidelines, any of the following that occurs on premises covered by its license"), .review, 39208⟩,
  -- (1) death that is unanticipated, not related to the natural course of the patient’s illness or underlying condition, or that is the result of an error or other incident as specified in guidelines of the Department;
  ⟨.statement, "", .yes, .no, "(1) death that is unanticipated, not related to the natural course of the patient’s illness or underlying condition, or that is the result of an error or other incident as specified in guidelines of the Department;", [], (.fact "(1) death that is unanticipated, not related to the natural course of the patient’s illness or underlying condition, or that is the result of an error or other incident as specified in guidelines of the Department;"), .nonoperative, 39209⟩,
  -- (2) full or partial evacuation of the facility for any reason;
  ⟨.statement, "", .yes, .no, "(2) full or partial evacuation of the facility for any reason;", [], (.fact "(2) full or partial evacuation of the facility for any reason;"), .nonoperative, 39210⟩,
  -- (3) fire; (4) suicide; (5) serious criminal acts;
  ⟨.statement, "", .yes, .no, "(3) fire; (4) suicide; (5) serious criminal acts;", [], (.fact "(3) fire; (4) suicide; (5) serious criminal acts;"), .nonoperative, 39211⟩,
  -- (6) pending or actual strike action by its employees, and contingency plans for operation of the unit;
  ⟨.statement, "", .yes, .no, "(6) pending or actual strike action by its employees, and contingency plans for operation of the unit;", [], (.fact "(6) pending or actual strike action by its employees, and contingency plans for operation of the unit;"), .nonoperative, 39212⟩,
  -- or (7) any other serious incident or accident as specified in guidelines of the Department.
  ⟨.statement, "", .yes, .no, "or (7) any other serious incident or accident as specified in guidelines of the Department.", [], (.fact "or (7) any other serious incident or accident as specified in guidelines of the Department."), .nonoperative, 39213⟩,
  -- (B) A unit shall immediately report to the Department, for any patient treated at the unit, any suspected instance(s) of abuse, neglect, mistreatment of that patient, or misappropriation of that patient’s property, at or by a nursing home, rest home, home health, home maker or hospice facility.
  ⟨.duty, "A unit", .yes, .no, "immediately report to the Department, for any patient treated at the unit, any suspected instance(s) of abuse, neglect, mistreatment of that patient, or misappropriation of that patient’s property, at or by a nursing home, rest home, home health, home maker or hospice facility", [], (.fact "immediately report to the Department, for any patient treated at the unit, any suspected instance(s) of abuse, neglect, mistreatment of that patient, or misappropriation of that patient’s property, at or by a nursing home, rest home, home health, home maker or hospice facility"), .review, 39214⟩
]
def art2688 : Article := ⟨2688,"105 CMR 145.455",art2688p0⟩

-- 105 CMR 145.460 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2689p0 : Array Rule := #[
  -- (A) Each unit shall establish an organized, comprehensive program that is adequate to regularly review and evaluate the quality of care provided.
  ⟨.duty, "Each unit", .yes, .no, "establish an organized, comprehensive program that is adequate to regularly review and evaluate the quality of care provided", [], (.fact "establish an organized, comprehensive program that is adequate to regularly review and evaluate the quality of care provided"), .review, 39215⟩,
  -- The program shall: (1) be defined in writing and approved by the governing body;
  ⟨.duty, "The program", .yes, .no, "(1) be defined in writing and approved by the governing body", [], (.fact "(1) be defined in writing and approved by the governing body"), .review, 39216⟩,
  -- (2) identify an individual to be responsible for the implementation and continuity of the program;
  ⟨.statement, "", .yes, .no, "(2) identify an individual to be responsible for the implementation and continuity of the program;", [], (.fact "(2) identify an individual to be responsible for the implementation and continuity of the program;"), .nonoperative, 39217⟩,
  -- (3) be reevaluated at least monthly;
  ⟨.statement, "", .yes, .no, "(3) be reevaluated at least monthly;", [], (.fact "(3) be reevaluated at least monthly;"), .nonoperative, 39218⟩,
  -- and (4) describe the mechanisms in effect to identify and resolve problems.
  ⟨.statement, "", .yes, .no, "and (4) describe the mechanisms in effect to identify and resolve problems.", [], (.fact "and (4) describe the mechanisms in effect to identify and resolve problems."), .nonoperative, 39219⟩,
  -- (B) The findings of the program shall, as appropriate, be utilized in the revision of facility policies and procedures.
  ⟨.duty, "The findings of the program", .yes, .no, "as appropriate, be utilized in the revision of facility policies and procedures", [], (.fact "as appropriate, be utilized in the revision of facility policies and procedures"), .review, 39220⟩
]
def art2689 : Article := ⟨2689,"105 CMR 145.460",art2689p0⟩

-- 105 CMR 145.470 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2690p0 : Array Rule := #[
  -- If controlled substances are stored and administered at the facility directly to patients, the facility shall register with the Department pursuant to M.G.L. c. 94C, § 7 and must comply with the provisions for storage and administration of controlled substances pursuant to the Federal Food, Drug and Cosmetics Act, M.G.L. c. 94C, and 105 CMR 700.000: Implementation of M.G.L. c. 94C.
  ⟨.duty, "the facility", (.fact "If controlled substances are stored and administered at the facility directly to patients"), .no, "register with the Department pursuant to M.G.L. c. 94C, § 7 and must comply with the provisions for storage and administration of controlled substances pursuant to the Federal Food, Drug and Cosmetics Act, M.G.L. c. 94C, and 105 CMR 700.000: Implementation of M.G.L. c. 94C", [], (.both (.fact "register with the Department pursuant to M.G.L. c. 94C, § 7") (.fact "comply with the provisions for storage and administration of controlled substances pursuant to the Federal Food, Drug and Cosmetics Act, M.G.L. c. 94C, and 105 CMR 700.000: Implementation of M.G.L. c. 94C")), .review, 39221⟩
]
def art2690 : Article := ⟨2690,"105 CMR 145.470",art2690p0⟩

-- 105 CMR 145.500 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2691p0 : Array Rule := #[
  -- The unit must maintain a medical record for every patient admitted to the out-of-hospital dialysis unit from the time of admission to the time of discharge.
  ⟨.duty, "The unit", .yes, .no, "maintain a medical record for every patient admitted to the out-of-hospital dialysis unit from the time of admission to the time of discharge", [], (.fact "maintain a medical record for every patient admitted to the out-of-hospital dialysis unit from the time of admission to the time of discharge"), .draft, 39222⟩,
  -- The unit must maintain a current medical record for every patient whose home dialysis is under the supervision of the unit.
  ⟨.duty, "The unit", .yes, .no, "maintain a current medical record for every patient whose home dialysis is under the supervision of the unit", [], (.fact "maintain a current medical record for every patient whose home dialysis is under the supervision of the unit"), .draft, 39223⟩
]
def art2691 : Article := ⟨2691,"105 CMR 145.500",art2691p0⟩

-- 105 CMR 145.505 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2692p0 : Array Rule := #[
  -- The unit shall maintain facilities and equipment, appropriately located and adequate to ensure the accurate processing, checking, indexing, filing and prompt retrieval of all medical records and their safe storage.
  ⟨.duty, "The unit", .yes, .no, "maintain facilities and equipment, appropriately located and adequate to ensure the accurate processing, checking, indexing, filing and prompt retrieval of all medical records and their safe storage", [], (.fact "maintain facilities and equipment, appropriately located and adequate to ensure the accurate processing, checking, indexing, filing and prompt retrieval of all medical records and their safe storage"), .review, 39224⟩
]
def art2692 : Article := ⟨2692,"105 CMR 145.505",art2692p0⟩

-- 105 CMR 145.510 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2693p0 : Array Rule := #[
  -- Each medical record shall carry a unique identifying number from the time of the patient's initial admission.
  ⟨.duty, "Each medical record", .yes, .no, "carry a unique identifying number from the time of the patient's initial admission", [], (.fact "carry a unique identifying number from the time of the patient's initial admission"), .draft, 39225⟩
]
def art2693 : Article := ⟨2693,"105 CMR 145.510",art2693p0⟩

-- 105 CMR 145.515 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2694p0 : Array Rule := #[
  -- The unit must ensure the completion of a medical record.
  ⟨.duty, "The unit", .yes, .no, "ensure the completion of a medical record", [], (.fact "ensure the completion of a medical record"), .draft, 39226⟩,
  -- The record shall be completed by a physician, physician assistant, or nurse practitioner.
  ⟨.duty, "The record", .yes, .no, "be completed by a physician, physician assistant, or nurse practitioner", [], (.fact "be completed by a physician, physician assistant, or nurse practitioner"), .review, 39227⟩
]
def art2694 : Article := ⟨2694,"105 CMR 145.515",art2694p0⟩

-- 105 CMR 145.520 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2695p0 : Array Rule := #[
  -- Physician, physician assistant, or nurse practitioner orders shall be legibly entered into the medical record and shall be dated and signed by the physician, physician assistant, or nurse practitioner making the order.
  ⟨.duty, "Physician, physician assistant, or nurse practitioner orders", .yes, .no, "be legibly entered into the medical record and shall be dated and signed by the physician, physician assistant, or nurse practitioner making the order", [], (.both (.fact "be legibly entered into the medical record") (.fact "be dated and signed by the physician, physician assistant, or nurse practitioner making the order")), .review, 39228⟩
]
def art2695 : Article := ⟨2695,"105 CMR 145.520",art2695p0⟩

-- 105 CMR 145.525 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2696p0 : Array Rule := #[
  -- Telephone orders shall be signed and dated by the physician, physician assistant, or nurse practitioner within 72 hours.
  ⟨.duty, "Telephone orders", .yes, .no, "be signed and dated by the physician, physician assistant, or nurse practitioner within 72 hours", [⟨"within 72 hours",.le,72,1,"hour"⟩], (.fact "be signed and dated by the physician, physician assistant, or nurse practitioner within 72 hours"), .review, 39229⟩
]
def art2696 : Article := ⟨2696,"105 CMR 145.525",art2696p0⟩

-- 105 CMR 145.530 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2697p0 : Array Rule := #[
  -- The unit shall designate a person to be in charge of keeping medical records in the manner prescribed in 105 CMR 145.000.
  ⟨.duty, "The unit", .yes, .no, "designate a person to be in charge of keeping medical records in the manner prescribed in 105 CMR 145.000", [], (.fact "designate a person to be in charge of keeping medical records in the manner prescribed in 105 CMR 145.000"), .review, 39230⟩
]
def art2697 : Article := ⟨2697,"105 CMR 145.530",art2697p0⟩

-- 105 CMR 145.535 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2698p0 : Array Rule := #[
  -- Each unit shall develop a workable system for identifying, filing, indexing, and retrieving medical records.
  ⟨.duty, "Each unit", .yes, .no, "develop a workable system for identifying, filing, indexing, and retrieving medical records", [], (.fact "develop a workable system for identifying, filing, indexing, and retrieving medical records"), .review, 39231⟩
]
def art2698 : Article := ⟨2698,"105 CMR 145.535",art2698p0⟩

-- 105 CMR 145.540 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2699p0 : Array Rule := #[
  -- (A) General Requirement. Medical records shall be retained for six years after the unit’s last treatment of a patient.
  ⟨.duty, "General Requirement. Medical records", .yes, .no, "be retained for six years after the unit’s last treatment of a patient", [], (.fact "be retained for six years after the unit’s last treatment of a patient"), .review, 39232⟩,
  -- The medical record shall be sufficiently detailed to enable effective continuing care to the patient, and to enable communication among the medical professionals contributing to the patient’s care.
  ⟨.duty, "The medical record", .yes, .no, "be sufficiently detailed to enable effective continuing care to the patient, and to enable communication among the medical professionals contributing to the patient’s care", [], (.fact "be sufficiently detailed to enable effective continuing care to the patient, and to enable communication among the medical professionals contributing to the patient’s care"), .review, 39233⟩,
  -- (B) Specific Provisions. Each medical record shall include at least the following:
  ⟨.inclusion, "Specific Provisions. Each medical record", .yes, .no, "at least the following", [], (.fact "at least the following"), .review, 39234⟩,
  -- (1) Identification data including the patient's name, address, age and next of kin, and guardian, if any;
  ⟨.statement, "", .yes, .no, "(1) Identification data including the patient's name, address, age and next of kin, and guardian, if any;", [], (.fact "(1) Identification data including the patient's name, address, age and next of kin, and guardian, if any;"), .nonoperative, 39235⟩,
  -- (2) The name, address, and telephone number of the patient's designated practitioner;
  ⟨.statement, "", .yes, .no, "(2) The name, address, and telephone number of the patient's designated practitioner;", [], (.fact "(2) The name, address, and telephone number of the patient's designated practitioner;"), .nonoperative, 39236⟩,
  -- (3) History of present illness, past medical history, and family medical history;
  ⟨.statement, "", .yes, .no, "(3) History of present illness, past medical history, and family medical history;", [], (.fact "(3) History of present illness, past medical history, and family medical history;"), .nonoperative, 39237⟩,
  -- (4) Records of initial and periodic physical examinations at intervals to be stated in written policies, approved by the medical director including all findings resulting from an assessment of all systems of the body;
  ⟨.statement, "", .yes, .no, "(4) Records of initial and periodic physical examinations at intervals to be stated in written policies, approved by the medical director including all findings resulting from an assessment of all systems of the body;", [], (.fact "(4) Records of initial and periodic physical examinations at intervals to be stated in written policies, approved by the medical director including all findings resulting from an assessment of all systems of the body;"), .nonoperative, 39238⟩,
  -- (5) Reports of all diagnostic procedures, tests, evaluations and examinations;
  ⟨.statement, "", .yes, .no, "(5) Reports of all diagnostic procedures, tests, evaluations and examinations;", [], (.fact "(5) Reports of all diagnostic procedures, tests, evaluations and examinations;"), .nonoperative, 39239⟩,
  -- (6) Records of treatment including order sheets, transfusion records, and record and date of each dialysis treatment;
  ⟨.statement, "", .yes, .no, "(6) Records of treatment including order sheets, transfusion records, and record and date of each dialysis treatment;", [], (.fact "(6) Records of treatment including order sheets, transfusion records, and record and date of each dialysis treatment;"), .nonoperative, 39240⟩,
  -- (7) Records of complications of treatment, accidents or untoward incidents regarding patients;
  ⟨.statement, "", .yes, .no, "(7) Records of complications of treatment, accidents or untoward incidents regarding patients;", [], (.fact "(7) Records of complications of treatment, accidents or untoward incidents regarding patients;"), .nonoperative, 39241⟩,
  -- (8) Progress notes, which shall be recorded in sufficient detail to delineate the course and results of treatment;
  ⟨.duty, "Progress notes", (.fact "which"), .no, "be recorded in sufficient detail to delineate the course and results of treatment", [], (.fact "be recorded in sufficient detail to delineate the course and results of treatment"), .review, 39242⟩,
  -- (9) Information pertaining to hospital admissions during the patient's course of treatment, including a discharge summary from the hospital whenever possible;
  ⟨.statement, "", .yes, .no, "(9) Information pertaining to hospital admissions during the patient's course of treatment, including a discharge summary from the hospital whenever possible;", [], (.fact "(9) Information pertaining to hospital admissions during the patient's course of treatment, including a discharge summary from the hospital whenever possible;"), .nonoperative, 39243⟩,
  -- (10) A record of the patient's evaluations by an interdisciplinary team as set forth in 105 CMR 145.420.
  ⟨.statement, "", .yes, .no, "(10) A record of the patient's evaluations by an interdisciplinary team as set forth in 105 CMR 145.420.", [], (.fact "(10) A record of the patient's evaluations by an interdisciplinary team as set forth in 105 CMR 145.420."), .nonoperative, 39244⟩,
  -- Records of annual evaluations shall list other methods of treatment considered and the indications for continued chronic maintenance dialysis, home dialysis, self-dialysis, transplantation or other methods of treatment;
  ⟨.duty, "Records of annual evaluations", .yes, .no, "list other methods of treatment considered and the indications for continued chronic maintenance dialysis, home dialysis, self-dialysis, transplantation or other methods of treatment", [], (.fact "list other methods of treatment considered and the indications for continued chronic maintenance dialysis, home dialysis, self-dialysis, transplantation or other methods of treatment"), .review, 39245⟩,
  -- (11) Discharge summary or clinical resume, which shall briefly recapitulate the significant findings and events of the patient's dialysis treatments and arrangements made for future care;
  ⟨.duty, "Discharge summary or clinical resume", (.fact "which"), .no, "briefly recapitulate the significant findings and events of the patient's dialysis treatments and arrangements made for future care", [], (.fact "briefly recapitulate the significant findings and events of the patient's dialysis treatments and arrangements made for future care"), .review, 39246⟩,
  -- and (12) Date of admission and discharge.
  ⟨.statement, "", .yes, .no, "and (12) Date of admission and discharge.", [], (.fact "and (12) Date of admission and discharge."), .nonoperative, 39247⟩
]
def art2699 : Article := ⟨2699,"105 CMR 145.540",art2699p0⟩

-- 105 CMR 145.545 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2700p0 : Array Rule := #[
  -- The unit shall develop policies to safeguard its medical records and the information therein against loss and use by unauthorized persons.
  ⟨.duty, "The unit", .yes, .no, "develop policies to safeguard its medical records and the information therein against loss and use by unauthorized persons", [], (.fact "develop policies to safeguard its medical records and the information therein against loss and use by unauthorized persons"), .review, 39248⟩
]
def art2700 : Article := ⟨2700,"105 CMR 145.545",art2700p0⟩

-- 105 CMR 145.550 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2701p0 : Array Rule := #[
  -- No medical records shall be removed from the unit except as required by legal action.
  ⟨.ban, "medical records", .yes, (.fact "except as required by legal action"), "be removed from the unit", [], (.fact "be removed from the unit"), .review, 39249⟩,
  -- In the event removal is required by legal action, a duplicate shall be made and kept at the unit until such time as the original is returned from the court.
  ⟨.duty, "In the event removal is required by legal action, a duplicate", .yes, .no, "be made and kept at the unit until such time as the original is returned from the court", [], (.fact "be made and kept at the unit until such time as the original is returned from the court"), .review, 39250⟩
]
def art2701 : Article := ⟨2701,"105 CMR 145.550",art2701p0⟩

-- 105 CMR 145.555 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2702p0 : Array Rule := #[
  -- Prior to release of any information from a medical record to any person not authorized by law to receive such information, the unit shall have, and place in the record, the written consent of the patient, or the patient’s appropriate legal representative.
  ⟨.duty, "Prior to release of any information from a medical record to any person not authorized by law to receive such information, the unit", .yes, .no, "have, and place in the record, the written consent of the patient, or the patient’s appropriate legal representative", [], (.fact "have, and place in the record, the written consent of the patient, or the patient’s appropriate legal representative"), .review, 39251⟩
]
def art2702 : Article := ⟨2702,"105 CMR 145.555",art2702p0⟩

-- 105 CMR 145.560 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2703p0 : Array Rule := #[
  -- The unit shall have written policies, either in the unit's by-laws or established by the administrator pursuant to such by-laws, with respect to at least the following:
  ⟨.duty, "The unit", .yes, .no, "have written policies, either in the unit's by-laws or established by the administrator pursuant to such by-laws, with respect to at least the following", [], (.fact "have written policies, either in the unit's by-laws or established by the administrator pursuant to such by-laws, with respect to at least the following"), .review, 39252⟩,
  -- (A) Use of Records by Authorized Personnel.
  ⟨.statement, "", .yes, .no, "(A) Use of Records by Authorized Personnel.", [], (.fact "(A) Use of Records by Authorized Personnel."), .nonoperative, 39253⟩,
  -- Use of records by authorized personnel;
  ⟨.statement, "", .yes, .no, "Use of records by authorized personnel;", [], (.fact "Use of records by authorized personnel;"), .nonoperative, 39254⟩,
  -- (B) Transmittal Outside the Unit of Information from Medical Record.
  ⟨.statement, "", .yes, .no, "(B) Transmittal Outside the Unit of Information from Medical Record.", [], (.fact "(B) Transmittal Outside the Unit of Information from Medical Record."), .nonoperative, 39255⟩,
  -- Transmittal outside the unit of information from a record, to an authorized person as defined in the by-laws as approved by the governing body;
  ⟨.definition, "Transmittal outside the unit of information from a record, to an authorized person", .yes, .no, "the by-laws as approved by the governing body", [], (.fact "the by-laws as approved by the governing body"), .review, 39256⟩,
  -- (C) Designation of Persons Authorized to Receive Medical Record.
  ⟨.statement, "", .yes, .no, "(C) Designation of Persons Authorized to Receive Medical Record.", [], (.fact "(C) Designation of Persons Authorized to Receive Medical Record."), .nonoperative, 39257⟩,
  -- Designation of persons authorized under 105 CMR 145.560(A) and (B) to receive information from a record by either name of person or class of personnel or duty assignment, or any combination of such means;
  ⟨.definition, "Designation of persons authorized under 105 CMR 145.560(A) and (B) to receive information from a record by either name of person or class of personnel or duty assignment, or any combination of such", .yes, .no, "Designation of persons authorized under 105 CMR 145.560(A) and (B) to receive information from a record by either name of person or class of personnel or duty assignment, or any combination of such means;", [], (.fact "Designation of persons authorized under 105 CMR 145.560(A) and (B) to receive information from a record by either name of person or class of personnel or duty assignment, or any combination of such means;"), .review, 39258⟩,
  -- and (D) Release of Information from Medical Records Outside the Unit.
  ⟨.statement, "", .yes, .no, "and (D) Release of Information from Medical Records Outside the Unit.", [], (.fact "and (D) Release of Information from Medical Records Outside the Unit."), .nonoperative, 39259⟩,
  -- Release of information from a record outside the unit to any other person, including a list, supported by advice of counsel to the unit, of such classes of persons who, by law, are entitled to access to such information without the consent provided for under 105 CMR 145.555.
  ⟨.right, "Release of information from a record outside the unit to any other person, including a list, supported by advice of counsel to the unit, of such classes of persons", (.fact "who, by law"), .no, "access to such information without the consent provided for under 105 CMR 145.555", [], (.fact "access to such information without the consent provided for under 105 CMR 145.555"), .review, 39260⟩
]
def art2703 : Article := ⟨2703,"105 CMR 145.560",art2703p0⟩

-- 105 CMR 145.600 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2704p0 : Array Rule := #[
  -- The unit shall obtain blood from a blood bank immediately prior to its administration.
  ⟨.duty, "The unit", .yes, .no, "obtain blood from a blood bank immediately prior to its administration", [], (.fact "obtain blood from a blood bank immediately prior to its administration"), .draft, 39261⟩,
  -- All blood so obtained shall be identified, stored, handled and administered in accordance with 105 CMR 135.000: Use of Blood, Blood Components and Derivatives for the Purpose of Transfusion.
  ⟨.duty, "All blood so obtained", .yes, .no, "be identified, stored, handled and administered in accordance with 105 CMR 135.000: Use of Blood, Blood Components and Derivatives for the Purpose of Transfusion", [], (.fact "be identified, stored, handled and administered in accordance with 105 CMR 135.000: Use of Blood, Blood Components and Derivatives for the Purpose of Transfusion"), .review, 39262⟩
]
def art2704 : Article := ⟨2704,"105 CMR 145.600",art2704p0⟩

-- 105 CMR 145.700 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2705p0 : Array Rule := #[
  -- Each unit shall have and maintain a comprehensive written emergency preparedness plan for staff and patients.
  ⟨.duty, "Each unit", .yes, .no, "have and maintain a comprehensive written emergency preparedness plan for staff and patients", [], (.fact "have and maintain a comprehensive written emergency preparedness plan for staff and patients"), .review, 39263⟩
]
def art2705 : Article := ⟨2705,"105 CMR 145.700",art2705p0⟩

-- 105 CMR 145.710 https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
def art2706p0 : Array Rule := #[
  -- Every staff member shall be familiar with the plan and be able to execute his or her responsibility under the plan.
  ⟨.duty, "Every staff member", .yes, .no, "be familiar with the plan and be able to execute his or her responsibility under the plan", [], (.fact "be familiar with the plan and be able to execute his or her responsibility under the plan"), .review, 39264⟩,
  -- A copy of the plan shall be available to members of the staff, and to any other person on request.
  ⟨.duty, "A copy of the plan", .yes, .no, "be available to members of the staff, and to any other person on request", [], (.fact "be available to members of the staff, and to any other person on request"), .review, 39265⟩,
  -- Staff shall ensure that patients have a copy of the plan and are trained in emergency preparedness.
  ⟨.duty, "Staff", .yes, .no, "ensure that patients have a copy of the plan and are trained in emergency preparedness", [], (.fact "ensure that patients have a copy of the plan and are trained in emergency preparedness"), .review, 39266⟩,
  -- Emergency preparedness training shall be documented.
  ⟨.duty, "Emergency preparedness training", .yes, .no, "be documented", [], (.fact "be documented"), .review, 39267⟩
]
def art2706 : Article := ⟨2706,"105 CMR 145.710",art2706p0⟩

-- Check artificial fact patterns against the actual declarations above.
#eval Bench.checkAll #[art2513, art2514, art2515, art2516, art2517, art2518, art2519, art2520, art2521, art2522, art2523, art2524, art2525, art2526, art2527, art2528, art2529, art2530, art2531, art2532, art2533, art2534, art2535, art2536, art2537, art2538, art2539, art2540, art2541, art2542, art2543, art2544, art2545, art2546, art2547, art2548, art2549, art2550, art2551, art2552, art2553, art2554, art2555, art2556, art2557, art2558, art2559, art2560, art2561, art2562, art2563, art2564, art2565, art2566, art2567, art2568, art2569, art2570, art2571, art2572, art2573, art2574, art2575, art2576, art2577, art2578, art2579, art2580, art2581, art2582, art2583, art2584, art2585, art2586, art2587, art2588, art2589, art2590, art2591, art2592, art2593, art2594, art2595, art2596, art2597, art2598, art2599, art2600, art2601, art2602, art2603, art2604, art2605, art2606, art2607, art2608, art2609, art2610, art2611, art2612, art2613, art2614, art2615, art2616, art2617, art2618, art2619, art2620, art2621, art2622, art2623, art2624, art2625, art2626, art2627, art2628, art2629, art2630, art2631, art2632, art2633, art2634, art2635, art2636, art2637, art2638, art2639, art2640, art2641, art2642, art2643, art2644, art2645, art2646, art2647, art2648, art2649, art2650, art2651, art2652, art2653, art2654, art2655, art2656, art2657, art2658, art2659, art2660, art2661, art2662, art2663, art2664, art2665, art2666, art2667, art2668, art2669, art2670, art2671, art2672, art2673, art2674, art2675, art2676, art2677, art2678, art2679, art2680, art2681, art2682, art2683, art2684, art2685, art2686, art2687, art2688, art2689, art2690, art2691, art2692, art2693, art2694, art2695, art2696, art2697, art2698, art2699, art2700, art2701, art2702, art2703, art2704, art2705, art2706]

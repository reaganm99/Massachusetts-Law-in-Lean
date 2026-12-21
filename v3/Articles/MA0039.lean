import Bench
open MADepth
namespace MADepth.Library
set_option maxRecDepth 8000
set_option maxHeartbeats 5000000

-- 105 CMR 430.160 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3854p0 : Array Rule := #[
  -- (A) Medication prescribed for campers shall be kept in original containers bearing the pharmacy label, which shows the date of filling, the pharmacy name and address, the filling pharmacist’s initials, the serial number of the prescription, the name of the patient, the name of the prescribing practitioner, the name of the prescribed medication, directions for use and cautionary statements, if any, contained in such prescription or required by law, and if tablets or capsules, the number in the container.
  ⟨.duty, "Medication prescribed for campers", (.both (.fact "if any, contained in such prescription or required by law,") (.fact "if tablets or capsules, the number in the container")), .no, "be kept in original containers bearing the pharmacy label, which shows the date of filling, the pharmacy name and address, the filling pharmacist’s initials, the serial number of the prescription, the name of the patient, the name of the prescribing practitioner, the name of the prescribed medication, directions for use and cautionary statements", [], (.fact "be kept in original containers bearing the pharmacy label, which shows the date of filling, the pharmacy name and address, the filling pharmacist’s initials, the serial number of the prescription, the name of the patient, the name of the prescribing practitioner, the name of the prescribed medication, directions for use and cautionary statements"), .review, 51706⟩,
  -- All over the counter medications for campers shall be kept in the original containers containing the original label, which shall include the directions for use.
  ⟨.duty, "All over the counter medications for campers", .yes, .no, "be kept in the original containers containing the original label, which shall include the directions for use", [], (.fact "be kept in the original containers containing the original label, which shall include the directions for use"), .review, 51707⟩,
  -- (M.G.L. c. 94C, § 21). (B) All medication prescribed for campers shall be kept in a secure manner (e.g., locked storage or in the controlled possession of the individual responsible for administering them, according to American Camp Association Accreditation Process Guide).
  ⟨.duty, "(M.G.L. c. 94C, § 21). (B) All medication prescribed for campers", .yes, .no, "be kept in a secure manner (e.g., locked storage or in the controlled possession of the individual responsible for administering them, according to American Camp Association Accreditation Process Guide)", [], (.fact "be kept in a secure manner (e.g., locked storage or in the controlled possession of the individual responsible for administering them, according to American Camp Association Accreditation Process Guide)"), .review, 51708⟩,
  -- Medications requiring refrigeration shall be stored at temperatures of 36EF to 46EF in accordance with Massachusetts Board of Registration in Pharmacy guidance regarding proper storage of refrigerated and frozen medications.
  ⟨.duty, "Medications requiring refrigeration", .yes, .no, "be stored at temperatures of 36EF to 46EF in accordance with Massachusetts Board of Registration in Pharmacy guidance regarding proper storage of refrigerated and frozen medications", [], (.fact "be stored at temperatures of 36EF to 46EF in accordance with Massachusetts Board of Registration in Pharmacy guidance regarding proper storage of refrigerated and frozen medications"), .review, 51709⟩,
  -- (C) Except as otherwise provided in 105 CMR 430.160(D), (E), and (H), medication shall only be administered by the health care supervisor or by a licensed health care provider authorized to administer prescription medications under M.G.L. c. 94C, § 9.
  ⟨.duty, "(E), and (H), medication", .yes, (.fact "Except as otherwise provided in 105 CMR 430.160(D)"), "only be administered by the health care supervisor or by a licensed health care provider authorized to administer prescription medications under M.G.L. c. 94C, § 9", [], (.fact "only be administered by the health care supervisor or by a licensed health care provider authorized to administer prescription medications under M.G.L. c. 94C, § 9"), .review, 51710⟩,
  -- If the health care supervisor is not a licensed health care professional authorized to administer prescription medications, the administration of medications shall be under the professional oversight of the health care consultant.
  ⟨.duty, "the administration of medications", (.fact "If the health care supervisor is not a licensed health care professional authorized to administer prescription medications"), .no, "be under the professional oversight of the health care consultant", [], (.fact "be under the professional oversight of the health care consultant"), .review, 51711⟩,
  -- The health care consultant shall acknowledge in writing a list of all medications administered at the camp.
  ⟨.duty, "The health care consultant", .yes, .no, "acknowledge in writing a list of all medications administered at the camp", [], (.fact "acknowledge in writing a list of all medications administered at the camp"), .draft, 51712⟩,
  -- Medication prescribed for campers brought from home shall only be administered if it is from the original container, and there is written permission from the parent/guardian.
  ⟨.duty, "Medication prescribed for campers brought from home", (.fact "if it is from the original container, and there is written permission from the parent/guardian"), .no, "only be administered", [], (.fact "only be administered"), .review, 51713⟩,
  -- (D) For medical specialty camps: (1) The administration of medication for diabetes care shall be conducted or be under the direct supervision of a health care provider listed in 105 CMR 430.159(E);
  ⟨.duty, "For medical specialty camps: (1) The administration of medication for diabetes care", .yes, .no, "be conducted or be under the direct supervision of a health care provider listed in 105 CMR 430.159(E)", [], (.fact "be conducted or be under the direct supervision of a health care provider listed in 105 CMR 430.159(E)"), .review, 51714⟩,
  -- and (2) Medical specialtycamps authorized to administer medications for diabetes care pursuant to M.G.L. c. 94C shall comply with all registration requirements set forth in 105 CMR 700.000: Implementation of M.G.L. c. 94C and maintain documentation of current registration for the duration of the camp season.
  ⟨.duty, "and (2) Medical specialtycamps authorized to administer medications for diabetes care pursuant to M.G.L. c. 94C", .yes, .no, "comply with all registration requirements set forth in 105 CMR 700.000: Implementation of M.G.L. c. 94C and maintain documentation of current registration for the duration of the camp season", [], (.both (.fact "comply with all registration requirements set forth in 105 CMR 700.000: Implementation of M.G.L. c. 94C") (.fact "maintain documentation of current registration for the duration of the camp season")), .review, 51715⟩,
  -- (E) Policy on Administration of Medications.
  ⟨.statement, "", .yes, .no, "(E) Policy on Administration of Medications.", [], (.fact "(E) Policy on Administration of Medications."), .nonoperative, 51716⟩,
  -- All camps shall have a written policy for the administration of medications at the camp.
  ⟨.duty, "All camps", .yes, .no, "have a written policy for the administration of medications at the camp", [], (.fact "have a written policy for the administration of medications at the camp"), .draft, 51717⟩,
  -- This policy shall: (1) List individuals at the camp who are:
  ⟨.duty, "This policy", .yes, .no, "(1) List individuals at the camp who are", [], (.fact "(1) List individuals at the camp who are"), .review, 51718⟩,
  -- (a) Health care consultants or designated health care supervisors authorized by scope of practice to administer medications;
  ⟨.statement, "", .yes, .no, "(a) Health care consultants or designated health care supervisors authorized by scope of practice to administer medications;", [], (.fact "(a) Health care consultants or designated health care supervisors authorized by scope of practice to administer medications;"), .nonoperative, 51719⟩,
  -- (b) Qualified health care supervisors who are properly trained and designated to administer oral or topical medications by the health care consultant;
  ⟨.statement, "", .yes, .no, "(b) Qualified health care supervisors who are properly trained and designated to administer oral or topical medications by the health care consultant;", [], (.fact "(b) Qualified health care supervisors who are properly trained and designated to administer oral or topical medications by the health care consultant;"), .nonoperative, 51720⟩,
  -- (c) Authorized to administer epinephrine auto-injectors by the health care consultant;
  ⟨.statement, "", .yes, .no, "(c) Authorized to administer epinephrine auto-injectors by the health care consultant;", [], (.fact "(c) Authorized to administer epinephrine auto-injectors by the health care consultant;"), .nonoperative, 51721⟩,
  -- and (d) Authorized to administer medications for diabetes care at a medical specialty camp pursuant to 105 CMR 430.159(F).
  ⟨.statement, "", .yes, .no, "and (d) Authorized to administer medications for diabetes care at a medical specialty camp pursuant to 105 CMR 430.159(F).", [], (.fact "and (d) Authorized to administer medications for diabetes care at a medical specialty camp pursuant to 105 CMR 430.159(F)."), .nonoperative, 51722⟩,
  -- (2) Require health care supervisors designated to administer prescription medications to be trained by the health care consultant to administer oral or topical medications in accordance with 105 CMR 430.160(I).
  ⟨.statement, "", .yes, .no, "(2) Require health care supervisors designated to administer prescription medications to be trained by the health care consultant to administer oral or topical medications in accordance with 105 CMR 430.160(I).", [], (.fact "(2) Require health care supervisors designated to administer prescription medications to be trained by the health care consultant to administer oral or topical medications in accordance with 105 CMR 430.160(I)."), .nonoperative, 51723⟩,
  -- (3) Require individuals who are authorized to administer epinephrine auto-injectors under 105 CMR 430.160(F) to be specifically trained to administer epinephrine auto-injectors under the direction of the health care consultant in accordance with 105 CMR 430.160(I).
  ⟨.permission, "Require individuals", (.fact "who"), .no, "administer epinephrine auto-injectors under 105 CMR 430.160(F) to be specifically trained to administer epinephrine auto-injectors under the direction of the health care consultant in accordance with 105 CMR 430.160(I)", [], (.fact "administer epinephrine auto-injectors under 105 CMR 430.160(F) to be specifically trained to administer epinephrine auto-injectors under the direction of the health care consultant in accordance with 105 CMR 430.160(I)"), .review, 51724⟩,
  -- (4) Require individuals who are authorized to administer medications for diabetes care at a medical specialty camp under 105 CMR 430.159(F) to be specifically trained by the health care consultant to administer medications for diabetes care and shall only be administered under the direct supervision of a health care provider listed in 105 CMR 430.159(E).
  ⟨.permission, "Require individuals", (.fact "who"), .no, "administer medications for diabetes care at a medical specialty camp under 105 CMR 430.159(F) to be specifically trained by the health care consultant to administer medications for diabetes care and shall only be administered under the direct supervision of a health care provider listed in 105 CMR 430.159(E)", [], (.fact "administer medications for diabetes care at a medical specialty camp under 105 CMR 430.159(F) to be specifically trained by the health care consultant to administer medications for diabetes care and shall only be administered under the direct supervision of a health care provider listed in 105 CMR 430.159(E)"), .review, 51725⟩,
  -- (F) Policy on Administration of Epinephrine Auto-injectors.
  ⟨.statement, "", .yes, .no, "(F) Policy on Administration of Epinephrine Auto-injectors.", [], (.fact "(F) Policy on Administration of Epinephrine Auto-injectors."), .nonoperative, 51726⟩,
  -- A camp may allow a camper who has a prescription for an epinephrine auto-injector for a known allergy or pre-existing medical condition to:
  ⟨.permission, "A camp", .yes, .no, "allow a camper who has a prescription for an epinephrine auto-injector for a known allergy or pre-existing medical condition to", [], (.fact "allow a camper who has a prescription for an epinephrine auto-injector for a known allergy or pre-existing medical condition to"), .review, 51727⟩,
  -- (1) Self-administer and possess an epinephrine auto-injector at all times for the purposes of self-administration if:
  ⟨.statement, "", .yes, .no, "(1) Self-administer and possess an epinephrine auto-injector at all times for the purposes of self-administration if:", [], (.fact "(1) Self-administer and possess an epinephrine auto-injector at all times for the purposes of self-administration if:"), .nonoperative, 51728⟩,
  -- (a) the camper is capable of self-administration;
  ⟨.statement, "", .yes, .no, "(a) the camper is capable of self-administration;", [], (.fact "(a) the camper is capable of self-administration;"), .nonoperative, 51729⟩
]
def art3854p1 : Array Rule := #[
  -- and (b) the health care consultant and camper's parent/guardian have given written approval.
  ⟨.statement, "", .yes, .no, "and (b) the health care consultant and camper's parent/guardian have given written approval.", [], (.fact "and (b) the health care consultant and camper's parent/guardian have given written approval."), .nonoperative, 51730⟩,
  -- (2) Receive an epinephrine auto-injection by the health care consultant, the health care supervisor, or any other camp staff if:
  ⟨.statement, "", .yes, .no, "(2) Receive an epinephrine auto-injection by the health care consultant, the health care supervisor, or any other camp staff if:", [], (.fact "(2) Receive an epinephrine auto-injection by the health care consultant, the health care supervisor, or any other camp staff if:"), .nonoperative, 51731⟩,
  -- (a) the health care consultant and camper's parent/guardian have given written approval and, for any health care supervisor or other camp staff who are not a licensed health care provider, the camper's parent/guardian has given written informed consent for unlicensed staff to administer an epinephrine auto-injector to the camper as needed;
  ⟨.statement, "", .yes, .no, "(a) the health care consultant and camper's parent/guardian have given written approval and, for any health care supervisor or other camp staff who are not a licensed health care provider, the camper's parent/guardian has given written informed consent for unlicensed staff to administer an epinephrine auto-injector to the camper as needed;", [], (.fact "(a) the health care consultant and camper's parent/guardian have given written approval and, for any health care supervisor or other camp staff who are not a licensed health care provider, the camper's parent/guardian has given written informed consent for unlicensed staff to administer an epinephrine auto-injector to the camper as needed;"), .nonoperative, 51732⟩,
  -- and (b) the unlicensed health care supervisor and other camp staff who may administer epinephrine auto-injectors have completed a training developed bythe camp's health care consultant in accordance with the requirements in 105 CMR 430.160(I).
  ⟨.permission, "and (b) the unlicensed health care supervisor and other camp staff", (.fact "who"), .no, "administer epinephrine auto-injectors have completed a training developed bythe camp's health care consultant in accordance with the requirements in 105 CMR 430.160(I)", [], (.fact "administer epinephrine auto-injectors have completed a training developed bythe camp's health care consultant in accordance with the requirements in 105 CMR 430.160(I)"), .review, 51733⟩,
  -- (G) Administration of Medications for Diabetes Care.
  ⟨.statement, "", .yes, .no, "(G) Administration of Medications for Diabetes Care.", [], (.fact "(G) Administration of Medications for Diabetes Care."), .nonoperative, 51734⟩,
  -- A camp may allow a camper or individual authorized under 105 CMR 430.159(F), to monitor blood sugar or administer medication for diabetes care, including insulin injections.
  ⟨.permission, "A camp", .yes, .no, "allow a camper or individual authorized under 105 CMR 430.159(F), to monitor blood sugar or administer medication for diabetes care, including insulin injections", [], (.fact "allow a camper or individual authorized under 105 CMR 430.159(F), to monitor blood sugar or administer medication for diabetes care, including insulin injections"), .review, 51735⟩,
  -- If a diabetic camper requires their blood sugar be monitored, or requires medication for diabetes care, the camp may:
  ⟨.permission, "or requires medication for diabetes care, the camp", (.fact "If a diabetic camper requires their blood sugar be monitored"), .no, "If a diabetic camper requires their blood sugar be monitored, or requires medication for diabetes care, the camp may:", [], (.fact "If a diabetic camper requires their blood sugar be monitored, or requires medication for diabetes care, the camp may:"), .review, 51736⟩,
  -- (1) Allow a camper, if capable, to self-monitor and/or self-administer provided that:
  ⟨.statement, "", .yes, .no, "(1) Allow a camper, if capable, to self-monitor and/or self-administer provided that:", [], (.fact "(1) Allow a camper, if capable, to self-monitor and/or self-administer provided that:"), .nonoperative, 51737⟩,
  -- (a) Blood monitoring activities such as insulin pump calibration, etc. and self-administration must take place in the presence of the properly trained health care supervisor or individual authorized under 105 CMR 430.159(F) who may support the camper's process of self-administration;
  ⟨.duty, "Blood monitoring activities such as insulin pump calibration, etc. and self-administration", .yes, .no, "take place in the presence of the properly trained health care supervisor or individual authorized under 105 CMR 430.159(F) who may support the camper's process of self-administration", [], (.fact "take place in the presence of the properly trained health care supervisor or individual authorized under 105 CMR 430.159(F) who may support the camper's process of self-administration"), .review, 51738⟩,
  -- and (b) The health care consultant and camper's parent/guardian have given written informed consent for the camper to self-administer and self-monitor.
  ⟨.statement, "", .yes, .no, "and (b) The health care consultant and camper's parent/guardian have given written informed consent for the camper to self-administer and self-monitor.", [], (.fact "and (b) The health care consultant and camper's parent/guardian have given written informed consent for the camper to self-administer and self-monitor."), .nonoperative, 51739⟩,
  -- (2) Allow an individual authorized under 105 CMR 430.159(F) to monitor a camper's blood sugar or administer medications for diabetes care if:
  ⟨.statement, "", .yes, .no, "(2) Allow an individual authorized under 105 CMR 430.159(F) to monitor a camper's blood sugar or administer medications for diabetes care if:", [], (.fact "(2) Allow an individual authorized under 105 CMR 430.159(F) to monitor a camper's blood sugar or administer medications for diabetes care if:"), .nonoperative, 51740⟩,
  -- (a) the health care consultant and camper's parent/guardian have given written informed consent for an unlicensed individual authorized under 105 CMR 430.159(F) to monitor the camper's blood sugar and administer medications for diabetes care;
  ⟨.statement, "", .yes, .no, "(a) the health care consultant and camper's parent/guardian have given written informed consent for an unlicensed individual authorized under 105 CMR 430.159(F) to monitor the camper's blood sugar and administer medications for diabetes care;", [], (.fact "(a) the health care consultant and camper's parent/guardian have given written informed consent for an unlicensed individual authorized under 105 CMR 430.159(F) to monitor the camper's blood sugar and administer medications for diabetes care;"), .nonoperative, 51741⟩,
  -- and (b) the unlicensed individual authorized under 105 CMR 430.159(F) has completed training by the health care consultant in accordance with 105 CMR 430.160(I) to administer medications for diabetes care and monitor blood sugar and are under the direct supervision of a health care provider listed in 105 CMR 430.159(E).
  ⟨.statement, "", .yes, .no, "and (b) the unlicensed individual authorized under 105 CMR 430.159(F) has completed training by the health care consultant in accordance with 105 CMR 430.160(I) to administer medications for diabetes care and monitor blood sugar and are under the direct supervision of a health care provider listed in 105 CMR 430.159(E).", [], (.fact "and (b) the unlicensed individual authorized under 105 CMR 430.159(F) has completed training by the health care consultant in accordance with 105 CMR 430.160(I) to administer medications for diabetes care and monitor blood sugar and are under the direct supervision of a health care provider listed in 105 CMR 430.159(E)."), .nonoperative, 51742⟩,
  -- (H) Policy on Use of Inhalers. A camp may allow a camper who has a prescription for an inhaler for a pre-existing medical condition to self-administer and possess an inhaler at all times for the purposes of self-administration if:
  ⟨.permission, "Policy on Use of Inhalers. A camp", (.fact "if"), .no, "allow a camper who has a prescription for an inhaler for a pre-existing medical condition to self-administer and possess an inhaler at all times for the purposes of self-administration", [], (.fact "allow a camper who has a prescription for an inhaler for a pre-existing medical condition to self-administer and possess an inhaler at all times for the purposes of self-administration"), .review, 51743⟩,
  -- (1) the camper is capable of self-administration;
  ⟨.statement, "", .yes, .no, "(1) the camper is capable of self-administration;", [], (.fact "(1) the camper is capable of self-administration;"), .nonoperative, 51744⟩,
  -- and (2) the health care consultant and camper’s parent/guardian have given written aproval.
  ⟨.statement, "", .yes, .no, "and (2) the health care consultant and camper’s parent/guardian have given written aproval.", [], (.fact "and (2) the health care consultant and camper’s parent/guardian have given written aproval."), .nonoperative, 51745⟩,
  -- (I) Required Training for Medication Administration.
  ⟨.statement, "", .yes, .no, "(I) Required Training for Medication Administration.", [], (.fact "(I) Required Training for Medication Administration."), .nonoperative, 51746⟩,
  -- (1) The required training for unlicensed health care supervisors designated to administer oral and topical prescription medications pursuant to 105 CMR 430.160(E)(2) shall:
  ⟨.duty, "The required training for unlicensed health care supervisors designated to administer oral and topical prescription medications pursuant to 105 CMR 430.160(E)(2)", .yes, .no, "(1) The required training for unlicensed health care supervisors designated to administer oral and topical prescription medications pursuant to 105 CMR 430.160(E)(2) shall:", [], (.fact "(1) The required training for unlicensed health care supervisors designated to administer oral and topical prescription medications pursuant to 105 CMR 430.160(E)(2) shall:"), .review, 51747⟩,
  -- (a) be provided by the health care consultant;
  ⟨.statement, "", .yes, .no, "(a) be provided by the health care consultant;", [], (.fact "(a) be provided by the health care consultant;"), .nonoperative, 51748⟩,
  -- and (b) at a minimum, include content standards and test of competency developed and approved by the Department.
  ⟨.inclusion, "and (b) at a minimum", .yes, .no, "content standards and test of competency developed and approved by the Department", [], (.fact "content standards and test of competency developed and approved by the Department"), .review, 51749⟩,
  -- (2) The required training for unlicensed health care supervisors and other camp staff designated to administer an epinephrine auto-injector pursuant to 105 CMR 430.160(F)(2)(b) shall:
  ⟨.duty, "The required training for unlicensed health care supervisors and other camp staff designated to administer an epinephrine auto-injector pursuant to 105 CMR 430.160(F)(2)(b)", .yes, .no, "(2) The required training for unlicensed health care supervisors and other camp staff designated to administer an epinephrine auto-injector pursuant to 105 CMR 430.160(F)(2)(b) shall:", [], (.fact "(2) The required training for unlicensed health care supervisors and other camp staff designated to administer an epinephrine auto-injector pursuant to 105 CMR 430.160(F)(2)(b) shall:"), .review, 51750⟩,
  -- (a) be provided under the direction of the health care consultant;
  ⟨.statement, "", .yes, .no, "(a) be provided under the direction of the health care consultant;", [], (.fact "(a) be provided under the direction of the health care consultant;"), .nonoperative, 51751⟩,
  -- and (b) at a minimum, include content standards and a test of competency developed and approved by the Department.
  ⟨.inclusion, "and (b) at a minimum", .yes, .no, "content standards and a test of competency developed and approved by the Department", [], (.fact "content standards and a test of competency developed and approved by the Department"), .review, 51752⟩,
  -- (3) The required training for unlicensed health care supervisors supporting a child's process of self-monitoring and/or self-administering medications for diabetes care shall:
  ⟨.duty, "The required training for unlicensed health care supervisors supporting a child's process of self-monitoring and/or self-administering medications for diabetes care", .yes, .no, "(3) The required training for unlicensed health care supervisors supporting a child's process of self-monitoring and/or self-administering medications for diabetes care shall:", [], (.fact "(3) The required training for unlicensed health care supervisors supporting a child's process of self-monitoring and/or self-administering medications for diabetes care shall:"), .review, 51753⟩
]
def art3854p2 : Array Rule := #[
  -- (a) be provided by the health care consultant;
  ⟨.statement, "", .yes, .no, "(a) be provided by the health care consultant;", [], (.fact "(a) be provided by the health care consultant;"), .nonoperative, 51754⟩,
  -- and (b) include the signs and symptoms of hypo- or hyperglycemia, and appropriate diabetic plan management.
  ⟨.inclusion, "and (b)", .yes, .no, "the signs and symptoms of hypo- or hyperglycemia, and appropriate diabetic plan management", [], (.fact "the signs and symptoms of hypo- or hyperglycemia, and appropriate diabetic plan management"), .review, 51755⟩,
  -- (4) The required training for unlicensed individuals authorized to administer medications for diabetes care at a medical specialty camp pursuant to 105 CMR 430.159(F) shall:
  ⟨.duty, "The required training for unlicensed individuals authorized to administer medications for diabetes care at a medical specialty camp pursuant to 105 CMR 430.159(F)", .yes, .no, "(4) The required training for unlicensed individuals authorized to administer medications for diabetes care at a medical specialty camp pursuant to 105 CMR 430.159(F) shall:", [], (.fact "(4) The required training for unlicensed individuals authorized to administer medications for diabetes care at a medical specialty camp pursuant to 105 CMR 430.159(F) shall:"), .review, 51756⟩,
  -- (a) be provided by the health care consultant;
  ⟨.statement, "", .yes, .no, "(a) be provided by the health care consultant;", [], (.fact "(a) be provided by the health care consultant;"), .nonoperative, 51757⟩,
  -- and (b) at a minimum, include content standards and a test of competency developed and approved by the Department.
  ⟨.inclusion, "and (b) at a minimum", .yes, .no, "content standards and a test of competency developed and approved by the Department", [], (.fact "content standards and a test of competency developed and approved by the Department"), .review, 51758⟩,
  -- (J) The health care consultant shall:
  ⟨.duty, "The health care consultant", .yes, .no, "(J) The health care consultant shall:", [], (.fact "(J) The health care consultant shall:"), .review, 51759⟩,
  -- (1) document the training and test of competency of unlicensed health care supervisor(s) designated to assume the responsibility for prescription medication administration;
  ⟨.statement, "", .yes, .no, "(1) document the training and test of competency of unlicensed health care supervisor(s) designated to assume the responsibility for prescription medication administration;", [], (.fact "(1) document the training and test of competency of unlicensed health care supervisor(s) designated to assume the responsibility for prescription medication administration;"), .nonoperative, 51760⟩,
  -- and (2) provide a training review and informational updates at least annually for those camp staff authorized to administer an epinephrine auto-injector pursuant to 105 CMR 430.160(F);
  ⟨.statement, "", .yes, .no, "and (2) provide a training review and informational updates at least annually for those camp staff authorized to administer an epinephrine auto-injector pursuant to 105 CMR 430.160(F);", [], (.fact "and (2) provide a training review and informational updates at least annually for those camp staff authorized to administer an epinephrine auto-injector pursuant to 105 CMR 430.160(F);"), .nonoperative, 51761⟩,
  -- and (3) document the training and test of competencyof unlicensed individuals authorized under 105 CMR 430.159(F) to administer medications for diabetes care at a medical specialty camp.
  ⟨.statement, "", .yes, .no, "and (3) document the training and test of competencyof unlicensed individuals authorized under 105 CMR 430.159(F) to administer medications for diabetes care at a medical specialty camp.", [], (.fact "and (3) document the training and test of competencyof unlicensed individuals authorized under 105 CMR 430.159(F) to administer medications for diabetes care at a medical specialty camp."), .nonoperative, 51762⟩,
  -- (K) When no longer needed, medications shall be returned to a parent or guardian whenever possible.
  ⟨.duty, "medications", (.both (.fact "When no longer needed") (.fact "whenever possible")), .no, "be returned to a parent or guardian", [], (.fact "be returned to a parent or guardian"), .review, 51763⟩,
  -- If the medication cannot be returned, it shall be disposed of as follows:
  ⟨.ban, "", (.fact "If the medication"), .no, "be returned, it shall be disposed of as follows", [], (.fact "be returned, it shall be disposed of as follows"), .review, 51764⟩,
  -- (1) Prescription medication shall be properly disposed of in accordance with state and federal laws and such disposal shall be documented in writing in a medication disposal log.
  ⟨.duty, "Prescription medication", .yes, .no, "be properly disposed of in accordance with state and federal laws and such disposal shall be documented in writing in a medication disposal log", [], (.fact "be properly disposed of in accordance with state and federal laws and such disposal shall be documented in writing in a medication disposal log"), .review, 51765⟩,
  -- (2) The medication disposal log shall be maintained for at least three years following the date of the last entry.
  ⟨.duty, "The medication disposal log", .yes, .no, "be maintained for at least three years following the date of the last entry", [⟨"at least three years",.ge,3,1,"year"⟩], (.fact "be maintained for at least three years following the date of the last entry"), .review, 51766⟩,
  -- (L) Any hypodermic needles and syringes or any other medical waste shall be disposed of in accordance with 105 CMR 480.000: Minimum Requirements for the Management of Medical or Biological Waste.
  ⟨.duty, "Any hypodermic needles and syringes or any other medical waste", .yes, .no, "be disposed of in accordance with 105 CMR 480.000: Minimum Requirements for the Management of Medical or Biological Waste", [], (.fact "be disposed of in accordance with 105 CMR 480.000: Minimum Requirements for the Management of Medical or Biological Waste"), .review, 51767⟩
]
def art3854 : Article := ⟨3854,"105 CMR 430.160",(art3854p0 ++ (art3854p1 ++ art3854p2))⟩

-- 105 CMR 430.161 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3855p0 : Array Rule := #[
  -- (A) The operator of each residential camp and each day camp shall provide a single facility identified as an infirmary or first aid facility.
  ⟨.duty, "The operator of each residential camp and each day camp", .yes, .no, "provide a single facility identified as an infirmary or first aid facility", [], (.fact "provide a single facility identified as an infirmary or first aid facility"), .review, 51768⟩,
  -- Such facility in a residential camp shall be easily recognizable and accessible during the day and the night.
  ⟨.duty, "Such facility in a residential camp", .yes, .no, "be easily recognizable and accessible during the day and the night", [], (.fact "be easily recognizable and accessible during the day and the night"), .review, 51769⟩,
  -- (B) In accordance with guidance from the Department, every residential camp shall have designated space for isolation of a child ill with a communicable disease or suspected of such illness or otherwise in need of quiet and rest, at a location suitably separated from the regular living and sleeping quarters so as to ensure both quiet to the patient and safety to other persons.
  ⟨.duty, "In accordance with guidance from the Department, every residential camp", .yes, .no, "have designated space for isolation of a child ill with a communicable disease or suspected of such illness or otherwise in need of quiet and rest, at a location suitably separated from the regular living and sleeping quarters so as to ensure both quiet to the patient and safety to other persons", [], (.fact "have designated space for isolation of a child ill with a communicable disease or suspected of such illness or otherwise in need of quiet and rest, at a location suitably separated from the regular living and sleeping quarters so as to ensure both quiet to the patient and safety to other persons"), .review, 51770⟩,
  -- The space shall be suitably equipped, including a ventilation system capable of providing negative pressure.
  ⟨.duty, "The space", .yes, .no, "be suitably equipped, including a ventilation system capable of providing negative pressure", [], (.fact "be suitably equipped, including a ventilation system capable of providing negative pressure"), .review, 51771⟩,
  -- An isolated child shall be provided with adequate adult supervision.
  ⟨.duty, "An isolated child", .yes, .no, "be provided with adequate adult supervision", [], (.fact "be provided with adequate adult supervision"), .review, 51772⟩,
  -- Camps shall notify parents or guardians as soon as possible if their child is isolated.
  ⟨.duty, "Camps", (.fact "if their child is isolated"), .no, "notify parents or guardians as soon as possible", [], (.fact "notify parents or guardians as soon as possible"), .review, 51773⟩,
  -- (C) First aid supplies shall be readily available to the staff wherever the health care consultant deems necessary, and shall be part of the written orders required by 105 CMR 430.159(A).
  ⟨.duty, "First aid supplies", .yes, .no, "be readily available to the staff wherever the health care consultant deems necessary, and shall be part of the written orders required by 105 CMR 430.159(A)", [], (.both (.fact "be readily available to the staff wherever the health care consultant deems necessary,") (.fact "be part of the written orders required by 105 CMR 430.159(A)")), .review, 51774⟩,
  -- First aid kits shall meet American National Standards Institute Z308.1-2015 requirements including, at a minimum, one Class B Kit and one or more Class A Kits, as necessary.
  ⟨.duty, "First aid kits", .yes, .no, "meet American National Standards Institute Z308.1-2015 requirements including, at a minimum, one Class B Kit and one or more Class A Kits, as necessary", [], (.fact "meet American National Standards Institute Z308.1-2015 requirements including, at a minimum, one Class B Kit and one or more Class A Kits, as necessary"), .review, 51775⟩
]
def art3855 : Article := ⟨3855,"105 CMR 430.161",art3855p0⟩

-- 105 CMR 430.162 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3856p0 : Array Rule := #[
  -- The operator shall provide adequate facilities and time for the campers and staff to carry out good personal hygiene practices.
  ⟨.duty, "The operator", .yes, .no, "provide adequate facilities and time for the campers and staff to carry out good personal hygiene practices", [], (.fact "provide adequate facilities and time for the campers and staff to carry out good personal hygiene practices"), .review, 51776⟩,
  -- In a residential camp, campers and staff who are in attendance for more than 14 consecutive calendar days shall be provided laundry facilities and encouraged to wash personal laundry at least once every 14 days.
  ⟨.duty, "In a residential camp, campers and staff", (.fact "who are in attendance for more than 14 consecutive calendar days"), .no, "be provided laundry facilities and encouraged to wash personal laundry at least once every 14 days", [], (.fact "be provided laundry facilities and encouraged to wash personal laundry at least once every 14 days"), .review, 51777⟩
]
def art3856 : Article := ⟨3856,"105 CMR 430.162",art3856p0⟩

-- 105 CMR 430.163 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3857p0 : Array Rule := #[
  -- The operator shall at all times encourage campers and staff to reduce exposure to ultraviolet exposure from the sun.
  ⟨.duty, "The operator", .yes, .no, "at all times encourage campers and staff to reduce exposure to ultraviolet exposure from the sun", [], (.fact "at all times encourage campers and staff to reduce exposure to ultraviolet exposure from the sun"), .review, 51778⟩,
  -- Such measures shall include, but need not be limited to, encouraging the use of wide brim hats, long sleeve shirts, long pants, screens with a solar protection factor of 25 or greater and lip balm.
  ⟨.inclusion, "Such measures", .yes, .no, "but need not be limited to, encouraging the use of wide brim hats, long sleeve shirts, long pants, screens with a solar protection factor of 25 or greater and lip balm", [], (.fact "but need not be limited to, encouraging the use of wide brim hats, long sleeve shirts, long pants, screens with a solar protection factor of 25 or greater and lip balm"), .review, 51779⟩,
  -- The operator shall establish written procedures for the topical application of sunscreen, including parent or legal guardian authorization.
  ⟨.duty, "The operator", .yes, .no, "establish written procedures for the topical application of sunscreen, including parent or legal guardian authorization", [], (.fact "establish written procedures for the topical application of sunscreen, including parent or legal guardian authorization"), .review, 51780⟩
]
def art3857 : Article := ⟨3857,"105 CMR 430.163",art3857p0⟩

-- 105 CMR 430.165 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3858p0 : Array Rule := #[
  -- Tobacco use in any form, including nicotine delivery systems (e.g., electronic cigarettes) but excluding cessation products approved by the U.S.
  ⟨.statement, "", .yes, .no, "Tobacco use in any form, including nicotine delivery systems (e.g., electronic cigarettes) but excluding cessation products approved by the U.S.", [], (.fact "Tobacco use in any form, including nicotine delivery systems (e.g., electronic cigarettes) but excluding cessation products approved by the U.S."), .nonoperative, 51781⟩,
  -- Food and Drug Administration, is prohibited at a recreational camp for children during camp operating hours.
  ⟨.ban, "Food and Drug Administration", .yes, .no, "at a recreational camp for children during camp operating hours", [], (.fact "at a recreational camp for children during camp operating hours"), .review, 51782⟩
]
def art3858 : Article := ⟨3858,"105 CMR 430.165",art3858p0⟩

-- 105 CMR 430.166 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3859p0 : Array Rule := #[
  -- Use of alcohol and recreational use of marijuana in any form is prohibited at a recreational camp for children during camp operating hours.
  ⟨.ban, "Use of alcohol and recreational use of marijuana in any form", .yes, .no, "at a recreational camp for children during camp operating hours", [], (.fact "at a recreational camp for children during camp operating hours"), .review, 51783⟩
]
def art3859 : Article := ⟨3859,"105 CMR 430.166",art3859p0⟩

-- 105 CMR 430.190 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3860p0 : Array Rule := #[
  -- (A) The operator of each recreational camp for children shall provide a program of activities and physical environment which shall meet the generally recognized needs of the campers and shall in no respect be in conflict with their best interests nor a hazard to their health and safety.
  ⟨.duty, "The operator of each recreational camp for children", .yes, .no, "provide a program of activities and physical environment which shall meet the generally recognized needs of the campers and shall in no respect be in conflict with their best interests nor a hazard to their health and safety", [], (.fact "provide a program of activities and physical environment which shall meet the generally recognized needs of the campers and shall in no respect be in conflict with their best interests nor a hazard to their health and safety"), .review, 51784⟩,
  -- (B) The operator shall release campers only to the camper's parent or legal guardian or an individual designated by the camper's parent or legal guardian unless alternative documented arrangements are authorized in writing by the Board of Health.
  ⟨.duty, "The operator", .yes, (.fact "unless alternative documented arrangements are authorized in writing by the Board of Health"), "release campers only to the camper's parent or legal guardian or an individual designated by the camper's parent or legal guardian", [], (.fact "release campers only to the camper's parent or legal guardian or an individual designated by the camper's parent or legal guardian"), .review, 51785⟩,
  -- Camper's parent or legal guardian shall provide the operator with a list of designated individuals, in electronic or hard copy form.
  ⟨.duty, "Camper's parent or legal guardian", .yes, .no, "provide the operator with a list of designated individuals, in electronic or hard copy form", [], (.fact "provide the operator with a list of designated individuals, in electronic or hard copy form"), .review, 51786⟩,
  -- (C) The operator shall print on any promotional literature or brochures the following, “This camp must comply with regulations of the Massachusetts Department of Public Health and be licensed by the local board of health.”
  ⟨.duty, "The operator", .yes, .no, "print on any promotional literature or brochures the following, “This camp must comply with regulations of the Massachusetts Department of Public Health and be licensed by the local board of health.”", [], (.fact "print on any promotional literature or brochures the following, “This camp must comply with regulations of the Massachusetts Department of Public Health and be licensed by the local board of health.”"), .review, 51787⟩,
  -- (D) The operator shall maintain and implement an effective protocol for the appropriate identification and handling of unrecognized persons (i.e., non-campers, staff, volunteers, contractors, or parents or legal guardians) at camp.
  ⟨.duty, "The operator", .yes, .no, "maintain and implement an effective protocol for the appropriate identification and handling of unrecognized persons (i.e., non-campers, staff, volunteers, contractors, or parents or legal guardians) at camp", [], (.fact "maintain and implement an effective protocol for the appropriate identification and handling of unrecognized persons (i.e., non-campers, staff, volunteers, contractors, or parents or legal guardians) at camp"), .review, 51788⟩
]
def art3860 : Article := ⟨3860,"105 CMR 430.190",art3860p0⟩

-- 105 CMR 430.191 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3861p0 : Array Rule := #[
  -- (A) Discipline and guidance shall be consistent and based upon current American Academy of Pediatrics Childcare Guidance on effective discipline or other guidance approved by the Department, and an understanding of the individual needs and development of a child.
  ⟨.duty, "Discipline and guidance", (.fact "upon current American Academy of Pediatrics Childcare Guidance on effective discipline or other guidance approved by the Department, and an understanding of the individual needs and development of a child"), .no, "be consistent and based", [], (.fact "be consistent and based"), .review, 51789⟩,
  -- The operator shall have written policies and procedures to direct discipline to the goal of maximizing the growth and development of the children and for protecting the group and individuals within it.
  ⟨.duty, "The operator", .yes, .no, "have written policies and procedures to direct discipline to the goal of maximizing the growth and development of the children and for protecting the group and individuals within it", [], (.fact "have written policies and procedures to direct discipline to the goal of maximizing the growth and development of the children and for protecting the group and individuals within it"), .review, 51790⟩,
  -- (B) Prohibitions (1) Corporal punishment, including spanking, is prohibited;
  ⟨.ban, "Prohibitions (1) Corporal punishment, including spanking", .yes, .no, "(B) Prohibitions (1) Corporal punishment, including spanking, is prohibited;", [], (.fact "(B) Prohibitions (1) Corporal punishment, including spanking, is prohibited;"), .review, 51791⟩,
  -- (2) No camper shall be subjected to cruel or severe punishment, humiliation, or verbal abuse;
  ⟨.ban, "camper", .yes, .no, "be subjected to cruel or severe punishment, humiliation, or verbal abuse", [], (.fact "be subjected to cruel or severe punishment, humiliation, or verbal abuse"), .review, 51792⟩,
  -- (3) No camper shall be denied food, water or shelter;
  ⟨.ban, "camper", .yes, .no, "be denied food, water or shelter", [], (.fact "be denied food, water or shelter"), .review, 51793⟩,
  -- and (4) No child shall be punished for soiling, wetting or not using the toilet.
  ⟨.sanction, "and (4) No child", .yes, .no, "shall be punished for soiling, wetting or not using the toilet", [], (.fact "shall be punished for soiling, wetting or not using the toilet"), .review, 51794⟩,
  -- (C) The operator shall describe in writing the camp’s procedures for disciplining campers.
  ⟨.duty, "The operator", .yes, .no, "describe in writing the camp’s procedures for disciplining campers", [], (.fact "describe in writing the camp’s procedures for disciplining campers"), .draft, 51795⟩,
  -- The written plan shall also include the prohibitions of 105 CMR 430.191(B)(1) through (4).
  ⟨.duty, "The written plan", .yes, .no, "also include the prohibitions of 105 CMR 430.191(B)(1) through (4)", [], (.fact "also include the prohibitions of 105 CMR 430.191(B)(1) through (4)"), .review, 51796⟩
]
def art3861 : Article := ⟨3861,"105 CMR 430.191",art3861p0⟩

-- 105 CMR 430.201 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3862p0 : Array Rule := #[
  -- If riflery is a camp activity it shall be conducted with the following precautions:
  ⟨.duty, "", (.fact "If riflery is a camp activity it"), .no, "be conducted with the following precautions", [], (.fact "be conducted with the following precautions"), .review, 51797⟩,
  -- (A) Firearms shall be kept in good condition and stored in a locked cabinet when not in use.
  ⟨.duty, "Firearms", (.fact "when not in use"), .no, "be kept in good condition and stored in a locked cabinet", [], (.fact "be kept in good condition and stored in a locked cabinet"), .review, 51798⟩,
  -- Ammunition shall also be stored in a locked facility in a location separate from the firearms.
  ⟨.duty, "Ammunition", .yes, .no, "also be stored in a locked facility in a location separate from the firearms", [], (.fact "also be stored in a locked facility in a location separate from the firearms"), .draft, 51799⟩,
  -- (B) Shooting ranges shall be located well away from other activity areas and shall be constructed and operated in accordance with standards of the National Rifle Association.
  ⟨.duty, "Shooting ranges", .yes, .no, "be located well away from other activity areas and shall be constructed and operated in accordance with standards of the National Rifle Association", [], (.both (.fact "be located well away from other activity areas") (.fact "be constructed and operated in accordance with standards of the National Rifle Association")), .review, 51800⟩,
  -- (C) Only a non-large capacity rifle loaded with a single shot shall be used.
  ⟨.duty, "Only a non-large capacity rifle loaded with a single shot", .yes, .no, "be used", [], (.fact "be used"), .review, 51801⟩,
  -- (D) Campers and staff shall stay behind the firing line at all times except when ordered by the range instructor to retrieve targets.
  ⟨.duty, "Campers and staff", .yes, (.fact "except when ordered by the range instructor to retrieve targets"), "stay behind the firing line at all times", [], (.fact "stay behind the firing line at all times"), .review, 51802⟩,
  -- (E) All rifles shall be unloaded with actions open, and shall be verified to be unloaded by the range instructor, prior to any camper or staff member crossing the firing line, at the conclusion of instruction, or at any other time the range instructor directs.
  ⟨.duty, "All rifles", .yes, .no, "be unloaded with actions open, and shall be verified to be unloaded by the range instructor, prior to any camper or staff member crossing the firing line, at the conclusion of instruction, or at any other time the range instructor directs", [], (.both (.fact "be unloaded with actions open,") (.fact "be verified to be unloaded by the range instructor, prior to any camper or staff member crossing the firing line, at the conclusion of instruction, or at any other time the range instructor directs")), .review, 51803⟩
]
def art3862 : Article := ⟨3862,"105 CMR 430.201",art3862p0⟩

-- 105 CMR 430.202 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3863p0 : Array Rule := #[
  -- If archery is a camp activity it shall be conducted with the following precautions:
  ⟨.duty, "", (.fact "If archery is a camp activity it"), .no, "be conducted with the following precautions", [], (.fact "be conducted with the following precautions"), .review, 51804⟩,
  -- (A) Archery equipment shall be kept in good condition and stored under lock and key when not in use.
  ⟨.duty, "Archery equipment", (.fact "when not in use"), .no, "be kept in good condition and stored under lock and key", [], (.fact "be kept in good condition and stored under lock and key"), .review, 51805⟩,
  -- (B) The archery range shall be located in an area well away from other program activities, clearly marked to warn passersby away from the danger area.
  ⟨.duty, "The archery range", .yes, .no, "be located in an area well away from other program activities, clearly marked to warn passersby away from the danger area", [], (.fact "be located in an area well away from other program activities, clearly marked to warn passersby away from the danger area"), .review, 51806⟩,
  -- The shooting area shall be large enough to provide at least 25 yards (75 feet ) of clearance behind each target.
  ⟨.duty, "The shooting area", .yes, .no, "be large enough to provide at least 25 yards (75 feet ) of clearance behind each target", [], (.fact "be large enough to provide at least 25 yards (75 feet ) of clearance behind each target"), .review, 51807⟩,
  -- All bowmen shall fire from a common firing line.
  ⟨.duty, "All bowmen", .yes, .no, "fire from a common firing line", [], (.fact "fire from a common firing line"), .draft, 51808⟩,
  -- A ready line shall be marked at a sufficiently safe distance behind the firing line.
  ⟨.duty, "A ready line", .yes, .no, "be marked at a sufficiently safe distance behind the firing line", [], (.fact "be marked at a sufficiently safe distance behind the firing line"), .review, 51809⟩
]
def art3863 : Article := ⟨3863,"105 CMR 430.202",art3863p0⟩

-- 105 CMR 430.203 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3864p0 : Array Rule := #[
  -- No personal weapons, bows, rifles or similar equipment shall be brought to camp without the camp operator's written permission.
  ⟨.ban, "personal weapons, bows, rifles or similar equipment", .yes, .no, "be brought to camp without the camp operator's written permission", [], (.fact "be brought to camp without the camp operator's written permission"), .review, 51810⟩,
  -- If articles of such nature are brought into camp, they shall be kept under lock by the camp operator or director and used by the owner only under the supervision of an individual who meets the requirements of 105 CMR 430.103(D) and (E), and in accordance with camp safety policies.
  ⟨.duty, "they", (.fact "If articles of such nature are brought into camp"), .no, "be kept under lock by the camp operator or director and used by the owner only under the supervision of an individual who meets the requirements of 105 CMR 430.103(D) and (E), and in accordance with camp safety policies", [], (.fact "be kept under lock by the camp operator or director and used by the owner only under the supervision of an individual who meets the requirements of 105 CMR 430.103(D) and (E), and in accordance with camp safety policies"), .review, 51811⟩
]
def art3864 : Article := ⟨3864,"105 CMR 430.203",art3864p0⟩

-- 105 CMR 430.204 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3865p0 : Array Rule := #[
  -- The following waterfront safety and boating program requirements shall be observed:
  ⟨.duty, "The following waterfront safety and boating program requirements", .yes, .no, "be observed", [], (.fact "be observed"), .review, 51812⟩,
  -- (A) Swimming shall be prohibited at sites other than the permanent camp waterfront without the prior approval of the camp operator and the aquatics director required by 105 CMR 430.103.
  ⟨.duty, "Swimming", .yes, (.fact "other than the permanent camp waterfront without the prior approval of the camp operator and the aquatics director required by 105 CMR 430.103"), "be prohibited at sites", [], (.fact "be prohibited at sites"), .review, 51813⟩,
  -- (B) All recreational camps having swimming or diving activities, excluding those activities at swimming pools, wading pools and other artificial bodies of water, shall, at a minimum, meet the requirements of M.G.L. c. 111, § 127A½ (Christian’s Law) and all applicable Department regulation and guidelines issued thereunder.
  ⟨.duty, "All recreational camps having swimming or diving activities, excluding those activities at swimming pools, wading pools and other artificial bodies of water", .yes, .no, "at a minimum, meet the requirements of M.G.L. c. 111, § 127A½ (Christian’s Law) and all applicable Department regulation and guidelines issued thereunder", [], (.fact "at a minimum, meet the requirements of M.G.L. c. 111, § 127A½ (Christian’s Law) and all applicable Department regulation and guidelines issued thereunder"), .review, 51814⟩,
  -- (C) A method of supervising and checking bathers such as the "buddy system" shall be established and enforced.
  ⟨.duty, "A method of supervising and checking bathers such as the \"buddy system\"", .yes, .no, "be established and enforced", [], (.fact "be established and enforced"), .review, 51815⟩,
  -- A written "lost swimmer plan" shall be established and all staff shall know exactly what their duties are in case of an emergency at the waterfront.
  ⟨.duty, "A written \"lost swimmer plan\"", .yes, .no, "be established and all staff shall know exactly what their duties are in case of an emergency at the waterfront", [], (.fact "be established and all staff shall know exactly what their duties are in case of an emergency at the waterfront"), .review, 51816⟩,
  -- (D) Swimming shall be prohibited during the hours of darkness unless adequate lighting is provided and swimming is restricted to shallow water.
  ⟨.duty, "Swimming", .yes, (.fact "unless adequate lighting is provided and swimming is restricted to shallow water"), "be prohibited during the hours of darkness", [], (.fact "be prohibited during the hours of darkness"), .review, 51817⟩,
  -- (E) All piers, floats, and platforms shall be in good repair.
  ⟨.duty, "All piers, floats, and platforms", .yes, .no, "be in good repair", [], (.fact "be in good repair"), .review, 51818⟩,
  -- (F) No watercraft shall be allowed in the swimming area unless in accordance with Massachusetts Boating Laws and operated by lifeguards on waterfront duty with permission of the aquatics director or camp director.
  ⟨.ban, "watercraft", .yes, (.fact "unless in accordance with Massachusetts Boating Laws and operated by lifeguards on waterfront duty with permission of the aquatics director or camp director"), "be allowed in the swimming area", [], (.fact "be allowed in the swimming area"), .review, 51819⟩,
  -- (G) All staff, volunteers, and campers engaging in all watercraft and boating activities shall wear a U.S.
  ⟨.duty, "All staff, volunteers, and campers engaging in all watercraft and boating activities", .yes, .no, "wear a U.S", [], (.fact "wear a U.S"), .draft, 51820⟩,
  -- Coast Guard (USCG) approved personal flotation device appropriate to the activity.
  ⟨.statement, "", .yes, .no, "Coast Guard (USCG) approved personal flotation device appropriate to the activity.", [], (.fact "Coast Guard (USCG) approved personal flotation device appropriate to the activity."), .nonoperative, 51821⟩,
  -- (H) All watercraft and watercraft activities must comply with all Federal and Massachusetts Boating Laws, including M.G.L. c. 90B, and 323 CMR 2.00: Use of Vessels, and 323 CMR 4.00: The Operation of Personal Watercraft, including the requirements for an on-board observer for towing activities.
  ⟨.duty, "All watercraft and watercraft activities", .yes, .no, "comply with all Federal and Massachusetts Boating Laws, including M.G.L. c. 90B, and 323 CMR 2.00: Use of Vessels, and 323 CMR 4.00: The Operation of Personal Watercraft, including the requirements for an on-board observer for towing activities", [], (.fact "comply with all Federal and Massachusetts Boating Laws, including M.G.L. c. 90B, and 323 CMR 2.00: Use of Vessels, and 323 CMR 4.00: The Operation of Personal Watercraft, including the requirements for an on-board observer for towing activities"), .review, 51822⟩
]
def art3865 : Article := ⟨3865,"105 CMR 430.204",art3865p0⟩

-- 105 CMR 430.205 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3866p0 : Array Rule := #[
  -- Equipment used for arts and crafts shall be in good repair, of safe design, properly installed and used with proper safety precautions.
  ⟨.duty, "Equipment used for arts and crafts", .yes, .no, "be in good repair, of safe design, properly installed and used with proper safety precautions", [], (.fact "be in good repair, of safe design, properly installed and used with proper safety precautions"), .review, 51823⟩
]
def art3866 : Article := ⟨3866,"105 CMR 430.205",art3866p0⟩

-- 105 CMR 430.206 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3867p0 : Array Rule := #[
  -- (A) Athletic equipment used for, gymnastics, volleyball, basketball, football, hockey, soccer and other sports shall be set up and maintained in accordance with the manufacturer's guidelines.
  ⟨.duty, "Athletic equipment used for, gymnastics, volleyball, basketball, football, hockey, soccer and other sports", .yes, .no, "be set up and maintained in accordance with the manufacturer's guidelines", [], (.fact "be set up and maintained in accordance with the manufacturer's guidelines"), .review, 51824⟩,
  -- (B) All playing fields and surfaces shall be kept free of holes and other obstructions which may create an accident hazard.
  ⟨.duty, "All playing fields and surfaces", .yes, .no, "be kept free of holes and other obstructions which may create an accident hazard", [], (.fact "be kept free of holes and other obstructions which may create an accident hazard"), .review, 51825⟩,
  -- (C) Playground equipment including, but not limited to, climbing apparatus, slides, and swing sets shall:
  ⟨.duty, "Playground equipment including, but not limited to, climbing apparatus, slides, and swing sets", .yes, .no, "(C) Playground equipment including, but not limited to, climbing apparatus, slides, and swing sets shall:", [], (.fact "(C) Playground equipment including, but not limited to, climbing apparatus, slides, and swing sets shall:"), .review, 51826⟩,
  -- (1) be in good repair and of safe design in accordance with the Consumer Product Safety Commission Public Playground Safety Handbook.
  ⟨.statement, "", .yes, .no, "(1) be in good repair and of safe design in accordance with the Consumer Product Safety Commission Public Playground Safety Handbook.", [], (.fact "(1) be in good repair and of safe design in accordance with the Consumer Product Safety Commission Public Playground Safety Handbook."), .nonoperative, 51827⟩,
  -- Safe design includes being free of rough edges, protruding bolts and possibility of entrapment of extremities;
  ⟨.inclusion, "Safe design", .yes, .no, "being free of rough edges, protruding bolts and possibility of entrapment of extremities", [], (.fact "being free of rough edges, protruding bolts and possibility of entrapment of extremities"), .review, 51828⟩,
  -- (2) be securely anchored to a concrete or other suitable footing;
  ⟨.statement, "", .yes, .no, "(2) be securely anchored to a concrete or other suitable footing;", [], (.fact "(2) be securely anchored to a concrete or other suitable footing;"), .nonoperative, 51829⟩,
  -- (3) not have an asphalt or concrete surface under or around it;
  ⟨.statement, "", .yes, .no, "(3) not have an asphalt or concrete surface under or around it;", [], (.fact "(3) not have an asphalt or concrete surface under or around it;"), .nonoperative, 51830⟩,
  -- and (4) have canvas or other pliable seats on swings.
  ⟨.statement, "", .yes, .no, "and (4) have canvas or other pliable seats on swings.", [], (.fact "and (4) have canvas or other pliable seats on swings."), .nonoperative, 51831⟩
]
def art3867 : Article := ⟨3867,"105 CMR 430.206",art3867p0⟩

-- 105 CMR 430.207 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3868p0 : Array Rule := #[
  -- Power equipment shall not be stored, operated, or left unattended in areas accessible to the campers without proper safeguards.
  ⟨.ban, "Power equipment", .yes, .no, "be stored, operated, or left unattended in areas accessible to the campers without proper safeguards", [], (.fact "be stored, operated, or left unattended in areas accessible to the campers without proper safeguards"), .review, 51832⟩,
  -- All power tools shall be stored in a locked place.
  ⟨.duty, "All power tools", .yes, .no, "be stored in a locked place", [], (.fact "be stored in a locked place"), .review, 51833⟩,
  -- Power tools and outboard motors shall be used by campers only under the direction and supervision of counselors.
  ⟨.duty, "Power tools and outboard motors", .yes, .no, "be used by campers only under the direction and supervision of counselors", [], (.fact "be used by campers only under the direction and supervision of counselors"), .review, 51834⟩
]
def art3868 : Article := ⟨3868,"105 CMR 430.207",art3868p0⟩

-- 105 CMR 430.208 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3869p0 : Array Rule := #[
  -- If horseback riding is a camp activity:
  ⟨.statement, "", .yes, .no, "If horseback riding is a camp activity:", [], (.fact "If horseback riding is a camp activity:"), .nonoperative, 51835⟩,
  -- (A) A competent riding instructor (see 105 CMR 430.103(F)) shall determine each camper riding experience and level of skill and take these into account in assigning horses and determining whether the camper shall ride in the ring or on the trail.
  ⟨.duty, "A competent riding instructor (see 105 CMR 430.103(F))", .yes, .no, "determine each camper riding experience and level of skill and take these into account in assigning horses and determining whether the camper shall ride in the ring or on the trail", [], (.fact "determine each camper riding experience and level of skill and take these into account in assigning horses and determining whether the camper shall ride in the ring or on the trail"), .review, 51836⟩,
  -- Each rider shall wear a hard hat at all times.
  ⟨.duty, "Each rider", .yes, .no, "wear a hard hat at all times", [], (.fact "wear a hard hat at all times"), .draft, 51837⟩,
  -- At least one experienced instructor shall be assigned for every ten riders for each trail excursion, and a minimum of two staff members shall accompany any such excursion.
  ⟨.duty, "At least one experienced instructor", .yes, .no, "be assigned for every ten riders for each trail excursion, and a minimum of two staff members shall accompany any such excursion", [], (.fact "be assigned for every ten riders for each trail excursion, and a minimum of two staff members shall accompany any such excursion"), .review, 51838⟩,
  -- (B) All horses must be boarded in a stable licensed by the Board of Health in accordance with M.G.L. c. 111, §§ 155 and 158.
  ⟨.duty, "All horses", .yes, .no, "be boarded in a stable licensed by the Board of Health in accordance with M.G.L. c. 111, §§ 155 and 158", [], (.fact "be boarded in a stable licensed by the Board of Health in accordance with M.G.L. c. 111, §§ 155 and 158"), .review, 51839⟩
]
def art3869 : Article := ⟨3869,"105 CMR 430.208",art3869p0⟩

-- 105 CMR 430.209 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3870p0 : Array Rule := #[
  -- All residential and day camps shall have immediate access to a reliable telephone.
  ⟨.duty, "All residential and day camps", .yes, .no, "have immediate access to a reliable telephone", [], (.fact "have immediate access to a reliable telephone"), .draft, 51840⟩,
  -- The operator shall maintain and post by each phone, or otherwise have readily accessible, a current roster of telephone numbers of the health care consultant and of all police, emergency medical services and fire departments serving the camp, as well as dialing instructions for each phone.
  ⟨.duty, "The operator", .yes, .no, "maintain and post by each phone, or otherwise have readily accessible, a current roster of telephone numbers of the health care consultant and of all police, emergency medical services and fire departments serving the camp, as well as dialing instructions for each phone", [], (.fact "maintain and post by each phone, or otherwise have readily accessible, a current roster of telephone numbers of the health care consultant and of all police, emergency medical services and fire departments serving the camp, as well as dialing instructions for each phone"), .review, 51841⟩
]
def art3870 : Article := ⟨3870,"105 CMR 430.209",art3870p0⟩

-- 105 CMR 430.210 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3871p0 : Array Rule := #[
  -- The operator of each residential camp and each day camp shall develop written contingency plans and related procedures dealing with circumstances such as natural disasters, disease outbreaks, and other emergencies and shall develop a written fire evacuation plan.
  ⟨.duty, "The operator of each residential camp and each day camp", .yes, .no, "develop written contingency plans and related procedures dealing with circumstances such as natural disasters, disease outbreaks, and other emergencies and shall develop a written fire evacuation plan", [], (.both (.fact "develop written contingency plans and related procedures dealing with circumstances such as natural disasters, disease outbreaks, and other emergencies") (.fact "develop a written fire evacuation plan")), .review, 51842⟩,
  -- All staff shall be trained in the procedures contained in these plans.
  ⟨.duty, "All staff", .yes, .no, "be trained in the procedures contained in these plans", [], (.fact "be trained in the procedures contained in these plans"), .review, 51843⟩,
  -- (A) Fire Drills. Fire drills shall be held within the first 24 hours of the beginning of each camping session.
  ⟨.duty, "Fire Drills. Fire drills", .yes, .no, "be held within the first 24 hours of the beginning of each camping session", [], (.fact "be held within the first 24 hours of the beginning of each camping session"), .review, 51844⟩,
  -- The fire evacuation plan shall be in writing and approved by the local fire department.
  ⟨.duty, "The fire evacuation plan", .yes, .no, "be in writing and approved by the local fire department", [], (.fact "be in writing and approved by the local fire department"), .review, 51845⟩,
  -- The plan shall indicate the frequency of fire drills to be held during the camping season.
  ⟨.duty, "The plan", .yes, .no, "indicate the frequency of fire drills to be held during the camping season", [], (.fact "indicate the frequency of fire drills to be held during the camping season"), .draft, 51846⟩,
  -- (B) Disaster/Emergency Plans. Each camp shall have at the campsite written disaster/ emergency plans in accordance with American Camp Association Standard Accreditation Process Guide.
  ⟨.duty, "Disaster/Emergency Plans. Each camp", .yes, .no, "have at the campsite written disaster/ emergency plans in accordance with American Camp Association Standard Accreditation Process Guide", [], (.fact "have at the campsite written disaster/ emergency plans in accordance with American Camp Association Standard Accreditation Process Guide"), .review, 51847⟩,
  -- All campers and staff shall be advised of the procedures contained in the plan.
  ⟨.duty, "All campers and staff", .yes, .no, "be advised of the procedures contained in the plan", [], (.fact "be advised of the procedures contained in the plan"), .review, 51848⟩,
  -- Arrangements for transporting individuals from the camp to emergency or other facilities shall be included in the plan.
  ⟨.duty, "Arrangements for transporting individuals from the camp to emergency or other facilities", .yes, .no, "be included in the plan", [], (.fact "be included in the plan"), .review, 51849⟩,
  -- (C) Lost Camper and Swimmers Plan.
  ⟨.statement, "", .yes, .no, "(C) Lost Camper and Swimmers Plan.", [], (.fact "(C) Lost Camper and Swimmers Plan."), .nonoperative, 51850⟩,
  -- Written lost camper and lost swimmer plans shall be formulated and kept on file.
  ⟨.duty, "Written lost camper and lost swimmer plans", .yes, .no, "be formulated and kept on file", [], (.fact "be formulated and kept on file"), .review, 51851⟩,
  -- (D) Traffic Control. A written plan relating to the control of the movement of vehicular traffic through the camp shall be on file.
  ⟨.duty, "Traffic Control. A written plan relating to the control of the movement of vehicular traffic through the camp", .yes, .no, "be on file", [], (.fact "be on file"), .review, 51852⟩,
  -- (E) Disease Outbreak Response Plans.
  ⟨.statement, "", .yes, .no, "(E) Disease Outbreak Response Plans.", [], (.fact "(E) Disease Outbreak Response Plans."), .nonoperative, 51853⟩,
  -- Camps must develop plans to prepare for and respond to disease outbreaks including, but not limited to, alternative staffing plans, isolation and quarantine space, and disease reporting requirements.
  ⟨.duty, "Camps", .yes, .no, "develop plans to prepare for and respond to disease outbreaks including, but not limited to, alternative staffing plans, isolation and quarantine space, and disease reporting requirements", [], (.fact "develop plans to prepare for and respond to disease outbreaks including, but not limited to, alternative staffing plans, isolation and quarantine space, and disease reporting requirements"), .review, 51854⟩
]
def art3871 : Article := ⟨3871,"105 CMR 430.210",art3871p0⟩

-- 105 CMR 430.211 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3872p0 : Array Rule := #[
  -- Day camp operators shall set forth and follow procedures to deal with the following contingencies:
  ⟨.duty, "Day camp operators", .yes, .no, "set forth and follow procedures to deal with the following contingencies", [], (.fact "set forth and follow procedures to deal with the following contingencies"), .review, 51855⟩,
  -- (A) Children who are registered and on the camp roll but fail to arrive for a given day's activities.
  ⟨.statement, "", .yes, .no, "(A) Children who are registered and on the camp roll but fail to arrive for a given day's activities.", [], (.fact "(A) Children who are registered and on the camp roll but fail to arrive for a given day's activities."), .nonoperative, 51856⟩,
  -- (B) Children who fail to arrive at the point of pickup following a given day's activities.
  ⟨.statement, "", .yes, .no, "(B) Children who fail to arrive at the point of pickup following a given day's activities.", [], (.fact "(B) Children who fail to arrive at the point of pickup following a given day's activities."), .nonoperative, 51857⟩,
  -- (C) Children who appear at camp without having registered and without prior notification.
  ⟨.statement, "", .yes, .no, "(C) Children who appear at camp without having registered and without prior notification.", [], (.fact "(C) Children who appear at camp without having registered and without prior notification."), .nonoperative, 51858⟩
]
def art3872 : Article := ⟨3872,"105 CMR 430.211",art3872p0⟩

-- 105 CMR 430.212 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3873p0 : Array Rule := #[
  -- (A) Itinerary. The operator of each camp, including primitive, travel and trip camps, shall establish a written itinerary before departure for all field trips, and shall provide a copy of this itinerary to the parent(s) or guardian(s) of each camper before departure.
  ⟨.duty, "Itinerary. The operator of each camp, including primitive, travel and trip camps", .yes, .no, "establish a written itinerary before departure for all field trips, and shall provide a copy of this itinerary to the parent(s) or guardian(s) of each camper before departure", [], (.both (.fact "establish a written itinerary before departure for all field trips,") (.fact "provide a copy of this itinerary to the parent(s) or guardian(s) of each camper before departure")), .review, 51859⟩,
  -- Whenever feasible camps shall notify parents/guardians of any changes to the itinerary prior to departure of anyfield trips.
  ⟨.duty, "", (.fact "Whenever feasible camps"), .no, "notify parents/guardians of any changes to the itinerary prior to departure of anyfield trips", [], (.fact "notify parents/guardians of any changes to the itinerary prior to departure of anyfield trips"), .review, 51860⟩,
  -- (B) Sources of Emergency Care. All field trips away from any camp shall include at least one designated health care supervisor.
  ⟨.inclusion, "Sources of Emergency Care. All field trips away from any camp", .yes, .no, "at least one designated health care supervisor", [], (.fact "at least one designated health care supervisor"), .review, 51861⟩,
  -- For primitive, travel and trip camps, the sources of emergency care such as hospitals, police and park patrol, and the method of communicating with them shall be identified for each point on the itinerary prior to departure, and shall be included in the written itinerary.
  ⟨.duty, "For primitive, travel and trip camps, the sources of emergency care such as hospitals, police and park patrol, and the method of communicating with them", .yes, .no, "be identified for each point on the itinerary prior to departure, and shall be included in the written itinerary", [], (.both (.fact "be identified for each point on the itinerary prior to departure,") (.fact "be included in the written itinerary")), .review, 51862⟩,
  -- (C) Health Records, Medications and First Aid Kits.
  ⟨.statement, "", .yes, .no, "(C) Health Records, Medications and First Aid Kits.", [], (.fact "(C) Health Records, Medications and First Aid Kits."), .nonoperative, 51863⟩,
  -- For all day and residential camps, including primitive, travel and trip camps, having field trips away from camp, the operator shall ensure health records and medications for each staff person and camper in attendance on the trip are readily accessible and that a first aid kit is available.
  ⟨.duty, "For all day and residential camps, including primitive, travel and trip camps, having field trips away from camp, the operator", .yes, .no, "ensure health records and medications for each staff person and camper in attendance on the trip are readily accessible and that a first aid kit is available", [], (.fact "ensure health records and medications for each staff person and camper in attendance on the trip are readily accessible and that a first aid kit is available"), .review, 51864⟩,
  -- (D) Contingency Plan. Written contingency plans for natural disasters, lost campers, lost swimmers, illnesses and injuries shall be established and accompany all field trips from the camp.
  ⟨.duty, "Contingency Plan. Written contingency plans for natural disasters, lost campers, lost swimmers, illnesses and injuries", .yes, .no, "be established and accompany all field trips from the camp", [], (.fact "be established and accompany all field trips from the camp"), .review, 51865⟩,
  -- Staff shall have the ability to carry out these plans.
  ⟨.duty, "Staff", .yes, .no, "have the ability to carry out these plans", [], (.fact "have the ability to carry out these plans"), .draft, 51866⟩
]
def art3873 : Article := ⟨3873,"105 CMR 430.212",art3873p0⟩

-- 105 CMR 430.213 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3874p0 : Array Rule := #[
  -- Each recreational camp for children shall have an operating system for emergency communication to alert all campers and staff and elicit a predetermined response.
  ⟨.duty, "Each recreational camp for children", .yes, .no, "have an operating system for emergency communication to alert all campers and staff and elicit a predetermined response", [], (.fact "have an operating system for emergency communication to alert all campers and staff and elicit a predetermined response"), .review, 51867⟩,
  -- Such system may include, but not necessarily be limited to, various electronic devices, signals, a public address system, triangle, bell or voice.
  ⟨.permission, "Such system", .yes, .no, "include, but not necessarily be limited to, various electronic devices, signals, a public address system, triangle, bell or voice", [], (.fact "include, but not necessarily be limited to, various electronic devices, signals, a public address system, triangle, bell or voice"), .review, 51868⟩
]
def art3874 : Article := ⟨3874,"105 CMR 430.213",art3874p0⟩

-- 105 CMR 430.214 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3875p0 : Array Rule := #[
  -- (A) Storage of Gasoline and Flammable Substances.
  ⟨.statement, "", .yes, .no, "(A) Storage of Gasoline and Flammable Substances.", [], (.fact "(A) Storage of Gasoline and Flammable Substances."), .nonoperative, 51869⟩,
  -- The operator of each recreational camp for children shall ensure all containers for gasoline, kerosene, explosives and flammable materials are plainly marked and stored in a locked building not occupied by campers or staff, and located at a safe distance from other buildings.
  ⟨.duty, "The operator of each recreational camp for children", .yes, .no, "ensure all containers for gasoline, kerosene, explosives and flammable materials are plainly marked and stored in a locked building not occupied by campers or staff, and located at a safe distance from other buildings", [], (.fact "ensure all containers for gasoline, kerosene, explosives and flammable materials are plainly marked and stored in a locked building not occupied by campers or staff, and located at a safe distance from other buildings"), .review, 51870⟩,
  -- Campers shall not have access to such locked buildings and the materials described above shall be used only under proper supervision.
  ⟨.ban, "Campers", .yes, .no, "have access to such locked buildings and the materials described above shall be used only under proper supervision", [], (.fact "have access to such locked buildings and the materials described above shall be used only under proper supervision"), .review, 51871⟩,
  -- (B) Storage of Disinfectant and Other Hazardous Chemicals.
  ⟨.statement, "", .yes, .no, "(B) Storage of Disinfectant and Other Hazardous Chemicals.", [], (.fact "(B) Storage of Disinfectant and Other Hazardous Chemicals."), .nonoperative, 51872⟩,
  -- The operator of each recreational camp for children shall ensure all containers for insecticides, disinfectants, and other hazardous chemicals are plainly marked and stored in a locked closet or compartment separate from food storage areas and not accessible to campers.
  ⟨.duty, "The operator of each recreational camp for children", .yes, .no, "ensure all containers for insecticides, disinfectants, and other hazardous chemicals are plainly marked and stored in a locked closet or compartment separate from food storage areas and not accessible to campers", [], (.fact "ensure all containers for insecticides, disinfectants, and other hazardous chemicals are plainly marked and stored in a locked closet or compartment separate from food storage areas and not accessible to campers"), .review, 51873⟩
]
def art3875 : Article := ⟨3875,"105 CMR 430.214",art3875p0⟩

-- 105 CMR 430.215 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3876p0 : Array Rule := #[
  -- The operator of each recreational camp for children shall provide such facilities, equipment, and fire breaks, for fire prevention and firefighting, as may be recommended by the local fire department.
  ⟨.duty, "The operator of each recreational camp for children", .yes, .no, "provide such facilities, equipment, and fire breaks, for fire prevention and firefighting, as may be recommended by the local fire department", [], (.fact "provide such facilities, equipment, and fire breaks, for fire prevention and firefighting, as may be recommended by the local fire department"), .review, 51874⟩,
  -- A written statement of compliance from the local fire department shall be available to the Board of Health which licenses the camp.
  ⟨.duty, "A written statement of compliance from the local fire department", .yes, .no, "be available to the Board of Health which licenses the camp", [], (.fact "be available to the Board of Health which licenses the camp"), .review, 51875⟩
]
def art3876 : Article := ⟨3876,"105 CMR 430.215",art3876p0⟩

-- 105 CMR 430.216 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3877p0 : Array Rule := #[
  -- Smoke and carbon monoxide detectors shall be required for existing and new residential units in accordance with 780 CMR: State Board of Building Regulations and Standards and 527 CMR 1.00: Massachusetts Comprehensive Fire Safety Code.
  ⟨.duty, "Smoke and carbon monoxide detectors", .yes, .no, "be required for existing and new residential units in accordance with 780 CMR: State Board of Building Regulations and Standards and 527 CMR 1.00: Massachusetts Comprehensive Fire Safety Code", [], (.fact "be required for existing and new residential units in accordance with 780 CMR: State Board of Building Regulations and Standards and 527 CMR 1.00: Massachusetts Comprehensive Fire Safety Code"), .review, 51876⟩,
  -- Tents and other temporary shelters which are designed to sleep fewer than eight persons and which have an open side consisting of greater than 1/6 of the perimeter of the shelter or which have built-in provisions for emergency escape are exempted from 105 CMR 430.216.
  ⟨.purpose, "Tents and other temporary shelters", (.fact "which are"), .no, "sleep fewer than eight persons and which have an open side consisting of greater than 1/6 of the perimeter of the shelter or which have built-in provisions for emergency escape are exempted from 105 CMR 430.216", [⟨"fewer than eight persons",.lt,8,1,"person"⟩], (.fact "sleep fewer than eight persons and which have an open side consisting of greater than 1/6 of the perimeter of the shelter or which have built-in provisions for emergency escape are exempted from 105 CMR 430.216"), .review, 51877⟩
]
def art3877 : Article := ⟨3877,"105 CMR 430.216",art3877p0⟩

-- 105 CMR 430.217 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3878p0 : Array Rule := #[
  -- Any temporary, transportable tent, less than 400 square feet, used at a recreational camp for children shall be clearly identified by the manufacturer as constructed of fire-resistant material.
  ⟨.duty, "Any temporary, transportable tent, less than 400 square feet, used at a recreational camp for children", .yes, .no, "be clearly identified by the manufacturer as constructed of fire-resistant material", [], (.fact "be clearly identified by the manufacturer as constructed of fire-resistant material"), .review, 51878⟩,
  -- No open flames shall be used in or near any tent.
  ⟨.ban, "open flames", .yes, .no, "be used in or near any tent", [], (.fact "be used in or near any tent"), .review, 51879⟩
]
def art3878 : Article := ⟨3878,"105 CMR 430.217",art3878p0⟩

-- 105 CMR 430.250 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3879p0 : Array Rule := #[
  -- (A) Any motor vehicle used for the transportation of children enrolled in a camp program shall be in compliance with the pertinent sections of M.G.L c. 90, in particular, §§ 7B and 7D, and with all applicable regulations of 540 CMR: Registry of Motor Vehicles.
  ⟨.duty, "Any motor vehicle used for the transportation of children enrolled in a camp program", .yes, .no, "be in compliance with the pertinent sections of M.G.L c. 90, in particular, §§ 7B and 7D, and with all applicable regulations of 540 CMR: Registry of Motor Vehicles", [], (.fact "be in compliance with the pertinent sections of M.G.L c. 90, in particular, §§ 7B and 7D, and with all applicable regulations of 540 CMR: Registry of Motor Vehicles"), .review, 51880⟩,
  -- (B) Any vehicle used for transportation of children shall have passed an annual safety inspection in accordance with the laws of the Commonwealth.
  ⟨.duty, "Any vehicle used for transportation of children", .yes, .no, "have passed an annual safety inspection in accordance with the laws of the Commonwealth", [], (.fact "have passed an annual safety inspection in accordance with the laws of the Commonwealth"), .draft, 51881⟩
]
def art3879 : Article := ⟨3879,"105 CMR 430.250",art3879p0⟩

-- 105 CMR 430.251 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3880p0 : Array Rule := #[
  -- (A) Only that number of children or adults for whom there is seating space shall be transported in a vehicle, however, when loaded with passengers and gear, the gross weight of the vehicle including trailer tongue weight, shall not exceed the gross vehicle weight specified by the manufacturer regardless of whether or not the number of passengers is within the specified number of seats.
  ⟨.duty, "Only", (.both (.fact "when loaded with passengers and gear, the gross weight of the vehicle including trailer tongue weight, shall not exceed the gross vehicle weight specified by the manufacturer regardless of whether or not the number of passengers is within the specified number of seats") (.fact "that number of children or adults for whom there is seating space")), .no, "be transported in a vehicle, however", [], (.fact "be transported in a vehicle, however"), .review, 51882⟩,
  -- (B) Passengers shall not be allowed to stand while in transit, sit on the floors or in the aisles, ride in the open beds of trucks and project head or limbs outside of the vehicle.
  ⟨.ban, "Passengers", .yes, .no, "be allowed to stand while in transit, sit on the floors or in the aisles, ride in the open beds of trucks and project head or limbs outside of the vehicle", [], (.fact "be allowed to stand while in transit, sit on the floors or in the aisles, ride in the open beds of trucks and project head or limbs outside of the vehicle"), .review, 51883⟩,
  -- (C) All campers, attendants and drivers shall utilize seat belts in accordance with Massachusetts laws.
  ⟨.duty, "All campers, attendants and drivers", .yes, .no, "utilize seat belts in accordance with Massachusetts laws", [], (.fact "utilize seat belts in accordance with Massachusetts laws"), .draft, 51884⟩,
  -- (D) When more than eight campers under the age of five are being transported, and when transporting more than two campers with physical handicaps, an attendant other than the driver is required.
  ⟨.statement, "", .yes, .no, "(D) When more than eight campers under the age of five are being transported, and when transporting more than two campers with physical handicaps, an attendant other than the driver is required.", [], (.fact "(D) When more than eight campers under the age of five are being transported, and when transporting more than two campers with physical handicaps, an attendant other than the driver is required."), .nonoperative, 51885⟩,
  -- (E) A minimum of at least one staff person or volunteer shall accompany and monitor campers during any bus or van transport, either from the morning pickup to the camp or an afternoon return trip, for off-site drop-off.
  ⟨.duty, "A minimum of at least one staff person or volunteer", .yes, .no, "accompany and monitor campers during any bus or van transport, either from the morning pickup to the camp or an afternoon return trip, for off-site drop-off", [], (.fact "accompany and monitor campers during any bus or van transport, either from the morning pickup to the camp or an afternoon return trip, for off-site drop-off"), .review, 51886⟩,
  -- (F) Unless safely secured, sharp, heavy or potentially dangerous objects shall not be allowed in vehicles transporting campers.
  ⟨.ban, "sharp, heavy or potentially dangerous objects", .yes, (.fact "Unless safely secured"), "be allowed in vehicles transporting campers", [], (.fact "be allowed in vehicles transporting campers"), .review, 51887⟩,
  -- (G) The camp operator shall communicate any need or problem of campers or staff which may cause difficulty during transport, such as seizures, a tendency towards motion sickness, or disabilities, to the driver of any vehicle transporting campers.
  ⟨.duty, "The camp operator", .yes, .no, "communicate any need or problem of campers or staff which may cause difficulty during transport, such as seizures, a tendency towards motion sickness, or disabilities, to the driver of any vehicle transporting campers", [], (.fact "communicate any need or problem of campers or staff which may cause difficulty during transport, such as seizures, a tendency towards motion sickness, or disabilities, to the driver of any vehicle transporting campers"), .review, 51888⟩,
  -- (H) The driver of the vehicle shall release campers only to the camper’s parent or guardian or an individual designated in writing by the camper’s parent or guardian unless alternative arrangements are approved in writing by the parent or guardian.
  ⟨.duty, "The driver of the vehicle", .yes, (.fact "unless alternative arrangements are approved in writing by the parent or guardian"), "release campers only to the camper’s parent or guardian or an individual designated in writing by the camper’s parent or guardian", [], (.fact "release campers only to the camper’s parent or guardian or an individual designated in writing by the camper’s parent or guardian"), .review, 51889⟩,
  -- (I) Campers under the age of seven shall not be transported for periods longer than one hour non-stop.
  ⟨.ban, "Campers under the age of seven", .yes, .no, "be transported for periods longer than one hour non-stop", [], (.fact "be transported for periods longer than one hour non-stop"), .review, 51890⟩
]
def art3880 : Article := ⟨3880,"105 CMR 430.251",art3880p0⟩

-- 105 CMR 430.252 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3881p0 : Array Rule := #[
  -- (A) The camp operator shall ensure all drivers of vehicles transporting campers and staff are:
  ⟨.duty, "The camp operator", .yes, .no, "ensure all drivers of vehicles transporting campers and staff are", [], (.fact "ensure all drivers of vehicles transporting campers and staff are"), .review, 51891⟩,
  -- (1) 18 years of age or older; (2) have at least two year’s driving experience as a licensed driver;
  ⟨.statement, "", .yes, .no, "(1) 18 years of age or older; (2) have at least two year’s driving experience as a licensed driver;", [⟨"at least two year",.ge,2,1,"year"⟩], (.fact "(1) 18 years of age or older; (2) have at least two year’s driving experience as a licensed driver;"), .nonoperative, 51892⟩,
  -- (3) possess the required license for the type of vehicle;
  ⟨.statement, "", .yes, .no, "(3) possess the required license for the type of vehicle;", [], (.fact "(3) possess the required license for the type of vehicle;"), .nonoperative, 51893⟩,
  -- and (4) possess a current First Aid Certificate, or its equivalent.
  ⟨.statement, "", .yes, .no, "and (4) possess a current First Aid Certificate, or its equivalent.", [], (.fact "and (4) possess a current First Aid Certificate, or its equivalent."), .nonoperative, 51894⟩,
  -- If there is a second staff person in the vehicle possessing the required first aid certification, the driver need not be certified.
  ⟨.statement, "", .yes, .no, "If there is a second staff person in the vehicle possessing the required first aid certification, the driver need not be certified.", [], (.fact "If there is a second staff person in the vehicle possessing the required first aid certification, the driver need not be certified."), .nonoperative, 51895⟩,
  -- (B) The driver of any vehicle transporting children shall have a valid driver’s license recognized by the Commonwealth.
  ⟨.duty, "The driver of any vehicle transporting children", .yes, .no, "have a valid driver’s license recognized by the Commonwealth", [], (.fact "have a valid driver’s license recognized by the Commonwealth"), .draft, 51896⟩
]
def art3881 : Article := ⟨3881,"105 CMR 430.252",art3881p0⟩

-- 105 CMR 430.253 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3882p0 : Array Rule := #[
  -- The camp operator shall not allow any camp-owned or staff member’s vehicle to transport campers unless it has the following minimum amounts of liability insurance:
  ⟨.ban, "The camp operator", .yes, (.fact "unless it has the following minimum amounts of liability insurance"), "allow any camp-owned or staff member’s vehicle to transport campers", [], (.fact "allow any camp-owned or staff member’s vehicle to transport campers"), .review, 51897⟩,
  -- (1) injury per person $100,000 (2) injury per accident $300,000
  ⟨.statement, "", .yes, .no, "(1) injury per person $100,000 (2) injury per accident $300,000", [], (.fact "(1) injury per person $100,000 (2) injury per accident $300,000"), .nonoperative, 51898⟩,
  -- (3) property damage $5,000
  ⟨.statement, "", .yes, .no, "(3) property damage $5,000", [], (.fact "(3) property damage $5,000"), .nonoperative, 51899⟩
]
def art3882 : Article := ⟨3882,"105 CMR 430.253",art3882p0⟩

-- 105 CMR 430.300 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3883p0 : Array Rule := #[
  -- (A) The operator of each recreational camp for children shall provide water of safe and sanitary quality in an amount and pressure necessary to meet the needs of the campers and staff and the requirements of 105 CMR 430.000.
  ⟨.duty, "The operator of each recreational camp for children", .yes, .no, "provide water of safe and sanitary quality in an amount and pressure necessary to meet the needs of the campers and staff and the requirements of 105 CMR 430.000", [], (.fact "provide water of safe and sanitary quality in an amount and pressure necessary to meet the needs of the campers and staff and the requirements of 105 CMR 430.000"), .review, 51900⟩,
  -- The water supply shall be obtained from:
  ⟨.duty, "The water supply", .yes, .no, "be obtained from", [], (.fact "be obtained from"), .review, 51901⟩,
  -- (1) A public water supply; or (2) A private water supply meeting the following requirements:
  ⟨.statement, "", .yes, .no, "(1) A public water supply; or (2) A private water supply meeting the following requirements:", [], (.fact "(1) A public water supply; or (2) A private water supply meeting the following requirements:"), .nonoperative, 51902⟩,
  -- (a) If the camp serves 25 or more persons, 60 or more days per year, the water supply shall be obtained from a source approved bythe Department of Environmental Protection and subject to 310 CMR 22.00: Drinking Water.
  ⟨.duty, "60 or more days per year, the water supply", (.both (.fact "If the camp serves 25 or more persons") (.fact "subject to 310 CMR 22.00: Drinking Water")), .no, "be obtained from a source approved bythe Department of Environmental Protection and", [], (.fact "be obtained from a source approved bythe Department of Environmental Protection and"), .review, 51903⟩,
  -- (b) If the camp serves less than 25 persons, or operates less than 60 days per year, the water obtained from a private source shall be collected and analyzed by a laboratory certified by the Department of Environmental Protection, no more than 45 days prior to the annual opening of a camp, in order to meet requirements of and be approved by the Board of Health.
  ⟨.duty, "or operates less than 60 days per year, the water obtained from a private source", (.fact "If the camp serves less than 25 persons"), .no, "be collected and analyzed by a laboratory certified by the Department of Environmental Protection, no more than 45 days prior to the annual opening of a camp, in order to meet requirements of and be approved by the Board of Health", [⟨"less than 25 persons",.lt,25,1,"person"⟩, ⟨"less than 60 days",.lt,60,1,"day"⟩, ⟨"no more than 45 days",.le,45,1,"day"⟩], (.fact "be collected and analyzed by a laboratory certified by the Department of Environmental Protection, no more than 45 days prior to the annual opening of a camp, in order to meet requirements of and be approved by the Board of Health"), .review, 51904⟩,
  -- 1. Water test analyses may include, but not be limited to the following: a. coliform bacteria, nitrate, nitrite, sodium and lead;
  ⟨.permission, "1. Water test analyses", .yes, .no, "include, but not be limited to the following: a. coliform bacteria, nitrate, nitrite, sodium and lead", [], (.fact "include, but not be limited to the following: a. coliform bacteria, nitrate, nitrite, sodium and lead"), .review, 51905⟩,
  -- b. other contaminants identified by the Department of Environmental Protection in its document entitled, Parameters and Testing Frequency for Private Wells;
  ⟨.statement, "", .yes, .no, "b. other contaminants identified by the Department of Environmental Protection in its document entitled, Parameters and Testing Frequency for Private Wells;", [], (.fact "b. other contaminants identified by the Department of Environmental Protection in its document entitled, Parameters and Testing Frequency for Private Wells;"), .nonoperative, 51906⟩,
  -- and c. any other tests required by the Board of Health or the Department.
  ⟨.statement, "", .yes, .no, "and c. any other tests required by the Board of Health or the Department.", [], (.fact "and c. any other tests required by the Board of Health or the Department."), .nonoperative, 51907⟩,
  -- 2. The results of these analyses must not exceed the Maximum Contaminant Level
  ⟨.ban, "2. The results of these analyses", .yes, .no, "exceed the Maximum Contaminant Level", [], (.fact "exceed the Maximum Contaminant Level"), .review, 51908⟩,
  -- (MCL) or Action Level listed in the Massachusetts Drinking Water Regulations 310 CMR 22.00.
  ⟨.statement, "", .yes, .no, "(MCL) or Action Level listed in the Massachusetts Drinking Water Regulations 310 CMR 22.00.", [], (.fact "(MCL) or Action Level listed in the Massachusetts Drinking Water Regulations 310 CMR 22.00."), .nonoperative, 51909⟩,
  -- Drinking Water and shall be kept on file for ten years.
  ⟨.duty, "Drinking Water and", .yes, .no, "be kept on file for ten years", [], (.fact "be kept on file for ten years"), .review, 51910⟩,
  -- (B) In each residential or day camp, adequate drinking facilities shall be centrally located.
  ⟨.duty, "In each residential or day camp, adequate drinking facilities", .yes, .no, "be centrally located", [], (.fact "be centrally located"), .review, 51911⟩
]
def art3883 : Article := ⟨3883,"105 CMR 430.300",art3883p0⟩

-- 105 CMR 430.301 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3884p0 : Array Rule := #[
  -- The operator shall install all pipes, pumps and other plumbing fixtures in accordance with 248 CMR 10.00: Uniform State Plumbing Code and shall maintain them in good working order.
  ⟨.duty, "The operator", .yes, .no, "install all pipes, pumps and other plumbing fixtures in accordance with 248 CMR 10.00: Uniform State Plumbing Code and shall maintain them in good working order", [], (.both (.fact "install all pipes, pumps and other plumbing fixtures in accordance with 248 CMR 10.00: Uniform State Plumbing Code") (.fact "maintain them in good working order")), .review, 51912⟩
]
def art3884 : Article := ⟨3884,"105 CMR 430.301",art3884p0⟩

-- 105 CMR 430.302 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3885p0 : Array Rule := #[
  -- The operator shall not permit any physical connection to exist between any pipe carrying drinking water and any waste pipe, soil pipe, service drain or any pipe carrying water from any source or system not approved by the Massachusetts Department of Environmental Protection
  ⟨.ban, "The operator", .yes, .no, "permit any physical connection to exist between any pipe carrying drinking water and any waste pipe, soil pipe, service drain or any pipe carrying water from any source or system not approved by the Massachusetts Department of Environmental Protection", [], (.fact "permit any physical connection to exist between any pipe carrying drinking water and any waste pipe, soil pipe, service drain or any pipe carrying water from any source or system not approved by the Massachusetts Department of Environmental Protection"), .review, 51913⟩,
  -- (DEP), unless said connection is maintained in compliance with 310 CMR 22.22: Cross Connections promulgated by DEP, and said connection has been approved in writing by DEP.
  ⟨.statement, "", .yes, .no, "(DEP), unless said connection is maintained in compliance with 310 CMR 22.22: Cross Connections promulgated by DEP, and said connection has been approved in writing by DEP.", [], (.fact "(DEP), unless said connection is maintained in compliance with 310 CMR 22.22: Cross Connections promulgated by DEP, and said connection has been approved in writing by DEP."), .nonoperative, 51914⟩
]
def art3885 : Article := ⟨3885,"105 CMR 430.302",art3885p0⟩

-- 105 CMR 430.304 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3886p0 : Array Rule := #[
  -- The operator shall not make available nor permit the use of any common drinking utensil.
  ⟨.ban, "The operator", .yes, .no, "make available nor permit the use of any common drinking utensil", [], (.fact "make available nor permit the use of any common drinking utensil"), .draft, 51915⟩,
  -- Every drinking fountain shall be of a sanitary design and construction.
  ⟨.duty, "Every drinking fountain", .yes, .no, "be of a sanitary design and construction", [], (.fact "be of a sanitary design and construction"), .review, 51916⟩
]
def art3886 : Article := ⟨3886,"105 CMR 430.304",art3886p0⟩

-- 105 CMR 430.320 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3887p0 : Array Rule := #[
  -- Sanitation Standards for Food Establishments, Required
  ⟨.statement, "", .yes, .no, "Sanitation Standards for Food Establishments, Required", [], (.fact "Sanitation Standards for Food Establishments, Required"), .nonoperative, 51917⟩,
  -- (A) The operator of each recreational camp for children which prepares and/or serves meals shall provide and maintain all food service areas and facilities in a sanitary manner and in compliance with applicable provisions of 105 CMR 590.000: State Sanitary Code, Chapter X – Minimum Sanitation Standards for Food Establishments, and shall have and prominentlydisplay a food service permit issued by the Board of Health.
  ⟨.duty, "The operator of each recreational camp for children", (.fact "which prepares and/or serves meals"), .no, "provide and maintain all food service areas and facilities in a sanitary manner and in compliance with applicable provisions of 105 CMR 590.000: State Sanitary Code, Chapter X – Minimum Sanitation Standards for Food Establishments, and shall have and prominentlydisplay a food service permit issued by the Board of Health", [], (.both (.fact "provide and maintain all food service areas and facilities in a sanitary manner and in compliance with applicable provisions of 105 CMR 590.000: State Sanitary Code, Chapter X – Minimum Sanitation Standards for Food Establishments,") (.fact "have and prominentlydisplay a food service permit issued by the Board of Health")), .review, 51918⟩,
  -- (B) Camp operators using a federal United States Department of Agriculture (USDA) Summer Food Service Program managed by the Massachusetts Department of Elementary Education and SecondaryEducation, or its successor, shall provide written documentation of a food compliance inspection conducted by either the municipality, the state or a contracted third party, pursuant to 105 CMR 590.000: State Sanitary Code Chapter X – Minimum Sanitation Standards for Food Establishments.
  ⟨.duty, "Camp operators using a federal United States Department of Agriculture (USDA) Summer Food Service Program managed by the Massachusetts Department of Elementary Education and SecondaryEducation, or its successor", .yes, .no, "provide written documentation of a food compliance inspection conducted by either the municipality, the state or a contracted third party, pursuant to 105 CMR 590.000: State Sanitary Code Chapter X – Minimum Sanitation Standards for Food Establishments", [], (.fact "provide written documentation of a food compliance inspection conducted by either the municipality, the state or a contracted third party, pursuant to 105 CMR 590.000: State Sanitary Code Chapter X – Minimum Sanitation Standards for Food Establishments"), .review, 51919⟩
]
def art3887 : Article := ⟨3887,"105 CMR 430.320",art3887p0⟩

-- 105 CMR 430.321 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3888p0 : Array Rule := #[
  -- (A) All food taken with the camp, or purchased, or prepared en route by campers and/or staff, shall be appropriate to the length and type of trip, taking into consideration the lack of refrigeration and problems of sanitation that may be encountered.
  ⟨.duty, "All food taken with the camp, or purchased, or prepared en route by campers and/or staff", .yes, .no, "be appropriate to the length and type of trip, taking into consideration the lack of refrigeration and problems of sanitation that may be encountered", [], (.fact "be appropriate to the length and type of trip, taking into consideration the lack of refrigeration and problems of sanitation that may be encountered"), .review, 51920⟩,
  -- (B) Commercially packaged dry milk products and dry egg products may be utilized but shall be consumed within one hour after being reconstituted, and shall be discarded if not consumed within one hour of being reconstituted.
  ⟨.permission, "Commercially packaged dry milk products and dry egg products", (.fact "if not consumed within one hour of being reconstituted"), .no, "be utilized but shall be consumed within one hour after being reconstituted, and shall be discarded", [⟨"within one hour",.le,1,1,"hour"⟩], (.fact "be utilized but shall be consumed within one hour after being reconstituted, and shall be discarded"), .review, 51921⟩
]
def art3888 : Article := ⟨3888,"105 CMR 430.321",art3888p0⟩

-- 105 CMR 430.330 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3889p0 : Array Rule := #[
  -- The operator of camps where food is prepared and/or served shall provide sufficient numbers of adequately trained personnel to plan, prepare and serve nutritionally adequate meals.
  ⟨.duty, "The operator of camps", (.fact "where food is prepared and/or served"), .no, "provide sufficient numbers of adequately trained personnel to plan, prepare and serve nutritionally adequate meals", [], (.both (.fact "provide sufficient numbers of adequately trained personnel to plan, prepare") (.fact "serve nutritionally adequate meals")), .review, 51922⟩,
  -- (A) Menus shall be planned and written at least two weeks in advance, and provide for a sufficient variety of foods.
  ⟨.duty, "Menus", .yes, .no, "be planned and written at least two weeks in advance, and provide for a sufficient variety of foods", [⟨"at least two weeks",.ge,2,1,"week"⟩], (.fact "be planned and written at least two weeks in advance, and provide for a sufficient variety of foods"), .review, 51923⟩,
  -- (B) Current menus shall be posted and copies of all menus used during the season shall be kept on file.
  ⟨.duty, "Current menus", .yes, .no, "be posted and copies of all menus used during the season shall be kept on file", [], (.fact "be posted and copies of all menus used during the season shall be kept on file"), .review, 51924⟩
]
def art3889 : Article := ⟨3889,"105 CMR 430.330",art3889p0⟩

-- 105 CMR 430.331 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3890p0 : Array Rule := #[
  -- (A) The operator of each residential, travel or trip camp shall provide at least three meals per day for every full day that campers are present and shall provide nutritious meals suited to the specific needs of the campers.
  ⟨.duty, "The operator of each residential, travel or trip camp", .yes, .no, "provide at least three meals per day for every full day that campers are present and shall provide nutritious meals suited to the specific needs of the campers", [], (.both (.fact "provide at least three meals per day for every full day that campers are present") (.fact "provide nutritious meals suited to the specific needs of the campers")), .review, 51925⟩,
  -- (B) Foods served shall meet the recommendations of the Dietary Guidelines for Americans - Nutritional Goals for Age/Sex Groups Based on Dietary Reference Intakes and Dietary Guidelines, of the Federal Dietary Guidelines Advisory Committee, adjusted for age, sex and activity.
  ⟨.duty, "Foods served", .yes, .no, "meet the recommendations of the Dietary Guidelines for Americans - Nutritional Goals for Age/Sex Groups Based on Dietary Reference Intakes and Dietary Guidelines, of the Federal Dietary Guidelines Advisory Committee, adjusted for age, sex and activity", [], (.fact "meet the recommendations of the Dietary Guidelines for Americans - Nutritional Goals for Age/Sex Groups Based on Dietary Reference Intakes and Dietary Guidelines, of the Federal Dietary Guidelines Advisory Committee, adjusted for age, sex and activity"), .review, 51926⟩,
  -- The only exception shall be by written medical direction.
  ⟨.duty, "The only exception", .yes, .no, "be by written medical direction", [], (.fact "be by written medical direction"), .review, 51927⟩
]
def art3890 : Article := ⟨3890,"105 CMR 430.331",art3890p0⟩

-- 105 CMR 430.332 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3891p0 : Array Rule := #[
  -- All day camps providing one or two meals per day shall serve meals meeting the Dietary Guidelines for Americans - Nutritional Goals for Age/Sex Groups Based on Dietary Reference Intakes and Dietary Guidelines, of the Federal DietaryGuidelines AdvisoryCommittee, adjusted for age, sex and activity.
  ⟨.duty, "All day camps providing one or two meals per day", .yes, .no, "serve meals meeting the Dietary Guidelines for Americans - Nutritional Goals for Age/Sex Groups Based on Dietary Reference Intakes and Dietary Guidelines, of the Federal DietaryGuidelines AdvisoryCommittee, adjusted for age, sex and activity", [], (.fact "serve meals meeting the Dietary Guidelines for Americans - Nutritional Goals for Age/Sex Groups Based on Dietary Reference Intakes and Dietary Guidelines, of the Federal DietaryGuidelines AdvisoryCommittee, adjusted for age, sex and activity"), .review, 51928⟩
]
def art3891 : Article := ⟨3891,"105 CMR 430.332",art3891p0⟩

-- 105 CMR 430.333 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3892p0 : Array Rule := #[
  -- All camps which serve meals and accept campers who are on medically prescribed diets, including but not limited to weight reduction camps, shall provide food which adequately meets the requirements of such diets.
  ⟨.duty, "All camps", (.fact "which serve meals and accept campers who are on medically prescribed diets, including but not limited to weight reduction camps"), .no, "provide food which adequately meets the requirements of such diets", [], (.fact "provide food which adequately meets the requirements of such diets"), .review, 51929⟩,
  -- All therapeutic diets shall: (A) Be prescribed, dated (no earlier than two months before arrival at camp) and signed by a licensed physician;
  ⟨.duty, "All therapeutic diets", .yes, .no, "(A) Be prescribed, dated (no earlier than two months before arrival at camp) and signed by a licensed physician", [], (.fact "(A) Be prescribed, dated (no earlier than two months before arrival at camp) and signed by a licensed physician"), .review, 51930⟩,
  -- (B) Be precise as to specific dietary requirements or limitations;
  ⟨.statement, "", .yes, .no, "(B) Be precise as to specific dietary requirements or limitations;", [], (.fact "(B) Be precise as to specific dietary requirements or limitations;"), .nonoperative, 51931⟩,
  -- (C) Be planned, prepared and served with the consultation from a qualified dietitian;
  ⟨.statement, "", .yes, .no, "(C) Be planned, prepared and served with the consultation from a qualified dietitian;", [], (.fact "(C) Be planned, prepared and served with the consultation from a qualified dietitian;"), .nonoperative, 51932⟩,
  -- and (D) Meet, if possible, the Dietary Guidelines for Americans - Nutritional Goals for Age/Sex Groups Based on Dietary Reference Intakes and Dietary Guidelines, of the Federal Dietary Guidelines Advisory Committee.
  ⟨.statement, "", .yes, .no, "and (D) Meet, if possible, the Dietary Guidelines for Americans - Nutritional Goals for Age/Sex Groups Based on Dietary Reference Intakes and Dietary Guidelines, of the Federal Dietary Guidelines Advisory Committee.", [], (.fact "and (D) Meet, if possible, the Dietary Guidelines for Americans - Nutritional Goals for Age/Sex Groups Based on Dietary Reference Intakes and Dietary Guidelines, of the Federal Dietary Guidelines Advisory Committee."), .nonoperative, 51933⟩
]
def art3892 : Article := ⟨3892,"105 CMR 430.333",art3892p0⟩

-- 105 CMR 430.334 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3893p0 : Array Rule := #[
  -- (A) Adequate Staff and Equipment. All camps accepting campers with mild or severe disabilities shall provide sufficient numbers of adequately trained personnel and proper equipment to ensure campers are eating nutritionally adequate meals.
  ⟨.duty, "Adequate Staff and Equipment. All camps accepting campers with mild or severe disabilities", .yes, .no, "provide sufficient numbers of adequately trained personnel and proper equipment to ensure campers are eating nutritionally adequate meals", [], (.fact "provide sufficient numbers of adequately trained personnel and proper equipment to ensure campers are eating nutritionally adequate meals"), .review, 51934⟩,
  -- (B) Meals Shall Not Be Denied. No camper shall be denied a meal for any reason other than by written medical direction.
  ⟨.ban, "Meals", .yes, (.fact "other than by written medical direction"), "Be Denied. No camper shall be denied a meal for any reason", [], (.fact "Be Denied. No camper shall be denied a meal for any reason"), .review, 51935⟩,
  -- (C) Meals Shall Not Be Forced. Campers should be encouraged to eat a well-balanced diet, but no camper shall be forced or otherwise coerced to eat against their will.
  ⟨.ban, "Meals", .yes, .no, "Be Forced. Campers should be encouraged to eat a well-balanced diet, but no camper shall be forced or otherwise coerced to eat against their will", [], (.fact "Be Forced. Campers should be encouraged to eat a well-balanced diet, but no camper shall be forced or otherwise coerced to eat against their will"), .review, 51936⟩
]
def art3893 : Article := ⟨3893,"105 CMR 430.334",art3893p0⟩

-- 105 CMR 430.335 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3894p0 : Array Rule := #[
  -- (A) The operator shall have a method of properly storing meals provided from home to maintain safe temperatures and to protect from contamination.
  ⟨.duty, "The operator", .yes, .no, "have a method of properly storing meals provided from home to maintain safe temperatures and to protect from contamination", [], (.fact "have a method of properly storing meals provided from home to maintain safe temperatures and to protect from contamination"), .review, 51937⟩,
  -- (B) The operator shall have a method for providing a nutritious meal to a camper who arrives at camp without a bag lunch.
  ⟨.duty, "The operator", .yes, .no, "have a method for providing a nutritious meal to a camper who arrives at camp without a bag lunch", [], (.fact "have a method for providing a nutritious meal to a camper who arrives at camp without a bag lunch"), .review, 51938⟩
]
def art3894 : Article := ⟨3894,"105 CMR 430.335",art3894p0⟩

-- 105 CMR 430.350 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3895p0 : Array Rule := #[
  -- The operator of each recreational camp for children shall provide and maintain in a clean and sanitary condition as many receptacles for the storage of garbage and rubbish as are necessary to contain the accumulation between collections, and shall so locate them where no objectionable odors enter any facility used for habitation.
  ⟨.duty, "The operator of each recreational camp for children", (.fact "where no objectionable odors enter any facility used for habitation"), .no, "provide and maintain in a clean and sanitary condition as many receptacles for the storage of garbage and rubbish as are necessary to contain the accumulation between collections, and shall so locate them", [], (.both (.fact "provide and maintain in a clean and sanitary condition as many receptacles for the storage of garbage and rubbish as are necessary to contain the accumulation between collections,") (.fact "so locate them")), .review, 51939⟩,
  -- (A) Garbage and mixed garbage and rubbish shall be stored in water tight receptacles with tight fitting covers.
  ⟨.duty, "Garbage and mixed garbage and rubbish", .yes, .no, "be stored in water tight receptacles with tight fitting covers", [], (.fact "be stored in water tight receptacles with tight fitting covers"), .review, 51940⟩,
  -- Said receptacles and covers shall be of metal or other durable, rodent-proof material.
  ⟨.duty, "Said receptacles and covers", .yes, .no, "be of metal or other durable, rodent-proof material", [], (.fact "be of metal or other durable, rodent-proof material"), .review, 51941⟩,
  -- Rubbish shall be stored in receptacles of metal or other durable rodent-proof material.
  ⟨.duty, "Rubbish", .yes, .no, "be stored in receptacles of metal or other durable rodent-proof material", [], (.fact "be stored in receptacles of metal or other durable rodent-proof material"), .review, 51942⟩,
  -- (B) Plastic bags shall be used to store garbage or mixed rubbish and garbage only if used as a liner in watertight receptacles with tight-fitting covers as required in 105 CMR 430.350(A), or placed in enclosures that are rodent, insect and pest proof.
  ⟨.duty, "Plastic bags", (.fact "only if used as a liner in watertight receptacles with tight-fitting covers as required in 105 CMR 430.350(A), or placed in enclosures that are rodent, insect and pest proof"), .no, "be used to store garbage or mixed rubbish and garbage", [], (.fact "be used to store garbage or mixed rubbish and garbage"), .review, 51943⟩,
  -- Plastic bags may be put out for collection on the day of collection except in those places where such practice is prohibited by local rule or ordinance or except in those cases where the Board of Health determines such practice constitutes a health problem due to evidence of strewn garbage, torn garbage bags or evidence of rodents.
  ⟨.permission, "Plastic bags", .yes, (.fact "except in those places where such practice is prohibited by local rule or ordinance or except in those cases where the Board of Health determines such practice constitutes a health problem due to evidence of strewn garbage, torn garbage bags or evidence of rodents"), "be put out for collection on the day of collection", [], (.fact "be put out for collection on the day of collection"), .review, 51944⟩
]
def art3895 : Article := ⟨3895,"105 CMR 430.350",art3895p0⟩

-- 105 CMR 430.355 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3896p0 : Array Rule := #[
  -- The operator of each recreational camp for children shall be responsible for the final collection or ultimate disposal of garbage and rubbish by means of:
  ⟨.duty, "The operator of each recreational camp for children", .yes, .no, "be responsible for the final collection or ultimate disposal of garbage and rubbish by means of", [], (.fact "be responsible for the final collection or ultimate disposal of garbage and rubbish by means of"), .review, 51945⟩,
  -- (A) the regular municipal collection system;
  ⟨.statement, "", .yes, .no, "(A) the regular municipal collection system;", [], (.fact "(A) the regular municipal collection system;"), .nonoperative, 51946⟩,
  -- or (B) any other collection system approved by the Board of Health;
  ⟨.statement, "", .yes, .no, "or (B) any other collection system approved by the Board of Health;", [], (.fact "or (B) any other collection system approved by the Board of Health;"), .nonoperative, 51947⟩,
  -- or (C) when otherwise lawful, a garbage grinder which grinds garbage into the kitchen sink drain finely enough to ensure its free passage, and is otherwise maintained in a sanitary condition;
  ⟨.statement, "", .yes, .no, "or (C) when otherwise lawful, a garbage grinder which grinds garbage into the kitchen sink drain finely enough to ensure its free passage, and is otherwise maintained in a sanitary condition;", [], (.fact "or (C) when otherwise lawful, a garbage grinder which grinds garbage into the kitchen sink drain finely enough to ensure its free passage, and is otherwise maintained in a sanitary condition;"), .nonoperative, 51948⟩,
  -- or (D) any other method of disposal which does not endanger any person and which is approved in writing by the Board of Health and the Department of Environmental Protection.
  ⟨.statement, "", .yes, .no, "or (D) any other method of disposal which does not endanger any person and which is approved in writing by the Board of Health and the Department of Environmental Protection.", [], (.fact "or (D) any other method of disposal which does not endanger any person and which is approved in writing by the Board of Health and the Department of Environmental Protection."), .nonoperative, 51949⟩
]
def art3896 : Article := ⟨3896,"105 CMR 430.355",art3896p0⟩

-- 105 CMR 430.360 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3897p0 : Array Rule := #[
  -- The operator of each recreational camp for children shall provide for all waste waters a sanitary drainage system connected to the public sewerage system;
  ⟨.duty, "The operator of each recreational camp for children", .yes, .no, "provide for all waste waters a sanitary drainage system connected to the public sewerage system", [], (.fact "provide for all waste waters a sanitary drainage system connected to the public sewerage system"), .review, 51950⟩,
  -- provided however, that if because of non-availability, distance or ground conditions, connection to a public sewerage system is not practicable, any other means of such disposal of sewage approved in writing by the Board of Health and in compliance with 310 CMR 15.00: The State Environmental Code, Title 5: Standard Requirements for the Siting, Construction, Inspection, Upgrade and Expansion of On-site Sewage Treatment and Disposal Systems and for the Transport and Disposal of Septage or approved by the Massachusetts Department of Environmental Protection in compliance with 310 CMR 15.00, 314 CMR 3.00: Surface Water Discharge Permit Program, or 314 CMR 5.00: Ground Water Discharge Permit Program, as applicable.
  ⟨.definition, "provided however", (.both (.fact "if because of non-availability") (.fact "that distance or ground conditions, connection to a public sewerage system is not practicable, any other")), .no, "of such disposal of sewage approved in writing by the Board of Health and in compliance with 310 CMR 15.00: The State Environmental Code, Title 5: Standard Requirements for the Siting, Construction, Inspection, Upgrade and Expansion of On-site Sewage Treatment and Disposal Systems and for the Transport and Disposal of Septage or approved by the Massachusetts Department of Environmental Protection in compliance with 310 CMR 15.00, 314 CMR 3.00: Surface Water Discharge Permit Program, or 314 CMR 5.00: Ground Water Discharge Permit Program, as applicable", [], (.fact "of such disposal of sewage approved in writing by the Board of Health and in compliance with 310 CMR 15.00: The State Environmental Code, Title 5: Standard Requirements for the Siting, Construction, Inspection, Upgrade and Expansion of On-site Sewage Treatment and Disposal Systems and for the Transport and Disposal of Septage or approved by the Massachusetts Department of Environmental Protection in compliance with 310 CMR 15.00, 314 CMR 3.00: Surface Water Discharge Permit Program, or 314 CMR 5.00: Ground Water Discharge Permit Program, as applicable"), .review, 51951⟩
]
def art3897 : Article := ⟨3897,"105 CMR 430.360",art3897p0⟩

-- 105 CMR 430.370 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3898p0 : Array Rule := #[
  -- The operator of each recreational camp for children shall provide at least two toilets or privy seats for each gender with each toilet or privy seat being separated by walls or partitions and a door to afford privacy;
  ⟨.duty, "The operator of each recreational camp for children", .yes, .no, "provide at least two toilets or privy seats for each gender with each toilet or privy seat being separated by walls or partitions and a door to afford privacy", [], (.fact "provide at least two toilets or privy seats for each gender with each toilet or privy seat being separated by walls or partitions and a door to afford privacy"), .review, 51952⟩,
  -- and: (A) For each camp other than a day camp where the number of persons of one gender is 20 or greater, the operator shall provide one additional toilet or privy seat for each additional ten persons, or fraction thereof, of that gender.
  ⟨.duty, "and: (A) For each camp the operator", .yes, (.fact "other than a day camp where the number of persons of one gender is 20 or greater"), "provide one additional toilet or privy seat for each additional ten persons, or fraction thereof, of that gender", [], (.fact "provide one additional toilet or privy seat for each additional ten persons, or fraction thereof, of that gender"), .review, 51953⟩,
  -- (B) At a day camp where the number of persons of one gender is 60 or greater, the operator shall provide one additional toilet or privyseat for each additional 30 persons, or fraction thereof, of that gender.
  ⟨.duty, "At a day camp the operator", (.fact "where the number of persons of one gender is 60 or greater"), .no, "provide one additional toilet or privyseat for each additional 30 persons, or fraction thereof, of that gender", [], (.fact "provide one additional toilet or privyseat for each additional 30 persons, or fraction thereof, of that gender"), .review, 51954⟩,
  -- (C) The operator of each recreational camp for children shall locate the toilets so they are not more than 200 feet from the door of the sleeping rooms of those people who are expected to use them.
  ⟨.duty, "The operator of each recreational camp for children", .yes, .no, "locate the toilets so they are not more than 200 feet from the door of the sleeping rooms of those people who are expected to use them", [], (.fact "locate the toilets so they are not more than 200 feet from the door of the sleeping rooms of those people who are expected to use them"), .draft, 51955⟩,
  -- (D) In buildings containing toilet facilities or privies, the operator shall screen each window or other exterior opening with screening containing not less than 16 meshes per inch.
  ⟨.duty, "In buildings containing toilet facilities or privies, the operator", .yes, .no, "screen each window or other exterior opening with screening containing not less than 16 meshes per inch", [], (.fact "screen each window or other exterior opening with screening containing not less than 16 meshes per inch"), .review, 51956⟩,
  -- Every screen door shall be equipped with a self-closing device.
  ⟨.duty, "Every screen door", .yes, .no, "be equipped with a self-closing device", [], (.fact "be equipped with a self-closing device"), .review, 51957⟩
]
def art3898 : Article := ⟨3898,"105 CMR 430.370",art3898p0⟩

-- 105 CMR 430.371 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3899p0 : Array Rule := #[
  -- For males, one urinal or two lineal feet of urinal trough may be substituted for up to 33% of the number of toilets or privy seats required.
  ⟨.permission, "For males, one urinal or two lineal feet of urinal trough", .yes, .no, "be substituted for up to 33% of the number of toilets or privy seats required", [], (.fact "be substituted for up to 33% of the number of toilets or privy seats required"), .review, 51958⟩
]
def art3899 : Article := ⟨3899,"105 CMR 430.371",art3899p0⟩

-- 105 CMR 430.372 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3900p0 : Array Rule := #[
  -- The operator shall provide: (A) An adequate supply of toilet paper at each toilet;
  ⟨.duty, "The operator", .yes, .no, "provide: (A) An adequate supply of toilet paper at each toilet", [], (.fact "provide: (A) An adequate supply of toilet paper at each toilet"), .review, 51959⟩,
  -- (B) Sinks with an adequate supply of soap;
  ⟨.statement, "", .yes, .no, "(B) Sinks with an adequate supply of soap;", [], (.fact "(B) Sinks with an adequate supply of soap;"), .nonoperative, 51960⟩,
  -- (C) Disposable towels or hand drying device(s) near each sink or group of sinks;
  ⟨.statement, "", .yes, .no, "(C) Disposable towels or hand drying device(s) near each sink or group of sinks;", [], (.fact "(C) Disposable towels or hand drying device(s) near each sink or group of sinks;"), .nonoperative, 51961⟩,
  -- and (D) Suitable waste receptacles for paper towels and other waste materials.
  ⟨.statement, "", .yes, .no, "and (D) Suitable waste receptacles for paper towels and other waste materials.", [], (.fact "and (D) Suitable waste receptacles for paper towels and other waste materials."), .nonoperative, 51962⟩,
  -- Such receptacles in toilet facilities shall be covered.
  ⟨.duty, "Such receptacles in toilet facilities", .yes, .no, "be covered", [], (.fact "be covered"), .review, 51963⟩
]
def art3900 : Article := ⟨3900,"105 CMR 430.372",art3900p0⟩

-- 105 CMR 430.373 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3901p0 : Array Rule := #[
  -- The operator of each recreational camp for children shall provide handwashing facilities in compliance with 248 CMR 10.00: Uniform State Plumbing Code, and shall meet the following minimum requirements:
  ⟨.duty, "The operator of each recreational camp for children", .yes, .no, "provide handwashing facilities in compliance with 248 CMR 10.00: Uniform State Plumbing Code, and shall meet the following minimum requirements", [], (.both (.fact "provide handwashing facilities in compliance with 248 CMR 10.00: Uniform State Plumbing Code,") (.fact "meet the following minimum requirements")), .review, 51964⟩,
  -- (A) Residential camps shall provide at least one sink, or space for one person at an industrial-type sink, for every ten people.
  ⟨.duty, "Residential camps", .yes, .no, "provide at least one sink, or space for one person at an industrial-type sink, for every ten people", [], (.fact "provide at least one sink, or space for one person at an industrial-type sink, for every ten people"), .review, 51965⟩,
  -- (B) Day camps shall provide at least one sink or space for one person at an industrial-type sink, for every 30 people.
  ⟨.duty, "Day camps", .yes, .no, "provide at least one sink or space for one person at an industrial-type sink, for every 30 people", [], (.fact "provide at least one sink or space for one person at an industrial-type sink, for every 30 people"), .review, 51966⟩,
  -- (C) Sinks shall be located adjacent to or near toilet facilities.
  ⟨.duty, "Sinks", .yes, .no, "be located adjacent to or near toilet facilities", [], (.fact "be located adjacent to or near toilet facilities"), .review, 51967⟩,
  -- (D) If, in addition to providing sufficient toilets necessary to meet the minimum requirements established in 105 CMR 430.370, the camp provides additional toilet facilities in areas where standard plumbing is unavailable, hand sanitizer may be substituted for hand hygience supplies for those additional toilet facilities only.
  ⟨.permission, "in addition to providing sufficient toilets necessary to meet the minimum requirements established in 105 CMR 430.370, the camp provides additional toilet facilities in areas hand sanitizer", (.both (.fact "If") (.fact "where standard plumbing is unavailable")), .no, "be substituted for hand hygience supplies for those additional toilet facilities only", [], (.fact "be substituted for hand hygience supplies for those additional toilet facilities only"), .review, 51968⟩
]
def art3901 : Article := ⟨3901,"105 CMR 430.373",art3901p0⟩

-- 105 CMR 430.374 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3902p0 : Array Rule := #[
  -- (A) Minimum Requirements - Residential Camps.
  ⟨.statement, "", .yes, .no, "(A) Minimum Requirements - Residential Camps.", [], (.fact "(A) Minimum Requirements - Residential Camps."), .nonoperative, 51969⟩,
  -- The operator of each residential camp shall provide at least one shower head or bathtub for each 20 people.
  ⟨.duty, "The operator of each residential camp", .yes, .no, "provide at least one shower head or bathtub for each 20 people", [], (.fact "provide at least one shower head or bathtub for each 20 people"), .review, 51970⟩,
  -- A bathtub/shower combination shall count as a single unit.
  ⟨.duty, "A bathtub/shower combination", .yes, .no, "count as a single unit", [], (.fact "count as a single unit"), .draft, 51971⟩,
  -- (B) Required Cleaning of Shower-room Floor.
  ⟨.statement, "", .yes, .no, "(B) Required Cleaning of Shower-room Floor.", [], (.fact "(B) Required Cleaning of Shower-room Floor."), .nonoperative, 51972⟩,
  -- The operator shall cause every shower-room floor to be washed daily with a suitable detergent and hot water and rinsed with a sanitizer at the manufacturer’s recommended concentration.
  ⟨.duty, "The operator", .yes, .no, "cause every shower-room floor to be washed daily with a suitable detergent and hot water and rinsed with a sanitizer at the manufacturer’s recommended concentration", [], (.fact "cause every shower-room floor to be washed daily with a suitable detergent and hot water and rinsed with a sanitizer at the manufacturer’s recommended concentration"), .review, 51973⟩,
  -- (C) Duckboards Prohibited. The operator shall not permit the use of wooden duckboards in a shower.
  ⟨.ban, "Duckboards Prohibited. The operator", .yes, .no, "permit the use of wooden duckboards in a shower", [], (.fact "permit the use of wooden duckboards in a shower"), .review, 51974⟩
]
def art3902 : Article := ⟨3902,"105 CMR 430.374",art3902p0⟩

-- 105 CMR 430.375 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3903p0 : Array Rule := #[
  -- All bathhouses, dressing rooms, shower rooms, and toilets at both indoor and outdoor pools shall be properly and adequately ventilated pursuant to 780 CMR: The Massachusetts State Building Code.
  ⟨.duty, "All bathhouses, dressing rooms, shower rooms, and toilets at both indoor and outdoor pools", .yes, .no, "be properly and adequately ventilated pursuant to 780 CMR: The Massachusetts State Building Code", [], (.fact "be properly and adequately ventilated pursuant to 780 CMR: The Massachusetts State Building Code"), .review, 51975⟩
]
def art3903 : Article := ⟨3903,"105 CMR 430.375",art3903p0⟩

-- 105 CMR 430.376 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3904p0 : Array Rule := #[
  -- Where hot water is provided to handwash sinks, lavatories, showers and bathtubs it shall be:
  ⟨.duty, "lavatories, showers and bathtubs it", (.fact "Where hot water is provided to handwash sinks"), .no, "be", [], (.fact "be"), .review, 51976⟩,
  -- (A) In a quantity and pressure sufficient to satisfy the ordinary use of all plumbing fixtures which normally need hot water for their proper use and function.
  ⟨.statement, "", .yes, .no, "(A) In a quantity and pressure sufficient to satisfy the ordinary use of all plumbing fixtures which normally need hot water for their proper use and function.", [], (.fact "(A) In a quantity and pressure sufficient to satisfy the ordinary use of all plumbing fixtures which normally need hot water for their proper use and function."), .nonoperative, 51977⟩,
  -- (B) In a temperature range of not less than 110EF (43EC) and not greater than 130EF (54EC) for fixtures other than a bathtub or shower.
  ⟨.statement, "", .yes, .no, "(B) In a temperature range of not less than 110EF (43EC) and not greater than 130EF (54EC) for fixtures other than a bathtub or shower.", [], (.fact "(B) In a temperature range of not less than 110EF (43EC) and not greater than 130EF (54EC) for fixtures other than a bathtub or shower."), .nonoperative, 51978⟩,
  -- (C) In a temperature range of not less than 110EF (43EC) and not greater than 120EF (48EC) for a bathtub and shower.
  ⟨.statement, "", .yes, .no, "(C) In a temperature range of not less than 110EF (43EC) and not greater than 120EF (48EC) for a bathtub and shower.", [], (.fact "(C) In a temperature range of not less than 110EF (43EC) and not greater than 120EF (48EC) for a bathtub and shower."), .nonoperative, 51979⟩
]
def art3904 : Article := ⟨3904,"105 CMR 430.376",art3904p0⟩

-- 105 CMR 430.377 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3905p0 : Array Rule := #[
  -- The operator shall maintain all sinks, showers, bathtubs, and toilets in good working order and in a clean and sanitary condition.
  ⟨.duty, "The operator", .yes, .no, "maintain all sinks, showers, bathtubs, and toilets in good working order and in a clean and sanitary condition", [], (.fact "maintain all sinks, showers, bathtubs, and toilets in good working order and in a clean and sanitary condition"), .review, 51980⟩
]
def art3905 : Article := ⟨3905,"105 CMR 430.377",art3905p0⟩

-- 105 CMR 430.378 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3906p0 : Array Rule := #[
  -- Campers with special toilet needs or practices shall be assured privacy and be provided with facilities meeting their needs.
  ⟨.duty, "Campers with special toilet needs or practices", .yes, .no, "be assured privacy and be provided with facilities meeting their needs", [], (.fact "be assured privacy and be provided with facilities meeting their needs"), .review, 51981⟩
]
def art3906 : Article := ⟨3906,"105 CMR 430.378",art3906p0⟩

-- 105 CMR 430.379 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3907p0 : Array Rule := #[
  -- All sinks used by campers with special needs shall be so adapted as to allow for easy access and use.
  ⟨.duty, "All sinks used by campers with special needs", .yes, .no, "be so adapted as to allow for easy access and use", [], (.fact "be so adapted as to allow for easy access and use"), .review, 51982⟩
]
def art3907 : Article := ⟨3907,"105 CMR 430.379",art3907p0⟩

-- 105 CMR 430.380 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3908p0 : Array Rule := #[
  -- All showers or bathtubs used by campers with special needs shall have aids such as chairs on casters, stools and footrests, non-slip surfaces, and flexible shower heads attached to hoses in order to provide for the increased independence of the campers and to make it easier and safer for the staff to assist the campers.
  ⟨.duty, "All showers or bathtubs used by campers with special needs", .yes, .no, "have aids such as chairs on casters, stools and footrests, non-slip surfaces, and flexible shower heads attached to hoses in order to provide for the increased independence of the campers and to make it easier and safer for the staff to assist the campers", [], (.fact "have aids such as chairs on casters, stools and footrests, non-slip surfaces, and flexible shower heads attached to hoses in order to provide for the increased independence of the campers and to make it easier and safer for the staff to assist the campers"), .review, 51983⟩
]
def art3908 : Article := ⟨3908,"105 CMR 430.380",art3908p0⟩

-- 105 CMR 430.400 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3909p0 : Array Rule := #[
  -- (A) The operator shall maintain every building used or intended for human habitation free from insect infestation, rodents, and other pests.
  ⟨.duty, "The operator", .yes, .no, "maintain every building used or intended for human habitation free from insect infestation, rodents, and other pests", [], (.fact "maintain every building used or intended for human habitation free from insect infestation, rodents, and other pests"), .review, 51984⟩,
  -- (B) Extermination methods and other measures to control insects and rodents shall conform with the requirements of 333 CMR (Pesticide Board of the Massachusetts Department of Agriculture).
  ⟨.duty, "Extermination methods and other measures to control insects and rodents", .yes, .no, "conform with the requirements of 333 CMR (Pesticide Board of the Massachusetts Department of Agriculture)", [], (.fact "conform with the requirements of 333 CMR (Pesticide Board of the Massachusetts Department of Agriculture)"), .review, 51985⟩
]
def art3909 : Article := ⟨3909,"105 CMR 430.400",art3909p0⟩

-- 105 CMR 430.401 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3910p0 : Array Rule := #[
  -- (A) Harborage Places to Be Controlled.
  ⟨.statement, "", .yes, .no, "(A) Harborage Places to Be Controlled.", [], (.fact "(A) Harborage Places to Be Controlled."), .nonoperative, 51986⟩,
  -- The growth of brush, weeds, grass and plants shall be controlled in central camp areas to minimize harborage of ticks, chiggers, and other insects which may adversely affect public health.
  ⟨.duty, "The growth of brush, weeds, grass and plants", .yes, .no, "be controlled in central camp areas to minimize harborage of ticks, chiggers, and other insects which may adversely affect public health", [], (.fact "be controlled in central camp areas to minimize harborage of ticks, chiggers, and other insects which may adversely affect public health"), .review, 51987⟩,
  -- (B) Noxious Plants to be Controlled.
  ⟨.statement, "", .yes, .no, "(B) Noxious Plants to be Controlled.", [], (.fact "(B) Noxious Plants to be Controlled."), .nonoperative, 51988⟩,
  -- The central camp area shall be maintained to prevent growth of ragweed, poison ivy, poison oak, poison sumac, and other noxious plants considered detrimental to health.
  ⟨.duty, "The central camp area", .yes, .no, "be maintained to prevent growth of ragweed, poison ivy, poison oak, poison sumac, and other noxious plants considered detrimental to health", [], (.fact "be maintained to prevent growth of ragweed, poison ivy, poison oak, poison sumac, and other noxious plants considered detrimental to health"), .review, 51989⟩
]
def art3910 : Article := ⟨3910,"105 CMR 430.401",art3910p0⟩

-- 105 CMR 430.430 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3911p0 : Array Rule := #[
  -- (State Sanitary Code, Chapter V), Required
  ⟨.statement, "", .yes, .no, "(State Sanitary Code, Chapter V), Required", [], (.fact "(State Sanitary Code, Chapter V), Required"), .nonoperative, 51990⟩,
  -- (A) The operator of each recreational camp for children shall ensure all swimming and wading pools located in Massachusetts used by campers and staff shall be in compliance with 105 CMR 435.000: Minimum Standards for Swimming Pools (State Sanitary Code: Chapter V), including the pool fence requirements in M.G.L. c. 140, § 206, and 780 CMR: The Massachusetts State Building Code, and drain cover safety provisions as provided in the federal Virginia Graeme Baker Pool and Spa Safety Act.
  ⟨.duty, "The operator of each recreational camp for children", .yes, .no, "ensure all swimming and wading pools located in Massachusetts used by campers and staff shall be in compliance with 105 CMR 435.000: Minimum Standards for Swimming Pools (State Sanitary Code: Chapter V), including the pool fence requirements in M.G.L. c. 140, § 206, and 780 CMR: The Massachusetts State Building Code, and drain cover safety provisions as provided in the federal Virginia Graeme Baker Pool and Spa Safety Act", [], (.fact "ensure all swimming and wading pools located in Massachusetts used by campers and staff shall be in compliance with 105 CMR 435.000: Minimum Standards for Swimming Pools (State Sanitary Code: Chapter V), including the pool fence requirements in M.G.L. c. 140, § 206, and 780 CMR: The Massachusetts State Building Code, and drain cover safety provisions as provided in the federal Virginia Graeme Baker Pool and Spa Safety Act"), .review, 51991⟩,
  -- A copy of the written approval to operate the pool, issued by the Board of Health, shall be kept on file at the camp whether or not the swimming pool is located on the camp property or is part of the camp facility.
  ⟨.duty, "A copy of the written approval to operate the pool, issued by the Board of Health", .yes, .no, "be kept on file at the camp whether or not the swimming pool is located on the camp property or is part of the camp facility", [], (.fact "be kept on file at the camp whether or not the swimming pool is located on the camp property or is part of the camp facility"), .review, 51992⟩,
  -- (B) At the first pool swimming session, a camp operator shall ensure a determination is made of each camper’s swimming ability.
  ⟨.duty, "At the first pool swimming session, a camp operator", .yes, .no, "ensure a determination is made of each camper’s swimming ability", [], (.fact "ensure a determination is made of each camper’s swimming ability"), .draft, 51993⟩,
  -- Campers shall be confined to swimming areas consistent with the limits of their swimming ability or to swimming areas requiring lesser skills than those for which they have been classified.
  ⟨.duty, "Campers", .yes, .no, "be confined to swimming areas consistent with the limits of their swimming ability or to swimming areas requiring lesser skills than those for which they have been classified", [], (.fact "be confined to swimming areas consistent with the limits of their swimming ability or to swimming areas requiring lesser skills than those for which they have been classified"), .review, 51994⟩
]
def art3911 : Article := ⟨3911,"105 CMR 430.430",art3911p0⟩

-- 105 CMR 430.432 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3912p0 : Array Rule := #[
  -- (State Sanitary Code, Chapter VII), Required
  ⟨.statement, "", .yes, .no, "(State Sanitary Code, Chapter VII), Required", [], (.fact "(State Sanitary Code, Chapter VII), Required"), .nonoperative, 51995⟩,
  -- (A) Bathing Beaches. Bathing and swimming shall not be permitted at any bathing beach located in Massachusetts which:
  ⟨.ban, "Bathing Beaches. Bathing and swimming", .yes, .no, "be permitted at any bathing beach located in Massachusetts which", [], (.fact "be permitted at any bathing beach located in Massachusetts which"), .review, 51996⟩,
  -- (1) does not meet the requirements of 105 CMR 445.000: Minimum Standards for Bathing Beaches (State Sanitary Code, Chapter VII);
  ⟨.statement, "", .yes, .no, "(1) does not meet the requirements of 105 CMR 445.000: Minimum Standards for Bathing Beaches (State Sanitary Code, Chapter VII);", [], (.fact "(1) does not meet the requirements of 105 CMR 445.000: Minimum Standards for Bathing Beaches (State Sanitary Code, Chapter VII);"), .nonoperative, 51997⟩,
  -- or (2) has limited water visibility when a black secchi disk, six inches in diameter, on a white field placed at a depth of at least four feet of water is not readily visible from the surface of the water;
  ⟨.statement, "", .yes, .no, "or (2) has limited water visibility when a black secchi disk, six inches in diameter, on a white field placed at a depth of at least four feet of water is not readily visible from the surface of the water;", [⟨"at least four feet",.ge,4,1,"feet"⟩], (.fact "or (2) has limited water visibility when a black secchi disk, six inches in diameter, on a white field placed at a depth of at least four feet of water is not readily visible from the surface of the water;"), .nonoperative, 51998⟩,
  -- or when, under normal usage, such disk is not readily visible from the surface of the water when placed on the bottom where the depth is less than four feet.
  ⟨.statement, "", .yes, .no, "or when, under normal usage, such disk is not readily visible from the surface of the water when placed on the bottom where the depth is less than four feet.", [⟨"less than four feet",.lt,4,1,"feet"⟩], (.fact "or when, under normal usage, such disk is not readily visible from the surface of the water when placed on the bottom where the depth is less than four feet."), .nonoperative, 51999⟩,
  -- (B) Diving Areas. (1) There shall be a minimum water depth of ten feet for a one meter diving board and 12 feet for a three-meter diving board.
  ⟨.construction, "Diving Areas. (1) There", .yes, .no, "be a minimum water depth of ten feet for a one meter diving board and 12 feet for a three-meter diving board", [], (.fact "be a minimum water depth of ten feet for a one meter diving board and 12 feet for a three-meter diving board"), .review, 52000⟩,
  -- (2) For natural diving areas, the bottom shall be cleared of stumps, rocks, weeds and other obstacles.
  ⟨.duty, "For natural diving areas, the bottom", .yes, .no, "be cleared of stumps, rocks, weeds and other obstacles", [], (.fact "be cleared of stumps, rocks, weeds and other obstacles"), .review, 52001⟩,
  -- (3) Diving boards shall be mounted on a firm foundation and never on an insecure base that can be affected by shifting weight loads and wave action.
  ⟨.duty, "Diving boards", .yes, .no, "be mounted on a firm foundation and never on an insecure base that can be affected by shifting weight loads and wave action", [], (.fact "be mounted on a firm foundation and never on an insecure base that can be affected by shifting weight loads and wave action"), .review, 52002⟩,
  -- The entire length of the toe surface of diving boards shall be covered with non-skid material.
  ⟨.duty, "The entire length of the toe surface of diving boards", .yes, .no, "be covered with non-skid material", [], (.fact "be covered with non-skid material"), .review, 52003⟩,
  -- The front end of the board shall project at least six feet beyond the edge of the pool or dock.
  ⟨.duty, "The front end of the board", .yes, .no, "project at least six feet beyond the edge of the pool or dock", [⟨"at least six feet",.ge,6,1,"feet"⟩], (.fact "project at least six feet beyond the edge of the pool or dock"), .review, 52004⟩,
  -- Clearance from the sides of the board shall be at least ten feet, the distance between diving boards shall be at least eight feet, and at least 13 feet of free and unobstructed head room shall be provided above all divingboards and platforms.
  ⟨.duty, "Clearance from the sides of the board", .yes, .no, "be at least ten feet, the distance between diving boards shall be at least eight feet, and at least 13 feet of free and unobstructed head room shall be provided above all divingboards and platforms", [⟨"at least ten feet",.ge,10,1,"feet"⟩, ⟨"at least eight feet",.ge,8,1,"feet"⟩, ⟨"at least 13 feet",.ge,13,1,"feet"⟩], (.fact "be at least ten feet, the distance between diving boards shall be at least eight feet, and at least 13 feet of free and unobstructed head room shall be provided above all divingboards and platforms"), .review, 52005⟩,
  -- (4) There shall be an adequate number of stairs or ladders for all diving towers, platforms, and flats.
  ⟨.construction, "There", .yes, .no, "be an adequate number of stairs or ladders for all diving towers, platforms, and flats", [], (.fact "be an adequate number of stairs or ladders for all diving towers, platforms, and flats"), .review, 52006⟩,
  -- All stairs and ladders shall be provided with a handrail.
  ⟨.duty, "All stairs and ladders", .yes, .no, "be provided with a handrail", [], (.fact "be provided with a handrail"), .review, 52007⟩,
  -- Treads of stairs and ladders shall be of nonslip material.
  ⟨.duty, "Treads of stairs and ladders", .yes, .no, "be of nonslip material", [], (.fact "be of nonslip material"), .review, 52008⟩,
  -- (C) Required Safety Equipment. For each 2000 square feet or major fraction thereof of water surface area used for bathing, the owner shall provide, in a readily accessible location, one U.S.
  ⟨.duty, "Required Safety Equipment. For each 2000 square feet or major fraction thereof of water surface area used for bathing, the owner", .yes, .no, "provide, in a readily accessible location, one U.S", [], (.fact "provide, in a readily accessible location, one U.S"), .review, 52009⟩,
  -- Coast Guard approved ring buoy, with a minimum inside diameter of 15 inches, weighing 2½ pounds and with an attached ¼ inch rope no less than 60 feet in length.
  ⟨.statement, "", .yes, .no, "Coast Guard approved ring buoy, with a minimum inside diameter of 15 inches, weighing 2½ pounds and with an attached ¼ inch rope no less than 60 feet in length.", [⟨"no less than 60 feet",.ge,60,1,"feet"⟩], (.fact "Coast Guard approved ring buoy, with a minimum inside diameter of 15 inches, weighing 2½ pounds and with an attached ¼ inch rope no less than 60 feet in length."), .nonoperative, 52010⟩,
  -- All swimming pools and man-made swimming areas shall have at least one safety hook with a minimum handle length of 12 feet.
  ⟨.duty, "All swimming pools and man-made swimming areas", .yes, .no, "have at least one safety hook with a minimum handle length of 12 feet", [], (.fact "have at least one safety hook with a minimum handle length of 12 feet"), .draft, 52011⟩
]
def art3912 : Article := ⟨3912,"105 CMR 430.432",art3912p0⟩

-- 105 CMR 430.450 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3913p0 : Array Rule := #[
  -- No person shall operate a recreational camp for children unless it is located:
  ⟨.ban, "person", .yes, (.fact "unless it is located"), "operate a recreational camp for children", [], (.fact "operate a recreational camp for children"), .review, 52012⟩,
  -- (A) so as to be accessible at all times during the designated camping season;
  ⟨.statement, "", .yes, .no, "(A) so as to be accessible at all times during the designated camping season;", [], (.fact "(A) so as to be accessible at all times during the designated camping season;"), .nonoperative, 52013⟩,
  -- (B) where surface drainage conditions create no health or safety hazard;
  ⟨.statement, "", .yes, .no, "(B) where surface drainage conditions create no health or safety hazard;", [], (.fact "(B) where surface drainage conditions create no health or safety hazard;"), .nonoperative, 52014⟩,
  -- (C) where approved water supply and sewage disposal facilities can be and are provided;
  ⟨.statement, "", .yes, .no, "(C) where approved water supply and sewage disposal facilities can be and are provided;", [], (.fact "(C) where approved water supply and sewage disposal facilities can be and are provided;"), .nonoperative, 52015⟩,
  -- and (D) where traffic conditions create no undue safety hazards.
  ⟨.statement, "", .yes, .no, "and (D) where traffic conditions create no undue safety hazards.", [], (.fact "and (D) where traffic conditions create no undue safety hazards."), .nonoperative, 52016⟩
]
def art3913 : Article := ⟨3913,"105 CMR 430.450",art3913p0⟩

-- 105 CMR 430.451 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3914p0 : Array Rule := #[
  -- All camp structures used for sleeping or assembly purposes shall have a current certificate issued by the local building inspector (see 780 CMR: The Massachusetts State Building Code).
  ⟨.duty, "All camp structures used for sleeping or assembly purposes", .yes, .no, "have a current certificate issued by the local building inspector (see 780 CMR: The Massachusetts State Building Code)", [], (.fact "have a current certificate issued by the local building inspector (see 780 CMR: The Massachusetts State Building Code)"), .review, 52017⟩,
  -- Furthermore, the buildings shall be easy to keep clean and have a roof which is weathertight and waterproof.
  ⟨.duty, "Furthermore, the buildings", .yes, .no, "be easy to keep clean and have a roof which is weathertight and waterproof", [], (.fact "be easy to keep clean and have a roof which is weathertight and waterproof"), .review, 52018⟩
]
def art3914 : Article := ⟨3914,"105 CMR 430.451",art3914p0⟩

-- 105 CMR 430.452 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3915p0 : Array Rule := #[
  -- The operator of each recreational camp for children shall provide the exterior openings in every building used for food preparation, food service, and every permanent building used for sleeping, with screens containing not less than 16 meshes per inch.
  ⟨.duty, "The operator of each recreational camp for children", .yes, .no, "provide the exterior openings in every building used for food preparation, food service, and every permanent building used for sleeping, with screens containing not less than 16 meshes per inch", [], (.fact "provide the exterior openings in every building used for food preparation, food service, and every permanent building used for sleeping, with screens containing not less than 16 meshes per inch"), .review, 52019⟩,
  -- Screen doors shall open in the direction of the flow of traffic out of the building.
  ⟨.duty, "Screen doors", .yes, .no, "open in the direction of the flow of traffic out of the building", [], (.fact "open in the direction of the flow of traffic out of the building"), .draft, 52020⟩,
  -- If no screen door is possible, the building door shall be equipped with a self-closing device.
  ⟨.duty, "the building door", (.fact "If no screen door is possible"), .no, "be equipped with a self-closing device", [], (.fact "be equipped with a self-closing device"), .review, 52021⟩,
  -- Every screen door shall be equipped with a self-closing device.
  ⟨.duty, "Every screen door", .yes, .no, "be equipped with a self-closing device", [], (.fact "be equipped with a self-closing device"), .review, 52022⟩
]
def art3915 : Article := ⟨3915,"105 CMR 430.452",art3915p0⟩

-- 105 CMR 430.453 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3916p0 : Array Rule := #[
  -- The operator of each recreational camp for children shall provide adequate lighting for the safe and sanitaryuse of each kitchen, dining room, mess hall, infirmary, toilet room and stairway.
  ⟨.duty, "The operator of each recreational camp for children", .yes, .no, "provide adequate lighting for the safe and sanitaryuse of each kitchen, dining room, mess hall, infirmary, toilet room and stairway", [], (.fact "provide adequate lighting for the safe and sanitaryuse of each kitchen, dining room, mess hall, infirmary, toilet room and stairway"), .review, 52023⟩
]
def art3916 : Article := ⟨3916,"105 CMR 430.453",art3916p0⟩

-- 105 CMR 430.454 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3917p0 : Array Rule := #[
  -- All structural elements of camp facilities including, but not limited to, foundations, cellars, floors, walls, doors, windows, ceilings, roofs, staircases, porches, and chimneys, shall be maintained in good repair, fit for the use intended, and in compliance with the requirements of maintained in good repair and in a safe, clean, and sanitary condition, free from accumulation of dirt and rubbish.
  ⟨.duty, "All structural elements of camp facilities including, but not limited to, foundations, cellars, floors, walls, doors, windows, ceilings, roofs, staircases, porches, and chimneys", .yes, .no, "be maintained in good repair, fit for the use intended, and in compliance with the requirements of maintained in good repair and in a safe, clean, and sanitary condition, free from accumulation of dirt and rubbish", [], (.fact "be maintained in good repair, fit for the use intended, and in compliance with the requirements of maintained in good repair and in a safe, clean, and sanitary condition, free from accumulation of dirt and rubbish"), .review, 52024⟩
]
def art3917 : Article := ⟨3917,"105 CMR 430.454",art3917p0⟩

-- 105 CMR 430.456 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3918p0 : Array Rule := #[
  -- All egresses shall be in compliance with the requirements of 780 CMR: The Massachusetts State Building Code and maintained free of obstructions.
  ⟨.duty, "All egresses", .yes, .no, "be in compliance with the requirements of 780 CMR: The Massachusetts State Building Code and maintained free of obstructions", [], (.fact "be in compliance with the requirements of 780 CMR: The Massachusetts State Building Code and maintained free of obstructions"), .review, 52025⟩
]
def art3918 : Article := ⟨3918,"105 CMR 430.456",art3918p0⟩

-- 105 CMR 430.457 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3919p0 : Array Rule := #[
  -- The operator of each day camp shall provide shelter, on or off the site, sufficiently large to house and provide for on-going camp activities.
  ⟨.duty, "The operator of each day camp", .yes, .no, "provide shelter, on or off the site, sufficiently large to house and provide for on-going camp activities", [], (.fact "provide shelter, on or off the site, sufficiently large to house and provide for on-going camp activities"), .review, 52026⟩,
  -- Such structure shall comply with 105 CMR 430.451.
  ⟨.duty, "Such structure", .yes, .no, "comply with 105 CMR 430.451", [], (.fact "comply with 105 CMR 430.451"), .review, 52027⟩
]
def art3919 : Article := ⟨3919,"105 CMR 430.457",art3919p0⟩

-- 105 CMR 430.458 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3920p0 : Array Rule := #[
  -- In all permanent buildings or structures space shall be so arranged as to provide a minimum of 40 square feet of floor area for each person occupying a single bed.
  ⟨.duty, "In all permanent buildings or structures space", .yes, .no, "be so arranged as to provide a minimum of 40 square feet of floor area for each person occupying a single bed", [], (.fact "be so arranged as to provide a minimum of 40 square feet of floor area for each person occupying a single bed"), .review, 52028⟩,
  -- 35 square feet of space shall be provided for each person occupying a two tiered (bunk) bed.
  ⟨.duty, "35 square feet of space", .yes, .no, "be provided for each person occupying a two tiered (bunk) bed", [], (.fact "be provided for each person occupying a two tiered (bunk) bed"), .review, 52029⟩,
  -- 50 square feet per person of sleeping space shall be required for persons needing special appliances or equipment such as wheelchairs or walkers for ambulation.
  ⟨.duty, "50 square feet per person of sleeping space", .yes, .no, "be required for persons needing special appliances or equipment such as wheelchairs or walkers for ambulation", [], (.fact "be required for persons needing special appliances or equipment such as wheelchairs or walkers for ambulation"), .review, 52030⟩,
  -- Space shall include the area occupied by the bed, but shall not include space such as closets or bathrooms.
  ⟨.inclusion, "Space", .yes, .no, "the area occupied by the bed, but shall not include space such as closets or bathrooms", [], (.fact "the area occupied by the bed, but shall not include space such as closets or bathrooms"), .review, 52031⟩
]
def art3920 : Article := ⟨3920,"105 CMR 430.458",art3920p0⟩

-- 105 CMR 430.459 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3921p0 : Array Rule := #[
  -- All campers and staff members with problems of mobility shall be housed on ground floor level with the egresses leading directly to grade or to a ramp inclined no greater than one foot in 12 feet.
  ⟨.duty, "All campers and staff members with problems of mobility", .yes, .no, "be housed on ground floor level with the egresses leading directly to grade or to a ramp inclined no greater than one foot in 12 feet", [], (.fact "be housed on ground floor level with the egresses leading directly to grade or to a ramp inclined no greater than one foot in 12 feet"), .review, 52032⟩
]
def art3921 : Article := ⟨3921,"105 CMR 430.459",art3921p0⟩

-- 105 CMR 430.470 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3922p0 : Array Rule := #[
  -- The operator of each residential camp shall furnish in each sleeping cabin or tent a separate bed, bunk or cot for each camper or staff member.
  ⟨.duty, "The operator of each residential camp", .yes, .no, "furnish in each sleeping cabin or tent a separate bed, bunk or cot for each camper or staff member", [], (.fact "furnish in each sleeping cabin or tent a separate bed, bunk or cot for each camper or staff member"), .review, 52033⟩,
  -- Sleeping shall be so arranged as to provide a minimum of three feet between individuals if single decked and 4½ feet if double decked.
  ⟨.duty, "Sleeping", (.fact "if single decked and 4½ feet if double decked"), .no, "be so arranged as to provide a minimum of three feet between individuals", [], (.fact "be so arranged as to provide a minimum of three feet between individuals"), .review, 52034⟩,
  -- A distance of at least six feet shall be provided between the heads of individuals while sleeping.
  ⟨.duty, "A distance of at least six feet", .yes, .no, "be provided between the heads of individuals while sleeping", [⟨"at least six feet",.ge,6,1,"feet"⟩], (.fact "be provided between the heads of individuals while sleeping"), .review, 52035⟩,
  -- Triple decked beds shall not be used.
  ⟨.ban, "Triple decked beds", .yes, .no, "be used", [], (.fact "be used"), .review, 52036⟩,
  -- 105 CMR 430.470 shall not apply to primitive, travel and trip camps.
  ⟨.exceptionRule, "105 CMR 430.470", .yes, .no, "to primitive, travel and trip camps", [], (.fact "to primitive, travel and trip camps"), .review, 52037⟩
]
def art3922 : Article := ⟨3922,"105 CMR 430.470",art3922p0⟩

-- 105 CMR 430.471 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3923p0 : Array Rule := #[
  -- The operator of each recreational camp for children shall not permit sleeping in kitchens or rooms used for food preparation, storage or service.
  ⟨.ban, "The operator of each recreational camp for children", .yes, .no, "permit sleeping in kitchens or rooms used for food preparation, storage or service", [], (.fact "permit sleeping in kitchens or rooms used for food preparation, storage or service"), .review, 52038⟩
]
def art3923 : Article := ⟨3923,"105 CMR 430.471",art3923p0⟩

-- 105 CMR 430.472 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3924p0 : Array Rule := #[
  -- The operator of each recreational camp for children shall maintain all operator-supplied mattresses and pillows in a clean and sanitary condition.
  ⟨.duty, "The operator of each recreational camp for children", .yes, .no, "maintain all operator-supplied mattresses and pillows in a clean and sanitary condition", [], (.fact "maintain all operator-supplied mattresses and pillows in a clean and sanitary condition"), .review, 52039⟩,
  -- Bedding and towels provided by the operator shall be washed or dry cleaned prior to distribution.
  ⟨.duty, "Bedding and towels provided by the operator", .yes, .no, "be washed or dry cleaned prior to distribution", [], (.fact "be washed or dry cleaned prior to distribution"), .review, 52040⟩,
  -- (A) The operator shall ensure sheets, towels, and pillow cases are laundered at least once a week whether they are operator or camper supplied.
  ⟨.duty, "The operator", .yes, .no, "ensure sheets, towels, and pillow cases are laundered at least once a week whether they are operator or camper supplied", [], (.fact "ensure sheets, towels, and pillow cases are laundered at least once a week whether they are operator or camper supplied"), .review, 52041⟩,
  -- Sleeping bags shall be aired at least every five days.
  ⟨.duty, "Sleeping bags", .yes, .no, "be aired at least every five days", [], (.fact "be aired at least every five days"), .review, 52042⟩,
  -- (B) The operator shall not allow a common towel to be used.
  ⟨.ban, "The operator", .yes, .no, "allow a common towel to be used", [], (.fact "allow a common towel to be used"), .draft, 52043⟩
]
def art3924 : Article := ⟨3924,"105 CMR 430.472",art3924p0⟩

-- 105 CMR 430.631 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3925p0 : Array Rule := #[
  -- An applicant for a license for a recreational camp for children shall file an application with the Board of Health at least 90 days prior to desired opening date, using a form provided by the Department or available from the Board of Health documenting all required information including, but not be limited to, a plan showing the buildings, structures, fixtures and facilities, as needed.
  ⟨.duty, "An applicant for a license for a recreational camp for children", .yes, .no, "file an application with the Board of Health at least 90 days prior to desired opening date, using a form provided by the Department or available from the Board of Health documenting all required information including, but not be limited to, a plan showing the buildings, structures, fixtures and facilities, as needed", [⟨"at least 90 days",.ge,90,1,"day"⟩], (.fact "file an application with the Board of Health at least 90 days prior to desired opening date, using a form provided by the Department or available from the Board of Health documenting all required information including, but not be limited to, a plan showing the buildings, structures, fixtures and facilities, as needed"), .review, 52044⟩
]
def art3925 : Article := ⟨3925,"105 CMR 430.631",art3925p0⟩

-- 105 CMR 430.632 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3926p0 : Array Rule := #[
  -- The Board of Health shall grant, suspend or revoke licenses for recreational camps for children in accordance with the provisions of M.G.L. c. 140, §§ 32B and 32C.
  ⟨.duty, "The Board of Health", .yes, .no, "grant, suspend or revoke licenses for recreational camps for children in accordance with the provisions of M.G.L. c. 140, §§ 32B and 32C", [], (.fact "grant, suspend or revoke licenses for recreational camps for children in accordance with the provisions of M.G.L. c. 140, §§ 32B and 32C"), .review, 52045⟩,
  -- All licenses for recreational camps granted under 105 CMR 430.000 shall state the maximum number of occupants authorized for such camp and the capacity shall not be exceeded by the operator at any time.
  ⟨.duty, "All licenses for recreational camps granted under 105 CMR 430.000", .yes, .no, "state the maximum number of occupants authorized for such camp and the capacity shall not be exceeded by the operator at any time", [], (.fact "state the maximum number of occupants authorized for such camp and the capacity shall not be exceeded by the operator at any time"), .review, 52046⟩,
  -- Upon the issuance of a license, the Board of Health shall notify the Massachusetts Department of Environmental Protection and the Department annually in an electronic format approved by the Department or on a form provided by the Department.
  ⟨.duty, "the Board of Health", (.fact "Upon the issuance of a license"), .no, "notify the Massachusetts Department of Environmental Protection and the Department annually in an electronic format approved by the Department or on a form provided by the Department", [], (.fact "notify the Massachusetts Department of Environmental Protection and the Department annually in an electronic format approved by the Department or on a form provided by the Department"), .review, 52047⟩,
  -- Said notification shall include, but not be limited to, the type of camp, the name and address of the camp, the name of the owner, the number of campers and staff, and the number of days per year the camp will be in operation.
  ⟨.inclusion, "Said notification", .yes, .no, "but not be limited to, the type of camp, the name and address of the camp, the name of the owner, the number of campers and staff, and the number of days per year the camp will be in operation", [], (.fact "but not be limited to, the type of camp, the name and address of the camp, the name of the owner, the number of campers and staff, and the number of days per year the camp will be in operation"), .review, 52048⟩
]
def art3926 : Article := ⟨3926,"105 CMR 430.632",art3926p0⟩

-- 105 CMR 430.633 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3927p0 : Array Rule := #[
  -- The operator of each recreational camp for children shall post the license in a prominent place at the camp site.
  ⟨.duty, "The operator of each recreational camp for children", .yes, .no, "post the license in a prominent place at the camp site", [], (.fact "post the license in a prominent place at the camp site"), .draft, 52049⟩
]
def art3927 : Article := ⟨3927,"105 CMR 430.633",art3927p0⟩

-- 105 CMR 430.650 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3928p0 : Array Rule := #[
  -- No recreational camp for children shall receive a license to operate in each year until it has been inspected by the Board of Health and found by the Board to meet all the requirements of 105 CMR 430.000.
  ⟨.ban, "recreational camp for children", .yes, .no, "receive a license to operate in each year until it has been inspected by the Board of Health and found by the Board to meet all the requirements of 105 CMR 430.000", [], (.fact "receive a license to operate in each year until it has been inspected by the Board of Health and found by the Board to meet all the requirements of 105 CMR 430.000"), .review, 52050⟩,
  -- Provided, however, a day camp timely applying for renewal of licensure, pursuant to M.G.L. c. 140, § 32B, may, at the discretion of the Board of Health, be granted a license without prior inspection if:
  ⟨.permission, "Provided, however, a day camp timely applying for renewal of licensure, pursuant to M.G.L. c. 140, § 32B", (.fact "if"), .no, "at the discretion of the Board of Health, be granted a license without prior inspection", [], (.fact "at the discretion of the Board of Health, be granted a license without prior inspection"), .review, 52051⟩,
  -- (1) the camp is under the same ownership and directorship as the prior camping season;
  ⟨.statement, "", .yes, .no, "(1) the camp is under the same ownership and directorship as the prior camping season;", [], (.fact "(1) the camp is under the same ownership and directorship as the prior camping season;"), .nonoperative, 52052⟩,
  -- (2) the camp has had a satisfactory inspection report the prior camping season;
  ⟨.statement, "", .yes, .no, "(2) the camp has had a satisfactory inspection report the prior camping season;", [], (.fact "(2) the camp has had a satisfactory inspection report the prior camping season;"), .nonoperative, 52053⟩,
  -- (3) the Board of Health determines, based upon the record of the camp, there is no evident risk to the health and safety of the campers;
  ⟨.statement, "", .yes, .no, "(3) the Board of Health determines, based upon the record of the camp, there is no evident risk to the health and safety of the campers;", [], (.fact "(3) the Board of Health determines, based upon the record of the camp, there is no evident risk to the health and safety of the campers;"), .nonoperative, 52054⟩,
  -- and (4) the camp is subsequently inspected by the Board of Health during the camping season.
  ⟨.statement, "", .yes, .no, "and (4) the camp is subsequently inspected by the Board of Health during the camping season.", [], (.fact "and (4) the camp is subsequently inspected by the Board of Health during the camping season."), .nonoperative, 52055⟩,
  -- The Board of Health shall also inspect a recreational camp for children at any time the Board has reason to believe a violation of 105 CMR 430.000 exists, or upon the request or complaint of any person.
  ⟨.duty, "The Board of Health", (.fact "upon the request or complaint of any person"), .no, "also inspect a recreational camp for children at any time the Board has reason to believe a violation of 105 CMR 430.000 exists, or", [], (.fact "also inspect a recreational camp for children at any time the Board has reason to believe a violation of 105 CMR 430.000 exists, or"), .review, 52056⟩
]
def art3928 : Article := ⟨3928,"105 CMR 430.650",art3928p0⟩

-- 105 CMR 430.651 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3929p0 : Array Rule := #[
  -- (A) The Board of Health shall prepare for each inspection a written report which must include, but need not be limited to, the following:
  ⟨.duty, "The Board of Health", .yes, .no, "prepare for each inspection a written report which must include, but need not be limited to, the following", [], (.fact "prepare for each inspection a written report which must include, but need not be limited to, the following"), .review, 52057⟩,
  -- (1) the name of the inspector; (2) the date and time the of inspection or investigation;
  ⟨.statement, "", .yes, .no, "(1) the name of the inspector; (2) the date and time the of inspection or investigation;", [], (.fact "(1) the name of the inspector; (2) the date and time the of inspection or investigation;"), .nonoperative, 52058⟩,
  -- (3) the location of the facility inspected;
  ⟨.statement, "", .yes, .no, "(3) the location of the facility inspected;", [], (.fact "(3) the location of the facility inspected;"), .nonoperative, 52059⟩,
  -- (4) the date and time of any scheduled follow-up inspection;
  ⟨.statement, "", .yes, .no, "(4) the date and time of any scheduled follow-up inspection;", [], (.fact "(4) the date and time of any scheduled follow-up inspection;"), .nonoperative, 52060⟩,
  -- (5) a description of each condition constituting a violation of 105 CMR 430.000;
  ⟨.statement, "", .yes, .no, "(5) a description of each condition constituting a violation of 105 CMR 430.000;", [], (.fact "(5) a description of each condition constituting a violation of 105 CMR 430.000;"), .nonoperative, 52061⟩,
  -- and (6) a listing of each specific provision of 105 CMR 430.000 that appear to be violated.
  ⟨.statement, "", .yes, .no, "and (6) a listing of each specific provision of 105 CMR 430.000 that appear to be violated.", [], (.fact "and (6) a listing of each specific provision of 105 CMR 430.000 that appear to be violated."), .nonoperative, 52062⟩,
  -- (B) A copy of the inspection report shall be completed and mailed or delivered to the operator within seven days of the day of inspection.
  ⟨.duty, "A copy of the inspection report", .yes, .no, "be completed and mailed or delivered to the operator within seven days of the day of inspection", [⟨"within seven days",.le,7,1,"day"⟩], (.fact "be completed and mailed or delivered to the operator within seven days of the day of inspection"), .review, 52063⟩
]
def art3929 : Article := ⟨3929,"105 CMR 430.651",art3929p0⟩

-- 105 CMR 430.700 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3930p0 : Array Rule := #[
  -- If an examination pursuant to 105 CMR 430.650 or pursuant to 105 CMR 400.100: State Sanitary Code Chapter I: General Administrative Procedures reveals a recreational camp for children does not comply with the provisions of 105 CMR 430.000, the Board of Health shall order the operator to comply with the violated provision of 105 CMR 430.000.
  ⟨.duty, "the Board of Health", (.fact "If an examination pursuant to 105 CMR 430.650 or pursuant to 105 CMR 400.100: State Sanitary Code Chapter I: General Administrative Procedures reveals a recreational camp for children does not comply with the provisions of 105 CMR 430.000"), .no, "order the operator to comply with the violated provision of 105 CMR 430.000", [], (.fact "order the operator to comply with the violated provision of 105 CMR 430.000"), .review, 52064⟩
]
def art3930 : Article := ⟨3930,"105 CMR 430.700",art3930p0⟩

-- 105 CMR 430.701 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3931p0 : Array Rule := #[
  -- Public If an examination pursuant to 105 CMR 430.650 or pursuant to 105 CMR 400.100: State Sanitary Code Chapter I: General Administrative Procedures reveals any condition at a recreational camp for children fails to comply with the provisions of 105 CMR 430.000 so as to endanger or materially impair the health, safety, or well being of the occupants or the public, the Board of Health shall order the operator to comply with 105 CMR 430.000 or may order any building condemned and vacated if appropriate or may order the camp program to be terminated.
  ⟨.duty, "Public safety, or well being of the occupants or the public, the Board of Health", (.both (.fact "If an examination pursuant to 105 CMR 430.650 or pursuant to 105 CMR 400.100: State Sanitary Code Chapter I: General Administrative Procedures reveals any condition at a recreational camp for children fails to comply with the provisions of 105 CMR 430.000 so as to endanger or materially impair the health") (.fact "if appropriate or may order the camp program to be terminated")), .no, "order the operator to comply with 105 CMR 430.000 or may order any building condemned and vacated", [], (.fact "order the operator to comply with 105 CMR 430.000 or may order any building condemned and vacated"), .review, 52065⟩
]
def art3931 : Article := ⟨3931,"105 CMR 430.701",art3931p0⟩

-- 105 CMR 430.702 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3932p0 : Array Rule := #[
  -- Subject to the emergency provisions of 105 CMR 400.200(B): Emergency Procedures, any order issued under the provision of 105 CMR 430.000 shall:
  ⟨.duty, "any order issued under the provision of 105 CMR 430.000", (.fact "Subject to the emergency provisions of 105 CMR 400.200(B): Emergency Procedures"), .no, "Subject to the emergency provisions of 105 CMR 400.200(B): Emergency Procedures, any order issued under the provision of 105 CMR 430.000 shall:", [], (.fact "Subject to the emergency provisions of 105 CMR 400.200(B): Emergency Procedures, any order issued under the provision of 105 CMR 430.000 shall:"), .review, 52066⟩,
  -- (A) Include a statement of the violation or defect, a citation of the provision which is violated, and may suggest action which if taken will affect compliance with 105 CMR 430.000;
  ⟨.permission, "Include a statement of the violation or defect, a citation of the provision", (.both (.fact "if taken will affect compliance with 105 CMR 430.000") (.fact "which is violated, and")), .no, "suggest action which", [], (.fact "suggest action which"), .review, 52067⟩,
  -- and (B) allot a reasonable time for any action it requires;
  ⟨.statement, "", .yes, .no, "and (B) allot a reasonable time for any action it requires;", [], (.fact "and (B) allot a reasonable time for any action it requires;"), .nonoperative, 52068⟩,
  -- and (C) inform the person to whom it is directed of the right to a hearing;
  ⟨.statement, "", .yes, .no, "and (C) inform the person to whom it is directed of the right to a hearing;", [], (.fact "and (C) inform the person to whom it is directed of the right to a hearing;"), .nonoperative, 52069⟩,
  -- of the deadline and proper procedure for requesting a hearing;
  ⟨.statement, "", .yes, .no, "of the deadline and proper procedure for requesting a hearing;", [], (.fact "of the deadline and proper procedure for requesting a hearing;"), .nonoperative, 52070⟩,
  -- the right to inspect and obtain copies of all relevant inspection or investigation reports, orders, notices and other documentary information in the possession of the Board of Health;
  ⟨.statement, "", .yes, .no, "the right to inspect and obtain copies of all relevant inspection or investigation reports, orders, notices and other documentary information in the possession of the Board of Health;", [], (.fact "the right to inspect and obtain copies of all relevant inspection or investigation reports, orders, notices and other documentary information in the possession of the Board of Health;"), .nonoperative, 52071⟩,
  -- the right to be represented at the hearing and that any interested person has a right to appear at said hearing and present evidence, testimony or argument.
  ⟨.right, "the right to be represented at the hearing and", (.fact "that any interested person"), .no, "appear at said hearing and present evidence, testimony or argument", [], (.fact "appear at said hearing and present evidence, testimony or argument"), .review, 52072⟩
]
def art3932 : Article := ⟨3932,"105 CMR 430.702",art3932p0⟩

-- 105 CMR 430.703 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3933p0 : Array Rule := #[
  -- Every order authorized by 105 CMR 430.000 shall be in writing.
  ⟨.duty, "Every order authorized by 105 CMR 430.000", .yes, .no, "be in writing", [], (.fact "be in writing"), .review, 52073⟩,
  -- Orders issued under the provisions of 105 CMR 430.700 and 430.701 shall be served on the operator or his or her authorized agent:
  ⟨.duty, "Orders issued under the provisions of 105 CMR 430.700 and 430.701", .yes, .no, "be served on the operator or his or her authorized agent", [], (.fact "be served on the operator or his or her authorized agent"), .review, 52074⟩,
  -- (A) personally, by any person authorized to serve civil process, or
  ⟨.statement, "", .yes, .no, "(A) personally, by any person authorized to serve civil process, or", [], (.fact "(A) personally, by any person authorized to serve civil process, or"), .nonoperative, 52075⟩,
  -- (B) by leaving a copy of the order at his or her last and usual place of abode, by any person authorized to serve civil process, or
  ⟨.statement, "", .yes, .no, "(B) by leaving a copy of the order at his or her last and usual place of abode, by any person authorized to serve civil process, or", [], (.fact "(B) by leaving a copy of the order at his or her last and usual place of abode, by any person authorized to serve civil process, or"), .nonoperative, 52076⟩,
  -- (C) by sending him or her a copy of the order by registered or certified mail, return receipt requested, if they are within the Commonwealth, or
  ⟨.statement, "", .yes, .no, "(C) by sending him or her a copy of the order by registered or certified mail, return receipt requested, if they are within the Commonwealth, or", [], (.fact "(C) by sending him or her a copy of the order by registered or certified mail, return receipt requested, if they are within the Commonwealth, or"), .nonoperative, 52077⟩,
  -- (D) if his or her last and usual place of abode is unknown or outside the Commonwealth, by posting a copy of the order in a conspicuous place on or about the building or portion thereof affected.
  ⟨.statement, "", .yes, .no, "(D) if his or her last and usual place of abode is unknown or outside the Commonwealth, by posting a copy of the order in a conspicuous place on or about the building or portion thereof affected.", [], (.fact "(D) if his or her last and usual place of abode is unknown or outside the Commonwealth, by posting a copy of the order in a conspicuous place on or about the building or portion thereof affected."), .nonoperative, 52078⟩
]
def art3933 : Article := ⟨3933,"105 CMR 430.703",art3933p0⟩

-- 105 CMR 430.730 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3934p0 : Array Rule := #[
  -- The person or persons to whom any order served pursuant to 105 CMR 430.700 and 430.701 has been directed may request a hearing before the Board of Health by filing within seven days after the day the order was served in the office of the Board of Health a written petition requesting a hearing on the matter.
  ⟨.permission, "The person or persons to whom any order served pursuant to 105 CMR 430.700 and 430.701 has been directed", .yes, .no, "request a hearing before the Board of Health by filing within seven days after the day the order was served in the office of the Board of Health a written petition requesting a hearing on the matter", [⟨"within seven days",.le,7,1,"day"⟩], (.fact "request a hearing before the Board of Health by filing within seven days after the day the order was served in the office of the Board of Health a written petition requesting a hearing on the matter"), .review, 52079⟩
]
def art3934 : Article := ⟨3934,"105 CMR 430.730",art3934p0⟩

-- 105 CMR 430.731 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3935p0 : Array Rule := #[
  -- Upon receipt of a petition pursuant to 105 CMR 430.730 the Board of Health shall set a time and a place for such hearing and shall inform the petitioner thereof in writing.
  ⟨.duty, "", (.fact "Upon receipt of a petition pursuant to 105 CMR 430.730 the Board of Health"), .no, "set a time and a place for such hearing and shall inform the petitioner thereof in writing", [], (.both (.fact "set a time and a place for such hearing") (.fact "inform the petitioner thereof in writing")), .review, 52080⟩,
  -- The hearing shall be commenced not later than ten days after the day on which the petition was filed;
  ⟨.duty, "The hearing", .yes, .no, "be commenced not later than ten days after the day on which the petition was filed", [⟨"not later than ten days",.le,10,1,"day"⟩], (.both (.fact "be commenced") (.quantity "elapsed | not later than ten days after the day on which the petition was filed" ⟨"not later than ten days",.le,10,1,"day"⟩)), .review, 52081⟩,
  -- provided, upon application of the petitioner the Board of Health may postpone the date of the hearing for a reasonable time beyond such ten-day period if in the judgment of the Board of Health the petitioner has submitted a good and sufficient reason for such postponement.
  ⟨.permission, "provided", (.both (.fact "upon application of the petitioner the Board of Health") (.fact "if in the judgment of the Board of Health the petitioner has submitted a good and sufficient reason for such postponement")), .no, "postpone the date of the hearing for a reasonable time beyond such ten-day period", [], (.fact "postpone the date of the hearing for a reasonable time beyond such ten-day period"), .review, 52082⟩,
  -- At the hearing the petitioner shall be given an opportunity to be heard and to show why the order should be modified or withdrawn.
  ⟨.duty, "At the hearing the petitioner", .yes, .no, "be given an opportunity to be heard and to show why the order should be modified or withdrawn", [], (.fact "be given an opportunity to be heard and to show why the order should be modified or withdrawn"), .review, 52083⟩
]
def art3935 : Article := ⟨3935,"105 CMR 430.731",art3935p0⟩

-- 105 CMR 430.732 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3936p0 : Array Rule := #[
  -- The Board of Health shall sustain modify, or withdraw the order and shall inform the petitioner in writing of its decision within seven days after the conclusion of the hearing.
  ⟨.duty, "The Board of Health", .yes, .no, "sustain modify, or withdraw the order and shall inform the petitioner in writing of its decision within seven days after the conclusion of the hearing", [⟨"within seven days",.le,7,1,"day"⟩], (.both (.fact "sustain modify, or withdraw the order") (.fact "inform the petitioner in writing of its decision within seven days after the conclusion of the hearing")), .review, 52084⟩,
  -- If the Board of Health sustains or modifies the order, it shall be carried out within the time period allotted in the original order or in the modification.
  ⟨.duty, "it", (.fact "If the Board of Health sustains or modifies the order"), .no, "be carried out within the time period allotted in the original order or in the modification", [], (.fact "be carried out within the time period allotted in the original order or in the modification"), .review, 52085⟩
]
def art3936 : Article := ⟨3936,"105 CMR 430.732",art3936p0⟩

-- 105 CMR 430.733 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3937p0 : Array Rule := #[
  -- Every notice, order or other record prepared by the Board of Health in connection with the hearing shall be entered as a matter of public record in the office of the clerk of the city or town, or in the office of the Board of Health.
  ⟨.duty, "Every notice, order or other record prepared by the Board of Health in connection with the hearing", .yes, .no, "be entered as a matter of public record in the office of the clerk of the city or town, or in the office of the Board of Health", [], (.fact "be entered as a matter of public record in the office of the clerk of the city or town, or in the office of the Board of Health"), .review, 52086⟩
]
def art3937 : Article := ⟨3937,"105 CMR 430.733",art3937p0⟩

-- 105 CMR 430.734 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3938p0 : Array Rule := #[
  -- Any person aggrieved by the decision of the Board of Health with respect to the provisions of 105 CMR 430.000 may seek relief therefrom in any court of competent jurisdiction, as provided by the laws of the Commonwealth.
  ⟨.permission, "Any person aggrieved by the decision of the Board of Health with respect to the provisions of 105 CMR 430.000", .yes, .no, "seek relief therefrom in any court of competent jurisdiction, as provided by the laws of the Commonwealth", [], (.fact "seek relief therefrom in any court of competent jurisdiction, as provided by the laws of the Commonwealth"), .review, 52087⟩
]
def art3938 : Article := ⟨3938,"105 CMR 430.734",art3938p0⟩

-- 105 CMR 430.735 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3939p0 : Array Rule := #[
  -- If a written petition for a hearing is not filed in the office of the Board of Health within seven days after an order as provided in 105 CMR 430.700 and 430.701 through 430.703 inclusive has been issued, or if after a hearing the order has been sustained in any part, each day's failure to comply with the order as issued or modified shall constitute an additional offense.
  ⟨.construction, "or each day's failure to comply with the order as issued or modified", (.both (.fact "If a written petition for a hearing is not filed in the office of the Board of Health within seven days after an order as provided in 105 CMR 430.700 and 430.701 through 430.703 inclusive has been issued") (.fact "if after a hearing the order has been sustained in any part")), .no, "constitute an additional offense", [⟨"within seven days",.le,7,1,"day"⟩], (.fact "constitute an additional offense"), .review, 52088⟩
]
def art3939 : Article := ⟨3939,"105 CMR 430.735",art3939p0⟩

-- 105 CMR 430.750 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3940p0 : Array Rule := #[
  -- Whoever operates a recreational camp for children without a license shall upon conviction be fined not less than $10 nor more than $100 in accordance with M.G.L. c. 140, § 32E.
  ⟨.duty, "Whoever operates a recreational camp for children without a license", (.fact "upon conviction be fined not less than $10 nor more than $100 in accordance with M.G.L. c. 140"), .no, "§ 32E", [⟨"not less than $10",.ge,10,1,"dollar"⟩, ⟨"nor more than $100",.le,100,1,"dollar"⟩], (.fact "§ 32E"), .review, 52089⟩
]
def art3940 : Article := ⟨3940,"105 CMR 430.750",art3940p0⟩

-- 105 CMR 430.751 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3941p0 : Array Rule := #[
  -- Any person who fails to comply with any order issued pursuant to 105 CMR 430.000 shall upon conviction be fined not less than $10 nor more than $100.
  ⟨.duty, "Any person", (.fact "who fails to comply with any order issued pursuant to 105 CMR 430.000"), .no, "upon conviction be fined not less than $10 nor more than $100", [⟨"not less than $10",.ge,10,1,"dollar"⟩, ⟨"nor more than $100",.le,100,1,"dollar"⟩], (.fact "upon conviction be fined not less than $10 nor more than $100"), .review, 52090⟩,
  -- Each day's failure to comply with an order shall constitute a separate violation.
  ⟨.construction, "Each day's failure to comply with an order", .yes, .no, "constitute a separate violation", [], (.fact "constitute a separate violation"), .review, 52091⟩
]
def art3941 : Article := ⟨3941,"105 CMR 430.751",art3941p0⟩

-- 105 CMR 430.752 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3942p0 : Array Rule := #[
  -- Any person who shall violate any provision of 105 CMR 430.000 shall upon conviction be fined not less than $10 nor more than $100.
  ⟨.duty, "Any person", (.both (.fact "upon conviction be fined not less than $10 nor more than $100") (.fact "who")), .no, "violate any provision of 105 CMR 430.000 shall", [⟨"not less than $10",.ge,10,1,"dollar"⟩, ⟨"nor more than $100",.le,100,1,"dollar"⟩], (.fact "violate any provision of 105 CMR 430.000 shall"), .review, 52092⟩
]
def art3942 : Article := ⟨3942,"105 CMR 430.752",art3942p0⟩

-- 105 CMR 430.800 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3943p0 : Array Rule := #[
  -- Variances may be granted only as follows:
  ⟨.permission, "Variances", .yes, .no, "be granted only as follows", [], (.fact "be granted only as follows"), .review, 52093⟩,
  -- (A) The Board of Health may vary the application of any provisions of 105 CMR 430.000 with respect to any particular case when, in its opinion:
  ⟨.permission, "The Board of Health", (.fact "when, in its opinion"), .no, "vary the application of any provisions of 105 CMR 430.000 with respect to any particular case", [], (.fact "vary the application of any provisions of 105 CMR 430.000 with respect to any particular case"), .review, 52094⟩,
  -- (1) the enforcement thereof would do manifest injustice;
  ⟨.statement, "", .yes, .no, "(1) the enforcement thereof would do manifest injustice;", [], (.fact "(1) the enforcement thereof would do manifest injustice;"), .nonoperative, 52095⟩,
  -- (2) the applicant has proved the same degree of protection required under 105 CMR 430.000 can be achieved without strict application of the particular provision(s);
  ⟨.statement, "", .yes, .no, "(2) the applicant has proved the same degree of protection required under 105 CMR 430.000 can be achieved without strict application of the particular provision(s);", [], (.fact "(2) the applicant has proved the same degree of protection required under 105 CMR 430.000 can be achieved without strict application of the particular provision(s);"), .nonoperative, 52096⟩,
  -- and (3) when insurance is utilized, the applicant has provided written confirmation from the insurance carrier confirming the continuation of full coverage(s) if the minimum health and safety provision(s) are varied.
  ⟨.statement, "", .yes, .no, "and (3) when insurance is utilized, the applicant has provided written confirmation from the insurance carrier confirming the continuation of full coverage(s) if the minimum health and safety provision(s) are varied.", [], (.fact "and (3) when insurance is utilized, the applicant has provided written confirmation from the insurance carrier confirming the continuation of full coverage(s) if the minimum health and safety provision(s) are varied."), .nonoperative, 52097⟩,
  -- (B) Every request for a variance shall be made in writing and shall state the specific variance sought and the reasons therefore.
  ⟨.duty, "Every request for a variance", .yes, .no, "be made in writing and shall state the specific variance sought and the reasons therefore", [], (.both (.fact "be made in writing") (.fact "state the specific variance sought and the reasons therefore")), .review, 52098⟩,
  -- Any variance granted by the Board of Health shall be in writing.
  ⟨.duty, "Any variance granted by the Board of Health", .yes, .no, "be in writing", [], (.fact "be in writing"), .review, 52099⟩,
  -- Any denial of a variance shall also be in writing and shall contain a brief statement of the reasons for the denial.
  ⟨.duty, "Any denial of a variance", .yes, .no, "also be in writing and shall contain a brief statement of the reasons for the denial", [], (.both (.fact "also be in writing") (.fact "contain a brief statement of the reasons for the denial")), .review, 52100⟩,
  -- A copy of each variance shall be available to the public at all reasonable hours in the office of the city or town clerk or the office of the Board of Health while it is in effect.
  ⟨.duty, "A copy of each variance", .yes, .no, "be available to the public at all reasonable hours in the office of the city or town clerk or the office of the Board of Health while it is in effect", [], (.fact "be available to the public at all reasonable hours in the office of the city or town clerk or the office of the Board of Health while it is in effect"), .review, 52101⟩,
  -- Notice of the grant of each variance shall be filed with the Department.
  ⟨.duty, "Notice of the grant of each variance", .yes, .no, "be filed with the Department", [], (.fact "be filed with the Department"), .review, 52102⟩
]
def art3943 : Article := ⟨3943,"105 CMR 430.800",art3943p0⟩

-- 105 CMR 430.830 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3944p0 : Array Rule := #[
  -- In the event any section of 105 CMR 430.000 is found to be invalid or unconstitutional, the remaining sections shall not be affected.
  ⟨.ban, "In the event any section of 105 CMR 430.000 is found to be invalid or unconstitutional, the remaining sections", .yes, .no, "be affected", [], (.fact "be affected"), .review, 52103⟩,
  -- REGULATORY AUTHORITY 105 CMR 430.000: M.G.L. c. 111, §§ 3 and 127A.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 105 CMR 430.000: M.G.L. c. 111, §§ 3 and 127A.", [], (.fact "REGULATORY AUTHORITY 105 CMR 430.000: M.G.L. c. 111, §§ 3 and 127A."), .nonoperative, 52104⟩
]
def art3944 : Article := ⟨3944,"105 CMR 430.830",art3944p0⟩

-- 105 CMR 432.001 https://www.mass.gov/regulations/105-CMR-43200-minimum-requirements-for-personal-flotation-devices-for-minor-children-at-municipal-and-recreational-programs-and-camps
def art3945p0 : Array Rule := #[
  -- The purpose of 105 CMR 432.000 is to set forth minimum requirements for municipal and recreational programs and camps to have a system in place to have Coast Guard approved personal flotation devices (PFDs) available to minor children who are in a swimming or diving area, excluding swimming pools, wading pools, and other artificial bodies of water, and who are classified as non-swimmers or at-risk swimmers, in accordance with M.G.L. c. 111, § 127A½.
  ⟨.purpose, "The", .yes, .no, "105 CMR 432.000 is to set forth minimum requirements for municipal and recreational programs and camps to have a system in place to have Coast Guard approved personal flotation devices (PFDs) available to minor children who are in a swimming or diving area, excluding swimming pools, wading pools, and other artificial bodies of water, and who are classified as non-swimmers or at-risk swimmers, in accordance with M.G.L. c. 111, § 127A½", [], (.fact "105 CMR 432.000 is to set forth minimum requirements for municipal and recreational programs and camps to have a system in place to have Coast Guard approved personal flotation devices (PFDs) available to minor children who are in a swimming or diving area, excluding swimming pools, wading pools, and other artificial bodies of water, and who are classified as non-swimmers or at-risk swimmers, in accordance with M.G.L. c. 111, § 127A½"), .review, 52105⟩
]
def art3945 : Article := ⟨3945,"105 CMR 432.001",art3945p0⟩

-- 105 CMR 432.002 https://www.mass.gov/regulations/105-CMR-43200-minimum-requirements-for-personal-flotation-devices-for-minor-children-at-municipal-and-recreational-programs-and-camps
def art3946p0 : Array Rule := #[
  -- 105 CMR 432.000 shall apply to all municipal and recreational programs and camps, including recreational camps for children pursuant to 105 CMR 430.000: Minimum Standards for Recreational Camps for Children (State Sanitary Code: Chapter IV), and public or private school programs that operate outside of the school year, that will have activities at swimming or diving areas, excluding swimming pools, wading pools and other artificial bodies of water.
  ⟨.construction, "105 CMR 432.000", .yes, .no, "apply to all municipal and recreational programs and camps, including recreational camps for children pursuant to 105 CMR 430.000: Minimum Standards for Recreational Camps for Children (State Sanitary Code: Chapter IV), and public or private school programs that operate outside of the school year, that will have activities at swimming or diving areas, excluding swimming pools, wading pools and other artificial bodies of water", [], (.fact "apply to all municipal and recreational programs and camps, including recreational camps for children pursuant to 105 CMR 430.000: Minimum Standards for Recreational Camps for Children (State Sanitary Code: Chapter IV), and public or private school programs that operate outside of the school year, that will have activities at swimming or diving areas, excluding swimming pools, wading pools and other artificial bodies of water"), .review, 52106⟩
]
def art3946 : Article := ⟨3946,"105 CMR 432.002",art3946p0⟩

-- 105 CMR 432.010 https://www.mass.gov/regulations/105-CMR-43200-minimum-requirements-for-personal-flotation-devices-for-minor-children-at-municipal-and-recreational-programs-and-camps
def art3947p0 : Array Rule := #[
  -- Artificial Bodies of Water. Areas created by human intervention to retain water filled from a potable water supply for purposes of providing swimming, or swimming areas that operate similar to swimming pools.
  ⟨.statement, "", .yes, .no, "Artificial Bodies of Water. Areas created by human intervention to retain water filled from a potable water supply for purposes of providing swimming, or swimming areas that operate similar to swimming pools.", [], (.fact "Artificial Bodies of Water. Areas created by human intervention to retain water filled from a potable water supply for purposes of providing swimming, or swimming areas that operate similar to swimming pools."), .nonoperative, 52107⟩,
  -- At-risk Swimmers. Program or camp participants who are minors that may or may not have passed a Red Cross Level 3 or YMCA Minnow swim proficiency test, or other equivalent classification as approved by the Department, but have been determined to have a physical, psychological, medical or cognitive disability that could have a negative impact on their swimming ability.
  ⟨.permission, "At-risk Swimmers. Program or camp participants", (.fact "who are minors that"), .no, "or may not have passed a Red Cross Level 3 or YMCA Minnow swim proficiency test, or other equivalent classification as approved by the Department, but have been determined to have a physical, psychological, medical or cognitive disability that could have a negative impact on their swimming ability", [], (.fact "or may not have passed a Red Cross Level 3 or YMCA Minnow swim proficiency test, or other equivalent classification as approved by the Department, but have been determined to have a physical, psychological, medical or cognitive disability that could have a negative impact on their swimming ability"), .review, 52108⟩,
  -- Bathing Beach. The land where access to the bathing water is provided pursuant to 105 CMR 445.000: Minimum Standards for Bathing Beaches (State Sanitary Code, Chapter VII).
  ⟨.definition, "Bathing Beach", (.fact "where access to the bathing water is provided pursuant to 105 CMR 445.000: Minimum Standards for Bathing Beaches (State Sanitary Code, Chapter VII)"), .no, "The land", [], (.fact "The land"), .review, 52109⟩,
  -- For purposes of 105 CMR 432.000, Bathing Beaches shall not include swimming pools, wading pools and other artificial bodies of water.
  ⟨.ban, "For purposes of 105 CMR 432.000, Bathing Beaches", .yes, .no, "include swimming pools, wading pools and other artificial bodies of water", [], (.fact "include swimming pools, wading pools and other artificial bodies of water"), .review, 52110⟩,
  -- Bathing Water. Fresh or salt water adjacent to any bathing beach at the location where it is used for bathing and swimming purposes.
  ⟨.statement, "", .yes, .no, "Bathing Water. Fresh or salt water adjacent to any bathing beach at the location where it is used for bathing and swimming purposes.", [], (.fact "Bathing Water. Fresh or salt water adjacent to any bathing beach at the location where it is used for bathing and swimming purposes."), .nonoperative, 52111⟩,
  -- Board of Health. The appropriate and legally designated health authority of the city, town, or other legally constituted governmental unit within the Commonwealth having the usual powers and duties of the Board of Health of a city or town or its authorized agent or representative.
  ⟨.definition, "Board of Health", .yes, .no, "The appropriate and legally designated health authority of the city, town, or other legally constituted governmental unit within the Commonwealth having the usual powers and duties of the Board of Health of a city or town or its authorized agent or representative", [], (.fact "The appropriate and legally designated health authority of the city, town, or other legally constituted governmental unit within the Commonwealth having the usual powers and duties of the Board of Health of a city or town or its authorized agent or representative"), .review, 52112⟩,
  -- Certified Swim Instructor (CSI). An individual, employed or contracted by a municipal and recreational program or camp, who holds a current certificate from a nationally-recognized swim instructor program such as the American Red Cross Water Safety Instructor (WSI), YMCA AQ711B - Lifeguard - 2011, or an equivalent certificate, as determined by the Department.
  ⟨.definition, "Certified Swim Instructor (CSI)", .yes, .no, "An individual, employed or contracted by a municipal and recreational program or camp, who holds a current certificate from a nationally-recognized swim instructor program such as the American Red Cross Water Safety Instructor (WSI), YMCA AQ711B - Lifeguard - 2011, or an equivalent certificate, as determined by the Department", [], (.fact "An individual, employed or contracted by a municipal and recreational program or camp, who holds a current certificate from a nationally-recognized swim instructor program such as the American Red Cross Water Safety Instructor (WSI), YMCA AQ711B - Lifeguard - 2011, or an equivalent certificate, as determined by the Department"), .review, 52113⟩,
  -- (MA REG. # 1338, Dated 5-5-17) Department.
  ⟨.statement, "", .yes, .no, "(MA REG. # 1338, Dated 5-5-17) Department.", [], (.fact "(MA REG. # 1338, Dated 5-5-17) Department."), .nonoperative, 52114⟩,
  -- Massachusetts Department of Public Health.
  ⟨.statement, "", .yes, .no, "Massachusetts Department of Public Health.", [], (.fact "Massachusetts Department of Public Health."), .nonoperative, 52115⟩,
  -- Minor. Any child younger than 18 years old including all participants, staff or volunteers at municipal and recreational programs or camps.
  ⟨.definition, "Minor", .yes, .no, "Any child younger than 18 years old including all participants, staff or volunteers at municipal and recreational programs or camps", [], (.fact "Any child younger than 18 years old including all participants, staff or volunteers at municipal and recreational programs or camps"), .review, 52116⟩,
  -- Municipal and Recreational Programs and Camps and Municipal or Recreational Program or Camp.
  ⟨.statement, "", .yes, .no, "Municipal and Recreational Programs and Camps and Municipal or Recreational Program or Camp.", [], (.fact "Municipal and Recreational Programs and Camps and Municipal or Recreational Program or Camp."), .nonoperative, 52117⟩,
  -- Private, non-profit or municipally authorized or operated programs, clinics or camps, including licensed Recreational Camps for Children, as defined by 105 CMR 430.000: Minimum Standards for Recreational Camps for Children (State Sanitary Code: Chapter IV), and public or private school programs that operate outside of the 180 day school year defined by each school district, that use public, semi-public or private bathing beaches for bathing or swimming activities.
  ⟨.statement, "", .yes, .no, "Private, non-profit or municipally authorized or operated programs, clinics or camps, including licensed Recreational Camps for Children, as defined by 105 CMR 430.000: Minimum Standards for Recreational Camps for Children (State Sanitary Code: Chapter IV), and public or private school programs that operate outside of the 180 day school year defined by each school district, that use public, semi-public or private bathing beaches for bathing or swimming activities.", [], (.fact "Private, non-profit or municipally authorized or operated programs, clinics or camps, including licensed Recreational Camps for Children, as defined by 105 CMR 430.000: Minimum Standards for Recreational Camps for Children (State Sanitary Code: Chapter IV), and public or private school programs that operate outside of the 180 day school year defined by each school district, that use public, semi-public or private bathing beaches for bathing or swimming activities."), .nonoperative, 52118⟩,
  -- Non-swimmers. Program or camp participants who are minors that have not yet passed a Red Cross Level 3 or YMCA Minnow swim proficiency test, or other equivalent classification as approved by the Department.
  ⟨.statement, "", .yes, .no, "Non-swimmers. Program or camp participants who are minors that have not yet passed a Red Cross Level 3 or YMCA Minnow swim proficiency test, or other equivalent classification as approved by the Department.", [], (.fact "Non-swimmers. Program or camp participants who are minors that have not yet passed a Red Cross Level 3 or YMCA Minnow swim proficiency test, or other equivalent classification as approved by the Department."), .nonoperative, 52119⟩,
  -- Operator. The owner, director or official who has care, charge or control of the municipal or recreational program or camp.
  ⟨.definition, "Operator", .yes, .no, "The owner, director or official who has care, charge or control of the municipal or recreational program or camp", [], (.fact "The owner, director or official who has care, charge or control of the municipal or recreational program or camp"), .review, 52120⟩,
  -- PFD. A personal flotation device (or life jacket), excluding any inflatable model, which is an approved USCG Type I, Type II or Type III, or a comparable designation approved by the USCG and marked clearly with the USCG approval number.
  ⟨.definition, "PFD", .yes, .no, "A personal flotation device (or life jacket), excluding any inflatable model, which is an approved USCG Type I, Type II or Type III, or a comparable designation approved by the USCG and marked clearly with the USCG approval number", [], (.fact "A personal flotation device (or life jacket), excluding any inflatable model, which is an approved USCG Type I, Type II or Type III, or a comparable designation approved by the USCG and marked clearly with the USCG approval number"), .review, 52121⟩,
  -- School Year. The 180 days designated for educational instruction in the academic calendar for each school district in accordance with 603 CMR 27.03: School Year Requirements.
  ⟨.definition, "School Year", .yes, .no, "The 180 days designated for educational instruction in the academic calendar for each school district in accordance with 603 CMR 27.03: School Year Requirements", [], (.fact "The 180 days designated for educational instruction in the academic calendar for each school district in accordance with 603 CMR 27.03: School Year Requirements"), .review, 52122⟩,
  -- For purposes of compliance with 105 CMR 432.000, School Year for a private school shall be the same time period as the school year of the school district in which it is located.
  ⟨.construction, "For purposes of compliance with 105 CMR 432.000, School Year for a private school", .yes, .no, "be the same time period as the school year of the school district in which it is located", [], (.fact "be the same time period as the school year of the school district in which it is located"), .review, 52123⟩,
  -- Serviceable Condition. A PFD without rips, tears, holes, visible mold or mildew odor, signs of waterlogging, damaged seams, straps or hardware, or any shrinkage or leaks in the buoyant material, which should not be broken or brittle and should spring back when compressed.
  ⟨.definition, "Serviceable Condition", (.fact "when compressed"), .no, "A PFD without rips, tears, holes, visible mold or mildew odor, signs of waterlogging, damaged seams, straps or hardware, or any shrinkage or leaks in the buoyant material, which should not be broken or brittle and should spring back", [], (.fact "A PFD without rips, tears, holes, visible mold or mildew odor, signs of waterlogging, damaged seams, straps or hardware, or any shrinkage or leaks in the buoyant material, which should not be broken or brittle and should spring back"), .review, 52124⟩,
  -- Swim Assessor. An individual, 16 years of age or older, employed by a municipal and recreational program or camp, who:
  ⟨.definition, "Swim Assessor", .yes, .no, "An individual, 16 years of age or older, employed by a municipal and recreational program or camp, who", [], (.fact "An individual, 16 years of age or older, employed by a municipal and recreational program or camp, who"), .review, 52125⟩,
  -- (1) holds a current Red Cross Lifeguard Training Certificate, or Royal Bronze Medallion, or Boy Scouts of America Lifeguard Certificate or National YMCA Lifeguard Certificate or an equivalent certification, as determined by the Department;
  ⟨.statement, "", .yes, .no, "(1) holds a current Red Cross Lifeguard Training Certificate, or Royal Bronze Medallion, or Boy Scouts of America Lifeguard Certificate or National YMCA Lifeguard Certificate or an equivalent certification, as determined by the Department;", [], (.fact "(1) holds a current Red Cross Lifeguard Training Certificate, or Royal Bronze Medallion, or Boy Scouts of America Lifeguard Certificate or National YMCA Lifeguard Certificate or an equivalent certification, as determined by the Department;"), .nonoperative, 52126⟩,
  -- (2) holds a current American Red Cross CPR Certificate for the Professional Rescuer or American Heart Association CPR Certificate for the Health Care Provider, or National Safety Council CPR Training, or an equivalent certification, as determined by the Department;
  ⟨.statement, "", .yes, .no, "(2) holds a current American Red Cross CPR Certificate for the Professional Rescuer or American Heart Association CPR Certificate for the Health Care Provider, or National Safety Council CPR Training, or an equivalent certification, as determined by the Department;", [], (.fact "(2) holds a current American Red Cross CPR Certificate for the Professional Rescuer or American Heart Association CPR Certificate for the Health Care Provider, or National Safety Council CPR Training, or an equivalent certification, as determined by the Department;"), .nonoperative, 52127⟩,
  -- (3) holds a Red Cross Standard First Aid Certificate, or a Red Cross Community First Aid and Safety Certificate (which certification may be evidenced by a notation on the back of any Red Cross Lifeguard Training Certificate), or National Safety Council First Aid Training, Level 2, or an equivalent certification, as determined by the Department;
  ⟨.permission, "holds a Red Cross Standard First Aid Certificate, or a Red Cross Community First Aid and Safety Certificate (", (.fact "which certification"), .no, "be evidenced by a notation on the back of any Red Cross Lifeguard Training Certificate), or National Safety Council First Aid Training, Level 2, or an equivalent certification, as determined by the Department", [], (.fact "be evidenced by a notation on the back of any Red Cross Lifeguard Training Certificate), or National Safety Council First Aid Training, Level 2, or an equivalent certification, as determined by the Department"), .review, 52128⟩,
  -- (4) has, at a minimum, observed one and participated in one annual swim test training conducted by a Certified Swim Instructor.
  ⟨.statement, "", .yes, .no, "(4) has, at a minimum, observed one and participated in one annual swim test training conducted by a Certified Swim Instructor.", [], (.fact "(4) has, at a minimum, observed one and participated in one annual swim test training conducted by a Certified Swim Instructor."), .nonoperative, 52129⟩,
  -- Swim Test. A swimming ability determination conducted at a minimum once per summer for every minor at each program or camp by a certified swim instructor or a swim assessor.
  ⟨.definition, "Swim Test", .yes, .no, "A swimming ability determination conducted at a minimum once per summer for every minor at each program or camp by a certified swim instructor or a swim assessor", [], (.fact "A swimming ability determination conducted at a minimum once per summer for every minor at each program or camp by a certified swim instructor or a swim assessor"), .review, 52130⟩
]
def art3947p1 : Array Rule := #[
  -- USCG. United States Coast Guard. YMCA.
  ⟨.statement, "", .yes, .no, "USCG. United States Coast Guard. YMCA.", [], (.fact "USCG. United States Coast Guard. YMCA."), .nonoperative, 52131⟩,
  -- National Council of Young Men’s Christian Associations of the United States of America, d/b/a YMCA of the USA.
  ⟨.statement, "", .yes, .no, "National Council of Young Men’s Christian Associations of the United States of America, d/b/a YMCA of the USA.", [], (.fact "National Council of Young Men’s Christian Associations of the United States of America, d/b/a YMCA of the USA."), .nonoperative, 52132⟩
]
def art3947 : Article := ⟨3947,"105 CMR 432.010",(art3947p0 ++ art3947p1)⟩

-- 105 CMR 432.020 https://www.mass.gov/regulations/105-CMR-43200-minimum-requirements-for-personal-flotation-devices-for-minor-children-at-municipal-and-recreational-programs-and-camps
def art3948p0 : Array Rule := #[
  -- (A) 105 CMR 432.000 shall apply to all municipal and recreational programs and camps, as defined in 105 CMR 432.010, including Recreational Camps for Children licensed pursuant to 105 CMR 430.000: Minimum Standards for Recreational Camps for Children (State Sanitary Code: Chapter IV), using any public, semi-public or private bathing beaches for bathing or swimming activities.
  ⟨.construction, "105 CMR 432.000", .yes, .no, "apply to all municipal and recreational programs and camps, as defined in 105 CMR 432.010, including Recreational Camps for Children licensed pursuant to 105 CMR 430.000: Minimum Standards for Recreational Camps for Children (State Sanitary Code: Chapter IV), using any public, semi-public or private bathing beaches for bathing or swimming activities", [], (.fact "apply to all municipal and recreational programs and camps, as defined in 105 CMR 432.010, including Recreational Camps for Children licensed pursuant to 105 CMR 430.000: Minimum Standards for Recreational Camps for Children (State Sanitary Code: Chapter IV), using any public, semi-public or private bathing beaches for bathing or swimming activities"), .review, 52133⟩,
  -- (B) The requirements of 105 CMR 432.000 shall not apply to municipal and recreational programs and camps using swimming pools, wading pools or other artificial bodies of water.
  ⟨.exceptionRule, "The requirements of 105 CMR 432.000", .yes, .no, "to municipal and recreational programs and camps using swimming pools, wading pools or other artificial bodies of water", [], (.fact "to municipal and recreational programs and camps using swimming pools, wading pools or other artificial bodies of water"), .review, 52134⟩,
  -- (C) If compliance with 105 CMR 432.000 would violate local bylaws, ordinances, or regulations governing swimming and bathing at any marine bathing beach implemented to prevent swimmers with a PFD from being pulled away from the beach due to currents, then a municipal or recreational program or camp may not operate at the marine bathing beach unless designated non-swimmers and at-risk swimmers whose parents or guardians require the use of a PFD for their child are not allowed to enter the water and are under constant, direct supervision.
  ⟨.ban, "ordinances, or regulations governing swimming and bathing at any marine bathing beach implemented to prevent swimmers with a PFD from being pulled away from the beach due to currents, then a municipal or recreational program or camp", (.fact "If compliance with 105 CMR 432.000 would violate local bylaws"), (.fact "unless designated non-swimmers and at-risk swimmers whose parents or guardians require the use of a PFD for their child are not allowed to enter the water and are under constant, direct supervision"), "operate at the marine bathing beach", [], (.fact "operate at the marine bathing beach"), .review, 52135⟩
]
def art3948 : Article := ⟨3948,"105 CMR 432.020",art3948p0⟩

-- 105 CMR 432.050 https://www.mass.gov/regulations/105-CMR-43200-minimum-requirements-for-personal-flotation-devices-for-minor-children-at-municipal-and-recreational-programs-and-camps
def art3949p0 : Array Rule := #[
  -- Each operator shall have a system in place that meets the requirements of 105 CMR 432.100 through 432.130 to:
  ⟨.duty, "Each operator", .yes, .no, "have a system in place that meets the requirements of 105 CMR 432.100 through 432.130 to", [], (.fact "have a system in place that meets the requirements of 105 CMR 432.100 through 432.130 to"), .review, 52136⟩,
  -- (A) Determine participant swimming ability;
  ⟨.statement, "", .yes, .no, "(A) Determine participant swimming ability;", [], (.fact "(A) Determine participant swimming ability;"), .nonoperative, 52137⟩,
  -- (B) Identify non-swimmers and at-risk swimmers whenever they are at a swimming or diving area;
  ⟨.statement, "", .yes, .no, "(B) Identify non-swimmers and at-risk swimmers whenever they are at a swimming or diving area;", [], (.fact "(B) Identify non-swimmers and at-risk swimmers whenever they are at a swimming or diving area;"), .nonoperative, 52138⟩,
  -- (C) Confine all participants to dedicated swimming areas consistent with their swimming abilities;
  ⟨.statement, "", .yes, .no, "(C) Confine all participants to dedicated swimming areas consistent with their swimming abilities;", [], (.fact "(C) Confine all participants to dedicated swimming areas consistent with their swimming abilities;"), .nonoperative, 52139⟩,
  -- and (D) Ensure that a PFD is made available to each non-swimmer and at-risk swimmer during all swimming sessions.
  ⟨.statement, "", .yes, .no, "and (D) Ensure that a PFD is made available to each non-swimmer and at-risk swimmer during all swimming sessions.", [], (.fact "and (D) Ensure that a PFD is made available to each non-swimmer and at-risk swimmer during all swimming sessions."), .nonoperative, 52140⟩
]
def art3949 : Article := ⟨3949,"105 CMR 432.050",art3949p0⟩

-- 105 CMR 432.100 https://www.mass.gov/regulations/105-CMR-43200-minimum-requirements-for-personal-flotation-devices-for-minor-children-at-municipal-and-recreational-programs-and-camps
def art3950p0 : Array Rule := #[
  -- (A) Every operator shall ensure that a swim test is conducted at a minimum once per summer for every minor at each program or camp to determine each minor's swimming ability at or before the first swimming session in order to identify and classify non-swimmers and at-risk swimmers.
  ⟨.duty, "Every operator", .yes, .no, "ensure that a swim test is conducted at a minimum once per summer for every minor at each program or camp to determine each minor's swimming ability at or before the first swimming session in order to identify and classify non-swimmers and at-risk swimmers", [], (.fact "ensure that a swim test is conducted at a minimum once per summer for every minor at each program or camp to determine each minor's swimming ability at or before the first swimming session in order to identify and classify non-swimmers and at-risk swimmers"), .review, 52141⟩,
  -- Designated non-swimmers and at-risk swimmers may be re-tested and re-classified at any time.
  ⟨.permission, "Designated non-swimmers and at-risk swimmers", .yes, .no, "be re-tested and re-classified at any time", [], (.fact "be re-tested and re-classified at any time"), .review, 52142⟩,
  -- (B) The swim test shall be conducted by a Certified Swim Instructor or Swim Assessor.
  ⟨.duty, "The swim test", .yes, .no, "be conducted by a Certified Swim Instructor or Swim Assessor", [], (.fact "be conducted by a Certified Swim Instructor or Swim Assessor"), .review, 52143⟩,
  -- (C) All program or camp participants, as well as staff and volunteers who are minors, shall be swim tested regardless of any prior year's swim test results, designations or certifications.
  ⟨.duty, "All program or camp participants, as well as staff and volunteers", (.fact "who are minors"), .no, "be swim tested regardless of any prior year's swim test results, designations or certifications", [], (.fact "be swim tested regardless of any prior year's swim test results, designations or certifications"), .review, 52144⟩,
  -- (D) Swim tests shall be conducted at the marine or freshwater beach venue where swimming will occur whenever possible.
  ⟨.duty, "Swim tests", (.fact "where swimming will occur whenever possible"), .no, "be conducted at the marine or freshwater beach venue", [], (.fact "be conducted at the marine or freshwater beach venue"), .review, 52145⟩,
  -- Swim tests may be conducted in a permitted swimming pool if the camp or program operator provides lifeguards at the marine or freshwater beach venue at a ratio of one dedicated lifeguard for each 25 participants swimming in the water.
  ⟨.permission, "Swim tests", (.fact "if the camp or program operator provides lifeguards at the marine or freshwater beach venue at a ratio of one dedicated lifeguard for each 25 participants swimming in the water"), .no, "be conducted in a permitted swimming pool", [], (.fact "be conducted in a permitted swimming pool"), .review, 52146⟩,
  -- However, if lifeguards are not provided at the fresh or marine beach venue, then swim tests shall be conducted either at the fresh or marine beach venue or a comparable location.
  ⟨.duty, "However, then swim tests", (.fact "if lifeguards are not provided at the fresh or marine beach venue"), .no, "be conducted either at the fresh or marine beach venue or a comparable location", [], (.fact "be conducted either at the fresh or marine beach venue or a comparable location"), .review, 52147⟩,
  -- (E) Swim tests shall be conducted under close supervision and without the use of a PFD.
  ⟨.duty, "Swim tests", .yes, .no, "be conducted under close supervision and without the use of a PFD", [], (.fact "be conducted under close supervision and without the use of a PFD"), .review, 52148⟩,
  -- (F) Swim test results for each child shall be documented in accordance with guidelines issued by the Department.
  ⟨.duty, "Swim test results for each child", .yes, .no, "be documented in accordance with guidelines issued by the Department", [], (.fact "be documented in accordance with guidelines issued by the Department"), .review, 52149⟩,
  -- Such swim test results must be readily accessible to staff and maintained in accordance with 105 CMR 432.400(B)(2).
  ⟨.duty, "Such swim test results", .yes, .no, "be readily accessible to staff and maintained in accordance with 105 CMR 432.400(B)(2)", [], (.fact "be readily accessible to staff and maintained in accordance with 105 CMR 432.400(B)(2)"), .review, 52150⟩
]
def art3950 : Article := ⟨3950,"105 CMR 432.100",art3950p0⟩

-- 105 CMR 432.110 https://www.mass.gov/regulations/105-CMR-43200-minimum-requirements-for-personal-flotation-devices-for-minor-children-at-municipal-and-recreational-programs-and-camps
def art3951p0 : Array Rule := #[
  -- Every operator shall ensure that minors determined to be non-swimmers or at-risk swimmers are confined to swimming areas consistent with the limits of each individual's swimming skills or to swimming areas requiring lesser skills than those for which they have been classified.
  ⟨.duty, "Every operator", .yes, .no, "ensure that minors determined to be non-swimmers or at-risk swimmers are confined to swimming areas consistent with the limits of each individual's swimming skills or to swimming areas requiring lesser skills than those for which they have been classified", [], (.fact "ensure that minors determined to be non-swimmers or at-risk swimmers are confined to swimming areas consistent with the limits of each individual's swimming skills or to swimming areas requiring lesser skills than those for which they have been classified"), .review, 52151⟩
]
def art3951 : Article := ⟨3951,"105 CMR 432.110",art3951p0⟩

-- 105 CMR 432.120 https://www.mass.gov/regulations/105-CMR-43200-minimum-requirements-for-personal-flotation-devices-for-minor-children-at-municipal-and-recreational-programs-and-camps
def art3952p0 : Array Rule := #[
  -- (A) Every operator shall ensure that PFDs are made available, in accordance with guidelines issued by the Department, for non-swimmers and at-risk swimmers who will be entering the water for swimming or bathing or entering a diving area for purposes other than diving, excluding such activities at swimming pools, wading pools or other artificial bodies of water.
  ⟨.duty, "Every operator", .yes, (.fact "other than diving, excluding such activities at swimming pools, wading pools or other artificial bodies of water"), "ensure that PFDs are made available, in accordance with guidelines issued by the Department, for non-swimmers and at-risk swimmers who will be entering the water for swimming or bathing or entering a diving area for purposes", [], (.fact "ensure that PFDs are made available, in accordance with guidelines issued by the Department, for non-swimmers and at-risk swimmers who will be entering the water for swimming or bathing or entering a diving area for purposes"), .review, 52152⟩,
  -- (B) Any PFDs made available by the program or camp, or by agreement with a bathing beach operator, shall be in serviceable condition and the proper size for the intended wearer (based on body weight and chest size) in accordance with guidelines issued by the Department and USCG.
  ⟨.duty, "Any PFDs made available by the program or camp, or by agreement with a bathing beach operator", .yes, .no, "be in serviceable condition and the proper size for the intended wearer (based on body weight and chest size) in accordance with guidelines issued by the Department and USCG", [], (.fact "be in serviceable condition and the proper size for the intended wearer (based on body weight and chest size) in accordance with guidelines issued by the Department and USCG"), .review, 52153⟩,
  -- (C) Operators shall ensure that PFDs are properly sized and assessed for a proper fit on each minor that is a non-swimmer or at-risk swimmer prior to each swimming activity, in accordance with guidelines issued by the Department.
  ⟨.duty, "Operators", .yes, .no, "ensure that PFDs are properly sized and assessed for a proper fit on each minor that is a non-swimmer or at-risk swimmer prior to each swimming activity, in accordance with guidelines issued by the Department", [], (.fact "ensure that PFDs are properly sized and assessed for a proper fit on each minor that is a non-swimmer or at-risk swimmer prior to each swimming activity, in accordance with guidelines issued by the Department"), .review, 52154⟩,
  -- (D) An adequate number and range of sizes of PFDs in a serviceable condition shall be available and accessible for staff to distribute to participants who are present in a swimming or diving area and who are determined to be non-swimmers or at-risk swimmers.
  ⟨.duty, "An adequate number and range of sizes of PFDs in a serviceable condition", .yes, .no, "be available and accessible for staff to distribute to participants who are present in a swimming or diving area and who are determined to be non-swimmers or at-risk swimmers", [], (.fact "be available and accessible for staff to distribute to participants who are present in a swimming or diving area and who are determined to be non-swimmers or at-risk swimmers"), .review, 52155⟩,
  -- (E) PFDs may also be made available through a contractual agreement between an off-site bathing beach operator and a municipal or recreational program or camp.
  ⟨.permission, "PFDs", .yes, .no, "also be made available through a contractual agreement between an off-site bathing beach operator and a municipal or recreational program or camp", [], (.fact "also be made available through a contractual agreement between an off-site bathing beach operator and a municipal or recreational program or camp"), .review, 52156⟩
]
def art3952 : Article := ⟨3952,"105 CMR 432.120",art3952p0⟩

-- 105 CMR 432.130 https://www.mass.gov/regulations/105-CMR-43200-minimum-requirements-for-personal-flotation-devices-for-minor-children-at-municipal-and-recreational-programs-and-camps
def art3953p0 : Array Rule := #[
  -- (A) In accordance with M.G.L. c. 111, § 127A½, an operator shall not refuse, decline, or otherwise prohibit a parent, guardian or person with custody of a minor to provide a PFD to a municipal or recreational program or camp for the minor's use, for the duration of the minor's attendance at the program or camp.
  ⟨.ban, "In accordance with M.G.L. c. 111, § 127A½, an operator", .yes, .no, "refuse, decline, or otherwise prohibit a parent, guardian or person with custody of a minor to provide a PFD to a municipal or recreational program or camp for the minor's use, for the duration of the minor's attendance at the program or camp", [], (.fact "refuse, decline, or otherwise prohibit a parent, guardian or person with custody of a minor to provide a PFD to a municipal or recreational program or camp for the minor's use, for the duration of the minor's attendance at the program or camp"), .review, 52157⟩,
  -- (B) At no time shall the child be allowed to enter bathing water without wearing this specifically identified PFD except during closely supervised swim tests, swimming or diving lessons, and beach waterfront activities.
  ⟨.duty, "At no time", .yes, (.fact "except during closely supervised swim tests, swimming or diving lessons, and beach waterfront activities"), "the child be allowed to enter bathing water without wearing this specifically identified PFD", [], (.fact "the child be allowed to enter bathing water without wearing this specifically identified PFD"), .review, 52158⟩,
  -- (C) The operator shall ensure that the PFD designated for a particular child is clearly and permanently marked with the child's first and last name and a parent's or legal guardian's emergency contact information (name and telephone number).
  ⟨.duty, "The operator", .yes, .no, "ensure that the PFD designated for a particular child is clearly and permanently marked with the child's first and last name and a parent's or legal guardian's emergency contact information (name and telephone number)", [], (.fact "ensure that the PFD designated for a particular child is clearly and permanently marked with the child's first and last name and a parent's or legal guardian's emergency contact information (name and telephone number)"), .review, 52159⟩,
  -- (D) The operator shall ensure that the PFD provided by a parent or legal guardian is properly sized and fitted for the child, in accordance with guidelines issued by the Department, prior to minor's first bathing or swimming activity.
  ⟨.duty, "The operator", .yes, .no, "ensure that the PFD provided by a parent or legal guardian is properly sized and fitted for the child, in accordance with guidelines issued by the Department, prior to minor's first bathing or swimming activity", [], (.fact "ensure that the PFD provided by a parent or legal guardian is properly sized and fitted for the child, in accordance with guidelines issued by the Department, prior to minor's first bathing or swimming activity"), .review, 52160⟩,
  -- (E) If, at any time, the PFD provided by a parent or guardian is determined to not be properly fitting, or is damaged or otherwise not in serviceable condition, the municipal or recreational program or camp shall immediately notify the parent or legal guardian who provided the PFD.
  ⟨.duty, "at any time, the PFD provided by a parent or guardian is determined to not be properly fitting, or is damaged or otherwise not in serviceable condition, the municipal or recreational program or camp", (.fact "If"), .no, "immediately notify the parent or legal guardian who provided the PFD", [], (.fact "immediately notify the parent or legal guardian who provided the PFD"), .review, 52161⟩,
  -- In such case, the minor shall not be allowed to participate in any swimming/bathing activity pending verbal permission from the parent/legal guardian for the minor to be properly fit tested for a PFD provided by the municipal or recreational program or camp.
  ⟨.ban, "In such case, the minor", .yes, .no, "be allowed to participate in any swimming/bathing activity pending verbal permission from the parent/legal guardian for the minor to be properly fit tested for a PFD provided by the municipal or recreational program or camp", [], (.fact "be allowed to participate in any swimming/bathing activity pending verbal permission from the parent/legal guardian for the minor to be properly fit tested for a PFD provided by the municipal or recreational program or camp"), .review, 52162⟩,
  -- Any verbal permission shall be subsequently documented in writing within 24 hours, and, at a minimum, provide the date, time and name of the parent/guardian who provided permission.
  ⟨.duty, "Any verbal permission", .yes, .no, "be subsequently documented in writing within 24 hours, and, at a minimum, provide the date, time and name of the parent/guardian who provided permission", [⟨"within 24 hours",.le,24,1,"hour"⟩], (.fact "be subsequently documented in writing within 24 hours, and, at a minimum, provide the date, time and name of the parent/guardian who provided permission"), .review, 52163⟩
]
def art3953 : Article := ⟨3953,"105 CMR 432.130",art3953p0⟩

-- 105 CMR 432.400 https://www.mass.gov/regulations/105-CMR-43200-minimum-requirements-for-personal-flotation-devices-for-minor-children-at-municipal-and-recreational-programs-and-camps
def art3954p0 : Array Rule := #[
  -- The operator of a municipal or recreational program or camp shall:
  ⟨.duty, "The operator of a municipal or recreational program or camp", .yes, .no, "The operator of a municipal or recreational program or camp shall:", [], (.fact "The operator of a municipal or recreational program or camp shall:"), .review, 52164⟩,
  -- (A) Develop and implement, and make available to parents or guardians upon request, written policies and procedures to ensure compliance with the requirements set forth in 105 CMR 432.000, which shall include, but not be limited to:
  ⟨.inclusion, "Develop and implement, and make available to parents or guardians written policies and procedures to ensure compliance with the requirements set forth in 105 CMR 432.000", (.both (.fact "upon request") (.fact "which")), .no, "but not be limited to", [], (.fact "but not be limited to"), .review, 52165⟩,
  -- (1) an orientation plan for all staff and volunteers describing compliance with statutory and regulatory requirements;
  ⟨.statement, "", .yes, .no, "(1) an orientation plan for all staff and volunteers describing compliance with statutory and regulatory requirements;", [], (.fact "(1) an orientation plan for all staff and volunteers describing compliance with statutory and regulatory requirements;"), .nonoperative, 52166⟩,
  -- (2) a daily check-in routine for reviewing and confirming proper swimming level identification for program or camp participants;
  ⟨.statement, "", .yes, .no, "(2) a daily check-in routine for reviewing and confirming proper swimming level identification for program or camp participants;", [], (.fact "(2) a daily check-in routine for reviewing and confirming proper swimming level identification for program or camp participants;"), .nonoperative, 52167⟩,
  -- (3) a description of all storage facilities used for PFDs during the season and after the season;
  ⟨.statement, "", .yes, .no, "(3) a description of all storage facilities used for PFDs during the season and after the season;", [], (.fact "(3) a description of all storage facilities used for PFDs during the season and after the season;"), .nonoperative, 52168⟩,
  -- (4) a current inventory of PFDs; (5) procedures for distributing PFDs to and collecting PFDs from participants that have their own PFDs;
  ⟨.statement, "", .yes, .no, "(4) a current inventory of PFDs; (5) procedures for distributing PFDs to and collecting PFDs from participants that have their own PFDs;", [], (.fact "(4) a current inventory of PFDs; (5) procedures for distributing PFDs to and collecting PFDs from participants that have their own PFDs;"), .nonoperative, 52169⟩,
  -- (6) training requirements for appropriate staff to ensure that program and camp participants, as well as staff and volunteers that are minors, are provided a proper swim test;
  ⟨.statement, "", .yes, .no, "(6) training requirements for appropriate staff to ensure that program and camp participants, as well as staff and volunteers that are minors, are provided a proper swim test;", [], (.fact "(6) training requirements for appropriate staff to ensure that program and camp participants, as well as staff and volunteers that are minors, are provided a proper swim test;"), .nonoperative, 52170⟩,
  -- (7) training requirements for appropriate staff to ensure that properly-fitting PFDs are made available for applicable program and camp participants, as well as applicable staff and volunteers;
  ⟨.statement, "", .yes, .no, "(7) training requirements for appropriate staff to ensure that properly-fitting PFDs are made available for applicable program and camp participants, as well as applicable staff and volunteers;", [], (.fact "(7) training requirements for appropriate staff to ensure that properly-fitting PFDs are made available for applicable program and camp participants, as well as applicable staff and volunteers;"), .nonoperative, 52171⟩,
  -- (8) a procedure for classifying and identifying non-swimmers and at-risk swimmers or other categorizations of swimming ability during the course of the day and prior to each swimming activity;
  ⟨.statement, "", .yes, .no, "(8) a procedure for classifying and identifying non-swimmers and at-risk swimmers or other categorizations of swimming ability during the course of the day and prior to each swimming activity;", [], (.fact "(8) a procedure for classifying and identifying non-swimmers and at-risk swimmers or other categorizations of swimming ability during the course of the day and prior to each swimming activity;"), .nonoperative, 52172⟩,
  -- (9) a procedure for inspecting the serviceable condition of each PFD at a minimum annually and properly disposing of any that are not determined to be in serviceable condition;
  ⟨.statement, "", .yes, .no, "(9) a procedure for inspecting the serviceable condition of each PFD at a minimum annually and properly disposing of any that are not determined to be in serviceable condition;", [], (.fact "(9) a procedure for inspecting the serviceable condition of each PFD at a minimum annually and properly disposing of any that are not determined to be in serviceable condition;"), .nonoperative, 52173⟩,
  -- (10) a procedure for accepting, handling, testing and monitoring a PFD provided by a parent or legal guardian;
  ⟨.statement, "", .yes, .no, "(10) a procedure for accepting, handling, testing and monitoring a PFD provided by a parent or legal guardian;", [], (.fact "(10) a procedure for accepting, handling, testing and monitoring a PFD provided by a parent or legal guardian;"), .nonoperative, 52174⟩,
  -- and (11) a procedure to contact a parent or legal guardian that provides their child a PFD that does not fit properly or is not in serviceable condition.
  ⟨.statement, "", .yes, .no, "and (11) a procedure to contact a parent or legal guardian that provides their child a PFD that does not fit properly or is not in serviceable condition.", [], (.fact "and (11) a procedure to contact a parent or legal guardian that provides their child a PFD that does not fit properly or is not in serviceable condition."), .nonoperative, 52175⟩,
  -- (B) Maintain, at a minimum, for the last three years:
  ⟨.statement, "", .yes, .no, "(B) Maintain, at a minimum, for the last three years:", [], (.fact "(B) Maintain, at a minimum, for the last three years:"), .nonoperative, 52176⟩,
  -- (1) Readily accessible policies, procedures, contracts, and applicable records for a municipal or recreational program or camp, including all documents required to be developed under 105 CMR 432.400(A);
  ⟨.statement, "", .yes, .no, "(1) Readily accessible policies, procedures, contracts, and applicable records for a municipal or recreational program or camp, including all documents required to be developed under 105 CMR 432.400(A);", [], (.fact "(1) Readily accessible policies, procedures, contracts, and applicable records for a municipal or recreational program or camp, including all documents required to be developed under 105 CMR 432.400(A);"), .nonoperative, 52177⟩,
  -- (2) records of swim tests documenting the swim test date, swimming ability determination, with the name of the certified swim instructor or swim assessor;
  ⟨.statement, "", .yes, .no, "(2) records of swim tests documenting the swim test date, swimming ability determination, with the name of the certified swim instructor or swim assessor;", [], (.fact "(2) records of swim tests documenting the swim test date, swimming ability determination, with the name of the certified swim instructor or swim assessor;"), .nonoperative, 52178⟩,
  -- (3) if required, PFD fit test information for each minor, including PFD type and size, and the name of the individual conducting the fit test;
  ⟨.statement, "", .yes, .no, "(3) if required, PFD fit test information for each minor, including PFD type and size, and the name of the individual conducting the fit test;", [], (.fact "(3) if required, PFD fit test information for each minor, including PFD type and size, and the name of the individual conducting the fit test;"), .nonoperative, 52179⟩,
  -- (4) records showing current certifications for certified swim instructors employed or designated (contracted) by the operator to conduct swim tests;
  ⟨.statement, "", .yes, .no, "(4) records showing current certifications for certified swim instructors employed or designated (contracted) by the operator to conduct swim tests;", [], (.fact "(4) records showing current certifications for certified swim instructors employed or designated (contracted) by the operator to conduct swim tests;"), .nonoperative, 52180⟩,
  -- (5) records showing current training for swim instructors and staff fitting PFDs;
  ⟨.statement, "", .yes, .no, "(5) records showing current training for swim instructors and staff fitting PFDs;", [], (.fact "(5) records showing current training for swim instructors and staff fitting PFDs;"), .nonoperative, 52181⟩,
  -- and (6) records of an annual inventory of equipment required by 105 CMR 432.000, and updates as needed.
  ⟨.statement, "", .yes, .no, "and (6) records of an annual inventory of equipment required by 105 CMR 432.000, and updates as needed.", [], (.fact "and (6) records of an annual inventory of equipment required by 105 CMR 432.000, and updates as needed."), .nonoperative, 52182⟩
]
def art3954 : Article := ⟨3954,"105 CMR 432.400",art3954p0⟩

-- 105 CMR 432.500 https://www.mass.gov/regulations/105-CMR-43200-minimum-requirements-for-personal-flotation-devices-for-minor-children-at-municipal-and-recreational-programs-and-camps
def art3955p0 : Array Rule := #[
  -- (A) Inspection Authority. In order to properly carry out their respective responsibilities under 105 CMR 432.00 and to properly protect the health and well-being of the residents of the Commonwealth, the Boards of Health and the Department are authorized to enter, examine, or survey at any reasonable time such places as they consider necessary to carry out the provisions of 105 CMR 432.000.
  ⟨.permission, "Inspection Authority. In order to properly carry out their respective responsibilities under 105 CMR 432.00 and to properly protect the health and well-being of the residents of the Commonwealth, the Boards of Health and the Department", .yes, .no, "enter, examine, or survey at any reasonable time such places as they consider necessary to carry out the provisions of 105 CMR 432.000", [], (.fact "enter, examine, or survey at any reasonable time such places as they consider necessary to carry out the provisions of 105 CMR 432.000"), .review, 52183⟩,
  -- (B) Notices. If, as a result of any inspection or investigation of a recreational camp, the Board of Health or the Department finds a violation of 105 CMR 432.000, the Board of Health or the Department shall issue a notice that sets forth the nature of the violation and warns that a second such violation may result in legal action.
  ⟨.duty, "Notices. as a result of any inspection or investigation of a recreational camp, the Board of Health or the Department finds a violation of 105 CMR 432.000, the Board of Health or the Department", (.fact "If"), .no, "issue a notice that sets forth the nature of the violation and warns that a second such violation may result in legal action", [], (.fact "issue a notice that sets forth the nature of the violation and warns that a second such violation may result in legal action"), .review, 52184⟩,
  -- However, the Board of Health and the Department shall have the authority to initiate proceedings to enforce 105 CMR 432.000 without prior notice in those circumstances in which the Board of Health or the Department determines that there is an imminent risk to public health or safety.
  ⟨.duty, "However, the Board of Health and the Department", .yes, .no, "have the authority to initiate proceedings to enforce 105 CMR 432.000 without prior notice in those circumstances in which the Board of Health or the Department determines that there is an imminent risk to public health or safety", [], (.fact "have the authority to initiate proceedings to enforce 105 CMR 432.000 without prior notice in those circumstances in which the Board of Health or the Department determines that there is an imminent risk to public health or safety"), .review, 52185⟩,
  -- (C) Enforcement Against Recreational Camps.
  ⟨.statement, "", .yes, .no, "(C) Enforcement Against Recreational Camps.", [], (.fact "(C) Enforcement Against Recreational Camps."), .nonoperative, 52186⟩,
  -- The enforcement of 105 CMR 432.000 against the operator of a recreational camp for children shall be carried out pursuant to the enforcement provisions in 105 CMR 430.000: Minimum Standards for Recreational Camps for Children (State Sanitary Code, Chapter IV).
  ⟨.duty, "The enforcement of 105 CMR 432.000 against the operator of a recreational camp for children", .yes, .no, "be carried out pursuant to the enforcement provisions in 105 CMR 430.000: Minimum Standards for Recreational Camps for Children (State Sanitary Code, Chapter IV)", [], (.fact "be carried out pursuant to the enforcement provisions in 105 CMR 430.000: Minimum Standards for Recreational Camps for Children (State Sanitary Code, Chapter IV)"), .review, 52187⟩,
  -- (D) Compliance by Municipal and Recreational Programs.
  ⟨.statement, "", .yes, .no, "(D) Compliance by Municipal and Recreational Programs.", [], (.fact "(D) Compliance by Municipal and Recreational Programs."), .nonoperative, 52188⟩,
  -- Municipalities shall ensure compliance with 105 CMR 432.000 against the operator of municipal and recreational programs.
  ⟨.duty, "Municipalities", .yes, .no, "ensure compliance with 105 CMR 432.000 against the operator of municipal and recreational programs", [], (.fact "ensure compliance with 105 CMR 432.000 against the operator of municipal and recreational programs"), .review, 52189⟩,
  -- (E) Injunctions. The Department may seek to enjoin violations of 105 CMR 432.000 pursuant to M.G.L. c. 214, § 3(12).
  ⟨.permission, "Injunctions. The Department", .yes, .no, "seek to enjoin violations of 105 CMR 432.000 pursuant to M.G.L. c. 214, § 3(12)", [], (.fact "seek to enjoin violations of 105 CMR 432.000 pursuant to M.G.L. c. 214, § 3(12)"), .review, 52190⟩,
  -- Boards of Health may seek to enjoin such violations in accordance with applicable law, including M.G.L. c. 111, § 127A½.
  ⟨.permission, "Boards of Health", .yes, .no, "seek to enjoin such violations in accordance with applicable law, including M.G.L. c. 111, § 127A½", [], (.fact "seek to enjoin such violations in accordance with applicable law, including M.G.L. c. 111, § 127A½"), .draft, 52191⟩,
  -- (F) Variance. Variances may be granted only as follows:
  ⟨.permission, "Variance. Variances", .yes, .no, "be granted only as follows", [], (.fact "be granted only as follows"), .review, 52192⟩,
  -- (1) The Board of Health may vary the application of any provisions of 105 CMR 432.000 with respect to any particular case when, in its opinion:
  ⟨.permission, "The Board of Health", (.fact "when, in its opinion"), .no, "vary the application of any provisions of 105 CMR 432.000 with respect to any particular case", [], (.fact "vary the application of any provisions of 105 CMR 432.000 with respect to any particular case"), .review, 52193⟩,
  -- (a) the enforcement thereof would do manifest injustice;
  ⟨.statement, "", .yes, .no, "(a) the enforcement thereof would do manifest injustice;", [], (.fact "(a) the enforcement thereof would do manifest injustice;"), .nonoperative, 52194⟩,
  -- (b) the applicant has proved that the same degree of protection required under 105 CMR 432.00 can be achieved without strict application of the particular provision;
  ⟨.statement, "", .yes, .no, "(b) the applicant has proved that the same degree of protection required under 105 CMR 432.00 can be achieved without strict application of the particular provision;", [], (.fact "(b) the applicant has proved that the same degree of protection required under 105 CMR 432.00 can be achieved without strict application of the particular provision;"), .nonoperative, 52195⟩,
  -- and (c) when insurance is utilized, the applicant has provided written confirmation from the insurance carrier confirming the continuation of full coverage(s) if the minimum health and safety provision(s) are varied.
  ⟨.statement, "", .yes, .no, "and (c) when insurance is utilized, the applicant has provided written confirmation from the insurance carrier confirming the continuation of full coverage(s) if the minimum health and safety provision(s) are varied.", [], (.fact "and (c) when insurance is utilized, the applicant has provided written confirmation from the insurance carrier confirming the continuation of full coverage(s) if the minimum health and safety provision(s) are varied."), .nonoperative, 52196⟩,
  -- (2) Every request for a variance shall be made in writing and shall state the specific variance sought and the reasons therefore.
  ⟨.duty, "Every request for a variance", .yes, .no, "be made in writing and shall state the specific variance sought and the reasons therefore", [], (.both (.fact "be made in writing") (.fact "state the specific variance sought and the reasons therefore")), .review, 52197⟩,
  -- (3) Any variance granted by the Board of Health shall be in writing.
  ⟨.duty, "Any variance granted by the Board of Health", .yes, .no, "be in writing", [], (.fact "be in writing"), .review, 52198⟩,
  -- Any denial of a variance shall also be in writing and shall contain a brief statement of the reasons for the denial.
  ⟨.duty, "Any denial of a variance", .yes, .no, "also be in writing and shall contain a brief statement of the reasons for the denial", [], (.both (.fact "also be in writing") (.fact "contain a brief statement of the reasons for the denial")), .review, 52199⟩,
  -- (4) A copy of each variance shall be conspicuously posted for 30 days following its issuance and shall be available to the public at all reasonable hours in the office of the city or town clerk or the office of the Board of Health while it is in effect.
  ⟨.duty, "A copy of each variance", .yes, .no, "be conspicuously posted for 30 days following its issuance and shall be available to the public at all reasonable hours in the office of the city or town clerk or the office of the Board of Health while it is in effect", [], (.both (.fact "be conspicuously posted for 30 days following its issuance") (.fact "be available to the public at all reasonable hours in the office of the city or town clerk or the office of the Board of Health while it is in effect")), .review, 52200⟩,
  -- Notice of the grant of each variance shall be filed with the Department.
  ⟨.duty, "Notice of the grant of each variance", .yes, .no, "be filed with the Department", [], (.fact "be filed with the Department"), .review, 52201⟩,
  -- (5) No action shall be taken under any variance until approved, unless the Board of Health or the Department certifies in writing that an emergency exists.
  ⟨.ban, "action", .yes, (.fact "unless the Board of Health or the Department certifies in writing that an emergency exists"), "be taken under any variance until approved", [], (.fact "be taken under any variance until approved"), .review, 52202⟩
]
def art3955 : Article := ⟨3955,"105 CMR 432.500",art3955p0⟩

-- 105 CMR 432.600 https://www.mass.gov/regulations/105-CMR-43200-minimum-requirements-for-personal-flotation-devices-for-minor-children-at-municipal-and-recreational-programs-and-camps
def art3956p0 : Array Rule := #[
  -- If any section, paragraph, sentence, clause, phrase or word of 105 CMR 432.000 shall be declared invalid for any reason whatsoever, that decision shall not affect any other portion of 105 CMR 432.000, which shall remain in full force and effect;
  ⟨.duty, "paragraph, sentence, clause, phrase or word of 105 CMR 432.000", (.fact "If any section"), .no, "be declared invalid for any reason whatsoever, that decision shall not affect any other portion of 105 CMR 432.000, which shall remain in full force and effect", [], (.fact "be declared invalid for any reason whatsoever, that decision shall not affect any other portion of 105 CMR 432.000, which shall remain in full force and effect"), .review, 52203⟩,
  -- and to this end the provisions of 105 CMR 432.000 are hereby declared severable.
  ⟨.statement, "", .yes, .no, "and to this end the provisions of 105 CMR 432.000 are hereby declared severable.", [], (.fact "and to this end the provisions of 105 CMR 432.000 are hereby declared severable."), .nonoperative, 52204⟩,
  -- REGULATORY AUTHORITY 105 CMR 432.000: M.G.L. c. 111, §§ 3 and 127A½.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 105 CMR 432.000: M.G.L. c. 111, §§ 3 and 127A½.", [], (.fact "REGULATORY AUTHORITY 105 CMR 432.000: M.G.L. c. 111, §§ 3 and 127A½."), .nonoperative, 52205⟩
]
def art3956 : Article := ⟨3956,"105 CMR 432.600",art3956p0⟩

-- 105 CMR 435.01 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3957p0 : Array Rule := #[
  -- Board of Health means the appropriate and legally designated health authority of the city, town, or other legally constituted governmental unit within the Commonwealth having the usual powers and duties of the board of health of a city or a town, or his or its authorized agent or representative.
  ⟨.definition, "Board of Health", .yes, .no, "the appropriate and legally designated health authority of the city, town, or other legally constituted governmental unit within the Commonwealth having the usual powers and duties of the board of health of a city or a town, or his or its authorized agent or representative", [], (.fact "the appropriate and legally designated health authority of the city, town, or other legally constituted governmental unit within the Commonwealth having the usual powers and duties of the board of health of a city or a town, or his or its authorized agent or representative"), .review, 52206⟩,
  -- Communicable Disease means a disease which may be transmitted through the medium of water.
  ⟨.definition, "Communicable Disease", .yes, .no, "a disease which may be transmitted through the medium of water", [], (.fact "a disease which may be transmitted through the medium of water"), .review, 52207⟩,
  -- Department means Department of Public Health.
  ⟨.definition, "Department", .yes, .no, "Department of Public Health", [], (.fact "Department of Public Health"), .draft, 52208⟩,
  -- Operator means any person who (a) alone or jointly or severally with others owns a public or semi-public swimmingpool, wading or special purpose pool regulated by 105 CMR 435.00 or
  ⟨.definition, "Operator", .yes, .no, "any person who (a) alone or jointly or severally with others owns a public or semi-public swimmingpool, wading or special purpose pool regulated by 105 CMR 435.00 or", [], (.fact "any person who (a) alone or jointly or severally with others owns a public or semi-public swimmingpool, wading or special purpose pool regulated by 105 CMR 435.00 or"), .review, 52209⟩,
  -- (b) has care, charge or control of such a pool as agent or lessee of the owner or as an independent contractor.
  ⟨.statement, "", .yes, .no, "(b) has care, charge or control of such a pool as agent or lessee of the owner or as an independent contractor.", [], (.fact "(b) has care, charge or control of such a pool as agent or lessee of the owner or as an independent contractor."), .nonoperative, 52210⟩,
  -- Person means every individual, partnership, corporation, firm, association or group, including a city, town, county, or other governmental unit.
  ⟨.definition, "Person", .yes, .no, "every individual, partnership, corporation, firm, association or group, including a city, town, county, or other governmental unit", [], (.fact "every individual, partnership, corporation, firm, association or group, including a city, town, county, or other governmental unit"), .review, 52211⟩,
  -- Public Pool means every swimming, wading or special purpose pool, admission to which may be gained by the general public with or without the payment of a fee.
  ⟨.definition, "Public Pool", .yes, .no, "every swimming, wading or special purpose pool, admission to which may be gained by the general public with or without the payment of a fee", [], (.fact "every swimming, wading or special purpose pool, admission to which may be gained by the general public with or without the payment of a fee"), .review, 52212⟩,
  -- Residential Pool means a swimming or wadingpoolestablished or maintained by an individual for his own or family's use, or for the use of personal guests of his household.
  ⟨.definition, "Residential Pool", .yes, .no, "a swimming or wadingpoolestablished or maintained by an individual for his own or family's use, or for the use of personal guests of his household", [], (.fact "a swimming or wadingpoolestablished or maintained by an individual for his own or family's use, or for the use of personal guests of his household"), .review, 52213⟩,
  -- Semi-Public Pool means a swimming, wading or special purpose pool on the premises of, or used in connection with a hotel, motel, trailer court, apartment house, condominium, country club, youth club, school, camp, or similar establishment where the primary purpose of the establishment is not the operation of the swimming facilities, and where admission to the use of the pool is included in the fee or consideration paid or given for the primary use of the premises.
  ⟨.definition, "Semi-Public Pool", (.both (.fact "where the primary purpose of the establishment is not the operation of the swimming facilities,") (.fact "where admission to the use of the pool is included in the fee or consideration paid or given for the primary use of the premises")), .no, "a swimming, wading or special purpose pool on the premises of, or used in connection with a hotel, motel, trailer court, apartment house, condominium, country club, youth club, school, camp, or similar establishment", [], (.fact "a swimming, wading or special purpose pool on the premises of, or used in connection with a hotel, motel, trailer court, apartment house, condominium, country club, youth club, school, camp, or similar establishment"), .review, 52214⟩,
  -- Semi-public pool shall also mean a pool constructed and maintained by groups for the purposes of providing bathing facilities for members and guests only.
  ⟨.duty, "Semi-public pool", .yes, .no, "also mean a pool constructed and maintained by groups for the purposes of providing bathing facilities for members and guests only", [], (.fact "also mean a pool constructed and maintained by groups for the purposes of providing bathing facilities for members and guests only"), .review, 52215⟩,
  -- Special Purpose Pool means a unit designed for recreational and therapeutic use which is shallow in depth and not meant for swimming or diving.
  ⟨.definition, "Special Purpose Pool", .yes, .no, "a unit designed for recreational and therapeutic use which is shallow in depth and not meant for swimming or diving", [], (.fact "a unit designed for recreational and therapeutic use which is shallow in depth and not meant for swimming or diving"), .review, 52216⟩,
  -- These pools are not drained, cleaned or refilled for each user.
  ⟨.statement, "", .yes, .no, "These pools are not drained, cleaned or refilled for each user.", [], (.fact "These pools are not drained, cleaned or refilled for each user."), .nonoperative, 52217⟩,
  -- It may include, but not be limited to hydrojet circulation, hot water, cold water mineral baths, air induction bubbles, or any combination thereof.
  ⟨.permission, "It", .yes, .no, "include, but not be limited to hydrojet circulation, hot water, cold water mineral baths, air induction bubbles, or any combination thereof", [], (.fact "include, but not be limited to hydrojet circulation, hot water, cold water mineral baths, air induction bubbles, or any combination thereof"), .review, 52218⟩,
  -- Industry terminology for such a pool includes but is not limited to, therapeutic pool, hydrotherapy pool, whirlpool, hot spa, hot tubs, float tanks, etc.
  ⟨.inclusion, "Industry terminology for such a pool", .yes, .no, "but is not limited to, therapeutic pool, hydrotherapy pool, whirlpool, hot spa, hot tubs, float tanks, etc", [], (.fact "but is not limited to, therapeutic pool, hydrotherapy pool, whirlpool, hot spa, hot tubs, float tanks, etc"), .review, 52219⟩,
  -- This standard excludes residential units and facilities used or under the direct supervision and control of licensed medical personnel.
  ⟨.statement, "", .yes, .no, "This standard excludes residential units and facilities used or under the direct supervision and control of licensed medical personnel.", [], (.fact "This standard excludes residential units and facilities used or under the direct supervision and control of licensed medical personnel."), .nonoperative, 52220⟩,
  -- Swimming Pool means and includes every artificialpoolof water having a depth of two feet or more at any point and used for swimming or bathing, located indoors or outdoors, together with the bathhouses, equipment, and appurtenances used in connection with the pool.
  ⟨.definition, "Swimming Pool", .yes, .no, "and includes every artificialpoolof water having a depth of two feet or more at any point and used for swimming or bathing, located indoors or outdoors, together with the bathhouses, equipment, and appurtenances used in connection with the pool", [], (.fact "and includes every artificialpoolof water having a depth of two feet or more at any point and used for swimming or bathing, located indoors or outdoors, together with the bathhouses, equipment, and appurtenances used in connection with the pool"), .review, 52221⟩,
  -- It does not include any special purpose pool or residential pool as herein defined nor does it include any pool used primarily for baptismal purposes or the healing arts.
  ⟨.exclusion, "It", .yes, .no, "any special purpose pool or residential pool as herein defined nor does it include any pool used primarily for baptismal purposes or the healing arts", [], (.fact "any special purpose pool or residential pool as herein defined nor does it include any pool used primarily for baptismal purposes or the healing arts"), .review, 52222⟩,
  -- Wading Pool means a pool of water in a basin having a maximum depth of less than two feet intended chiefly as a wading place for children.
  ⟨.definition, "Wading Pool", .yes, .no, "a pool of water in a basin having a maximum depth of less than two feet intended chiefly as a wading place for children", [⟨"less than two feet",.lt,2,1,"feet"⟩], (.fact "a pool of water in a basin having a maximum depth of less than two feet intended chiefly as a wading place for children"), .draft, 52223⟩,
  -- It does not include any residential pool as herein defined.
  ⟨.exclusion, "It", .yes, .no, "any residential pool as herein defined", [], (.fact "any residential pool as herein defined"), .review, 52224⟩,
  -- Water Slide Flume means a recreational device that provides a descending ride into a splashdown pool, whichis not designed for swimming or wading, at the base of the slide.
  ⟨.definition, "Water Slide Flume", .yes, .no, "a recreational device that provides a descending ride into a splashdown pool, whichis not designed for swimming or wading, at the base of the slide", [], (.fact "a recreational device that provides a descending ride into a splashdown pool, whichis not designed for swimming or wading, at the base of the slide"), .review, 52225⟩,
  -- Low frictionis achieved in all designs by providing a flowing water film.
  ⟨.statement, "", .yes, .no, "Low frictionis achieved in all designs by providing a flowing water film.", [], (.fact "Low frictionis achieved in all designs by providing a flowing water film."), .nonoperative, 52226⟩
]
def art3957 : Article := ⟨3957,"105 CMR 435.01",art3957p0⟩

-- 105 CMR 435.02 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3958p0 : Array Rule := #[
  -- (1) No person shall construct or install a swimming, wading or special purpose pool, or expand, remodel or otherwise make any change which may affect the compliance of an existing swimming, wading or special purpose pool with the requirements of 105 CMR 435.00 until the plans and specifications for the construction or change, under the stamp and signature of a Massachusetts Registered Professional Engineer or Registered Architect, have been approved in writing by the Board of Health.
  ⟨.ban, "person", .yes, .no, "construct or install a swimming, wading or special purpose pool, or expand, remodel or otherwise make any change which may affect the compliance of an existing swimming, wading or special purpose pool with the requirements of 105 CMR 435.00 until the plans and specifications for the construction or change, under the stamp and signature of a Massachusetts Registered Professional Engineer or Registered Architect, have been approved in writing by the Board of Health", [], (.fact "construct or install a swimming, wading or special purpose pool, or expand, remodel or otherwise make any change which may affect the compliance of an existing swimming, wading or special purpose pool with the requirements of 105 CMR 435.00 until the plans and specifications for the construction or change, under the stamp and signature of a Massachusetts Registered Professional Engineer or Registered Architect, have been approved in writing by the Board of Health"), .review, 52227⟩,
  -- Nothing in 105 CMR 435.00 shall affect the authority of any person acting under appropriate sections of 780 CMR (The Massachusetts State Building Code), 527 CMR 12.00 (1996 Massachusetts Electrical Code (Amendments)) and 248 CMR (Uniform State Plumbing Code and the Massachusetts Fuel Gas Code) or applicable local ordinance or regulation.
  ⟨.duty, "Nothing in 105 CMR 435.00", .yes, .no, "affect the authority of any person acting under appropriate sections of 780 CMR (The Massachusetts State Building Code), 527 CMR 12.00 (1996 Massachusetts Electrical Code (Amendments)) and 248 CMR (Uniform State Plumbing Code and the Massachusetts Fuel Gas Code) or applicable local ordinance or regulation", [], (.fact "affect the authority of any person acting under appropriate sections of 780 CMR (The Massachusetts State Building Code), 527 CMR 12.00 (1996 Massachusetts Electrical Code (Amendments)) and 248 CMR (Uniform State Plumbing Code and the Massachusetts Fuel Gas Code) or applicable local ordinance or regulation"), .review, 52228⟩,
  -- (2) All work shall conform to approved plans and specifications.
  ⟨.duty, "All work", .yes, .no, "conform to approved plans and specifications", [], (.fact "conform to approved plans and specifications"), .review, 52229⟩,
  -- Any revision or change in the approved plans and specifications which may affect the capacity or the healthor safetyfeatures ofthe swimming, wading or special purpose pool, shall be submitted to the Board of Health for review.
  ⟨.permission, "Any revision or change in the approved plans and specifications", (.fact "which"), .no, "affect the capacity or the healthor safetyfeatures ofthe swimming, wading or special purpose pool, shall be submitted to the Board of Health for review", [], (.fact "affect the capacity or the healthor safetyfeatures ofthe swimming, wading or special purpose pool, shall be submitted to the Board of Health for review"), .review, 52230⟩,
  -- Approval of said change or revision of plans shall be obtained in writing before the work affected by the change is undertaken.
  ⟨.duty, "Approval of said change or revision of plans", .yes, .no, "be obtained in writing before the work affected by the change is undertaken", [], (.fact "be obtained in writing before the work affected by the change is undertaken"), .review, 52231⟩,
  -- (3) The Board of Health shall be notified when a newly constructed, expanded, or remodeled swimming, wading or special purpose pool is ready for use.
  ⟨.duty, "The Board of Health", (.fact "when a newly constructed, expanded, or remodeled swimming, wading or special purpose pool is ready for use"), .no, "be notified", [], (.fact "be notified"), .review, 52232⟩,
  -- Notification shall be given at least one week prior to the completion of the project so that a date can be arranged for a finalinspection.
  ⟨.duty, "Notification", .yes, .no, "be given at least one week prior to the completion of the project so that a date can be arranged for a finalinspection", [⟨"at least one week",.ge,1,1,"week"⟩], (.fact "be given at least one week prior to the completion of the project so that a date can be arranged for a finalinspection"), .review, 52233⟩,
  -- Use of such pool shall not commence before a final inspection has been made and written approval to operate has been given by the Board of Health.
  ⟨.ban, "Use of such pool", .yes, .no, "commence before a final inspection has been made and written approval to operate has been given by the Board of Health", [], (.fact "commence before a final inspection has been made and written approval to operate has been given by the Board of Health"), .review, 52234⟩
]
def art3958 : Article := ⟨3958,"105 CMR 435.02",art3958p0⟩

-- 105 CMR 435.03 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3959p0 : Array Rule := #[
  -- (1) The operator shall provide for each sex adequate and separate dressing and sanitary facilities located adjacent to every public swimming pool.
  ⟨.duty, "The operator", .yes, .no, "provide for each sex adequate and separate dressing and sanitary facilities located adjacent to every public swimming pool", [], (.fact "provide for each sex adequate and separate dressing and sanitary facilities located adjacent to every public swimming pool"), .review, 52235⟩,
  -- Rooms shall be of ample size and well lighted, drained, ventilated, and so planned and constructed that good sanitation can be maintained throughout the building at all times.
  ⟨.duty, "Rooms", .yes, .no, "be of ample size and well lighted, drained, ventilated, and so planned and constructed that good sanitation can be maintained throughout the building at all times", [], (.fact "be of ample size and well lighted, drained, ventilated, and so planned and constructed that good sanitation can be maintained throughout the building at all times"), .review, 52236⟩,
  -- Bathers shall be so routed that the crossing of street shoes and wet barefoot traffic is kept to a minimum.
  ⟨.duty, "Bathers", .yes, .no, "be so routed that the crossing of street shoes and wet barefoot traffic is kept to a minimum", [], (.fact "be so routed that the crossing of street shoes and wet barefoot traffic is kept to a minimum"), .review, 52237⟩,
  -- In general, impervious materials and light colors should be used throughout.
  ⟨.procedure, "In general, impervious materials and light colors", .yes, .no, "be used throughout", [], (.fact "be used throughout"), .review, 52238⟩,
  -- (2) The operator of apublicswimming pool shall provide showers and shall furnish hot and cold water.
  ⟨.duty, "The operator of apublicswimming pool", .yes, .no, "provide showers and shall furnish hot and cold water", [], (.both (.fact "provide showers") (.fact "furnish hot and cold water")), .review, 52239⟩,
  -- The minimum number of showers shall be one for each 40 bathers based on the maximum bather load, (see 105 CMR 435.27).
  ⟨.duty, "The minimum number of showers", .yes, .no, "be one for each 40 bathers based on the maximum bather load, (see 105 CMR 435.27)", [], (.fact "be one for each 40 bathers based on the maximum bather load, (see 105 CMR 435.27)"), .review, 52240⟩,
  -- (3) The operator of a public swimming pool shall provide and shall maintain in a sanitary condition, for each sex, at least one water closet at convenient locations for each 40 bathers.
  ⟨.duty, "The operator of a public swimming pool", .yes, .no, "provide and shall maintain in a sanitary condition, for each sex, at least one water closet at convenient locations for each 40 bathers", [], (.both (.fact "provide") (.fact "maintain in a sanitary condition, for each sex, at least one water closet at convenient locations for each 40 bathers")), .review, 52241⟩,
  -- One additional water closet shall be provided for each additional 40 bathers.
  ⟨.duty, "One additional water closet", .yes, .no, "be provided for each additional 40 bathers", [], (.fact "be provided for each additional 40 bathers"), .review, 52242⟩,
  -- For males, urinals may be substituted for up to one third of the number of water closets required.
  ⟨.permission, "For males, urinals", .yes, .no, "be substituted for up to one third of the number of water closets required", [], (.fact "be substituted for up to one third of the number of water closets required"), .review, 52243⟩,
  -- Toilets for the use of spectators shall be separated from those provided for bathers and shall be located outside the area used by bathers.
  ⟨.duty, "Toilets for the use of spectators", .yes, .no, "be separated from those provided for bathers and shall be located outside the area used by bathers", [], (.both (.fact "be separated from those provided for bathers") (.fact "be located outside the area used by bathers")), .review, 52244⟩,
  -- (4) The operator of a public swimming pool shall provide and shall maintain in a sanitary condition washbasins adjacent to all water closets in the proportion of at least one basin for each 60 bathers, based on the maximum bather load.
  ⟨.duty, "The operator of a public swimming pool", .yes, .no, "provide and shall maintain in a sanitary condition washbasins adjacent to all water closets in the proportion of at least one basin for each 60 bathers, based on the maximum bather load", [], (.both (.fact "provide") (.fact "maintain in a sanitary condition washbasins adjacent to all water closets in the proportion of at least one basin for each 60 bathers, based on the maximum bather load")), .review, 52245⟩,
  -- (5) The operator shall provide hose connections for flushing down the dressing rooms, bathhouse interior, and outside pool decks.
  ⟨.duty, "The operator", .yes, .no, "provide hose connections for flushing down the dressing rooms, bathhouse interior, and outside pool decks", [], (.fact "provide hose connections for flushing down the dressing rooms, bathhouse interior, and outside pool decks"), .review, 52246⟩,
  -- It is recommended that hot water be provided at indoor pools.
  ⟨.statement, "", .yes, .no, "It is recommended that hot water be provided at indoor pools.", [], (.fact "It is recommended that hot water be provided at indoor pools."), .nonoperative, 52247⟩,
  -- (6) The operator shall provide a room designated and equipped for the emergency care of sick or injured bathers at a public swimming pool.
  ⟨.duty, "The operator", .yes, .no, "provide a room designated and equipped for the emergency care of sick or injured bathers at a public swimming pool", [], (.fact "provide a room designated and equipped for the emergency care of sick or injured bathers at a public swimming pool"), .review, 52248⟩,
  -- The location of such a room shall be approved by the Board of Health.
  ⟨.duty, "The location of such a room", .yes, .no, "be approved by the Board of Health", [], (.fact "be approved by the Board of Health"), .review, 52249⟩,
  -- Minimum equipment shall include a cot and blanket.
  ⟨.inclusion, "Minimum equipment", .yes, .no, "a cot and blanket", [], (.fact "a cot and blanket"), .review, 52250⟩,
  -- (7) The operator shall provide adequate storage space for janitorial equipment and supplies and instructional equipment.
  ⟨.duty, "The operator", .yes, .no, "provide adequate storage space for janitorial equipment and supplies and instructional equipment", [], (.fact "provide adequate storage space for janitorial equipment and supplies and instructional equipment"), .review, 52251⟩,
  -- (8) The operator shall be responsible for maintaining adequate lighting in all parts of the bathhouse, toilets, pool area and pool water by sunlight or artificial lighting, or both, under all conditions of pool use.
  ⟨.duty, "The operator", .yes, .no, "be responsible for maintaining adequate lighting in all parts of the bathhouse, toilets, pool area and pool water by sunlight or artificial lighting, or both, under all conditions of pool use", [], (.fact "be responsible for maintaining adequate lighting in all parts of the bathhouse, toilets, pool area and pool water by sunlight or artificial lighting, or both, under all conditions of pool use"), .review, 52252⟩,
  -- Arrangements and design of lighting shall allow lifeguards and attendants to see clearly every part of the pool, walkway, spring boards, and other appurtenances without being blinded by the lights.
  ⟨.duty, "Arrangements and design of lighting", .yes, .no, "allow lifeguards and attendants to see clearly every part of the pool, walkway, spring boards, and other appurtenances without being blinded by the lights", [], (.fact "allow lifeguards and attendants to see clearly every part of the pool, walkway, spring boards, and other appurtenances without being blinded by the lights"), .review, 52253⟩,
  -- All lighting, including underwater pool lighting, shall be so installed to prevent glare and maintained as not to create a hazard.
  ⟨.duty, "All lighting, including underwater pool lighting", .yes, .no, "be so installed to prevent glare and maintained as not to create a hazard", [], (.fact "be so installed to prevent glare and maintained as not to create a hazard"), .review, 52254⟩,
  -- (9) When provided, heating units shall be so installed as to present no hazard to bathers.
  ⟨.duty, "heating units", (.fact "When provided"), .no, "be so installed as to present no hazard to bathers", [], (.fact "be so installed as to present no hazard to bathers"), .review, 52255⟩,
  -- (10) All rooms housing indoor swimming pools and all bathhouses dressing rooms, shower rooms, and toilets at both indoor and outdoor pools shall be properly and adequately ventilated.
  ⟨.duty, "All rooms housing indoor swimming pools and all bathhouses dressing rooms, shower rooms, and toilets at both indoor and outdoor pools", .yes, .no, "be properly and adequately ventilated", [], (.fact "be properly and adequately ventilated"), .review, 52256⟩,
  -- (11) Attention should be given to acoustical properties of rooms housing indoor swimming pools and bathhouses.
  ⟨.procedure, "Attention", .yes, .no, "be given to acoustical properties of rooms housing indoor swimming pools and bathhouses", [], (.fact "be given to acoustical properties of rooms housing indoor swimming pools and bathhouses"), .review, 52257⟩,
  -- The designand materials used in the construction should reduce reverberation of sound, so that a lifeguard's voice or a call for help may be easily heard.
  ⟨.permission, "The designand materials used in the construction should reduce reverberation of sound, so", (.fact "that a lifeguard's voice or a call for help"), .no, "be easily heard", [], (.fact "be easily heard"), .review, 52258⟩
]
def art3959p1 : Array Rule := #[
  -- (12) The operator ofeveryswimmingpool, wading or special purpose pool shall provide and maintain adequate enclosures to prevent animals and unauthorized persons from entering the pool area.
  ⟨.duty, "The operator ofeveryswimmingpool, wading or special purpose pool", .yes, .no, "provide and maintain adequate enclosures to prevent animals and unauthorized persons from entering the pool area", [], (.fact "provide and maintain adequate enclosures to prevent animals and unauthorized persons from entering the pool area"), .review, 52259⟩,
  -- (a) All outdoor inground swimming, wading or specialpurpose pools constructed before October 2, 1975 shallbe enclosed bya firmlysecured fence of at least four feet in height.
  ⟨.statement, "", .yes, .no, "(a) All outdoor inground swimming, wading or specialpurpose pools constructed before October 2, 1975 shallbe enclosed bya firmlysecured fence of at least four feet in height.", [⟨"at least four feet",.ge,4,1,"feet"⟩], (.fact "(a) All outdoor inground swimming, wading or specialpurpose pools constructed before October 2, 1975 shallbe enclosed bya firmlysecured fence of at least four feet in height."), .nonoperative, 52260⟩,
  -- All gates into the pool area shall be self-latching with latches placed four feet above ground level or otherwise made inaccessible to children up to eight years of age.
  ⟨.duty, "All gates into the pool area", .yes, .no, "be self-latching with latches placed four feet above ground level or otherwise made inaccessible to children up to eight years of age", [], (.fact "be self-latching with latches placed four feet above ground level or otherwise made inaccessible to children up to eight years of age"), .review, 52261⟩,
  -- (b) All outdoor inground swimming, wadingor special purpose pools constructed after October 2, 1975 shallbe enclosed by a fence six feet in height and firmly secured at ground levelprovided that any board or stockade fence or structure shall be at least five feet in height, but if over five feet in height, the fence shall be chain link.
  ⟨.duty, "All outdoor inground swimming, wadingor special purpose pools constructed after October 2, 1975 shallbe enclosed by a fence six feet in height and firmly secured at ground levelprovided", (.both (.fact "if over five feet in height, the fence shall be chain link") (.fact "that any board or stockade fence or structure")), .no, "be at least five feet in height, but", [⟨"at least five feet",.ge,5,1,"feet"⟩], (.fact "be at least five feet in height, but"), .review, 52262⟩,
  -- Such enclosure, including gates therein, shall not be less than six feet above the ground, and any gate shall be self-latching with latches placed four feet above the ground or otherwise made inaccessible from the outside to children up to eight years of age.
  ⟨.ban, "Such enclosure, including gates therein", .yes, .no, "be less than six feet above the ground, and any gate shall be self-latching with latches placed four feet above the ground or otherwise made inaccessible from the outside to children up to eight years of age", [⟨"less than six feet",.lt,6,1,"feet"⟩], (.fact "be less than six feet above the ground, and any gate shall be self-latching with latches placed four feet above the ground or otherwise made inaccessible from the outside to children up to eight years of age"), .review, 52263⟩,
  -- Such enclosure shall be constructed of such material and maintained so as not to permit any opening in said enclosure, other than a gate, wider than three inches at any point along the enclosure.
  ⟨.duty, "Such enclosure", .yes, (.fact "other than a gate, wider than three inches at any point along the enclosure"), "be constructed of such material and maintained so as not to permit any opening in said enclosure", [], (.fact "be constructed of such material and maintained so as not to permit any opening in said enclosure"), .review, 52264⟩,
  -- (M.G.L. c. 140, § 206) (c) All indoor swimming pools shall be enclosed by a barrier which shall extend not less than four feet above the ground.
  ⟨.duty, "(M.G.L. c. 140, § 206) (c) All indoor swimming pools", .yes, .no, "be enclosed by a barrier which shall extend not less than four feet above the ground", [⟨"not less than four feet",.ge,4,1,"feet"⟩], (.fact "be enclosed by a barrier which shall extend not less than four feet above the ground"), .review, 52265⟩,
  -- Such enclosure shall be constructed of suchmaterialand maintained so as notto permit any opening in said enclosure, other than a gate or door, wider than three inches along the enclosure.
  ⟨.duty, "Such enclosure", .yes, (.fact "other than a gate or door, wider than three inches along the enclosure"), "be constructed of suchmaterialand maintained so as notto permit any opening in said enclosure", [], (.fact "be constructed of suchmaterialand maintained so as notto permit any opening in said enclosure"), .review, 52266⟩,
  -- All gates and doors inthe poolenclosure shall be self-closing and self-latching with latches placed at least four feet above the ground.
  ⟨.duty, "All gates and doors inthe poolenclosure", .yes, .no, "be self-closing and self-latching with latches placed at least four feet above the ground", [⟨"at least four feet",.ge,4,1,"feet"⟩], (.fact "be self-closing and self-latching with latches placed at least four feet above the ground"), .review, 52267⟩,
  -- (d) Access to every public swimming pool by bathers shall be provided only through the bathhouse facilities.
  ⟨.duty, "Access to every public swimming pool by bathers", .yes, .no, "be provided only through the bathhouse facilities", [], (.fact "be provided only through the bathhouse facilities"), .review, 52268⟩,
  -- (13) The operator shall provide sanitary drinking water facilities in accordance with 310 CMR 22.00: Drinking Water.
  ⟨.duty, "The operator", .yes, .no, "provide sanitary drinking water facilities in accordance with 310 CMR 22.00: Drinking Water", [], (.fact "provide sanitary drinking water facilities in accordance with 310 CMR 22.00: Drinking Water"), .review, 52269⟩,
  -- (14) The operator of a public swimming pool shall provide the following in association with the required toilets, showers and washbasins:
  ⟨.duty, "The operator of a public swimming pool", .yes, .no, "provide the following in association with the required toilets, showers and washbasins", [], (.fact "provide the following in association with the required toilets, showers and washbasins"), .review, 52270⟩,
  -- (a) Toilet paper holders, supplied with paper shall be provided at each toilet.
  ⟨.duty, "Toilet paper holders, supplied with paper", .yes, .no, "be provided at each toilet", [], (.fact "be provided at each toilet"), .review, 52271⟩,
  -- (b) Suitable receptacles shall be provided for paper towels and other waste materials.
  ⟨.duty, "Suitable receptacles", .yes, .no, "be provided for paper towels and other waste materials", [], (.fact "be provided for paper towels and other waste materials"), .review, 52272⟩,
  -- Such receptacles in toilet rooms for women shall be covered.
  ⟨.duty, "Such receptacles in toilet rooms for women", .yes, .no, "be covered", [], (.fact "be covered"), .review, 52273⟩,
  -- (c) Common towels shall not be permitted.
  ⟨.ban, "Common towels", .yes, .no, "be permitted", [], (.fact "be permitted"), .review, 52274⟩,
  -- (d) Soap dispensers providing either liquid or powdered soap shall be located at eachwashbasin.
  ⟨.duty, "Soap dispensers providing either liquid or powdered soap", .yes, .no, "be located at eachwashbasin", [], (.fact "be located at eachwashbasin"), .review, 52275⟩,
  -- The dispenser must be shatter-proof with no glass permitted in these units.
  ⟨.duty, "The dispenser", .yes, .no, "be shatter-proof with no glass permitted in these units", [], (.fact "be shatter-proof with no glass permitted in these units"), .review, 52276⟩,
  -- (e) If mirrors are provided they shall be unbreakable or of safety glass.
  ⟨.duty, "", (.fact "If mirrors are provided they"), .no, "be unbreakable or of safety glass", [], (.fact "be unbreakable or of safety glass"), .review, 52277⟩
]
def art3959 : Article := ⟨3959,"105 CMR 435.03",(art3959p0 ++ art3959p1)⟩

-- 105 CMR 435.04 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3960p0 : Array Rule := #[
  -- The operator shall provide a sanitary drainage system connected to the public sewerage system for the disposal of sanitary sewage.
  ⟨.duty, "The operator", .yes, .no, "provide a sanitary drainage system connected to the public sewerage system for the disposal of sanitary sewage", [], (.fact "provide a sanitary drainage system connected to the public sewerage system for the disposal of sanitary sewage"), .draft, 52278⟩,
  -- If because of non-availability, distance, or ground conditions, connection to a public sewerage system is not practicable, any other sanitary means of disposal of sanitary sewage approved by the Board of Health and in compliance with 310 CMR 15.00 or approved by the Department of Environmental Protection in compliance with 310 CMR 15.00 may be installed.
  ⟨.definition, "distance, or ground conditions, connection to a public sewerage system is not practicable, any other sanitary", (.fact "If because of non-availability"), .no, "of disposal of sanitary sewage approved by the Board of Health and in compliance with 310 CMR 15.00 or approved by the Department of Environmental Protection in compliance with 310 CMR 15.00 may be installed", [], (.fact "of disposal of sanitary sewage approved by the Board of Health and in compliance with 310 CMR 15.00 or approved by the Department of Environmental Protection in compliance with 310 CMR 15.00 may be installed"), .review, 52279⟩
]
def art3960 : Article := ⟨3960,"105 CMR 435.04",art3960p0⟩

-- 105 CMR 435.05 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3961p0 : Array Rule := #[
  -- (1) A swimming, wading or special purpose pool should be located where it can be maintained free from pollution by dust, smoke, soot, surface drainage or other deleterious substances and shall comply with all restrictions of 310 CMR 15.00: The State Environmental Code, Title 5: Standard Requirements for the Siting, Construction, Inspection, Upgrade and Expansion of On-site Sewage Treatment and Disposal Systems and for the Transport and Disposal of Septage.
  ⟨.duty, "A swimming, wading or special purpose pool should be located smoke, soot, surface drainage or other deleterious substances and", (.fact "where it can be maintained free from pollution by dust"), .no, "comply with all restrictions of 310 CMR 15.00: The State Environmental Code, Title 5: Standard Requirements for the Siting, Construction, Inspection, Upgrade and Expansion of On-site Sewage Treatment and Disposal Systems and for the Transport and Disposal of Septage", [], (.fact "comply with all restrictions of 310 CMR 15.00: The State Environmental Code, Title 5: Standard Requirements for the Siting, Construction, Inspection, Upgrade and Expansion of On-site Sewage Treatment and Disposal Systems and for the Transport and Disposal of Septage"), .review, 52280⟩,
  -- (2) Construction of every swimming, wadingor specialpurpose poolshallconformwith appropriate state and local building, health, plumbing and electrical code requirements.
  ⟨.statement, "", .yes, .no, "(2) Construction of every swimming, wadingor specialpurpose poolshallconformwith appropriate state and local building, health, plumbing and electrical code requirements.", [], (.fact "(2) Construction of every swimming, wadingor specialpurpose poolshallconformwith appropriate state and local building, health, plumbing and electrical code requirements."), .nonoperative, 52281⟩,
  -- (3) No projection except ladders and grab rails shall be permitted from any pool wall or floor surface, provided that a fillspout maybeconstructedunder the diving stand, rounded fittings projecting not more than two inches from the wall may be installed.
  ⟨.ban, "projection", (.fact "provided that a fillspout maybeconstructedunder the diving stand, rounded fittings projecting not more than two inches from the wall may be installed"), (.fact "except ladders and grab rails"), "be permitted from any pool wall or floor surface", [], (.fact "be permitted from any pool wall or floor surface"), .review, 52282⟩,
  -- A recessed stairway shall not be considered a projection for the purposes of 310 CMR 12.00.
  ⟨.construction, "A recessed stairway", .yes, .no, "be considered a projection for the purposes of 310 CMR 12.00", [], (.fact "be considered a projection for the purposes of 310 CMR 12.00"), .review, 52283⟩,
  -- A safety ledge as described in 105 CMR 435.11(4) shall not be considered a projection for the purposes of 105 CMR 435.00.
  ⟨.construction, "A safety ledge as described in 105 CMR 435.11(4)", .yes, .no, "be considered a projection for the purposes of 105 CMR 435.00", [], (.fact "be considered a projection for the purposes of 105 CMR 435.00"), .review, 52284⟩,
  -- (4) The finish of the walls and floors of every swimming, special purpose and wading pool shall be of concrete, cement, mortar, tile, paint, vinyl liner, fiberglass or other inert and impervious material, shall be reasonably enduring, shall be moderately smooth and free fromcracks, and shall be of light color.
  ⟨.duty, "The finish of the walls and floors of every swimming, special purpose and wading pool", .yes, .no, "be of concrete, cement, mortar, tile, paint, vinyl liner, fiberglass or other inert and impervious material, shall be reasonably enduring, shall be moderately smooth and free fromcracks, and shall be of light color", [], (.fact "be of concrete, cement, mortar, tile, paint, vinyl liner, fiberglass or other inert and impervious material, shall be reasonably enduring, shall be moderately smooth and free fromcracks, and shall be of light color"), .review, 52285⟩,
  -- (5) The designing registered architect or registered professional engineer shall be responsible for certifying to the structural stability and safety of the pool.
  ⟨.duty, "The designing registered architect or registered professional engineer", .yes, .no, "be responsible for certifying to the structural stability and safety of the pool", [], (.fact "be responsible for certifying to the structural stability and safety of the pool"), .review, 52286⟩
]
def art3961 : Article := ⟨3961,"105 CMR 435.05",art3961p0⟩

-- 105 CMR 435.06 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3962p0 : Array Rule := #[
  -- (1) All swimming, wading and special purpose pools shall be equipped and operated with a system for recirculation and purification of the pool water.
  ⟨.duty, "All swimming, wading and special purpose pools", .yes, .no, "be equipped and operated with a system for recirculation and purification of the pool water", [], (.fact "be equipped and operated with a system for recirculation and purification of the pool water"), .review, 52287⟩,
  -- This system shall be capable of maintaining the water quality standards of 105 CMR 435.28 through 435.31.
  ⟨.duty, "This system", .yes, .no, "be capable of maintaining the water quality standards of 105 CMR 435.28 through 435.31", [], (.fact "be capable of maintaining the water quality standards of 105 CMR 435.28 through 435.31"), .review, 52288⟩,
  -- The over-all recirculation and purification system shall be so designed and constructed that the entire volume of the pool can be recirculated and filtered as follows:
  ⟨.duty, "The over-all recirculation and purification system", .yes, .no, "be so designed and constructed that the entire volume of the pool can be recirculated and filtered as follows", [], (.fact "be so designed and constructed that the entire volume of the pool can be recirculated and filtered as follows"), .review, 52289⟩,
  -- (a) swimming pools - once every eight hours,
  ⟨.statement, "", .yes, .no, "(a) swimming pools - once every eight hours,", [], (.fact "(a) swimming pools - once every eight hours,"), .nonoperative, 52290⟩,
  -- (b) wading pools - once every four hours,
  ⟨.statement, "", .yes, .no, "(b) wading pools - once every four hours,", [], (.fact "(b) wading pools - once every four hours,"), .nonoperative, 52291⟩,
  -- (c) special purpose pools - once every ½ hour,
  ⟨.statement, "", .yes, .no, "(c) special purpose pools - once every ½ hour,", [], (.fact "(c) special purpose pools - once every ½ hour,"), .nonoperative, 52292⟩,
  -- (d) water slide flumes - once every hour.
  ⟨.statement, "", .yes, .no, "(d) water slide flumes - once every hour.", [], (.fact "(d) water slide flumes - once every hour."), .nonoperative, 52293⟩,
  -- (2) The equipment of the recirculation and purification system shall include:
  ⟨.inclusion, "The equipment of the recirculation and purification system", .yes, .no, "(2) The equipment of the recirculation and purification system shall include:", [], (.fact "(2) The equipment of the recirculation and purification system shall include:"), .review, 52294⟩,
  -- (a) a filtration system; (b) recirculation pumps;
  ⟨.statement, "", .yes, .no, "(a) a filtration system; (b) recirculation pumps;", [], (.fact "(a) a filtration system; (b) recirculation pumps;"), .nonoperative, 52295⟩,
  -- (c) hair and lint strainers; (d) provision for chemical feed;
  ⟨.statement, "", .yes, .no, "(c) hair and lint strainers; (d) provision for chemical feed;", [], (.fact "(c) hair and lint strainers; (d) provision for chemical feed;"), .nonoperative, 52296⟩,
  -- (e) provision for bactericidal treatment;
  ⟨.statement, "", .yes, .no, "(e) provision for bactericidal treatment;", [], (.fact "(e) provision for bactericidal treatment;"), .nonoperative, 52297⟩,
  -- (f) filter effluent flowmeter or meters;
  ⟨.statement, "", .yes, .no, "(f) filter effluent flowmeter or meters;", [], (.fact "(f) filter effluent flowmeter or meters;"), .nonoperative, 52298⟩,
  -- (g) balancing or float-control tank or above-rim fill-spout;
  ⟨.statement, "", .yes, .no, "(g) balancing or float-control tank or above-rim fill-spout;", [], (.fact "(g) balancing or float-control tank or above-rim fill-spout;"), .nonoperative, 52299⟩,
  -- (h) test kit(s) will be available to meet the requirements of 105 CMR 435.29 and must be capable of distinguishing free residual chlorine and combined chlorine;
  ⟨.duty, "test kit(s) will be available to meet the requirements of 105 CMR 435.29 and", .yes, .no, "be capable of distinguishing free residual chlorine and combined chlorine", [], (.fact "be capable of distinguishing free residual chlorine and combined chlorine"), .review, 52300⟩,
  -- (i) all other equipment necessary to make the particular treatment process complete and efficiently operable.
  ⟨.statement, "", .yes, .no, "(i) all other equipment necessary to make the particular treatment process complete and efficiently operable.", [], (.fact "(i) all other equipment necessary to make the particular treatment process complete and efficiently operable."), .nonoperative, 52301⟩,
  -- (3) The maximum permissible design filtration rate for pressure or gravity filters using sand or equivalent media shall be three gallons per minute per square foot of filter surface area.
  ⟨.duty, "The maximum permissible design filtration rate for pressure or gravity filters using sand or equivalent media", .yes, .no, "be three gallons per minute per square foot of filter surface area", [], (.fact "be three gallons per minute per square foot of filter surface area"), .review, 52302⟩,
  -- High rate filters shall not exceed 15 gallons per minute per square foot unless otherwise approved by the National Sanitation Foundation.
  ⟨.ban, "High rate filters", .yes, (.fact "unless otherwise approved by the National Sanitation Foundation"), "exceed 15 gallons per minute per square foot", [], (.fact "exceed 15 gallons per minute per square foot"), .draft, 52303⟩,
  -- The maximum permissible design filtration rate for all types of diatomaceous earth filters shall be 1.5 gallons per minute per square foot of filter area without continuous body feed and two gallons per minute per square foot with continuous body feed.
  ⟨.duty, "The maximum permissible design filtration rate for all types of diatomaceous earth filters", .yes, .no, "be 1.5 gallons per minute per square foot of filter area without continuous body feed and two gallons per minute per square foot with continuous body feed", [], (.fact "be 1.5 gallons per minute per square foot of filter area without continuous body feed and two gallons per minute per square foot with continuous body feed"), .review, 52304⟩,
  -- The maximum permissible design filter rate for cartridge-type filters shall be 0.375 gallons per minute per square foot of filter area.
  ⟨.duty, "The maximum permissible design filter rate for cartridge-type filters", .yes, .no, "be 0.375 gallons per minute per square foot of filter area", [], (.fact "be 0.375 gallons per minute per square foot of filter area"), .review, 52305⟩,
  -- One complete set of cartridges shall be available on the premises at all times to facilitate cleaning.
  ⟨.duty, "One complete set of cartridges", .yes, .no, "be available on the premises at all times to facilitate cleaning", [], (.fact "be available on the premises at all times to facilitate cleaning"), .review, 52306⟩,
  -- Any filtration systemor filtration rate other than those included in 105 CMR 435.00 may only be installed or used with the written approval of the Board of Health.
  ⟨.permission, "Any filtration systemor filtration rate", .yes, (.fact "other than those included in 105 CMR 435.00"), "only be installed or used with the written approval of the Board of Health", [], (.fact "only be installed or used with the written approval of the Board of Health"), .review, 52307⟩,
  -- (4) Suitable automatic equipment shall be provided and so installed as to permit adequate disinfection of all the pool water.
  ⟨.duty, "Suitable automatic equipment", .yes, .no, "be provided and so installed as to permit adequate disinfection of all the pool water", [], (.fact "be provided and so installed as to permit adequate disinfection of all the pool water"), .review, 52308⟩,
  -- Hypochlorinators shall be dependable in operation and equipped with a calibrated controlling device capable of being finely adjusted to the required rates, and shall have a feed-rate capacity of at least three pounds of chlorine per 24 hoursper 10,000 gallons of pool capacity for all outdoor pools, and at least one pound of chlorine per 24 hours per 15,000 gallons of pool capacity for all indoor pools.
  ⟨.duty, "Hypochlorinators", .yes, .no, "be dependable in operation and equipped with a calibrated controlling device capable of being finely adjusted to the required rates, and shall have a feed-rate capacity of at least three pounds of chlorine per 24 hoursper 10,000 gallons of pool capacity for all outdoor pools, and at least one pound of chlorine per 24 hours per 15,000 gallons of pool capacity for all indoor pools", [⟨"at least three pounds",.ge,3,1,"pound"⟩, ⟨"at least one pound",.ge,1,1,"pound"⟩], (.both (.fact "be dependable in operation and equipped with a calibrated controlling device capable of being finely adjusted to the required rates,") (.fact "have a feed-rate capacity of at least three pounds of chlorine per 24 hoursper 10,000 gallons of pool capacity for all outdoor pools, and at least one pound of chlorine per 24 hours per 15,000 gallons of pool capacity for all indoor pools")), .review, 52309⟩,
  -- Chlorine gas feeders and containers are prohibited.
  ⟨.ban, "Chlorine gas feeders and containers", .yes, .no, "Chlorine gas feeders and containers are prohibited.", [], (.fact "Chlorine gas feeders and containers are prohibited."), .review, 52310⟩
]
def art3962p1 : Array Rule := #[
  -- (5) Where bromine is used as a disinfectant the equipment must provide for feeding on a continuous basis.
  ⟨.duty, "", (.fact "Where bromine is used as a disinfectant the equipment"), .no, "provide for feeding on a continuous basis", [], (.fact "provide for feeding on a continuous basis"), .review, 52311⟩,
  -- (6) Filters, hair catchers, recirculation pumps, chemical and filter-aid feeders, chlorinators, operating valves, and other equipment shall be identified and easily accessible for operation and maintenance purposes.
  ⟨.duty, "Filters, hair catchers, recirculation pumps, chemical and filter-aid feeders, chlorinators, operating valves, and other equipment", .yes, .no, "be identified and easily accessible for operation and maintenance purposes", [], (.fact "be identified and easily accessible for operation and maintenance purposes"), .review, 52312⟩,
  -- (7) Where carbondioxide (CO ) is used as a method of pH control, the followingshallbe provided: 2
  ⟨.statement, "", .yes, .no, "(7) Where carbondioxide (CO ) is used as a method of pH control, the followingshallbe provided: 2", [], (.fact "(7) Where carbondioxide (CO ) is used as a method of pH control, the followingshallbe provided: 2"), .nonoperative, 52313⟩,
  -- (a) CO2 shall be injected into the recirculation pipe.
  ⟨.duty, "CO2", .yes, .no, "be injected into the recirculation pipe", [], (.fact "be injected into the recirculation pipe"), .review, 52314⟩,
  -- The recirculation pipe shall be of sufficient size and length to provide a minimum of five second contact time prior to bather contact.
  ⟨.duty, "The recirculation pipe", .yes, .no, "be of sufficient size and length to provide a minimum of five second contact time prior to bather contact", [], (.fact "be of sufficient size and length to provide a minimum of five second contact time prior to bather contact"), .review, 52315⟩,
  -- (b) CO cylinders shall be anchored to prevent damage.
  ⟨.duty, "CO cylinders", .yes, .no, "be anchored to prevent damage", [], (.fact "be anchored to prevent damage"), .review, 52316⟩,
  -- Cylinders shall be inaccessible to the 2 general public.
  ⟨.duty, "Cylinders", .yes, .no, "be inaccessible to the 2 general public", [], (.fact "be inaccessible to the 2 general public"), .review, 52317⟩,
  -- (c) CO cylinders should be stored in a protective enclosure at the exterior of occupied structures.
  ⟨.procedure, "CO cylinders", .yes, .no, "be stored in a protective enclosure at the exterior of occupied structures", [], (.fact "be stored in a protective enclosure at the exterior of occupied structures"), .review, 52318⟩,
  -- 2 If CO cylinders are located in the interior ofoccupied structures withinan enclosed space of less 2 than 60 square feet, they shall be placed in a ventilated enclosure.
  ⟨.duty, "2 they", (.fact "If CO cylinders are located in the interior ofoccupied structures withinan enclosed space of less 2 than 60 square feet"), .no, "be placed in a ventilated enclosure", [], (.fact "be placed in a ventilated enclosure"), .review, 52319⟩,
  -- A louvered fresh air intake shall be provided near the ceiling.
  ⟨.duty, "A louvered fresh air intake", .yes, .no, "be provided near the ceiling", [], (.fact "be provided near the ceiling"), .review, 52320⟩,
  -- Mechanicalexhaust ventilation shall be provided at the rate of one air change every three minutes and take suction from the floor as far as practical from the door and fresh air intake.
  ⟨.duty, "Mechanicalexhaust ventilation", .yes, .no, "be provided at the rate of one air change every three minutes and take suction from the floor as far as practical from the door and fresh air intake", [], (.fact "be provided at the rate of one air change every three minutes and take suction from the floor as far as practical from the door and fresh air intake"), .review, 52321⟩,
  -- Exhausted air shall be ducted to the exterior ofthe building through a continuous pipe ofat least 1½ inches in diameter with the point of discharge so located as not to contaminate air inlets to any rooms or structures.
  ⟨.duty, "Exhausted air", .yes, .no, "be ducted to the exterior ofthe building through a continuous pipe ofat least 1½ inches in diameter with the point of discharge so located as not to contaminate air inlets to any rooms or structures", [], (.fact "be ducted to the exterior ofthe building through a continuous pipe ofat least 1½ inches in diameter with the point of discharge so located as not to contaminate air inlets to any rooms or structures"), .review, 52322⟩
]
def art3962 : Article := ⟨3962,"105 CMR 435.06",(art3962p0 ++ art3962p1)⟩

-- 105 CMR 435.07 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3963p0 : Array Rule := #[
  -- (1) All construction materials including pipingshallbe non-toxic and should be resistant to corrosion and stresses to which they may be subjected.
  ⟨.permission, "All construction materials including pipingshallbe non-toxic and should be resistant to corrosion and stresses to", (.fact "which they"), .no, "be subjected", [], (.fact "be subjected"), .review, 52323⟩,
  -- (2) It is recommended that provisions be made to permit complete dewatering of all piping and equipment.
  ⟨.statement, "", .yes, .no, "(2) It is recommended that provisions be made to permit complete dewatering of all piping and equipment.", [], (.fact "(2) It is recommended that provisions be made to permit complete dewatering of all piping and equipment."), .nonoperative, 52324⟩
]
def art3963 : Article := ⟨3963,"105 CMR 435.07",art3963p0⟩

-- 105 CMR 435.08 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3964p0 : Array Rule := #[
  -- (1) Inlets for fresh or recirculated water in swimming, wading and special purpose pools should be located to produce, so far as possible, uniform circulation of water and the maintenance of uniform chlorine or other approved disinfectant residual throughout the entire pool.
  ⟨.procedure, "Inlets for fresh or recirculated water in swimming, wading and special purpose pools", .yes, .no, "be located to produce, so far as possible, uniform circulation of water and the maintenance of uniform chlorine or other approved disinfectant residual throughout the entire pool", [], (.fact "be located to produce, so far as possible, uniform circulation of water and the maintenance of uniform chlorine or other approved disinfectant residual throughout the entire pool"), .review, 52325⟩,
  -- Inlets for the recirculation system shall be submerged, individually adjustable, and shall be designed and installed to reduce the escape of chlorine or other disinfectant.
  ⟨.duty, "Inlets for the recirculation system", .yes, .no, "be submerged, individually adjustable, and shall be designed and installed to reduce the escape of chlorine or other disinfectant", [], (.both (.fact "be submerged, individually adjustable,") (.fact "be designed and installed to reduce the escape of chlorine or other disinfectant")), .review, 52326⟩,
  -- (2) An over the rim fill spout, if used as a fresh water inlet, shall be located under the diving board, adjacent to a ladder or otherwise properly shielded so as not to create a hazard.
  ⟨.duty, "An over the rim fill spout", (.fact "if used as a fresh water inlet"), .no, "be located under the diving board, adjacent to a ladder or otherwise properly shielded so as not to create a hazard", [], (.fact "be located under the diving board, adjacent to a ladder or otherwise properly shielded so as not to create a hazard"), .review, 52327⟩,
  -- Its open end shall have no sharp edges and shall not protrude more than two inches beyond the edge of the pool and shall be at least six inches above the maximum possible water level.
  ⟨.duty, "Its open end", .yes, .no, "have no sharp edges and shall not protrude more than two inches beyond the edge of the pool and shall be at least six inches above the maximum possible water level", [⟨"more than two inches",.gt,2,1,"inch"⟩, ⟨"at least six inches",.ge,6,1,"inch"⟩], (.fact "have no sharp edges and shall not protrude more than two inches beyond the edge of the pool and shall be at least six inches above the maximum possible water level"), .review, 52328⟩,
  -- (3) All swimming, wading and special purpose pools shall be constructed in the following manner:
  ⟨.duty, "All swimming, wading and special purpose pools", .yes, .no, "be constructed in the following manner", [], (.fact "be constructed in the following manner"), .review, 52329⟩,
  -- (a) Return inlet(s) and suction outlet(s) from the recirculation system shall be designed so as to not constitute a hazard to the bather.
  ⟨.duty, "Return inlet(s) and suction outlet(s) from the recirculation system", .yes, .no, "be designed so as to not constitute a hazard to the bather", [], (.fact "be designed so as to not constitute a hazard to the bather"), .review, 52330⟩,
  -- Where skimmers are used, the inlet(s) shall be located so as to help bring floating particles within the range of the skimmers.
  ⟨.duty, "the inlet(s)", (.fact "Where skimmers are used"), .no, "be located so as to help bring floating particles within the range of the skimmers", [], (.fact "be located so as to help bring floating particles within the range of the skimmers"), .review, 52331⟩,
  -- (b) A main drain suction outlet(s) shall be provided in the lowest point of the pool floor.
  ⟨.duty, "A main drain suction outlet(s)", .yes, .no, "be provided in the lowest point of the pool floor", [], (.fact "be provided in the lowest point of the pool floor"), .review, 52332⟩,
  -- At least two main drains shall be provided for every swimming or wading pool more than 30 feet wide.
  ⟨.duty, "At least two main drains", .yes, .no, "be provided for every swimming or wading pool more than 30 feet wide", [⟨"more than 30 feet",.gt,30,1,"feet"⟩], (.fact "be provided for every swimming or wading pool more than 30 feet wide"), .review, 52333⟩,
  -- The spacing of the main drain(s) or suctionoutlet(s) shallnot be greater than 20 feet apart across from the deepest section of the pool nor more than 15 feet from the nearest side wall.
  ⟨.statement, "", .yes, .no, "The spacing of the main drain(s) or suctionoutlet(s) shallnot be greater than 20 feet apart across from the deepest section of the pool nor more than 15 feet from the nearest side wall.", [⟨"greater than 20 feet",.gt,20,1,"feet"⟩, ⟨"nor more than 15 feet",.le,15,1,"feet"⟩], (.fact "The spacing of the main drain(s) or suctionoutlet(s) shallnot be greater than 20 feet apart across from the deepest section of the pool nor more than 15 feet from the nearest side wall."), .nonoperative, 52334⟩,
  -- All outlets shall be covered with suitable protective covers or grates which have been tested and approved by a nationally recognized testing laboratory.
  ⟨.duty, "All outlets", .yes, .no, "be covered with suitable protective covers or grates which have been tested and approved by a nationally recognized testing laboratory", [], (.fact "be covered with suitable protective covers or grates which have been tested and approved by a nationally recognized testing laboratory"), .review, 52335⟩,
  -- The main drain suction outlet(s) and outlet drain cover(s) shall, except skimmers, be installed in a way that they cannot be removed without the use of tools;
  ⟨.duty, "The main drain suction outlet(s) and outlet drain cover(s)", .yes, (.fact "except skimmers"), "be installed in a way that they cannot be removed without the use of tools", [], (.fact "be installed in a way that they cannot be removed without the use of tools"), .review, 52336⟩,
  -- the total velocity through grate openings shall not exceed two feet per second;
  ⟨.ban, "the total velocity through grate openings", .yes, .no, "exceed two feet per second", [⟨"shall not exceed two feet",.le,2,1,"feet"⟩], (.fact "exceed two feet per second"), .review, 52337⟩,
  -- the open area in the grates shall be of such design as to prevent physical entrapment of fingers, toes, etc.
  ⟨.duty, "the open area in the grates", .yes, .no, "be of such design as to prevent physical entrapment of fingers, toes, etc", [], (.fact "be of such design as to prevent physical entrapment of fingers, toes, etc"), .review, 52338⟩,
  -- The system shall provide at least one antivortex main drain outlet.
  ⟨.duty, "The system", .yes, .no, "provide at least one antivortex main drain outlet", [], (.fact "provide at least one antivortex main drain outlet"), .draft, 52339⟩,
  -- In depths of four feet six inches or less, the anitvortex drain shall not provide a tripping or stubbing hazard to the feet.
  ⟨.ban, "In depths of four feet six inches or less, the anitvortex drain", .yes, .no, "provide a tripping or stubbing hazard to the feet", [], (.fact "provide a tripping or stubbing hazard to the feet"), .review, 52340⟩,
  -- (c) If the suction outlet is a single (such as a vacuum cleaner system) or if there are multiple suction outlets which can be isolated by valves, then each suction outlet shall be protected against user entrapment by either an antivortex cover or other means.
  ⟨.duty, "then each suction outlet", (.either (.fact "If the suction outlet is a single (such as a vacuum cleaner system)") (.fact "if there are multiple suction outlets which can be isolated by valves")), .no, "be protected against user entrapment by either an antivortex cover or other means", [], (.fact "be protected against user entrapment by either an antivortex cover or other means"), .review, 52341⟩,
  -- (d) A minimum of two suction outlets shall be provided for each pump in the suction outlet system, separated by a minimum of three feet or located on two different planes, i.e. one on the bottom and one on the vertical wall or one each on two separate verticalwalls.
  ⟨.duty, "A minimum of two suction outlets", .yes, .no, "be provided for each pump in the suction outlet system, separated by a minimum of three feet or located on two different planes, i.e. one on the bottom and one on the vertical wall or one each on two separate verticalwalls", [], (.fact "be provided for each pump in the suction outlet system, separated by a minimum of three feet or located on two different planes, i.e. one on the bottom and one on the vertical wall or one each on two separate verticalwalls"), .review, 52342⟩,
  -- These suctionoutlets shall be plumbed such that water is drawn through them simultaneously through a common line to the pump.
  ⟨.duty, "These suctionoutlets", .yes, .no, "be plumbed such that water is drawn through them simultaneously through a common line to the pump", [], (.fact "be plumbed such that water is drawn through them simultaneously through a common line to the pump"), .review, 52343⟩,
  -- (e) The spacing of the return inlets shall be not greater than 20 feet on center.
  ⟨.duty, "The spacing of the return inlets", .yes, .no, "be not greater than 20 feet on center", [], (.fact "be not greater than 20 feet on center"), .review, 52344⟩,
  -- In no case shall there be less than two such inlets per 600 square feet, or fraction thereof.
  ⟨.duty, "In no case", .yes, .no, "there be less than two such inlets per 600 square feet, or fraction thereof", [], (.fact "there be less than two such inlets per 600 square feet, or fraction thereof"), .review, 52345⟩,
  -- The total velocity through the inlets shall not exceed 15 feet per second.
  ⟨.ban, "The total velocity through the inlets", .yes, .no, "exceed 15 feet per second", [⟨"shall not exceed 15 feet",.le,15,1,"feet"⟩], (.fact "exceed 15 feet per second"), .draft, 52346⟩,
  -- (4) All swimming, wadingand special purpose pools with any type of suction outlet cover(s), including those used for main drains, hydrotherapy or automatic cleaning outlets, which are missing, broken, loose, create an obstruction or are secured in such a way that the cover can be removed without the use of tools (excluding skimmers or gutters) shall be immediately closed for use until such repairs have been made to eliminate the hazard.
  ⟨.duty, "All swimming, wadingand special purpose pools with any type of suction outlet cover(s), including those used for main drains, hydrotherapy or automatic cleaning outlets", (.fact "which are missing, broken, loose, create an obstruction or are secured in such a way that the cover can be removed without the use of tools (excluding skimmers or gutters)"), .no, "be immediately closed for use until such repairs have been made to eliminate the hazard", [], (.fact "be immediately closed for use until such repairs have been made to eliminate the hazard"), .review, 52347⟩,
  -- (5) All special purpose and wading pools shall, by July 1, 1998 install an emergency shut off pump switch, in an accessible location, prominently marked and within plain sight at the special purpose or wading pool.
  ⟨.duty, "All special purpose and wading pools", .yes, .no, "by July 1, 1998 install an emergency shut off pump switch, in an accessible location, prominently marked and within plain sight at the special purpose or wading pool", [], (.fact "by July 1, 1998 install an emergency shut off pump switch, in an accessible location, prominently marked and within plain sight at the special purpose or wading pool"), .review, 52348⟩
]
def art3964 : Article := ⟨3964,"105 CMR 435.08",art3964p0⟩

-- 105 CMR 435.09 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3965p0 : Array Rule := #[
  -- Potable water supplying any public, semi-public, wading or special purpose pool, either directly or to the recirculation system, shall be supplied through an air gap.
  ⟨.duty, "Potable water supplying any public, semi-public, wading or special purpose pool, either directly or to the recirculation system", .yes, .no, "be supplied through an air gap", [], (.fact "be supplied through an air gap"), .review, 52349⟩,
  -- In addition, no piping arrangement shallexist that will permit sewage, wastewater or any water of unknown or questionable qualityto enter the pool or pool piping system.
  ⟨.procedure, "In addition, no piping arrangement shallexist", (.fact "that"), .no, "permit sewage, wastewater or any water of unknown or questionable qualityto enter the pool or pool piping system", [], (.fact "permit sewage, wastewater or any water of unknown or questionable qualityto enter the pool or pool piping system"), .review, 52350⟩
]
def art3965 : Article := ⟨3965,"105 CMR 435.09",art3965p0⟩

-- 105 CMR 435.10 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3966p0 : Array Rule := #[
  -- (1) All swimming, wading and special purpose pools shall be designed so that approximately 50% of the recirculation rate shall be drawn from the top surface of the pool.
  ⟨.duty, "All swimming, wading and special purpose pools", .yes, .no, "be designed so that approximately 50% of the recirculation rate shall be drawn from the top surface of the pool", [], (.fact "be designed so that approximately 50% of the recirculation rate shall be drawn from the top surface of the pool"), .review, 52351⟩,
  -- (2) When skimming devices, or deck drains for water-level deck-type swimming and wading pools are not used, an overflow channel shall extend completely around every swimming and wading pool.
  ⟨.duty, "or deck drains for water-level deck-type swimming and wading pools are not used, an overflow channel", (.fact "When skimming devices"), .no, "extend completely around every swimming and wading pool", [], (.fact "extend completely around every swimming and wading pool"), .review, 52352⟩,
  -- The channel, channel outlets and piping shall be capable of removing at least 50% of the recirculated water and shall be equipped to carry away sputum and other floating matter in an effective way.
  ⟨.duty, "The channel, channel outlets and piping", .yes, .no, "be capable of removing at least 50% of the recirculated water and shall be equipped to carry away sputum and other floating matter in an effective way", [], (.both (.fact "be capable of removing at least 50% of the recirculated water") (.fact "be equipped to carry away sputum and other floating matter in an effective way")), .review, 52353⟩,
  -- The channel shall be so designed as to accomplish the following results:
  ⟨.duty, "The channel", .yes, .no, "be so designed as to accomplish the following results", [], (.fact "be so designed as to accomplish the following results"), .review, 52354⟩,
  -- (a) provide effective skimming action over the entire pool surface;
  ⟨.statement, "", .yes, .no, "(a) provide effective skimming action over the entire pool surface;", [], (.fact "(a) provide effective skimming action over the entire pool surface;"), .nonoperative, 52355⟩,
  -- (b) intercept, in addition to the normal overflow, all splash water to prevent flooding or washing of the walkways around the pool;
  ⟨.statement, "", .yes, .no, "(b) intercept, in addition to the normal overflow, all splash water to prevent flooding or washing of the walkways around the pool;", [], (.fact "(b) intercept, in addition to the normal overflow, all splash water to prevent flooding or washing of the walkways around the pool;"), .nonoperative, 52356⟩,
  -- (c) prevent, so far as possible, waters that have entered the channel from being washed back into the pool;
  ⟨.statement, "", .yes, .no, "(c) prevent, so far as possible, waters that have entered the channel from being washed back into the pool;", [], (.fact "(c) prevent, so far as possible, waters that have entered the channel from being washed back into the pool;"), .nonoperative, 52357⟩,
  -- (d) provide for easy inspection and cleaning;
  ⟨.statement, "", .yes, .no, "(d) provide for easy inspection and cleaning;", [], (.fact "(d) provide for easy inspection and cleaning;"), .nonoperative, 52358⟩,
  -- and (e) present no accident hazard to bathers.
  ⟨.statement, "", .yes, .no, "and (e) present no accident hazard to bathers.", [], (.fact "and (e) present no accident hazard to bathers."), .nonoperative, 52359⟩,
  -- Outlet openings of gratings in the overflow channel shall be at least twice the area of the outlet piping.
  ⟨.duty, "Outlet openings of gratings in the overflow channel", .yes, .no, "be at least twice the area of the outlet piping", [], (.fact "be at least twice the area of the outlet piping"), .review, 52360⟩,
  -- Drainage from the channels can be returned to the pool water recirculation system ahead of the filters (ordinarily at the balancing tanks or at pump suction), provided that, unless channels are self cleaning, provisions shall be made for diverting the channel water to waste when cleaning the channel or walkway.
  ⟨.duty, "Drainage from the channels can be returned to the pool water recirculation system ahead of the filters (ordinarily at the balancing tanks or at pump suction), provisions", (.both (.fact "provided that") (.fact "when cleaning the channel or walkway")), (.fact "unless channels are self cleaning"), "be made for diverting the channel water to waste", [], (.fact "be made for diverting the channel water to waste"), .review, 52361⟩,
  -- The overflow channel should provide an acceptable hand hold for bathers and should not be less than three inches deep.
  ⟨.procedure, "The overflow channel", .yes, .no, "provide an acceptable hand hold for bathers and should not be less than three inches deep", [], (.fact "provide an acceptable hand hold for bathers and should not be less than three inches deep"), .review, 52362⟩,
  -- (3) In all swimming, wading and special purpose pools where skimming devices are used they shall satisfy the following requirements:
  ⟨.duty, "In all swimming, wading and special purpose pools", (.fact "where skimming devices are used they"), .no, "satisfy the following requirements", [], (.fact "satisfy the following requirements"), .review, 52363⟩,
  -- (a) At least one shall be provided for each 500 square feet, or major portion thereof, of pool surface area.
  ⟨.duty, "At least one", .yes, .no, "be provided for each 500 square feet, or major portion thereof, of pool surface area", [], (.fact "be provided for each 500 square feet, or major portion thereof, of pool surface area"), .review, 52364⟩,
  -- When surface skimmers are used in special purpose pools as the sole overflow system, one surface skimmer should be provided for each 100 square feet.
  ⟨.procedure, "one surface skimmer", (.fact "When surface skimmers are used in special purpose pools as the sole overflow system"), .no, "be provided for each 100 square feet", [], (.fact "be provided for each 100 square feet"), .review, 52365⟩,
  -- (b) Each shall be automatically adjustable to variations in water level over a range of at least three inches.
  ⟨.duty, "Each", .yes, .no, "be automatically adjustable to variations in water level over a range of at least three inches", [⟨"at least three inches",.ge,3,1,"inch"⟩], (.fact "be automatically adjustable to variations in water level over a range of at least three inches"), .review, 52366⟩,
  -- (c) Eachshallbe designed witha weir length which permits a flow of not less than 20 gallons per minute per lineal foot of weir.
  ⟨.statement, "", .yes, .no, "(c) Eachshallbe designed witha weir length which permits a flow of not less than 20 gallons per minute per lineal foot of weir.", [], (.fact "(c) Eachshallbe designed witha weir length which permits a flow of not less than 20 gallons per minute per lineal foot of weir."), .nonoperative, 52367⟩,
  -- (d) Each shall be provided withaneasily removable and cleanable basket or screen through which all overflow water must pass to trap solids.
  ⟨.duty, "Each", .yes, .no, "be provided withaneasily removable and cleanable basket or screen through which all overflow water must pass to trap solids", [], (.fact "be provided withaneasily removable and cleanable basket or screen through which all overflow water must pass to trap solids"), .review, 52368⟩,
  -- (e) Each shall be equipped with a throttling device for balancing purposes.
  ⟨.duty, "Each", .yes, .no, "be equipped with a throttling device for balancing purposes", [], (.fact "be equipped with a throttling device for balancing purposes"), .review, 52369⟩,
  -- (f) Each shall be designed for a flow-through rate of at least 30 gallons per minute.
  ⟨.duty, "Each", .yes, .no, "be designed for a flow-through rate of at least 30 gallons per minute", [], (.fact "be designed for a flow-through rate of at least 30 gallons per minute"), .review, 52370⟩,
  -- The total design capacity of all skimmers inanypool shall be approximately 50% of the required filter flow of the recirculation system.
  ⟨.duty, "The total design capacity of all skimmers inanypool", .yes, .no, "be approximately 50% of the required filter flow of the recirculation system", [], (.fact "be approximately 50% of the required filter flow of the recirculation system"), .review, 52371⟩,
  -- (g) Each shall be of substantial, durable, and corrosion resistant material.
  ⟨.duty, "Each", .yes, .no, "be of substantial, durable, and corrosion resistant material", [], (.fact "be of substantial, durable, and corrosion resistant material"), .review, 52372⟩,
  -- The freeboard around any pool in which skimming devices are used shall be no more than six inches, unless a hand hold is provided.
  ⟨.duty, "The freeboard around any pool in", (.fact "which skimming devices are used"), (.fact "unless a hand hold is provided"), "be no more than six inches", [⟨"no more than six inches",.le,6,1,"inch"⟩], (.fact "be no more than six inches"), .review, 52373⟩
]
def art3966 : Article := ⟨3966,"105 CMR 435.10",art3966p0⟩

-- 105 CMR 435.11 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3967p0 : Array Rule := #[
  -- (1) The minimum depth of water in swimming pools to be used for swimming purposes shall be not less than three feet.
  ⟨.duty, "The minimum depth of water in swimming pools to be used for swimming purposes", .yes, .no, "be not less than three feet", [], (.fact "be not less than three feet"), .review, 52374⟩,
  -- In any part of the pool less than five feet in depth, slopes in the pool floor shall remain constant and shall not exceed one foot vertical in 12 feet horizontal.
  ⟨.duty, "In any part of the pool less than five feet in depth, slopes in the pool floor", .yes, .no, "remain constant and shall not exceed one foot vertical in 12 feet horizontal", [⟨"less than five feet",.lt,5,1,"feet"⟩], (.fact "remain constant and shall not exceed one foot vertical in 12 feet horizontal"), .review, 52375⟩,
  -- Exception may be made by the Board of Health for pools built principally for instruction, or in a recessed area of the main swimming pool where the pool is of any irregular shape, such as the leg of a "T", "L", or "Z".
  ⟨.permission, "Exception", (.fact "where the pool is of any irregular shape, such as the leg of a \"T\", \"L\", or \"Z\""), .no, "be made by the Board of Health for pools built principally for instruction, or in a recessed area of the main swimming pool", [], (.fact "be made by the Board of Health for pools built principally for instruction, or in a recessed area of the main swimming pool"), .review, 52376⟩,
  -- (2) In special purpose pools the maximum operational water depth shall be four feet measured from the waterline.
  ⟨.duty, "In special purpose pools the maximum operational water depth", .yes, .no, "be four feet measured from the waterline", [], (.fact "be four feet measured from the waterline"), .review, 52377⟩,
  -- The maximum depth of any seat or bench shall be two feet measured from the waterline.
  ⟨.duty, "The maximum depth of any seat or bench", .yes, .no, "be two feet measured from the waterline", [], (.fact "be two feet measured from the waterline"), .review, 52378⟩,
  -- (3) Walls of swimming pools shall be vertical or shall have a maximum vertical slope of one foot horizontal to five feet vertical.
  ⟨.duty, "Walls of swimming pools", .yes, .no, "be vertical or shall have a maximum vertical slope of one foot horizontal to five feet vertical", [], (.fact "be vertical or shall have a maximum vertical slope of one foot horizontal to five feet vertical"), .review, 52379⟩,
  -- Where pools are used for competitive swimming the walls shall be vertical for a minimum water depth of three feet six inches.
  ⟨.duty, "", (.fact "Where pools are used for competitive swimming the walls"), .no, "be vertical for a minimum water depth of three feet six inches", [], (.fact "be vertical for a minimum water depth of three feet six inches"), .review, 52380⟩,
  -- When coved construction is used to join the walls and bottom of any pool the following shall apply:
  ⟨.construction, "", (.fact "When coved construction is used to join the walls and bottom of any pool the following"), .no, "apply", [], (.fact "apply"), .review, 52381⟩,
  -- (a) At depths of from three feet to four feet six inches, the maximumradius ofcovingshall be 12 inches.
  ⟨.statement, "", .yes, .no, "(a) At depths of from three feet to four feet six inches, the maximumradius ofcovingshall be 12 inches.", [], (.fact "(a) At depths of from three feet to four feet six inches, the maximumradius ofcovingshall be 12 inches."), .nonoperative, 52382⟩,
  -- (b) At depths greater than four feet six inches, the radius of coving joining the wall and floor at any point shall be equal to not more than the depth of the pool at that point minus two feet six inches.
  ⟨.duty, "At depths greater than four feet six inches, the radius of coving joining the wall and floor at any point", .yes, .no, "be equal to not more than the depth of the pool at that point minus two feet six inches", [⟨"greater than four feet six inches",.gt,9,2,"feet"⟩], (.fact "be equal to not more than the depth of the pool at that point minus two feet six inches"), .review, 52383⟩,
  -- Noledges or any other abrupt change in the wall slope shall be allowed except for reasonablefillets or coving where the wall joins the pool bottom.
  ⟨.duty, "Noledges or any other abrupt change in the wall slope", .yes, (.fact "except for reasonablefillets or coving where the wall joins the pool bottom"), "be allowed", [], (.fact "be allowed"), .review, 52384⟩,
  -- Plane surfaces tangent to allowable coving may be used in lieu of curves.
  ⟨.permission, "Plane surfaces tangent to allowable coving", .yes, .no, "be used in lieu of curves", [], (.fact "be used in lieu of curves"), .review, 52385⟩,
  -- (4) Notwithstanding the provisions of 105 CMR 435.11(3), a safety ledge not more than four inches in width and located about four feet six inches below the pool water surface may be permitted, provided it is sloped slightly toward the center of the pool to prevent dirt accumulation.
  ⟨.permission, "a safety ledge not more than four inches in width and located about four feet six inches below the pool water surface", (.fact "Notwithstanding the provisions of 105 CMR 435.11(3)"), .no, "be permitted, provided it is sloped slightly toward the center of the pool to prevent dirt accumulation", [⟨"not more than four inches",.le,4,1,"inch"⟩], (.fact "be permitted, provided it is sloped slightly toward the center of the pool to prevent dirt accumulation"), .review, 52386⟩
]
def art3967 : Article := ⟨3967,"105 CMR 435.11",art3967p0⟩

-- 105 CMR 435.12 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3968p0 : Array Rule := #[
  -- (1) The water depthofevery swimming pool shall be plainly marked on the pool deck at the edge of the pooland onthe verticalpool walls, at or above the water surface.
  ⟨.duty, "The water depthofevery swimming pool", .yes, .no, "be plainly marked on the pool deck at the edge of the pooland onthe verticalpool walls, at or above the water surface", [], (.fact "be plainly marked on the pool deck at the edge of the pooland onthe verticalpool walls, at or above the water surface"), .review, 52387⟩,
  -- Where depth markings cannot be placed on the vertical walls above the water level, other means shall be used so that the markings are clearly visible to persons in the pool.
  ⟨.ban, "", (.fact "Where depth markings"), .no, "be placed on the vertical walls above the water level, other means shall be used so that the markings are clearly visible to persons in the pool", [], (.fact "be placed on the vertical walls above the water level, other means shall be used so that the markings are clearly visible to persons in the pool"), .review, 52388⟩,
  -- Markings shall be in dark colors, a minimum of four inches high, spaced at one-foot depth intervals in the shallow portion of the pool to a depth of five feet, and then at appropriate places of not more than 25 foot intervals around the deep portion of the pool.
  ⟨.duty, "Markings", .yes, .no, "be in dark colors, a minimum of four inches high, spaced at one-foot depth intervals in the shallow portion of the pool to a depth of five feet, and then at appropriate places of not more than 25 foot intervals around the deep portion of the pool", [], (.fact "be in dark colors, a minimum of four inches high, spaced at one-foot depth intervals in the shallow portion of the pool to a depth of five feet, and then at appropriate places of not more than 25 foot intervals around the deep portion of the pool"), .review, 52389⟩,
  -- When non-swimmers use a pool, a polyethylene line with floats shall separate the non-swimmer area from deeper water.
  ⟨.duty, "a polyethylene line with floats", (.fact "When non-swimmers use a pool"), .no, "separate the non-swimmer area from deeper water", [], (.fact "separate the non-swimmer area from deeper water"), .draft, 52390⟩,
  -- (2) All painted swimming, wading and special purpose poolsconstructed,or drainedafter the effective date of these regulations shallhavethe boundary line between the shallow and deep areas marked with a four-inch stripe of contrasting color on the floor and walls of the pool.
  ⟨.statement, "", .yes, .no, "(2) All painted swimming, wading and special purpose poolsconstructed,or drainedafter the effective date of these regulations shallhavethe boundary line between the shallow and deep areas marked with a four-inch stripe of contrasting color on the floor and walls of the pool.", [], (.fact "(2) All painted swimming, wading and special purpose poolsconstructed,or drainedafter the effective date of these regulations shallhavethe boundary line between the shallow and deep areas marked with a four-inch stripe of contrasting color on the floor and walls of the pool."), .nonoperative, 52391⟩,
  -- Ledges and step edges shall also be marked with a four-inch stripe of contrasting color.
  ⟨.duty, "Ledges and step edges", .yes, .no, "also be marked with a four-inch stripe of contrasting color", [], (.fact "also be marked with a four-inch stripe of contrasting color"), .draft, 52392⟩,
  -- (3) All tiled swimming, wading and special purpose pools constructed or drainedafter theeffectivedate of these regulations for routine re-grouting or tile work shall have a boundary line between the shallow and deep areas installed witha four inch stripe of contrasting color on the floor and walls of the pool.
  ⟨.duty, "All tiled swimming, wading and special purpose pools constructed or drainedafter theeffectivedate of these regulations for routine re-grouting or tile work", .yes, .no, "have a boundary line between the shallow and deep areas installed witha four inch stripe of contrasting color on the floor and walls of the pool", [], (.fact "have a boundary line between the shallow and deep areas installed witha four inch stripe of contrasting color on the floor and walls of the pool"), .review, 52393⟩,
  -- Ledges and step edges shall also be marked with a four inch stripe of contrasting color.
  ⟨.duty, "Ledges and step edges", .yes, .no, "also be marked with a four inch stripe of contrasting color", [], (.fact "also be marked with a four inch stripe of contrasting color"), .draft, 52394⟩
]
def art3968 : Article := ⟨3968,"105 CMR 435.12",art3968p0⟩

-- 105 CMR 435.13 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3969p0 : Array Rule := #[
  -- (1) Walkways shall be continuous around the pool with a minimum width of four feet of unobstructed clear distance including a curb at the pool edge, if such a curb is used.
  ⟨.duty, "Walkways", (.fact "if such a curb is used"), .no, "be continuous around the pool with a minimum width of four feet of unobstructed clear distance including a curb at the pool edge", [], (.fact "be continuous around the pool with a minimum width of four feet of unobstructed clear distance including a curb at the pool edge"), .review, 52395⟩,
  -- Walkways of a width ofeight feet are desirable.
  ⟨.statement, "", .yes, .no, "Walkways of a width ofeight feet are desirable.", [], (.fact "Walkways of a width ofeight feet are desirable."), .nonoperative, 52396⟩,
  -- A minimum of three feet walk width shall be provided around any piece of diving equipment.
  ⟨.duty, "A minimum of three feet walk width", .yes, .no, "be provided around any piece of diving equipment", [], (.fact "be provided around any piece of diving equipment"), .review, 52397⟩,
  -- All walks, decks, and terraces shall have a minimum slope of ¼ inch per foot toward adequate drains or points at which the water will have a free unobstructed flow away from the pool to approved points of disposal.
  ⟨.duty, "All walks, decks, and terraces", .yes, .no, "have a minimum slope of ¼ inch per foot toward adequate drains or points at which the water will have a free unobstructed flow away from the pool to approved points of disposal", [], (.fact "have a minimum slope of ¼ inch per foot toward adequate drains or points at which the water will have a free unobstructed flow away from the pool to approved points of disposal"), .review, 52398⟩,
  -- (2) All walkway and deck surfaces shall be furnished with a slip resistant non-abrasive surface.
  ⟨.duty, "All walkway and deck surfaces", .yes, .no, "be furnished with a slip resistant non-abrasive surface", [], (.fact "be furnished with a slip resistant non-abrasive surface"), .review, 52399⟩
]
def art3969 : Article := ⟨3969,"105 CMR 435.13",art3969p0⟩

-- 105 CMR 435.14 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3970p0 : Array Rule := #[
  -- (1) A minimum of one ladder shall be provided for each 75 feet of swimming pool perimeter, and not less than two such devices shall be provided at any pool.
  ⟨.duty, "A minimum of one ladder", .yes, .no, "be provided for each 75 feet of swimming pool perimeter, and not less than two such devices shall be provided at any pool", [], (.fact "be provided for each 75 feet of swimming pool perimeter, and not less than two such devices shall be provided at any pool"), .review, 52400⟩,
  -- If step-holes are provided in lieu of ladders, they shall be readily cleanable and sloped slightly, or provided withdrainholes, to prevent accumulation of dirt.
  ⟨.duty, "they", (.fact "If step-holes are provided in lieu of ladders"), .no, "be readily cleanable and sloped slightly, or provided withdrainholes, to prevent accumulation of dirt", [], (.fact "be readily cleanable and sloped slightly, or provided withdrainholes, to prevent accumulation of dirt"), .review, 52401⟩,
  -- A suitable handrail extending to the pool deck or curb shall be provided at each side of each ladder or step-holes.
  ⟨.duty, "A suitable handrail extending to the pool deck or curb", .yes, .no, "be provided at each side of each ladder or step-holes", [], (.fact "be provided at each side of each ladder or step-holes"), .review, 52402⟩,
  -- Recessed stairsteps may be substituted for ladders or step holes.
  ⟨.permission, "Recessed stairsteps", .yes, .no, "be substituted for ladders or step holes", [], (.fact "be substituted for ladders or step holes"), .review, 52403⟩,
  -- A suitable handrail shall be provided at one side or in the center of stairsteps.
  ⟨.duty, "A suitable handrail", .yes, .no, "be provided at one side or in the center of stairsteps", [], (.fact "be provided at one side or in the center of stairsteps"), .review, 52404⟩,
  -- (2) For eachspecialpurpose poola minimumofone handrail or ladder equivalent shall be provided, or there shall be a deck designed to facilitate safe entry or exit.
  ⟨.duty, "For eachspecialpurpose poola minimumofone handrail or ladder equivalent", .yes, .no, "be provided, or there shall be a deck designed to facilitate safe entry or exit", [], (.fact "be provided, or there shall be a deck designed to facilitate safe entry or exit"), .review, 52405⟩
]
def art3970 : Article := ⟨3970,"105 CMR 435.14",art3970p0⟩

-- 105 CMR 435.15 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3971p0 : Array Rule := #[
  -- (1) Diving equipment shall be rigidly constructed and properly anchored with sufficient bracing to insure stability under the heaviest reasonable load.
  ⟨.duty, "Diving equipment", .yes, .no, "be rigidly constructed and properly anchored with sufficient bracing to insure stability under the heaviest reasonable load", [], (.fact "be rigidly constructed and properly anchored with sufficient bracing to insure stability under the heaviest reasonable load"), .review, 52406⟩,
  -- Diving boards shall be of sound construction, free from splinters or dangerous cracks, and shall be capable of supporting the heaviest load under conditions of reasonable use.
  ⟨.duty, "Diving boards", .yes, .no, "be of sound construction, free from splinters or dangerous cracks, and shall be capable of supporting the heaviest load under conditions of reasonable use", [], (.both (.fact "be of sound construction, free from splinters or dangerous cracks,") (.fact "be capable of supporting the heaviest load under conditions of reasonable use")), .review, 52407⟩,
  -- Diving boards and platforms shall be covered or finished with durable non-slip material.
  ⟨.duty, "Diving boards and platforms", .yes, .no, "be covered or finished with durable non-slip material", [], (.fact "be covered or finished with durable non-slip material"), .review, 52408⟩,
  -- (2) Diving areas constructed or approved for construction prior to April 1, 1998 shall conform with the requirements of 105 CMR 435.00 in effect at the time of construction and/or approval.
  ⟨.duty, "Diving areas constructed or approved for construction prior to April 1, 1998", .yes, .no, "conform with the requirements of 105 CMR 435.00 in effect at the time of construction and/or approval", [], (.fact "conform with the requirements of 105 CMR 435.00 in effect at the time of construction and/or approval"), .review, 52409⟩,
  -- (3) No diving board or platform more than one meter above the pool water levelshall be permitted for general public use in any swimming pool.
  ⟨.statement, "", .yes, .no, "(3) No diving board or platform more than one meter above the pool water levelshall be permitted for general public use in any swimming pool.", [], (.fact "(3) No diving board or platform more than one meter above the pool water levelshall be permitted for general public use in any swimming pool."), .nonoperative, 52410⟩,
  -- At least 13 feet of free and unobstructed head room shall be provided above diving boards and platforms.
  ⟨.duty, "At least 13 feet of free and unobstructed head room", .yes, .no, "be provided above diving boards and platforms", [⟨"At least 13 feet",.ge,13,1,"feet"⟩], (.fact "be provided above diving boards and platforms"), .review, 52411⟩,
  -- This distance shall be measured from the center of the front end of the board and shall extend horizontally at least eight feet behind, eight feet to each side, and 16 feet ahead of the front of the diving board.
  ⟨.duty, "This distance", .yes, .no, "be measured from the center of the front end of the board and shall extend horizontally at least eight feet behind, eight feet to each side, and 16 feet ahead of the front of the diving board", [⟨"at least eight feet",.ge,8,1,"feet"⟩], (.both (.fact "be measured from the center of the front end of the board") (.fact "extend horizontally at least eight feet behind, eight feet to each side, and 16 feet ahead of the front of the diving board")), .review, 52412⟩,
  -- (4) Diving areas approved for competitive diving shall be in compliance with the standards of the Federation Internationale DeNation Ameteur (FINA), U.S.
  ⟨.duty, "Diving areas approved for competitive diving", .yes, .no, "be in compliance with the standards of the Federation Internationale DeNation Ameteur (FINA), U.S", [], (.fact "be in compliance with the standards of the Federation Internationale DeNation Ameteur (FINA), U.S"), .review, 52413⟩,
  -- Diving, Inc., or the National College Athletic Association (NCAA).
  ⟨.statement, "", .yes, .no, "Diving, Inc., or the National College Athletic Association (NCAA).", [], (.fact "Diving, Inc., or the National College Athletic Association (NCAA)."), .nonoperative, 52414⟩,
  -- (5) Platforms and diving equipment which are one meter or higher shall be protected with guard rails.
  ⟨.duty, "Platforms and diving equipment", (.fact "which are one meter or higher"), .no, "be protected with guard rails", [], (.fact "be protected with guard rails"), .review, 52415⟩,
  -- The required guard rails shallextend at least 30 inches above the diving board and extend to the edge of the pool wall.
  ⟨.statement, "", .yes, .no, "The required guard rails shallextend at least 30 inches above the diving board and extend to the edge of the pool wall.", [⟨"at least 30 inches",.ge,30,1,"inch"⟩], (.fact "The required guard rails shallextend at least 30 inches above the diving board and extend to the edge of the pool wall."), .nonoperative, 52416⟩,
  -- All platform or diving equipment higher than one meter shall have guard rails which extend at least 36 inches above the diving board and extend to the edge of the pool wall.
  ⟨.duty, "All platform or diving equipment higher than one meter", .yes, .no, "have guard rails which extend at least 36 inches above the diving board and extend to the edge of the pool wall", [⟨"at least 36 inches",.ge,36,1,"inch"⟩], (.fact "have guard rails which extend at least 36 inches above the diving board and extend to the edge of the pool wall"), .review, 52417⟩
]
def art3971 : Article := ⟨3971,"105 CMR 435.15",art3971p0⟩

-- 105 CMR 435.16 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3972p0 : Array Rule := #[
  -- Water to be used in any swimming, wading or special purpose pool shall be obtained froma source approved by the Board of Health.
  ⟨.duty, "Water to be used in any swimming, wading or special purpose pool", .yes, .no, "be obtained froma source approved by the Board of Health", [], (.fact "be obtained froma source approved by the Board of Health"), .review, 52418⟩
]
def art3972 : Article := ⟨3972,"105 CMR 435.16",art3972p0⟩

-- 105 CMR 435.17 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3973p0 : Array Rule := #[
  -- (1) All public and semi-public swimming pools when open for use shallbe under the management of a supervisor, who shall be responsible for all phases of the pool operation.
  ⟨.duty, "All public and semi-public swimming pools", (.both (.fact "when open for use shallbe under the management of a supervisor") (.fact "who")), .no, "be responsible for all phases of the pool operation", [], (.fact "be responsible for all phases of the pool operation"), .review, 52419⟩,
  -- The pool supervisor may be the property owner, a facility employee or an employee of a contracted pool service.
  ⟨.permission, "The pool supervisor", .yes, .no, "be the property owner, a facility employee or an employee of a contracted pool service", [], (.fact "be the property owner, a facility employee or an employee of a contracted pool service"), .review, 52420⟩,
  -- The pool supervisor shall be available to respond to mechanical and maintenance problems, and to detect the potential of such problems before they occur.
  ⟨.duty, "The pool supervisor", .yes, .no, "be available to respond to mechanical and maintenance problems, and to detect the potential of such problems before they occur", [], (.fact "be available to respond to mechanical and maintenance problems, and to detect the potential of such problems before they occur"), .review, 52421⟩,
  -- It is not required that the pool supervisor be on the premises at all times.
  ⟨.statement, "", .yes, .no, "It is not required that the pool supervisor be on the premises at all times.", [], (.fact "It is not required that the pool supervisor be on the premises at all times."), .nonoperative, 52422⟩,
  -- The pool supervisor shall be: (a) at least 21 years of age,
  ⟨.duty, "The pool supervisor", .yes, .no, "be: (a) at least 21 years of age", [⟨"at least 21 years",.ge,21,1,"year"⟩], (.fact "be: (a) at least 21 years of age"), .review, 52423⟩,
  -- (b) knowledgeable of 105 CMR 435.00, and
  ⟨.statement, "", .yes, .no, "(b) knowledgeable of 105 CMR 435.00, and", [], (.fact "(b) knowledgeable of 105 CMR 435.00, and"), .nonoperative, 52424⟩,
  -- (c) responsible for all phases of the operation.
  ⟨.statement, "", .yes, .no, "(c) responsible for all phases of the operation.", [], (.fact "(c) responsible for all phases of the operation."), .nonoperative, 52425⟩,
  -- (2) Effective January1, 1999 the pool supervisor of all public and semi-public swimming pools shall have successfully completed a course in the safe and effective operation and maintenance of swimming pools as evidenced by certification as a Pool Operator from the YMCA, the National Swimming Pool Foundation, or from any other organization providing equivalent training, subject to the approval of the Department.
  ⟨.duty, "Effective January1, 1999 the pool supervisor of all public and semi-public swimming pools", (.fact "subject to the approval of the Department"), .no, "have successfully completed a course in the safe and effective operation and maintenance of swimming pools as evidenced by certification as a Pool Operator from the YMCA, the National Swimming Pool Foundation, or from any other organization providing equivalent training", [], (.fact "have successfully completed a course in the safe and effective operation and maintenance of swimming pools as evidenced by certification as a Pool Operator from the YMCA, the National Swimming Pool Foundation, or from any other organization providing equivalent training"), .review, 52426⟩,
  -- (3) The pool supervisor shall ensure that on-site pool personnel are adequately trained in the safe, sanitary and effective operation of the pool and its equipment.
  ⟨.duty, "The pool supervisor", .yes, .no, "ensure that on-site pool personnel are adequately trained in the safe, sanitary and effective operation of the pool and its equipment", [], (.fact "ensure that on-site pool personnel are adequately trained in the safe, sanitary and effective operation of the pool and its equipment"), .review, 52427⟩,
  -- Training may be in the form of verbal and/or written instruction.
  ⟨.permission, "Training", .yes, .no, "be in the form of verbal and/or written instruction", [], (.fact "be in the form of verbal and/or written instruction"), .review, 52428⟩,
  -- The training must include at a minimum the following:
  ⟨.duty, "The training", .yes, .no, "include at a minimum the following", [], (.fact "include at a minimum the following"), .review, 52429⟩,
  -- (a) an explanation of the filtration and recirculation system;
  ⟨.statement, "", .yes, .no, "(a) an explanation of the filtration and recirculation system;", [], (.fact "(a) an explanation of the filtration and recirculation system;"), .nonoperative, 52430⟩,
  -- (b) pool water disinfection and control agents;
  ⟨.statement, "", .yes, .no, "(b) pool water disinfection and control agents;", [], (.fact "(b) pool water disinfection and control agents;"), .nonoperative, 52431⟩,
  -- (c) pool water chemistry and testing;
  ⟨.statement, "", .yes, .no, "(c) pool water chemistry and testing;", [], (.fact "(c) pool water chemistry and testing;"), .nonoperative, 52432⟩,
  -- (d) record keeping as required by 105 CMR 435.21(5);
  ⟨.statement, "", .yes, .no, "(d) record keeping as required by 105 CMR 435.21(5);", [], (.fact "(d) record keeping as required by 105 CMR 435.21(5);"), .nonoperative, 52433⟩,
  -- (e) water quality chemicals; (f) proper health and safety precautions when handling pool chemicals and equipment;
  ⟨.statement, "", .yes, .no, "(e) water quality chemicals; (f) proper health and safety precautions when handling pool chemicals and equipment;", [], (.fact "(e) water quality chemicals; (f) proper health and safety precautions when handling pool chemicals and equipment;"), .nonoperative, 52434⟩,
  -- (g) cross connection control; and
  ⟨.statement, "", .yes, .no, "(g) cross connection control; and", [], (.fact "(g) cross connection control; and"), .nonoperative, 52435⟩,
  -- (h) first aid and safety equipment
  ⟨.statement, "", .yes, .no, "(h) first aid and safety equipment", [], (.fact "(h) first aid and safety equipment"), .nonoperative, 52436⟩,
  -- (4) If required by the Board of Health, there shall be at least one trained person on the premises at alltimes that the pool is open.
  ⟨.duty, "there", (.fact "If required by the Board of Health"), .no, "be at least one trained person on the premises at alltimes that the pool is open", [], (.fact "be at least one trained person on the premises at alltimes that the pool is open"), .review, 52437⟩,
  -- This individual may be the pool supervisor, a lifeguard, a poolattendant or any other trained person.
  ⟨.permission, "This individual", .yes, .no, "be the pool supervisor, a lifeguard, a poolattendant or any other trained person", [], (.fact "be the pool supervisor, a lifeguard, a poolattendant or any other trained person"), .review, 52438⟩,
  -- The board when determining whether there is a need for the trained person, and the minimum training or certification requirements for this person, shall take into account the size and capacity of the pool(s), the average attendance, the complexity of the disinfection equipment, and the facility’s history of compliance with the regulations.
  ⟨.duty, "The board and the minimum training or certification requirements for this person", (.fact "when determining whether there is a need for the trained person"), .no, "take into account the size and capacity of the pool(s), the average attendance, the complexity of the disinfection equipment, and the facility’s history of compliance with the regulations", [], (.fact "take into account the size and capacity of the pool(s), the average attendance, the complexity of the disinfection equipment, and the facility’s history of compliance with the regulations"), .review, 52439⟩,
  -- (5) The pool supervisor shall conduct a site visit to the pool at least once a week to ensure the pool is being operated in a safe and sanitary manner.
  ⟨.duty, "The pool supervisor", .yes, .no, "conduct a site visit to the pool at least once a week to ensure the pool is being operated in a safe and sanitary manner", [], (.fact "conduct a site visit to the pool at least once a week to ensure the pool is being operated in a safe and sanitary manner"), .review, 52440⟩,
  -- The pool supervisor shall record the findings of his/her site visit in the records required to be maintained by 105 CMR 435.21(5).
  ⟨.duty, "The pool supervisor", .yes, .no, "record the findings of his/her site visit in the records required to be maintained by 105 CMR 435.21(5)", [], (.fact "record the findings of his/her site visit in the records required to be maintained by 105 CMR 435.21(5)"), .review, 52441⟩
]
def art3973 : Article := ⟨3973,"105 CMR 435.17",art3973p0⟩

-- 105 CMR 435.21 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3974p0 : Array Rule := #[
  -- (1) No person shall operate or maintain any swimming, wading or special purpose pool without obtaining a permit from the Board of Health on a form prescribed by the Commissioner of Public Health.
  ⟨.ban, "person", .yes, .no, "operate or maintain any swimming, wading or special purpose pool without obtaining a permit from the Board of Health on a form prescribed by the Commissioner of Public Health", [], (.fact "operate or maintain any swimming, wading or special purpose pool without obtaining a permit from the Board of Health on a form prescribed by the Commissioner of Public Health"), .review, 52442⟩,
  -- The permit shall state the method of water treatment, the number of trained lifeguards required and the maximum number of people allowed in the water at any time (see 105 CMR 435.27).
  ⟨.duty, "The permit", .yes, .no, "state the method of water treatment, the number of trained lifeguards required and the maximum number of people allowed in the water at any time (see 105 CMR 435.27)", [], (.fact "state the method of water treatment, the number of trained lifeguards required and the maximum number of people allowed in the water at any time (see 105 CMR 435.27)"), .review, 52443⟩,
  -- The permit shall be subject to the requirements of 105 CMR 435.00 and to any regulations as may be adopted by the Board of Health, provided, however, that said local board of health regulations shall not be applicable to a state owned or operated swimming, wading or special purpose pool.
  ⟨.status, "The permit", (.fact "subject to the requirements of 105 CMR 435.00 and to any regulations as may be adopted by the Board of Health, provided, however, that said local board of health regulations shall not be applicable to a state owned or operated swimming, wading or special purpose pool"), .no, "shall be", [], (.fact "shall be"), .review, 52444⟩,
  -- A Board of Health may issue a permit with any desired restrictions for the use of any swimming, wading or specialpurpose poolwhichfails to meet the requirements for design or construction if the pool was in use prior to April 30, 1964 and if such failure does not materially impair the safety or sanitary operation of the pool.
  ⟨.permission, "A Board of Health", (.both (.fact "if the pool was in use prior to April 30, 1964") (.fact "if such failure does not materially impair the safety or sanitary operation of the pool")), .no, "issue a permit with any desired restrictions for the use of any swimming, wading or specialpurpose poolwhichfails to meet the requirements for design or construction", [], (.fact "issue a permit with any desired restrictions for the use of any swimming, wading or specialpurpose poolwhichfails to meet the requirements for design or construction"), .review, 52445⟩,
  -- (2) The operator shall post the permit in a conspicuous location near the swimming, wading or special purpose pool.
  ⟨.duty, "The operator", .yes, .no, "post the permit in a conspicuous location near the swimming, wading or special purpose pool", [], (.fact "post the permit in a conspicuous location near the swimming, wading or special purpose pool"), .review, 52446⟩,
  -- (3) Allpermits shallexpire no more than 12 months following the date of issue, and may be revoked for cause at any time by the Board of Health (see 105 CMR 435.42).
  ⟨.permission, "Allpermits shallexpire no more than 12 months following the date of issue, and", .yes, .no, "be revoked for cause at any time by the Board of Health (see 105 CMR 435.42)", [⟨"no more than 12 months",.le,12,1,"month"⟩], (.fact "be revoked for cause at any time by the Board of Health (see 105 CMR 435.42)"), .review, 52447⟩,
  -- The Board of Health may issue a permit for less than one year in those instances where there is only seasonal use of the swimming, wading or special purpose pool.
  ⟨.permission, "The Board of Health", (.fact "where there is only seasonal use of the swimming, wading or special purpose pool"), .no, "issue a permit for less than one year in those instances", [⟨"less than one year",.lt,1,1,"year"⟩], (.fact "issue a permit for less than one year in those instances"), .review, 52448⟩,
  -- (4) Application for a permit shall be made to the Board of Health at least 15 days before the expiration of a permit, or otherwise at least 15 days before the opening of the swimming, wading or special purpose pool.
  ⟨.duty, "Application for a permit", .yes, .no, "be made to the Board of Health at least 15 days before the expiration of a permit, or otherwise at least 15 days before the opening of the swimming, wading or special purpose pool", [⟨"at least 15 days",.ge,15,1,"day"⟩, ⟨"at least 15 days",.ge,15,1,"day"⟩], (.fact "be made to the Board of Health at least 15 days before the expiration of a permit, or otherwise at least 15 days before the opening of the swimming, wading or special purpose pool"), .review, 52449⟩,
  -- (5) The operator shall maintain a current written record of all data pertaining to the operation and condition of the pool and s/he shall keep it available for inspection by the Board of Health at all reasonable times.
  ⟨.duty, "The operator", .yes, .no, "maintain a current written record of all data pertaining to the operation and condition of the pool and s/he shall keep it available for inspection by the Board of Health at all reasonable times", [], (.fact "maintain a current written record of all data pertaining to the operation and condition of the pool and s/he shall keep it available for inspection by the Board of Health at all reasonable times"), .review, 52450⟩,
  -- The record shallinclude dailyattendance, amounts and types of chemicals used daily, results of chemical and bacteriological tests, dates and times of emptying and cleaning the pool and backwashing of filters, the daily number of hours of operation of purification equipment, and any other pertinent information which the Board of Health may require.
  ⟨.permission, "The record shallinclude dailyattendance, amounts and types of chemicals used daily, results of chemical and bacteriological tests, dates and times of emptying and cleaning the pool and backwashing of filters, the daily number of hours of operation of purification equipment, and any other pertinent information", (.fact "which the Board of Health"), .no, "require", [], (.fact "require"), .review, 52451⟩,
  -- The records shall be initialed by the person making the required tests.
  ⟨.duty, "The records", .yes, .no, "be initialed by the person making the required tests", [], (.fact "be initialed by the person making the required tests"), .review, 52452⟩
]
def art3974 : Article := ⟨3974,"105 CMR 435.21",art3974p0⟩

-- 105 CMR 435.22 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3975p0 : Array Rule := #[
  -- (1) No personhavinga communicable disease shall be employed or work at a swimming, wadingor special purpose pool.
  ⟨.ban, "personhavinga communicable disease", .yes, .no, "be employed or work at a swimming, wadingor special purpose pool", [], (.fact "be employed or work at a swimming, wadingor special purpose pool"), .review, 52453⟩,
  -- (2) The following regulations shall be enforced by the operator:
  ⟨.duty, "The following regulations", .yes, .no, "be enforced by the operator", [], (.fact "be enforced by the operator"), .review, 52454⟩,
  -- (a) No bather shall enter the pool unless he first takes a cleansing shower.
  ⟨.ban, "bather", .yes, (.fact "unless he first takes a cleansing shower"), "enter the pool", [], (.fact "enter the pool"), .draft, 52455⟩,
  -- (b) No bather shall wear a bathing suit that is unclean.
  ⟨.ban, "bather", .yes, .no, "wear a bathing suit that is unclean", [], (.fact "wear a bathing suit that is unclean"), .draft, 52456⟩,
  -- (c) No person suffering from a fever, cough, cold, inflammation of the eyes, nasal or ear discharges, or any communicable disease shall be allowed the use of the pool.
  ⟨.ban, "person suffering from a fever, cough, cold, inflammation of the eyes, nasal or ear discharges, or any communicable disease", .yes, .no, "be allowed the use of the pool", [], (.fact "be allowed the use of the pool"), .review, 52457⟩,
  -- (d) No person with sores or other evidence of skin disease, or who is wearing a bandage or medical covering of any kind, shall be allowed the use of the pool.
  ⟨.ban, "person with sores or other evidence of skin disease, or", (.fact "who is wearing a bandage or medical covering of any kind"), .no, "be allowed the use of the pool", [], (.fact "be allowed the use of the pool"), .review, 52458⟩,
  -- (e) No person shall spit in or in any other way contaminate the pool, or its floors, walkways, aisles, or dressing rooms.
  ⟨.ban, "person", .yes, .no, "spit in or in any other way contaminate the pool, or its floors, walkways, aisles, or dressing rooms", [], (.fact "spit in or in any other way contaminate the pool, or its floors, walkways, aisles, or dressing rooms"), .review, 52459⟩,
  -- (f) No glass, withthe exception of shatterproof light shields, shall be permitted in the pool or on walkways within eight feet of the pool.
  ⟨.ban, "glass, withthe exception of shatterproof light shields", .yes, .no, "be permitted in the pool or on walkways within eight feet of the pool", [], (.fact "be permitted in the pool or on walkways within eight feet of the pool"), .review, 52460⟩,
  -- (g) No person shall bring or throw into the pool any object that may in any way carry contamination or endanger the safety of bathers.
  ⟨.ban, "person", .yes, .no, "bring or throw into the pool any object that may in any way carry contamination or endanger the safety of bathers", [], (.fact "bring or throw into the pool any object that may in any way carry contamination or endanger the safety of bathers"), .review, 52461⟩,
  -- (3) The operator shall cause a sign to be placed at the entrance of the pool enclosure, or on a wall of the dressing room where one is provided, which reads substantially as follows: "All persons are required to take a cleansing shower bath before entering the pool." "No person with a communicable disease is allowed to use the pool."
  ⟨.duty, "The operator", (.fact "where one is provided, which reads substantially as follows: \"All persons are required to take a cleansing shower bath before entering the pool.\" \"No person with a communicable disease is allowed to use the pool.\""), .no, "cause a sign to be placed at the entrance of the pool enclosure, or on a wall of the dressing room", [], (.fact "cause a sign to be placed at the entrance of the pool enclosure, or on a wall of the dressing room"), .review, 52462⟩,
  -- (4) The operator of special purpose pools shallinclude onthe sign required in 105 CMR 435.22(3) the following warnings:
  ⟨.statement, "", .yes, .no, "(4) The operator of special purpose pools shallinclude onthe sign required in 105 CMR 435.22(3) the following warnings:", [], (.fact "(4) The operator of special purpose pools shallinclude onthe sign required in 105 CMR 435.22(3) the following warnings:"), .nonoperative, 52463⟩,
  -- (a) Do not use when alone. (b) Do not use while under the influence of alcohol, anticoagulants, antihistamines, vasoconstrictors, vasodialators, stimulants, hypnotics, narcotics or tranquilizers.
  ⟨.statement, "", .yes, .no, "(a) Do not use when alone. (b) Do not use while under the influence of alcohol, anticoagulants, antihistamines, vasoconstrictors, vasodialators, stimulants, hypnotics, narcotics or tranquilizers.", [], (.fact "(a) Do not use when alone. (b) Do not use while under the influence of alcohol, anticoagulants, antihistamines, vasoconstrictors, vasodialators, stimulants, hypnotics, narcotics or tranquilizers."), .nonoperative, 52464⟩,
  -- (c) Elderly persons, pregnant women, and persons suffering from heart disease, diabetes, high or low blood pressure should not use this pool until they consult with their physician.
  ⟨.procedure, "Elderly persons, pregnant women, and persons suffering from heart disease, diabetes, high or low blood pressure", .yes, .no, "use this pool until they consult with their physician", [], (.fact "use this pool until they consult with their physician"), .review, 52465⟩,
  -- (d) Do not use the pool when the water temperature is greater than 104°F.
  ⟨.statement, "", .yes, .no, "(d) Do not use the pool when the water temperature is greater than 104°F.", [], (.fact "(d) Do not use the pool when the water temperature is greater than 104°F."), .nonoperative, 52466⟩,
  -- (e) Observe a reasonable time limit (e.g., ten minutes), then shower, cool down, and, if you wish, return for another brief stay.
  ⟨.statement, "", .yes, .no, "(e) Observe a reasonable time limit (e.g., ten minutes), then shower, cool down, and, if you wish, return for another brief stay.", [], (.fact "(e) Observe a reasonable time limit (e.g., ten minutes), then shower, cool down, and, if you wish, return for another brief stay."), .nonoperative, 52467⟩,
  -- Long exposure may result in nausea, dizziness or fainting.
  ⟨.permission, "Long exposure", .yes, .no, "result in nausea, dizziness or fainting", [], (.fact "result in nausea, dizziness or fainting"), .review, 52468⟩,
  -- (f) The use of oils and body lotion by bathers is prohibited.
  ⟨.ban, "The use of oils and body lotion by bathers", .yes, .no, "(f) The use of oils and body lotion by bathers is prohibited.", [], (.fact "(f) The use of oils and body lotion by bathers is prohibited."), .review, 52469⟩,
  -- (5) The operator of special purpose pools shall provide a permanently mounted clock, with a large dial, located as to be easily readable by bathers at the pool.
  ⟨.duty, "The operator of special purpose pools", .yes, .no, "provide a permanently mounted clock, with a large dial, located as to be easily readable by bathers at the pool", [], (.fact "provide a permanently mounted clock, with a large dial, located as to be easily readable by bathers at the pool"), .draft, 52470⟩
]
def art3975 : Article := ⟨3975,"105 CMR 435.22",art3975p0⟩

-- 105 CMR 435.23 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3976p0 : Array Rule := #[
  -- (1) The operator shall provide one or more lifeguards 16 years of age or older if the Board of Health determines that they are necessary for the safe use of the swimming or wading pool.
  ⟨.duty, "The operator", (.fact "if the Board of Health determines that they are necessary for the safe use of the swimming or wading pool"), .no, "provide one or more lifeguards 16 years of age or older", [], (.fact "provide one or more lifeguards 16 years of age or older"), .review, 52471⟩,
  -- The Board, when determining whether there is a need for one or more lifeguards and the number of on-duty lifeguards to be present at the pool at any one time, shall take into account the size, shape and capacity of the swimming or wading pool.
  ⟨.duty, "The Board", (.fact "when determining whether there is a need for one or more lifeguards and the number of on-duty lifeguards to be present at the pool at any one time"), .no, "take into account the size, shape and capacity of the swimming or wading pool", [], (.fact "take into account the size, shape and capacity of the swimming or wading pool"), .review, 52472⟩,
  -- As a guideline, it is suggested that one lifeguard be provided for each 25 bathers.
  ⟨.statement, "", .yes, .no, "As a guideline, it is suggested that one lifeguard be provided for each 25 bathers.", [], (.fact "As a guideline, it is suggested that one lifeguard be provided for each 25 bathers."), .nonoperative, 52473⟩,
  -- All lifeguards shall hold the following certifications:
  ⟨.duty, "All lifeguards", .yes, .no, "hold the following certifications", [], (.fact "hold the following certifications"), .review, 52474⟩,
  -- (a) a current Red Cross Lifeguard Training Certificate, or Royal Bronze Medallion, or BoyScouts of America Lifeguard Certificate or National Y.M.C.A.
  ⟨.statement, "", .yes, .no, "(a) a current Red Cross Lifeguard Training Certificate, or Royal Bronze Medallion, or BoyScouts of America Lifeguard Certificate or National Y.M.C.A.", [], (.fact "(a) a current Red Cross Lifeguard Training Certificate, or Royal Bronze Medallion, or BoyScouts of America Lifeguard Certificate or National Y.M.C.A."), .nonoperative, 52475⟩,
  -- Lifeguard Certificate or an equivalent certification, provided however, that no such alternative certification shall be deemed equivalent unless it shall contain all of the minimum requirements mandated or required by one or more of the foregoing certification programs;
  ⟨.construction, "Lifeguard Certificate or an equivalent certification, provided however", (.fact "that no such alternative certification"), (.fact "unless it shall contain all of the minimum requirements mandated or required by one or more of the foregoing certification programs"), "shall be deemed equivalent", [], (.fact "shall be deemed equivalent"), .review, 52476⟩,
  -- and (b) a current American Red Cross CPR Certificate for the Professional Rescuer or American Heart Association CPR Certificate for the Health Care Provider, or National Safety Council CPR Training;
  ⟨.statement, "", .yes, .no, "and (b) a current American Red Cross CPR Certificate for the Professional Rescuer or American Heart Association CPR Certificate for the Health Care Provider, or National Safety Council CPR Training;", [], (.fact "and (b) a current American Red Cross CPR Certificate for the Professional Rescuer or American Heart Association CPR Certificate for the Health Care Provider, or National Safety Council CPR Training;"), .nonoperative, 52477⟩,
  -- and (c) a Red Cross Standard First Aid Certificate, or a Red Cross Community First Aid and Safety Certificate (which certification may be evidenced by a notation on the back of any Red Cross Lifeguard Training Certificate), or National Safety Council First Aid Training, Level 2, or an equivalent certification, provided however, that no such alternative certification shall be deemed equivalent unless it shall contain all of the minimum requirements of oneofthe foregoing certification programs.
  ⟨.permission, "and (c) a Red Cross Standard First Aid Certificate, or a Red Cross Community First Aid and Safety Certificate (", (.fact "which certification"), (.fact "unless it shall contain all of the minimum requirements of oneofthe foregoing certification programs"), "be evidenced by a notation on the back of any Red Cross Lifeguard Training Certificate), or National Safety Council First Aid Training, Level 2, or an equivalent certification, provided however, that no such alternative certification shall be deemed equivalent", [], (.fact "be evidenced by a notation on the back of any Red Cross Lifeguard Training Certificate), or National Safety Council First Aid Training, Level 2, or an equivalent certification, provided however, that no such alternative certification shall be deemed equivalent"), .review, 52478⟩,
  -- (2) If no lifeguards are required by the Board of Health, a warning sign shall be posted in a conspicuous location and shall state "WARNING-NO LIFEGUARD ON DUTY" in easy to read, legible letters which are at least four inches.
  ⟨.duty, "a warning sign", (.fact "If no lifeguards are required by the Board of Health"), .no, "be posted in a conspicuous location and shall state \"WARNING-NO LIFEGUARD ON DUTY\" in easy to read, legible letters which are at least four inches", [⟨"at least four inches",.ge,4,1,"inch"⟩], (.both (.fact "be posted in a conspicuous location") (.fact "state \"WARNING-NO LIFEGUARD ON DUTY\" in easy to read, legible letters which are at least four inches")), .review, 52479⟩,
  -- (ten cm) high. In addition, there shall be signs which are readily visible stating "CHILDREN UNDER AGE 16 SHOULD NOT USE SWIMMING POOL WITHOUT AN ADULT IN ATTENDANCE" and "ADULTS SHOULD NOT SWIM ALONE."
  ⟨.duty, "(ten cm) high. In addition, there", .yes, .no, "be signs which are readily visible stating \"CHILDREN UNDER AGE 16 SHOULD NOT USE SWIMMING POOL WITHOUT AN ADULT IN ATTENDANCE\" and \"ADULTS SHOULD NOT SWIM ALONE.\"", [], (.fact "be signs which are readily visible stating \"CHILDREN UNDER AGE 16 SHOULD NOT USE SWIMMING POOL WITHOUT AN ADULT IN ATTENDANCE\" and \"ADULTS SHOULD NOT SWIM ALONE.\""), .review, 52480⟩,
  -- (3) The number of trained lifeguards determined necessary by the Board of Health in accordance with 105 CMR 435.23(1) shall be in constant attendance during bathing hours and no bather shall be admitted to the swimming pool unless this number of lifeguards is present.
  ⟨.duty, "The number of trained lifeguards determined necessary by the Board of Health in accordance with 105 CMR 435.23(1)", .yes, (.fact "unless this number of lifeguards is present"), "be in constant attendance during bathing hours and no bather shall be admitted to the swimming pool", [], (.fact "be in constant attendance during bathing hours and no bather shall be admitted to the swimming pool"), .review, 52481⟩,
  -- (4) All lifeguards while on duty shall wear a red or bright orange bathing suit.
  ⟨.duty, "All lifeguards while on duty", .yes, .no, "wear a red or bright orange bathing suit", [], (.fact "wear a red or bright orange bathing suit"), .review, 52482⟩,
  -- Any shirt or jacket worn as an outer garment by a lifeguard shall also be red or bright orange and have the word GUARD printed in4"letteringonthe back.
  ⟨.duty, "Any shirt or jacket worn as an outer garment by a lifeguard", .yes, .no, "also be red or bright orange and have the word GUARD printed in4\"letteringonthe back", [], (.fact "also be red or bright orange and have the word GUARD printed in4\"letteringonthe back"), .review, 52483⟩,
  -- An orange hat or sun helmet shall be worn by all lifeguards out-of­ doors while on duty.
  ⟨.duty, "An orange hat or sun helmet", .yes, .no, "be worn by all lifeguards out-of­ doors while on duty", [], (.fact "be worn by all lifeguards out-of­ doors while on duty"), .review, 52484⟩,
  -- A sunblock or other skin protection should be made available to all lifeguards.
  ⟨.procedure, "A sunblock or other skin protection", .yes, .no, "be made available to all lifeguards", [], (.fact "be made available to all lifeguards"), .review, 52485⟩,
  -- (5) The operator shall provide whistlesand bull horns or other appropriate voice amplification devices to all lifeguards on duty.
  ⟨.duty, "The operator", .yes, .no, "provide whistlesand bull horns or other appropriate voice amplification devices to all lifeguards on duty", [], (.fact "provide whistlesand bull horns or other appropriate voice amplification devices to all lifeguards on duty"), .review, 52486⟩,
  -- (6) All lifeguards shall direct their attention to all persons in their assigned areas while on duty.
  ⟨.duty, "All lifeguards", .yes, .no, "direct their attention to all persons in their assigned areas while on duty", [], (.fact "direct their attention to all persons in their assigned areas while on duty"), .draft, 52487⟩,
  -- For swimming pools with a bather load capacity of greater than 75, it is recommended that lifeguards be isolated from pool crowds by occupying elevated seats on stands high enough to give them complete and unobstructed views of persons in their assigned areas.
  ⟨.statement, "", .yes, .no, "For swimming pools with a bather load capacity of greater than 75, it is recommended that lifeguards be isolated from pool crowds by occupying elevated seats on stands high enough to give them complete and unobstructed views of persons in their assigned areas.", [], (.fact "For swimming pools with a bather load capacity of greater than 75, it is recommended that lifeguards be isolated from pool crowds by occupying elevated seats on stands high enough to give them complete and unobstructed views of persons in their assigned areas."), .nonoperative, 52488⟩
]
def art3976 : Article := ⟨3976,"105 CMR 435.23",art3976p0⟩

-- 105 CMR 435.24 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3977p0 : Array Rule := #[
  -- For each2000 square feet of water surface area or fraction thereof, the operator shallprovide, in readily accessible locations, at least one Ring Buoy, U.S.
  ⟨.statement, "", .yes, .no, "For each2000 square feet of water surface area or fraction thereof, the operator shallprovide, in readily accessible locations, at least one Ring Buoy, U.S.", [], (.fact "For each2000 square feet of water surface area or fraction thereof, the operator shallprovide, in readily accessible locations, at least one Ring Buoy, U.S."), .nonoperative, 52489⟩,
  -- Coast Guard approved, with a ¼ inch polyethelene rope attached, no less inlengththan1½ times the width of the pool.
  ⟨.statement, "", .yes, .no, "Coast Guard approved, with a ¼ inch polyethelene rope attached, no less inlengththan1½ times the width of the pool.", [], (.fact "Coast Guard approved, with a ¼ inch polyethelene rope attached, no less inlengththan1½ times the width of the pool."), .nonoperative, 52490⟩,
  -- At those swimming pools that are staffed by lifeguards, there shall also be one Rescue Tube located at each lifeguard station.
  ⟨.duty, "At those swimming pools", (.fact "that are staffed by lifeguards, there"), .no, "also be one Rescue Tube located at each lifeguard station", [], (.fact "also be one Rescue Tube located at each lifeguard station"), .review, 52491⟩,
  -- A backboard with straps shall also be readily available at each swimming pool which is attended by a lifeguard.
  ⟨.duty, "A backboard with straps", .yes, .no, "also be readily available at each swimming pool which is attended by a lifeguard", [], (.fact "also be readily available at each swimming pool which is attended by a lifeguard"), .draft, 52492⟩,
  -- In addition, all outdoor, inground swimming pools shall be equipped with a rescue hook.
  ⟨.duty, "In addition, all outdoor, inground swimming pools", .yes, .no, "be equipped with a rescue hook", [], (.fact "be equipped with a rescue hook"), .review, 52493⟩
]
def art3977 : Article := ⟨3977,"105 CMR 435.24",art3977p0⟩

-- 105 CMR 435.25 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3978p0 : Array Rule := #[
  -- (1) The operator shall provide a first-aid kit consisting of the following items and such other additional items or quantities of items as maydeemed necessarybythe Board of Health: 35 1" bandaids;
  ⟨.duty, "The operator", .yes, .no, "provide a first-aid kit consisting of the following items and such other additional items or quantities of items as maydeemed necessarybythe Board of Health: 35 1\" bandaids", [], (.fact "provide a first-aid kit consisting of the following items and such other additional items or quantities of items as maydeemed necessarybythe Board of Health: 35 1\" bandaids"), .review, 52494⟩,
  -- ten 3" x 3"sterile gauze pads; two 5"x5"surgipads;
  ⟨.statement, "", .yes, .no, "ten 3\" x 3\"sterile gauze pads; two 5\"x5\"surgipads;", [], (.fact "ten 3\" x 3\"sterile gauze pads; two 5\"x5\"surgipads;"), .nonoperative, 52495⟩,
  -- one 8" x 10" surgipad; two 2" soft roller bandages;
  ⟨.statement, "", .yes, .no, "one 8\" x 10\" surgipad; two 2\" soft roller bandages;", [], (.fact "one 8\" x 10\" surgipad; two 2\" soft roller bandages;"), .nonoperative, 52496⟩,
  -- two 3" soft roller bandages; one ½" roll of hypoallergenic tape;
  ⟨.statement, "", .yes, .no, "two 3\" soft roller bandages; one ½\" roll of hypoallergenic tape;", [], (.fact "two 3\" soft roller bandages; one ½\" roll of hypoallergenic tape;"), .nonoperative, 52497⟩,
  -- one triangular bandage; one scissors;
  ⟨.statement, "", .yes, .no, "one triangular bandage; one scissors;", [], (.fact "one triangular bandage; one scissors;"), .nonoperative, 52498⟩,
  -- one tweezers; one rescue blanket; 12 antiseptic wipes;
  ⟨.statement, "", .yes, .no, "one tweezers; one rescue blanket; 12 antiseptic wipes;", [], (.fact "one tweezers; one rescue blanket; 12 antiseptic wipes;"), .nonoperative, 52499⟩,
  -- two disposable instanticepacks;onesterile isotonic buffered eye wash;
  ⟨.statement, "", .yes, .no, "two disposable instanticepacks;onesterile isotonic buffered eye wash;", [], (.fact "two disposable instanticepacks;onesterile isotonic buffered eye wash;"), .nonoperative, 52500⟩,
  -- two pairs of one-size-fits-all latex gloves;
  ⟨.statement, "", .yes, .no, "two pairs of one-size-fits-all latex gloves;", [], (.fact "two pairs of one-size-fits-all latex gloves;"), .nonoperative, 52501⟩,
  -- and one micro-shield or pocket mask with a one way valve.
  ⟨.statement, "", .yes, .no, "and one micro-shield or pocket mask with a one way valve.", [], (.fact "and one micro-shield or pocket mask with a one way valve."), .nonoperative, 52502⟩,
  -- (2) An emergency communication system which at a minimumwould allow convenient, immediate and toll-free communication with emergency medical services, local police, state police and the local fire department, must be in working order and available at each pool.
  ⟨.duty, "An emergency communication system", (.fact "which at a minimumwould allow convenient, immediate and toll-free communication with emergency medical services, local police, state police and the local fire department"), .no, "be in working order and available at each pool", [], (.fact "be in working order and available at each pool"), .review, 52503⟩,
  -- The telephone numbers of the emergency medical services, local police, state police and fire department, as well any instructions necessary to operate the communication system, shall be posted in a conspicuous place near the communication device or station.
  ⟨.duty, "The telephone numbers of the emergency medical services, local police, state police and fire department, as well any instructions necessary to operate the communication system", .yes, .no, "be posted in a conspicuous place near the communication device or station", [], (.fact "be posted in a conspicuous place near the communication device or station"), .review, 52504⟩,
  -- The location of the emergency communication device must be in an area that is unlocked and available to both the staff and the public at all times.
  ⟨.duty, "The location of the emergency communication device", .yes, .no, "be in an area that is unlocked and available to both the staff and the public at all times", [], (.fact "be in an area that is unlocked and available to both the staff and the public at all times"), .review, 52505⟩
]
def art3978 : Article := ⟨3978,"105 CMR 435.25",art3978p0⟩

-- 105 CMR 435.26 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3979p0 : Array Rule := #[
  -- (1) No waste water resulting from draining of a swimming, wading or special purpose pool or backwash water may be discharged on the watershed of a public surface water supply without prior approval of the Department of Environmental Protection.
  ⟨.ban, "waste water resulting from draining of a swimming, wading or special purpose pool or backwash water", .yes, .no, "be discharged on the watershed of a public surface water supply without prior approval of the Department of Environmental Protection", [], (.fact "be discharged on the watershed of a public surface water supply without prior approval of the Department of Environmental Protection"), .review, 52506⟩,
  -- Any waste water resulting from draining a swimming, wading or special purpose pool shall be dechlorinated prior to its discharging.
  ⟨.duty, "Any waste water resulting from draining a swimming, wading or special purpose pool", .yes, .no, "be dechlorinated prior to its discharging", [], (.fact "be dechlorinated prior to its discharging"), .review, 52507⟩,
  -- (2) No waste water resulting from draining a swimming, wading or special purpose pool or backwash water may be discharged into a storm drain without approval of the agency having control over such facilities.
  ⟨.ban, "waste water resulting from draining a swimming, wading or special purpose pool or backwash water", .yes, .no, "be discharged into a storm drain without approval of the agency having control over such facilities", [], (.fact "be discharged into a storm drain without approval of the agency having control over such facilities"), .review, 52508⟩,
  -- (3) Waste water resulting from draining a swimming, wading or special purpose pool or backwash water may be discharged to a subsurface disposalsystem if it is specifically designed for that purpose and approved by the appropriate agency.
  ⟨.permission, "Waste water resulting from draining a swimming, wading or special purpose pool or backwash water", (.fact "if it is specifically designed for that purpose and approved by the appropriate agency"), .no, "be discharged to a subsurface disposalsystem", [], (.fact "be discharged to a subsurface disposalsystem"), .review, 52509⟩,
  -- (4) Diatomaceous earth filter backwash water must be discharged through a separation tank.
  ⟨.duty, "Diatomaceous earth filter backwash water", .yes, .no, "be discharged through a separation tank", [], (.fact "be discharged through a separation tank"), .review, 52510⟩
]
def art3979 : Article := ⟨3979,"105 CMR 435.26",art3979p0⟩

-- 105 CMR 435.27 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3980p0 : Array Rule := #[
  -- (1) For the purpose of computing bather load capacity, those portions of the swimming pool five feet or less in depth shall be designated as "non-swimmer" areas.
  ⟨.duty, "For the purpose of computing bather load capacity, those portions of the swimming pool five feet or less in depth", .yes, .no, "be designated as \"non-swimmer\" areas", [], (.fact "be designated as \"non-swimmer\" areas"), .review, 52511⟩,
  -- Portions of the pool over five feet in depth shall be designated as the "swimming" area.
  ⟨.duty, "Portions of the pool over five feet in depth", .yes, .no, "be designated as the \"swimming\" area", [], (.fact "be designated as the \"swimming\" area"), .review, 52512⟩,
  -- (2) In order to compute swimmer and bather capacity, swimming and wading pool areas shall be determined as follows:
  ⟨.duty, "In order to compute swimmer and bather capacity, swimming and wading pool areas", .yes, .no, "be determined as follows", [], (.fact "be determined as follows"), .review, 52513⟩,
  -- (a) 15 square feet of pool water surface area shall be provided in the non-swimmer area for each non-swimmer expected at time of maximum load.
  ⟨.duty, "15 square feet of pool water surface area", .yes, .no, "be provided in the non-swimmer area for each non-swimmer expected at time of maximum load", [], (.fact "be provided in the non-swimmer area for each non-swimmer expected at time of maximum load"), .review, 52514⟩,
  -- (b) 20 square feet shall be provided in the swimming area for eachswimmer expected at time of maximum load.
  ⟨.duty, "20 square feet", .yes, .no, "be provided in the swimming area for eachswimmer expected at time of maximum load", [], (.fact "be provided in the swimming area for eachswimmer expected at time of maximum load"), .review, 52515⟩,
  -- (c) 300 square feet of pool water surface area shall be reserved around each diving board or diving platform and this area shall not be included in computing the area of the swimming area.
  ⟨.duty, "300 square feet of pool water surface area", .yes, .no, "be reserved around each diving board or diving platform and this area shall not be included in computing the area of the swimming area", [], (.fact "be reserved around each diving board or diving platform and this area shall not be included in computing the area of the swimming area"), .review, 52516⟩,
  -- (d) 100 square feet of pool water surface area shallbe reserved around each slide and this area shall not be included in computing the area of the swimming area.
  ⟨.ban, "100 square feet of pool water surface area shallbe reserved around each slide and this area", .yes, .no, "be included in computing the area of the swimming area", [], (.fact "be included in computing the area of the swimming area"), .review, 52517⟩,
  -- (e) The bather load capacity shall be stated on the permit.
  ⟨.duty, "The bather load capacity", .yes, .no, "be stated on the permit", [], (.fact "be stated on the permit"), .review, 52518⟩,
  -- (see 105 CMR 435.21(1)). (3) The Board of Health may make additional allowance for bathers in cases of swimming pools with extensive deck areas used by patrons for lounging or sunbathing.
  ⟨.permission, "(see 105 CMR 435.21(1)). (3) The Board of Health", .yes, .no, "make additional allowance for bathers in cases of swimming pools with extensive deck areas used by patrons for lounging or sunbathing", [], (.fact "make additional allowance for bathers in cases of swimming pools with extensive deck areas used by patrons for lounging or sunbathing"), .review, 52519⟩,
  -- These allowances shall be based on studies of actual swimming pool use in areas within the jurisdiction of the Board of Health.
  ⟨.duty, "These allowances", .yes, .no, "be based on studies of actual swimming pool use in areas within the jurisdiction of the Board of Health", [], (.fact "be based on studies of actual swimming pool use in areas within the jurisdiction of the Board of Health"), .review, 52520⟩,
  -- (4) Ten square feet of water surface area per bather shall be used in computing the bather load capacity for special purpose pools.
  ⟨.duty, "Ten square feet of water surface area per bather", .yes, .no, "be used in computing the bather load capacity for special purpose pools", [], (.fact "be used in computing the bather load capacity for special purpose pools"), .review, 52521⟩
]
def art3980 : Article := ⟨3980,"105 CMR 435.27",art3980p0⟩

-- 105 CMR 435.28 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3981p0 : Array Rule := #[
  -- The Board of Health may cause samples of swimming, wading, or specialpurpose poolwater for bacteriologicalanalysis to be taken from the pool whenever it considers it necessary.
  ⟨.permission, "The Board of Health", (.fact "whenever it considers it necessary"), .no, "cause samples of swimming, wading, or specialpurpose poolwater for bacteriologicalanalysis to be taken from the pool", [], (.fact "cause samples of swimming, wading, or specialpurpose poolwater for bacteriologicalanalysis to be taken from the pool"), .review, 52522⟩,
  -- All samples shall becollected, dechlorinated and examined inaccordance with the procedure outlined in the latest edition of the Standard Methods for the Examination of Water and Waste Water (APHA).
  ⟨.duty, "All samples", .yes, .no, "becollected, dechlorinated and examined inaccordance with the procedure outlined in the latest edition of the Standard Methods for the Examination of Water and Waste Water (APHA)", [], (.fact "becollected, dechlorinated and examined inaccordance with the procedure outlined in the latest edition of the Standard Methods for the Examination of Water and Waste Water (APHA)"), .review, 52523⟩,
  -- The bacteriological quality of the water from the pool shall meetthe followingstandards: No sample shall:
  ⟨.duty, "The bacteriological quality of the water from the pool", .yes, .no, "meetthe followingstandards: No sample shall", [], (.fact "meetthe followingstandards: No sample shall"), .review, 52524⟩,
  -- (1) contain more than 200 bacteria per milliliter, as determined by the standard (35°C) agar plate count, or show a positive test (confirmed test) for coliform organisms in any of the five 10-milliliter portions of a sample or more than 1.0 coliform organism per 50 milliliters when the membrane filter test is used;
  ⟨.statement, "", .yes, .no, "(1) contain more than 200 bacteria per milliliter, as determined by the standard (35°C) agar plate count, or show a positive test (confirmed test) for coliform organisms in any of the five 10-milliliter portions of a sample or more than 1.0 coliform organism per 50 milliliters when the membrane filter test is used;", [], (.fact "(1) contain more than 200 bacteria per milliliter, as determined by the standard (35°C) agar plate count, or show a positive test (confirmed test) for coliform organisms in any of the five 10-milliliter portions of a sample or more than 1.0 coliform organism per 50 milliliters when the membrane filter test is used;"), .nonoperative, 52525⟩,
  -- and (2) show a positive test (confirmed test) for pseudomonas aeruginosa organisms in any of the five 10 milliliter portions ofa sample or more than 1.0 pseudomonas aeruginosa organisms per 100 milliliters when the membrane filter test is used.
  ⟨.statement, "", .yes, .no, "and (2) show a positive test (confirmed test) for pseudomonas aeruginosa organisms in any of the five 10 milliliter portions ofa sample or more than 1.0 pseudomonas aeruginosa organisms per 100 milliliters when the membrane filter test is used.", [], (.fact "and (2) show a positive test (confirmed test) for pseudomonas aeruginosa organisms in any of the five 10 milliliter portions ofa sample or more than 1.0 pseudomonas aeruginosa organisms per 100 milliliters when the membrane filter test is used."), .nonoperative, 52526⟩
]
def art3981 : Article := ⟨3981,"105 CMR 435.28",art3981p0⟩

-- 105 CMR 435.29 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3982p0 : Array Rule := #[
  -- (1) Swimming, wading and special purpose pool water shall be treated in accordance with the following tables: Type of Disinfection pH Alkalinity Residual Chlorine
  ⟨.duty, "Swimming, wading and special purpose pool water", .yes, .no, "be treated in accordance with the following tables: Type of Disinfection pH Alkalinity Residual Chlorine", [], (.fact "be treated in accordance with the following tables: Type of Disinfection pH Alkalinity Residual Chlorine"), .review, 52527⟩,
  -- (ppm)(mg/l) (ppm)(mg/l) Chlorine 7.2-7.8 50-150 1.0-3.0 Free 0.0-0.2 Combined Bromine 7.2-7.8 50-150 2.0-6.0 Other equally effective disinfectants registered with the United States Environmental Protection Agency as an approved disinfectant, may be used as a substitute for chlorine or bromine, subject to the approval of the local Board of Health.
  ⟨.permission, "(mg/l) (ppm)(mg/l) Chlorine 7.2-7.8 50-150 1.0-3.0 Free 0.0-0.2 Combined Bromine 7.2-7.8 50-150 2.0-6.0 Other equally effective disinfectants registered with the United States Environmental Protection Agency as an approved disinfectant", (.fact "subject to the approval of the local Board of Health"), .no, "be used as a substitute for chlorine or bromine", [], (.fact "be used as a substitute for chlorine or bromine"), .review, 52528⟩,
  -- (2) Tests for residual disinfectant shall be made four times daily, once during the peak load by the pool operator, or more often if required by the Board of Health.
  ⟨.duty, "Tests for residual disinfectant", (.fact "if required by the Board of Health"), .no, "be made four times daily, once during the peak load by the pool operator, or more often", [], (.fact "be made four times daily, once during the peak load by the pool operator, or more often"), .review, 52529⟩,
  -- (3) Hydrogen-Ion Concentration (pH): Tests for hydrogen-ion concentration (pH) shall be made simultaneously with the residual disinfectant test by the pool operator of each swimming pool, and whenever else the Board of Health considers it necessary.
  ⟨.duty, "Hydrogen-Ion Concentration (pH): Tests for hydrogen-ion concentration (pH)", (.fact "whenever else the Board of Health considers it necessary"), .no, "be made simultaneously with the residual disinfectant test by the pool operator of each swimming pool, and", [], (.fact "be made simultaneously with the residual disinfectant test by the pool operator of each swimming pool, and"), .review, 52530⟩,
  -- (4) Alkalinity and calcium hardness: Tests for alkalinityand calcium hardness shall be made weekly by the pool operator of each pool and whenever else the Board of Health considers it necessary.
  ⟨.duty, "Alkalinity and calcium hardness: Tests for alkalinityand calcium hardness", (.fact "whenever else the Board of Health considers it necessary"), .no, "be made weekly by the pool operator of each pool and", [], (.fact "be made weekly by the pool operator of each pool and"), .review, 52531⟩,
  -- (5) If cyanuric acid is used to stabilize the free available residual chlorine, or if one of the chlorinated isocyanurate compounds is used as the disinfecting chemical, the concentration of cyanuric acid in the water should be at least 30 mg/l, but shall not exceed 100 mg/l.
  ⟨.ban, "or the concentration of cyanuric acid in the water should be at least 30 mg/l, but", (.both (.fact "If cyanuric acid is used to stabilize the free available residual chlorine") (.fact "if one of the chlorinated isocyanurate compounds is used as the disinfecting chemical")), .no, "exceed 100 mg/l", [], (.fact "exceed 100 mg/l"), .review, 52532⟩,
  -- (6) Whenelectronic monitoringdevices are used inconjunction with chlorine or bromine disinfection at a swimming, wading or special purpose pool, the operator shall check the disinfectant, pH and alkalinity levels manually at least once every 24 hours.
  ⟨.duty, "Whenelectronic monitoringdevices are used inconjunction with chlorine or bromine disinfection at a swimming, wading or special purpose pool, the operator", .yes, .no, "check the disinfectant, pH and alkalinity levels manually at least once every 24 hours", [], (.fact "check the disinfectant, pH and alkalinity levels manually at least once every 24 hours"), .review, 52533⟩
]
def art3982 : Article := ⟨3982,"105 CMR 435.29",art3982p0⟩

-- 105 CMR 435.30 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3983p0 : Array Rule := #[
  -- (1) The operator shall provide and use a DPD test kit for measuring the concentration of chlorine or bromine and an appropriate test kit for measuring pH, alkalinity, and cyanuric acid levels at each swimming, wading and special purpose pool.
  ⟨.duty, "The operator", .yes, .no, "provide and use a DPD test kit for measuring the concentration of chlorine or bromine and an appropriate test kit for measuring pH, alkalinity, and cyanuric acid levels at each swimming, wading and special purpose pool", [], (.fact "provide and use a DPD test kit for measuring the concentration of chlorine or bromine and an appropriate test kit for measuring pH, alkalinity, and cyanuric acid levels at each swimming, wading and special purpose pool"), .review, 52534⟩,
  -- The test kit shall be maintained in good repair together with an adequate supply of reagents that are no more than one year old.
  ⟨.duty, "The test kit", .yes, .no, "be maintained in good repair together with an adequate supply of reagents that are no more than one year old", [⟨"no more than one year",.le,1,1,"year"⟩], (.fact "be maintained in good repair together with an adequate supply of reagents that are no more than one year old"), .review, 52535⟩,
  -- The requirements of 105 CMR 435.29 will not be superseded by the use of automatic equipment.
  ⟨.ban, "The requirements of 105 CMR 435.29", .yes, .no, "be superseded by the use of automatic equipment", [], (.fact "be superseded by the use of automatic equipment"), .review, 52536⟩,
  -- (2) An accurate unbreakable thermometer (± 1°F) shall be provided at each special purpose pool to determine water temperature.
  ⟨.duty, "An accurate unbreakable thermometer (± 1°F)", .yes, .no, "be provided at each special purpose pool to determine water temperature", [], (.fact "be provided at each special purpose pool to determine water temperature"), .review, 52537⟩
]
def art3983 : Article := ⟨3983,"105 CMR 435.30",art3983p0⟩

-- 105 CMR 435.31 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3984p0 : Array Rule := #[
  -- At all times any swimming, wading or special purpose pool is inuse, the water shallbe sufficiently clear to permit a black discsix inches in diameter on a white field, when placed on the bottom of the poolat the deepest point, to be clearly visible from the sidewalks of the pool at all distances up to ten yards measured from a line drawn across the pool through said disc.
  ⟨.statement, "", .yes, .no, "At all times any swimming, wading or special purpose pool is inuse, the water shallbe sufficiently clear to permit a black discsix inches in diameter on a white field, when placed on the bottom of the poolat the deepest point, to be clearly visible from the sidewalks of the pool at all distances up to ten yards measured from a line drawn across the pool through said disc.", [], (.fact "At all times any swimming, wading or special purpose pool is inuse, the water shallbe sufficiently clear to permit a black discsix inches in diameter on a white field, when placed on the bottom of the poolat the deepest point, to be clearly visible from the sidewalks of the pool at all distances up to ten yards measured from a line drawn across the pool through said disc."), .nonoperative, 52538⟩
]
def art3984 : Article := ⟨3984,"105 CMR 435.31",art3984p0⟩

-- 105 CMR 435.32 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3985p0 : Array Rule := #[
  -- (1) Clarity and cleanliness of the water in a swimming, wading or special purpose pool shall be maintained by a continuous recirculationofthe water through an appropriate filtration system approved by the Board of Health.
  ⟨.duty, "Clarity and cleanliness of the water in a swimming, wading or special purpose pool", .yes, .no, "be maintained by a continuous recirculationofthe water through an appropriate filtration system approved by the Board of Health", [], (.fact "be maintained by a continuous recirculationofthe water through an appropriate filtration system approved by the Board of Health"), .review, 52539⟩,
  -- The following minimum turnover rates shall be maintained:
  ⟨.duty, "The following minimum turnover rates", .yes, .no, "be maintained", [], (.fact "be maintained"), .review, 52540⟩,
  -- (a) swimming pools-once every eight hours,
  ⟨.statement, "", .yes, .no, "(a) swimming pools-once every eight hours,", [], (.fact "(a) swimming pools-once every eight hours,"), .nonoperative, 52541⟩,
  -- (b) wading pools-once every four hours,
  ⟨.statement, "", .yes, .no, "(b) wading pools-once every four hours,", [], (.fact "(b) wading pools-once every four hours,"), .nonoperative, 52542⟩,
  -- (c) special purpose pools-once every ½ hour.
  ⟨.statement, "", .yes, .no, "(c) special purpose pools-once every ½ hour.", [], (.fact "(c) special purpose pools-once every ½ hour."), .nonoperative, 52543⟩,
  -- (2) The operator of a special purpose pool shall cause the pool to be drained, cleaned, and refilled a minimum of once every 14 days.
  ⟨.duty, "The operator of a special purpose pool", .yes, .no, "cause the pool to be drained, cleaned, and refilled a minimum of once every 14 days", [], (.fact "cause the pool to be drained, cleaned, and refilled a minimum of once every 14 days"), .review, 52544⟩
]
def art3985 : Article := ⟨3985,"105 CMR 435.32",art3985p0⟩

-- 105 CMR 435.33 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3986p0 : Array Rule := #[
  -- (1) At no time shall the water temperature in special purpose pools exceed 104°F.
  ⟨.duty, "At no time", .yes, .no, "the water temperature in special purpose pools exceed 104°F", [], (.fact "the water temperature in special purpose pools exceed 104°F"), .draft, 52545⟩,
  -- (2) A thermostatic control for water temperature which ensurescompliancewith105 CMR435.33(1) shall be provided at each special purpose pool.
  ⟨.duty, "A thermostatic control for water temperature", (.fact "which ensurescompliancewith105 CMR435.33(1)"), .no, "be provided at each special purpose pool", [], (.fact "be provided at each special purpose pool"), .review, 52546⟩,
  -- The thermostatic control shall only be accessible to the pool operator.
  ⟨.duty, "The thermostatic control", .yes, .no, "only be accessible to the pool operator", [], (.fact "only be accessible to the pool operator"), .review, 52547⟩,
  -- (3) Water temperature shall be determined when the pH and residual disinfectant are tested.
  ⟨.duty, "Water temperature", (.fact "when the pH and residual disinfectant are tested"), .no, "be determined", [], (.fact "be determined"), .review, 52548⟩
]
def art3986 : Article := ⟨3986,"105 CMR 435.33",art3986p0⟩

-- 105 CMR 435.34 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3987p0 : Array Rule := #[
  -- (1) The operator shall be familiar with the provisions of 105 CMR 435.000 and every other applicable law and regulation pertaining to swimming, wading and special purpose pools including testing equipment and safe handling of chemicals.
  ⟨.duty, "The operator", .yes, .no, "be familiar with the provisions of 105 CMR 435.000 and every other applicable law and regulation pertaining to swimming, wading and special purpose pools including testing equipment and safe handling of chemicals", [], (.fact "be familiar with the provisions of 105 CMR 435.000 and every other applicable law and regulation pertaining to swimming, wading and special purpose pools including testing equipment and safe handling of chemicals"), .review, 52549⟩,
  -- (2) If at any time the swimming, wading or special purpose pool water does not conform with the requirements set forth in 105 CMR 435.28 through 435.31, the operator shall immediately close the pool until the pool water conforms with those standards.
  ⟨.duty, "wading or special purpose pool water does not conform with the requirements set forth in 105 CMR 435.28 through 435.31, the operator", (.fact "If at any time the swimming"), .no, "immediately close the pool until the pool water conforms with those standards", [], (.fact "immediately close the pool until the pool water conforms with those standards"), .review, 52550⟩
]
def art3987 : Article := ⟨3987,"105 CMR 435.34",art3987p0⟩

-- 105 CMR 435.35 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3988p0 : Array Rule := #[
  -- (1) Standards of water quality for water slide flumes shallconformwiththe requirements set forth in 105 CMR 435.28 through 435.30.
  ⟨.statement, "", .yes, .no, "(1) Standards of water quality for water slide flumes shallconformwiththe requirements set forth in 105 CMR 435.28 through 435.30.", [], (.fact "(1) Standards of water quality for water slide flumes shallconformwiththe requirements set forth in 105 CMR 435.28 through 435.30."), .nonoperative, 52551⟩,
  -- (2) Clarity and cleanliness of the water shall be maintained bya continuous recirculationofthe water through an appropriate filtration system approved by the Board of Health.
  ⟨.duty, "Clarity and cleanliness of the water", .yes, .no, "be maintained bya continuous recirculationofthe water through an appropriate filtration system approved by the Board of Health", [], (.fact "be maintained bya continuous recirculationofthe water through an appropriate filtration system approved by the Board of Health"), .review, 52552⟩,
  -- A turnover rate of at least once per hour shall be maintained.
  ⟨.duty, "A turnover rate of at least once per hour", .yes, .no, "be maintained", [], (.fact "be maintained"), .review, 52553⟩,
  -- (3) The operator of any water slide flume shallbe familiar withthe provisions of 105 CMR 435.000 and every other applicable law and regulation pertaining to water slide flumes.
  ⟨.statement, "", .yes, .no, "(3) The operator of any water slide flume shallbe familiar withthe provisions of 105 CMR 435.000 and every other applicable law and regulation pertaining to water slide flumes.", [], (.fact "(3) The operator of any water slide flume shallbe familiar withthe provisions of 105 CMR 435.000 and every other applicable law and regulation pertaining to water slide flumes."), .nonoperative, 52554⟩,
  -- (4) If at any time the water does not conform with the requirements set forth in 105 CMR 435.35(1), the operator shall immediately close the water slide flume untilthe waterconforms with those standards.
  ⟨.duty, "the operator", (.fact "If at any time the water does not conform with the requirements set forth in 105 CMR 435.35(1)"), .no, "immediately close the water slide flume untilthe waterconforms with those standards", [], (.fact "immediately close the water slide flume untilthe waterconforms with those standards"), .draft, 52555⟩,
  -- (5) A flume shall be perpendicular to the splash down pool wall for a distance of at least ten feet from the exit end of the flume.
  ⟨.duty, "A flume", .yes, .no, "be perpendicular to the splash down pool wall for a distance of at least ten feet from the exit end of the flume", [⟨"at least ten feet",.ge,10,1,"feet"⟩], (.fact "be perpendicular to the splash down pool wall for a distance of at least ten feet from the exit end of the flume"), .review, 52556⟩,
  -- The last ten feet of the flume shall have a slope whichis not steeper than 1 in 10.
  ⟨.duty, "The last ten feet of the flume", .yes, .no, "have a slope whichis not steeper than 1 in 10", [], (.fact "have a slope whichis not steeper than 1 in 10"), .draft, 52557⟩,
  -- (6) The distance between the side of a flume terminus and a splash down pool side wall shall be at least five feet unless the flume terminus is designed to move sliders away from the wall and the distance to an adjacent flume is at least eight feet.
  ⟨.duty, "The distance between the side of a flume terminus and a splash down pool side wall", .yes, (.fact "unless the flume terminus is designed to move sliders away from the wall and the distance to an adjacent flume is at least eight feet"), "be at least five feet", [⟨"at least eight feet",.ge,8,1,"feet"⟩], (.fact "be at least five feet"), .review, 52558⟩,
  -- The distance between sides of adjacent flume terminuses shall be at least five feet.
  ⟨.duty, "The distance between sides of adjacent flume terminuses", .yes, .no, "be at least five feet", [⟨"at least five feet",.ge,5,1,"feet"⟩], (.fact "be at least five feet"), .review, 52559⟩,
  -- The distance between a flume terminus and the opposite side of the splash down pool shall be at least 25 feet and steps shall not infringe upon this area.
  ⟨.duty, "The distance between a flume terminus and the opposite side of the splash down pool", (.fact "upon this area"), .no, "be at least 25 feet and steps shall not infringe", [⟨"at least 25 feet",.ge,25,1,"feet"⟩], (.fact "be at least 25 feet and steps shall not infringe"), .review, 52560⟩,
  -- (7) A flume shall terminate between a depth of six inches below the splash down pool operating water level and two inches above the water surface.
  ⟨.duty, "A flume", .yes, .no, "terminate between a depth of six inches below the splash down pool operating water level and two inches above the water surface", [], (.fact "terminate between a depth of six inches below the splash down pool operating water level and two inches above the water surface"), .review, 52561⟩,
  -- (8) The construction dimensions and the mechanical attachment of the flume components shall be such that the surface of the flume is smooth and continuous for its entire length.
  ⟨.duty, "The construction dimensions and the mechanical attachment of the flume components", .yes, .no, "be such that the surface of the flume is smooth and continuous for its entire length", [], (.fact "be such that the surface of the flume is smooth and continuous for its entire length"), .review, 52562⟩,
  -- (9) Each flume shall have a distinctive line or marking to indicate the starting zone in which only one rider at a time is permitted.
  ⟨.duty, "Each flume", .yes, .no, "have a distinctive line or marking to indicate the starting zone in which only one rider at a time is permitted", [], (.fact "have a distinctive line or marking to indicate the starting zone in which only one rider at a time is permitted"), .review, 52563⟩,
  -- This line shall be in accordance with the manufacturer’s specifications or 30 feet, whichever is the longer distance.
  ⟨.duty, "This line", .yes, .no, "be in accordance with the manufacturer’s specifications or 30 feet, whichever is the longer distance", [], (.fact "be in accordance with the manufacturer’s specifications or 30 feet, whichever is the longer distance"), .review, 52564⟩,
  -- A sign shall be posted at the top of the slide warning all sliders not to proceed down the slide until the slider in front has passed this line.
  ⟨.duty, "A sign", .yes, .no, "be posted at the top of the slide warning all sliders not to proceed down the slide until the slider in front has passed this line", [], (.fact "be posted at the top of the slide warning all sliders not to proceed down the slide until the slider in front has passed this line"), .review, 52565⟩
]
def art3988 : Article := ⟨3988,"105 CMR 435.35",art3988p0⟩

-- 105 CMR 435.36 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3989p0 : Array Rule := #[
  -- (1) The splashdown pool operating water depth at the end of the flume shall be between 2 ½ and 3 ½ feet.
  ⟨.duty, "The splashdown pool operating water depth at the end of the flume", .yes, .no, "be between 2 ½ and 3 ½ feet", [], (.fact "be between 2 ½ and 3 ½ feet"), .review, 52566⟩,
  -- This depth shall be maintained in front of the flume for a distance of at least ten feet, from which the splash down pool floor may have a constant slope upward to a minimumwater depthof two feet.
  ⟨.duty, "This depth", .yes, .no, "be maintained in front of the flume for a distance of at least ten feet, from which the splash down pool floor may have a constant slope upward to a minimumwater depthof two feet", [⟨"at least ten feet",.ge,10,1,"feet"⟩], (.fact "be maintained in front of the flume for a distance of at least ten feet, from which the splash down pool floor may have a constant slope upward to a minimumwater depthof two feet"), .review, 52567⟩,
  -- This slope shall not be steeper than 1 verticalin 12 horizontal.
  ⟨.ban, "This slope", .yes, .no, "be steeper than 1 verticalin 12 horizontal", [], (.fact "be steeper than 1 verticalin 12 horizontal"), .review, 52568⟩,
  -- The bottom shall slope to the main drain at least two inches in ten feet.
  ⟨.duty, "The bottom", .yes, .no, "slope to the main drain at least two inches in ten feet", [⟨"at least two inches",.ge,2,1,"inch"⟩], (.fact "slope to the main drain at least two inches in ten feet"), .draft, 52569⟩,
  -- (2) A surge storage area shall be provided, which will contain the water used for pumping onto the slide during periods when the slide is not in use, except where the splash down pool is a swimming pool where the water elevation will not be lowered by more than one inch when the flume pumps are in operation.
  ⟨.duty, "A surge storage area", (.fact "when the slide is not in use, except where the splash down pool is a swimming pool where the water elevation will not be lowered by more than one inch when the flume pumps are in operation"), .no, "be provided, which will contain the water used for pumping onto the slide during periods", [], (.fact "be provided, which will contain the water used for pumping onto the slide during periods"), .review, 52570⟩,
  -- (3) Where a swimming pool is used as a splash down pool the area where the slide exits shall be roped off from the area of the pool used for swimming and bathing.
  ⟨.duty, "", (.fact "Where a swimming pool is used as a splash down pool the area where the slide exits"), .no, "be roped off from the area of the pool used for swimming and bathing", [], (.fact "be roped off from the area of the pool used for swimming and bathing"), .review, 52571⟩,
  -- Distances to any roping shall comply with the clearances specified in 105 CMR 435.35(6).
  ⟨.duty, "Distances to any roping", .yes, .no, "comply with the clearances specified in 105 CMR 435.35(6)", [], (.fact "comply with the clearances specified in 105 CMR 435.35(6)"), .review, 52572⟩
]
def art3989 : Article := ⟨3989,"105 CMR 435.36",art3989p0⟩

-- 105 CMR 435.37 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3990p0 : Array Rule := #[
  -- The use of any new and innovative equipment or disinfection methods other than those described herein is prohibited unless approved in writing by the Department.
  ⟨.ban, "The use of any new and innovative equipment or disinfection methods", .yes, (.fact "other than those described herein"), "unless approved in writing by the Department", [], (.fact "unless approved in writing by the Department"), .review, 52573⟩,
  -- The Department may approve innovative equipment and operating procedures if it can be demonstrated by the applicant that their use will achieve the intent of 105 CMR 435.000 to provide a reasonable safe environment and that any hazard to public health is not greater than that of other approved euipment and procedures.
  ⟨.permission, "The Department", (.fact "if it can be demonstrated by the applicant that their use will achieve the intent of 105 CMR 435.000 to provide a reasonable safe environment and that any hazard to public health is not greater than that of other approved euipment and procedures"), .no, "approve innovative equipment and operating procedures", [], (.fact "approve innovative equipment and operating procedures"), .review, 52574⟩
]
def art3990 : Article := ⟨3990,"105 CMR 435.37",art3990p0⟩

-- 105 CMR 435.38 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3991p0 : Array Rule := #[
  -- All swimming, wading and special purpose pools and all bathhouses, grounds and appurtenances shall be maintained in good repair and in a safe and sanitary manner.
  ⟨.duty, "All swimming, wading and special purpose pools and all bathhouses, grounds and appurtenances", .yes, .no, "be maintained in good repair and in a safe and sanitary manner", [], (.fact "be maintained in good repair and in a safe and sanitary manner"), .review, 52575⟩
]
def art3991 : Article := ⟨3991,"105 CMR 435.38",art3991p0⟩

-- 105 CMR 435.41 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3992p0 : Array Rule := #[
  -- The provisions of 105 CMR 400.000 shall govern the administrationandenforcementof105CMR 435.00 except as supplemented by 105 CMR 435.42 through 435.47.
  ⟨.duty, "The provisions of 105 CMR 400.000", .yes, (.fact "except as supplemented by 105 CMR 435.42 through 435.47"), "govern the administrationandenforcementof105CMR 435.00", [], (.fact "govern the administrationandenforcementof105CMR 435.00"), .review, 52576⟩
]
def art3992 : Article := ⟨3992,"105 CMR 435.41",art3992p0⟩

-- 105 CMR 435.42 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3993p0 : Array Rule := #[
  -- (1) If an examination as provided for in 105 CMR 400.100 reveals that a swimming, wading or special purpose pool does not comply with the provisions of 105 CMR 435.000, the Board of Health may order the owner to comply with the violated provision.
  ⟨.permission, "wading or special purpose pool does not comply with the provisions of 105 CMR 435.000, the Board of Health", (.fact "If an examination as provided for in 105 CMR 400.100 reveals that a swimming"), .no, "order the owner to comply with the violated provision", [], (.fact "order the owner to comply with the violated provision"), .review, 52577⟩,
  -- (2) If an examination reveals the existence of a health or safety hazard at any swimming, wading or special purpose pool, the Board of Health, may, as it considers necessary, issue an order which revokes or suspends a permit.
  ⟨.permission, "wading or special purpose pool, the Board of Health", (.fact "If an examination reveals the existence of a health or safety hazard at any swimming"), .no, "as it considers necessary, issue an order which revokes or suspends a permit", [], (.fact "as it considers necessary, issue an order which revokes or suspends a permit"), .review, 52578⟩,
  -- Such an order shallbe complied withinaccordance with its directions and no person shall be permitted to enter the water of the swimming, wading or special purpose pool, unless and untilthe permit has beenreissued or the order has been revoked in writing by the Board of Health.
  ⟨.duty, "Such an order shallbe complied withinaccordance with its directions and no person", .yes, (.fact "unless and untilthe permit has beenreissued or the order has been revoked in writing by the Board of Health"), "be permitted to enter the water of the swimming, wading or special purpose pool", [], (.fact "be permitted to enter the water of the swimming, wading or special purpose pool"), .review, 52579⟩,
  -- (3) Every order authorized by 105 CMR 435.000 shall be in writing.
  ⟨.duty, "Every order authorized by 105 CMR 435.000", .yes, .no, "be in writing", [], (.fact "be in writing"), .review, 52580⟩,
  -- All orders shall be served on the owner or his agent;
  ⟨.duty, "All orders", .yes, .no, "be served on the owner or his agent", [], (.fact "be served on the owner or his agent"), .review, 52581⟩,
  -- (a) personally, by any person authorized to serve civil process, or
  ⟨.statement, "", .yes, .no, "(a) personally, by any person authorized to serve civil process, or", [], (.fact "(a) personally, by any person authorized to serve civil process, or"), .nonoperative, 52582⟩,
  -- (b) by leaving a copy of the order at his last and usual place of abode, or
  ⟨.statement, "", .yes, .no, "(b) by leaving a copy of the order at his last and usual place of abode, or", [], (.fact "(b) by leaving a copy of the order at his last and usual place of abode, or"), .nonoperative, 52583⟩,
  -- (c) by sending him a copy of the order by registered or certified mail, return receipt requested, if he is within the Commonwealth, or
  ⟨.statement, "", .yes, .no, "(c) by sending him a copy of the order by registered or certified mail, return receipt requested, if he is within the Commonwealth, or", [], (.fact "(c) by sending him a copy of the order by registered or certified mail, return receipt requested, if he is within the Commonwealth, or"), .nonoperative, 52584⟩,
  -- (d) if his last and usual place of abode is unknown or outside the Commonwealth, by posting a copy of the order in a conspicuous place on or about the swimming, wading or special purpose pool or portion thereof affected.
  ⟨.statement, "", .yes, .no, "(d) if his last and usual place of abode is unknown or outside the Commonwealth, by posting a copy of the order in a conspicuous place on or about the swimming, wading or special purpose pool or portion thereof affected.", [], (.fact "(d) if his last and usual place of abode is unknown or outside the Commonwealth, by posting a copy of the order in a conspicuous place on or about the swimming, wading or special purpose pool or portion thereof affected."), .nonoperative, 52585⟩,
  -- (4) Subject to the emergency provision of 105 CMR 400.200(B) and to the provisions of 105 CMR 435.42(2), any order issued under the provisions of 105 CMR 435.000 shall:
  ⟨.duty, "any order issued under the provisions of 105 CMR 435.000", (.fact "Subject to the emergency provision of 105 CMR 400.200(B) and to the provisions of 105 CMR 435.42(2)"), .no, "(4) Subject to the emergency provision of 105 CMR 400.200(B) and to the provisions of 105 CMR 435.42(2), any order issued under the provisions of 105 CMR 435.000 shall:", [], (.fact "(4) Subject to the emergency provision of 105 CMR 400.200(B) and to the provisions of 105 CMR 435.42(2), any order issued under the provisions of 105 CMR 435.000 shall:"), .review, 52586⟩,
  -- (a) inlcude a statement of the violation or defect, and may suggest action which if taken will effect compliance with 105 CMR 435.000, and
  ⟨.permission, "inlcude a statement of the violation or defect, and", (.fact "if taken will effect compliance with 105 CMR 435.000, and"), .no, "suggest action which", [], (.fact "suggest action which"), .review, 52587⟩,
  -- (b) inform the person to whom it is directed of his right to a hearing and of his responsibility to request the hearing, and to whom the request shall be made.
  ⟨.duty, "inform the person to whom it is directed of his right to a hearing and of his responsibility to request the hearing, and to whom the request", .yes, .no, "be made", [], (.fact "be made"), .review, 52588⟩
]
def art3993 : Article := ⟨3993,"105 CMR 435.42",art3993p0⟩

-- 105 CMR 435.43 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3994p0 : Array Rule := #[
  -- (1) The personor persons to whomanyorder has been served pursuant to 105 CMR 435.000 may request a hearing before the Board of Health by filing with the Board of Health within seven days after the day the order was served, a written petition requesting a hearing on the matter.
  ⟨.permission, "The personor persons to whomanyorder has been served pursuant to 105 CMR 435.000", .yes, .no, "request a hearing before the Board of Health by filing with the Board of Health within seven days after the day the order was served, a written petition requesting a hearing on the matter", [⟨"within seven days",.le,7,1,"day"⟩], (.fact "request a hearing before the Board of Health by filing with the Board of Health within seven days after the day the order was served, a written petition requesting a hearing on the matter"), .review, 52589⟩,
  -- Upon receipt of such petition the Board of Health shall set a time and a place for such a hearing and shall inform the petitioner thereof in writing.
  ⟨.duty, "", (.fact "Upon receipt of such petition the Board of Health"), .no, "set a time and a place for such a hearing and shall inform the petitioner thereof in writing", [], (.both (.fact "set a time and a place for such a hearing") (.fact "inform the petitioner thereof in writing")), .review, 52590⟩,
  -- The hearing shall be commenced not later than ten days after the day on which the petition was filed;
  ⟨.duty, "The hearing", .yes, .no, "be commenced not later than ten days after the day on which the petition was filed", [⟨"not later than ten days",.le,10,1,"day"⟩], (.both (.fact "be commenced") (.quantity "elapsed | not later than ten days after the day on which the petition was filed" ⟨"not later than ten days",.le,10,1,"day"⟩)), .review, 52591⟩,
  -- provided, that on application of the petitioner the Board of Health may postpone the date of the hearing for a reasonable time beyond such ten-day period if in the judgment of the Board of Health the petitioner has submittedagoodandsufficient reason for such postponement.
  ⟨.permission, "provided", (.both (.fact "if in the judgment of the Board of Health the petitioner has submittedagoodandsufficient reason for such postponement") (.fact "that on application of the petitioner the Board of Health")), .no, "postpone the date of the hearing for a reasonable time beyond such ten-day period", [], (.fact "postpone the date of the hearing for a reasonable time beyond such ten-day period"), .review, 52592⟩,
  -- (2) At the hearing the petitioner shallbe givenanopportunityto be heard and to show why the order should be modified or withdrawn.
  ⟨.procedure, "At the hearing the petitioner shallbe givenanopportunityto be heard and to show why the order", .yes, .no, "be modified or withdrawn", [], (.fact "be modified or withdrawn"), .review, 52593⟩,
  -- (3) After the hearing the Board of Health shall sustain, modify or withdraw the order and shall inform the petitioner in writing of its decision.
  ⟨.duty, "After the hearing the Board of Health", .yes, .no, "sustain, modify or withdraw the order and shall inform the petitioner in writing of its decision", [], (.both (.fact "sustain, modify or withdraw the order") (.fact "inform the petitioner in writing of its decision")), .review, 52594⟩,
  -- If the Board of Health sustains or modifies the order, it shall be carried out within the time period allotted in the original order or in the modification.
  ⟨.duty, "it", (.fact "If the Board of Health sustains or modifies the order"), .no, "be carried out within the time period allotted in the original order or in the modification", [], (.fact "be carried out within the time period allotted in the original order or in the modification"), .review, 52595⟩,
  -- (4) Every notice, order, or other record prepared by the Board of Health in connection with the hearing shall be entered as a matter of public record in the office of the Board of Health.
  ⟨.duty, "Every notice, order, or other record prepared by the Board of Health in connection with the hearing", .yes, .no, "be entered as a matter of public record in the office of the Board of Health", [], (.fact "be entered as a matter of public record in the office of the Board of Health"), .review, 52596⟩,
  -- (5) If a written petition for a hearing is not filed inthe office ofthe Board ofHealth within seven days after an order has been issued, or if after a hearing, the order has been sustained in any part, each day's failure to comply with the order as issued or modified shall constitute an additional offense.
  ⟨.construction, "or the order has been sustained in any part, each day's failure to comply with the order as issued or modified", (.both (.fact "If a written petition for a hearing is not filed inthe office ofthe Board ofHealth within seven days after an order has been issued") (.fact "if after a hearing")), .no, "constitute an additional offense", [⟨"within seven days",.le,7,1,"day"⟩], (.fact "constitute an additional offense"), .review, 52597⟩,
  -- (see 105 CMR 435.45).
  ⟨.statement, "", .yes, .no, "(see 105 CMR 435.45).", [], (.fact "(see 105 CMR 435.45)."), .nonoperative, 52598⟩
]
def art3994 : Article := ⟨3994,"105 CMR 435.43",art3994p0⟩

-- 105 CMR 435.44 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3995p0 : Array Rule := #[
  -- Any person aggrieved by the final decision of the Board of Health with respect to the denial of plan approval;
  ⟨.statement, "", .yes, .no, "Any person aggrieved by the final decision of the Board of Health with respect to the denial of plan approval;", [], (.fact "Any person aggrieved by the final decision of the Board of Health with respect to the denial of plan approval;"), .nonoperative, 52599⟩,
  -- variance request; the denial, revocation of, or failure to renew a license;
  ⟨.statement, "", .yes, .no, "variance request; the denial, revocation of, or failure to renew a license;", [], (.fact "variance request; the denial, revocation of, or failure to renew a license;"), .nonoperative, 52600⟩,
  -- or with respect to any order issued under the provisions of 105 CMR 435.000 may seek relief from any court of competent jurisdiction, as provided by the laws of the Commonwealth.
  ⟨.permission, "or with respect to any order issued under the provisions of 105 CMR 435.000", .yes, .no, "seek relief from any court of competent jurisdiction, as provided by the laws of the Commonwealth", [], (.fact "seek relief from any court of competent jurisdiction, as provided by the laws of the Commonwealth"), .review, 52601⟩
]
def art3995 : Article := ⟨3995,"105 CMR 435.44",art3995p0⟩

-- 105 CMR 435.45 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3996p0 : Array Rule := #[
  -- (1) Any person who operates or maintains a swimming, wading or special purpose poolwithout the unexpired and unrevoked written permission of the Board of Health shall upon conviction be fined not less than $250 nor more than $500.
  ⟨.duty, "Any person", (.fact "who operates or maintains a swimming, wading or special purpose poolwithout the unexpired and unrevoked written permission of the Board of Health"), .no, "upon conviction be fined not less than $250 nor more than $500", [⟨"nor more than $500",.le,500,1,"dollar"⟩], (.fact "upon conviction be fined not less than $250 nor more than $500"), .review, 52602⟩,
  -- Each day's violation will constitute a separate offense.
  ⟨.procedure, "Each day's violation", .yes, .no, "constitute a separate offense", [], (.fact "constitute a separate offense"), .review, 52603⟩,
  -- (2) Any person who shall violate any provision of 105 CMR 435.000 for which penalty is not otherwise provided in any of the GeneralLawsorin any other provisions of 105 CMR 435.000 or 105 CMR 400.000 shall upon conviction be fined not less than $50 nor more than $500.
  ⟨.duty, "Any person", (.both (.fact "upon conviction be fined not less than $50 nor more than $500") (.fact "who")), .no, "violate any provision of 105 CMR 435.000 for which penalty is not otherwise provided in any of the GeneralLawsorin any other provisions of 105 CMR 435.000 or 105 CMR 400.000 shall", [⟨"not less than $50",.ge,50,1,"dollar"⟩, ⟨"nor more than $500",.le,500,1,"dollar"⟩], (.fact "violate any provision of 105 CMR 435.000 for which penalty is not otherwise provided in any of the GeneralLawsorin any other provisions of 105 CMR 435.000 or 105 CMR 400.000 shall"), .review, 52604⟩,
  -- Each day's violation will constitute a separate offense.
  ⟨.procedure, "Each day's violation", .yes, .no, "constitute a separate offense", [], (.fact "constitute a separate offense"), .review, 52605⟩,
  -- (3) Any person who shall fail to comply with any order issued pursuant to the provisions of 105 CMR 435.000 shall upon conviction be fined not less than $50 or more than $500.
  ⟨.duty, "Any person", (.both (.fact "upon conviction be fined not less than $50 or more than $500") (.fact "who")), .no, "fail to comply with any order issued pursuant to the provisions of 105 CMR 435.000 shall", [⟨"not less than $50",.ge,50,1,"dollar"⟩, ⟨"more than $500",.gt,500,1,"dollar"⟩], (.fact "fail to comply with any order issued pursuant to the provisions of 105 CMR 435.000 shall"), .review, 52606⟩,
  -- Each day's failure to comply with an order shall constitute a separate violation.
  ⟨.construction, "Each day's failure to comply with an order", .yes, .no, "constitute a separate violation", [], (.fact "constitute a separate violation"), .review, 52607⟩
]
def art3996 : Article := ⟨3996,"105 CMR 435.45",art3996p0⟩

-- 105 CMR 435.46 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3997p0 : Array Rule := #[
  -- Variances may be granted only as follows: The Board of Health may vary the application of any provisions of 105 CMR 435.00 with respect to any particular case when, in its opinion
  ⟨.permission, "Variances", (.fact "when, in its opinion"), .no, "be granted only as follows: The Board of Health may vary the application of any provisions of 105 CMR 435.00 with respect to any particular case", [], (.fact "be granted only as follows: The Board of Health may vary the application of any provisions of 105 CMR 435.00 with respect to any particular case"), .review, 52608⟩,
  -- (a) the enforcement thereof would do manifest injustice;
  ⟨.statement, "", .yes, .no, "(a) the enforcement thereof would do manifest injustice;", [], (.fact "(a) the enforcement thereof would do manifest injustice;"), .nonoperative, 52609⟩,
  -- and (b) the applicant has proved that the same degree of protection required under 105 CMR 435.00 can be achieved without strict application of the particular provision.
  ⟨.statement, "", .yes, .no, "and (b) the applicant has proved that the same degree of protection required under 105 CMR 435.00 can be achieved without strict application of the particular provision.", [], (.fact "and (b) the applicant has proved that the same degree of protection required under 105 CMR 435.00 can be achieved without strict application of the particular provision."), .nonoperative, 52610⟩,
  -- Every request for a variance shall be made inwriting and shall state the specific variance sought and the reasons therefore.
  ⟨.duty, "Every request for a variance", .yes, .no, "be made inwriting and shall state the specific variance sought and the reasons therefore", [], (.both (.fact "be made inwriting") (.fact "state the specific variance sought and the reasons therefore")), .review, 52611⟩,
  -- Any variance granted by the Board ofHealthshallbe inwriting.
  ⟨.statement, "", .yes, .no, "Any variance granted by the Board ofHealthshallbe inwriting.", [], (.fact "Any variance granted by the Board ofHealthshallbe inwriting."), .nonoperative, 52612⟩,
  -- Any denial of a variance shall also be in writing and shall contain a brief statement of the reasons for the denial.
  ⟨.duty, "Any denial of a variance", .yes, .no, "also be in writing and shall contain a brief statement of the reasons for the denial", [], (.both (.fact "also be in writing") (.fact "contain a brief statement of the reasons for the denial")), .review, 52613⟩,
  -- A copy of each variance shall be conspicuously posted for 30 days following its issuance;
  ⟨.duty, "A copy of each variance", .yes, .no, "be conspicuously posted for 30 days following its issuance", [], (.fact "be conspicuously posted for 30 days following its issuance"), .review, 52614⟩,
  -- and shall be available to the public at all reasonable hours in the office of the city or town clerk or the office of the Board of Health while it is in effect.
  ⟨.duty, "and", .yes, .no, "be available to the public at all reasonable hours in the office of the city or town clerk or the office of the Board of Health while it is in effect", [], (.fact "be available to the public at all reasonable hours in the office of the city or town clerk or the office of the Board of Health while it is in effect"), .review, 52615⟩,
  -- Notice of the grant of each variance shall be filed with the Department ofPublic Health, which shall approve, disapprove, or modify the variance within30 days from receipt thereof.
  ⟨.duty, "Notice of the grant of each variance", .yes, .no, "be filed with the Department ofPublic Health, which shall approve, disapprove, or modify the variance within30 days from receipt thereof", [], (.fact "be filed with the Department ofPublic Health, which shall approve, disapprove, or modify the variance within30 days from receipt thereof"), .review, 52616⟩,
  -- If the Department fails to comment within 30 days, itsapproval will be presumed.
  ⟨.procedure, "itsapproval", (.fact "If the Department fails to comment within 30 days"), .no, "be presumed", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "be presumed"), .review, 52617⟩,
  -- No work shall be done under any variance until the Department approves it or 30 days elapse without its comment, unless the Board of Health or the Department certifies in writing that an emergency exits.
  ⟨.ban, "work", .yes, (.fact "unless the Board of Health or the Department certifies in writing that an emergency exits"), "be done under any variance until the Department approves it or 30 days elapse without its comment", [], (.fact "be done under any variance until the Department approves it or 30 days elapse without its comment"), .review, 52618⟩
]
def art3997 : Article := ⟨3997,"105 CMR 435.46",art3997p0⟩

-- 105 CMR 435.47 https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
def art3998p0 : Array Rule := #[
  -- Anyvariance or other modification authorized to be made by 105 CMR 435.000 maybe subject to such qualification, revocation, suspension, expiration as the Board of Health expresses in its grant.
  ⟨.statement, "", .yes, .no, "Anyvariance or other modification authorized to be made by 105 CMR 435.000 maybe subject to such qualification, revocation, suspension, expiration as the Board of Health expresses in its grant.", [], (.fact "Anyvariance or other modification authorized to be made by 105 CMR 435.000 maybe subject to such qualification, revocation, suspension, expiration as the Board of Health expresses in its grant."), .nonoperative, 52619⟩,
  -- A variance or other modification authorized to be made by 105 CMR 435.000 may otherwise be revoked, modified, or suspended, in whole or in part, only after the holder thereof has been notified in writing and has been given an opportunity to be heard, in conformity with the requirements for an order and hearing of 105 CMR 435.42 and 435.43.
  ⟨.permission, "A variance or other modification authorized to be made by 105 CMR 435.000", .yes, .no, "otherwise be revoked, modified, or suspended, in whole or in part, only after the holder thereof has been notified in writing and has been given an opportunity to be heard, in conformity with the requirements for an order and hearing of 105 CMR 435.42 and 435.43", [], (.fact "otherwise be revoked, modified, or suspended, in whole or in part, only after the holder thereof has been notified in writing and has been given an opportunity to be heard, in conformity with the requirements for an order and hearing of 105 CMR 435.42 and 435.43"), .review, 52620⟩,
  -- REGULATORY AUTHORITY 105 CMR 435.000: M.G.L. c. 111, § 127A.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 105 CMR 435.000: M.G.L. c. 111, § 127A.", [], (.fact "REGULATORY AUTHORITY 105 CMR 435.000: M.G.L. c. 111, § 127A."), .nonoperative, 52621⟩,
  -- 435.00: Appendix A
  ⟨.statement, "", .yes, .no, "435.00: Appendix A", [], (.fact "435.00: Appendix A"), .nonoperative, 52622⟩
]
def art3998 : Article := ⟨3998,"105 CMR 435.47",art3998p0⟩

-- 105 CMR 440.01 https://www.mass.gov/regulations/105-CMR-44000-state-sanitary-code-chapter-vi-minimum-standards-for-developed-family-type-camp-grounds
def art3999p0 : Array Rule := #[
  -- Approving Authority means the local Board of Health, or the Department of Public Health in the case of public agencies.
  ⟨.definition, "Approving Authority", .yes, .no, "the local Board of Health, or the Department of Public Health in the case of public agencies", [], (.fact "the local Board of Health, or the Department of Public Health in the case of public agencies"), .review, 52623⟩,
  -- Black Water means sewage from toilet wastes only.
  ⟨.definition, "Black Water", .yes, .no, "sewage from toilet wastes only", [], (.fact "sewage from toilet wastes only"), .review, 52624⟩,
  -- Board of Health means the appropriate and legally designated health authority of the city, town, or other legally constituted governmental unit within the Commonwealth having the usual powers and duties of the board of health of a city or town or its authorized agent or representative;
  ⟨.definition, "Board of Health", .yes, .no, "the appropriate and legally designated health authority of the city, town, or other legally constituted governmental unit within the Commonwealth having the usual powers and duties of the board of health of a city or town or its authorized agent or representative", [], (.fact "the appropriate and legally designated health authority of the city, town, or other legally constituted governmental unit within the Commonwealth having the usual powers and duties of the board of health of a city or town or its authorized agent or representative"), .review, 52625⟩,
  -- provided, that in any case in which a camp extends into the geographic areas oftwo or more boards ofhealth, those boards shall coordinate activities in effecting compliance with 105 CMR 440.00.
  ⟨.duty, "provided", (.fact "that in any case in which a camp extends into the geographic areas oftwo or more boards ofhealth, those boards"), .no, "coordinate activities in effecting compliance with 105 CMR 440.00", [], (.fact "coordinate activities in effecting compliance with 105 CMR 440.00"), .review, 52626⟩,
  -- Camping Unit means any vehicle or object on wheels which is so designed and constructed, or reconstructed, or added to by means of accessories, as to permit the vehicle to travel over the highways, and as to permit the use thereof for camping purposes, including, without limiting the generality of the foregoing, travel trailers, self-powered camping units, expandable camping units and similar camping devices.
  ⟨.definition, "Camping Unit", .yes, .no, "any vehicle or object on wheels which is so designed and constructed, or reconstructed, or added to by means of accessories, as to permit the vehicle to travel over the highways, and as to permit the use thereof for camping purposes, including, without limiting the generality of the foregoing, travel trailers, self-powered camping units, expandable camping units and similar camping devices", [], (.fact "any vehicle or object on wheels which is so designed and constructed, or reconstructed, or added to by means of accessories, as to permit the vehicle to travel over the highways, and as to permit the use thereof for camping purposes, including, without limiting the generality of the foregoing, travel trailers, self-powered camping units, expandable camping units and similar camping devices"), .review, 52627⟩,
  -- Tents are also considered camping units whether mounted on a trailer or not.
  ⟨.statement, "", .yes, .no, "Tents are also considered camping units whether mounted on a trailer or not.", [], (.fact "Tents are also considered camping units whether mounted on a trailer or not."), .nonoperative, 52628⟩,
  -- Department means the Department of Public Health.
  ⟨.definition, "Department", .yes, .no, "the Department of Public Health", [], (.fact "the Department of Public Health"), .draft, 52629⟩,
  -- Family Type Camp Ground, Camp Ground, or Camp means a tract or parcel of land, either privately or publicly owned, (a) which is used wholly or in part for recreational camping or group activity purposes, or for accommodation for overnight or longer periods, and (b) which accommodates for profit or under philanthropic or charitable auspices three or more families or camping groups.
  ⟨.definition, "Family Type Camp Ground, Camp Ground, or Camp", .yes, .no, "a tract or parcel of land, either privately or publicly owned, (a) which is used wholly or in part for recreational camping or group activity purposes, or for accommodation for overnight or longer periods, and (b) which accommodates for profit or under philanthropic or charitable auspices three or more families or camping groups", [], (.fact "a tract or parcel of land, either privately or publicly owned, (a) which is used wholly or in part for recreational camping or group activity purposes, or for accommodation for overnight or longer periods, and (b) which accommodates for profit or under philanthropic or charitable auspices three or more families or camping groups"), .review, 52630⟩,
  -- Without limiting the generality of the foregoing, the family type camp ground may accommodate tents, motor homes, expandable camping units, and such other devices as may be developed and marketed for the camping trade.
  ⟨.permission, "Without limiting the generality of the foregoing, the family type camp ground", .yes, .no, "accommodate tents, motor homes, expandable camping units, and such other devices as may be developed and marketed for the camping trade", [], (.fact "accommodate tents, motor homes, expandable camping units, and such other devices as may be developed and marketed for the camping trade"), .review, 52631⟩,
  -- The term family type camp ground does not include a children's day camp,recreational camp for children, mobile home park or picnic area.
  ⟨.exclusion, "The term family type camp ground", .yes, .no, "a children's day camp,recreational camp for children, mobile home park or picnic area", [], (.fact "a children's day camp,recreational camp for children, mobile home park or picnic area"), .review, 52632⟩,
  -- Gray Water means sewage consisting of wash water from sink and shower, etc.
  ⟨.definition, "Gray Water", .yes, .no, "sewage consisting of wash water from sink and shower, etc", [], (.fact "sewage consisting of wash water from sink and shower, etc"), .review, 52633⟩,
  -- Operator means any person, association, partnership, trust, corporation, firm or the Commonwealth or any body politic or political subdivision thereof which (a) alone or with others owns a family type camp ground, or (b) has care, charge, or control of a family type camp ground as agent or lessee of the owner or as an independent contractor.
  ⟨.definition, "Operator", .yes, .no, "any person, association, partnership, trust, corporation, firm or the Commonwealth or any body politic or political subdivision thereof which (a) alone or with others owns a family type camp ground, or (b) has care, charge, or control of a family type camp ground as agent or lessee of the owner or as an independent contractor", [], (.fact "any person, association, partnership, trust, corporation, firm or the Commonwealth or any body politic or political subdivision thereof which (a) alone or with others owns a family type camp ground, or (b) has care, charge, or control of a family type camp ground as agent or lessee of the owner or as an independent contractor"), .review, 52634⟩,
  -- Refuse means putrescible or non-putrescible solid waste materials consisting of all combustible and noncombustible solid wastes including garbage and rubbish but not including sewage.
  ⟨.definition, "Refuse", .yes, .no, "putrescible or non-putrescible solid waste materials consisting of all combustible and noncombustible solid wastes including garbage and rubbish but not including sewage", [], (.fact "putrescible or non-putrescible solid waste materials consisting of all combustible and noncombustible solid wastes including garbage and rubbish but not including sewage"), .review, 52635⟩,
  -- Safari Field means an areaattached to a licensed family type camp ground used for overflow and group camping.
  ⟨.definition, "Safari Field", .yes, .no, "an areaattached to a licensed family type camp ground used for overflow and group camping", [], (.fact "an areaattached to a licensed family type camp ground used for overflow and group camping"), .review, 52636⟩,
  -- Safari fields are not to be used on a regular basis or construed to be just another campground with lower standards than required by 105 CMR 440.00.
  ⟨.statement, "", .yes, .no, "Safari fields are not to be used on a regular basis or construed to be just another campground with lower standards than required by 105 CMR 440.00.", [], (.fact "Safari fields are not to be used on a regular basis or construed to be just another campground with lower standards than required by 105 CMR 440.00."), .nonoperative, 52637⟩,
  -- Overflow and group camping refers to one night stops or to a weekend at most.
  ⟨.statement, "", .yes, .no, "Overflow and group camping refers to one night stops or to a weekend at most.", [], (.fact "Overflow and group camping refers to one night stops or to a weekend at most."), .nonoperative, 52638⟩,
  -- Self-Contained Unit means a travel trailer or motor home equipped with holding tanks for black water and gray water waste water so that a hookup to the camp sewerage system is not required.
  ⟨.definition, "Self-Contained Unit", .yes, .no, "a travel trailer or motor home equipped with holding tanks for black water and gray water waste water so that a hookup to the camp sewerage system is not required", [], (.fact "a travel trailer or motor home equipped with holding tanks for black water and gray water waste water so that a hookup to the camp sewerage system is not required"), .review, 52639⟩,
  -- The holding tank must be periodically pumped or drained to the camp facility.
  ⟨.duty, "The holding tank", .yes, .no, "be periodically pumped or drained to the camp facility", [], (.fact "be periodically pumped or drained to the camp facility"), .review, 52640⟩
]
def art3999 : Article := ⟨3999,"105 CMR 440.01",art3999p0⟩

-- 105 CMR 440.02 https://www.mass.gov/regulations/105-CMR-44000-state-sanitary-code-chapter-vi-minimum-standards-for-developed-family-type-camp-grounds
def art4000p0 : Array Rule := #[
  -- A family type camp ground shall be located only where:
  ⟨.duty, "A family type camp ground", (.fact "where"), .no, "be located only", [], (.fact "be located only"), .review, 52641⟩,
  -- (1) Surface drainage conditions create no health or safety hazard;
  ⟨.statement, "", .yes, .no, "(1) Surface drainage conditions create no health or safety hazard;", [], (.fact "(1) Surface drainage conditions create no health or safety hazard;"), .nonoperative, 52642⟩,
  -- (2) Water supply and sewage disposal facilities are in accordance with310 CMR 15.00: Subsurface Disposal of Sanitary Sewage (Title V) and 310 CMR 22.00: Drinking Water Regulations;
  ⟨.statement, "", .yes, .no, "(2) Water supply and sewage disposal facilities are in accordance with310 CMR 15.00: Subsurface Disposal of Sanitary Sewage (Title V) and 310 CMR 22.00: Drinking Water Regulations;", [], (.fact "(2) Water supply and sewage disposal facilities are in accordance with310 CMR 15.00: Subsurface Disposal of Sanitary Sewage (Title V) and 310 CMR 22.00: Drinking Water Regulations;"), .nonoperative, 52643⟩,
  -- (3) Traffic conditions create no undue safety hazards.
  ⟨.statement, "", .yes, .no, "(3) Traffic conditions create no undue safety hazards.", [], (.fact "(3) Traffic conditions create no undue safety hazards."), .nonoperative, 52644⟩
]
def art4000 : Article := ⟨4000,"105 CMR 440.02",art4000p0⟩

-- 105 CMR 440.03 https://www.mass.gov/regulations/105-CMR-44000-state-sanitary-code-chapter-vi-minimum-standards-for-developed-family-type-camp-grounds
def art4001p0 : Array Rule := #[
  -- (1) Every building, structure, or shelter used or provided for use in a family type camp ground shall be structurally safe, adequate in size for its use, easy to keep clean, and shall have a roof which is weather tight.
  ⟨.duty, "Every building, structure, or shelter used or provided for use in a family type camp ground", .yes, .no, "be structurally safe, adequate in size for its use, easy to keep clean, and shall have a roof which is weather tight", [], (.both (.fact "be structurally safe, adequate in size for its use, easy to keep clean,") (.fact "have a roof which is weather tight")), .review, 52645⟩,
  -- All new construction shall comply with all appropriate regulations for handicapped persons.
  ⟨.duty, "All new construction", .yes, .no, "comply with all appropriate regulations for handicapped persons", [], (.fact "comply with all appropriate regulations for handicapped persons"), .draft, 52646⟩,
  -- (2) Adequate lighting and ventilation shall be provided at all times for the safe use and sanitary maintenance of all buildings and all stairways in accordance with applicable state and local building, plumbing and electrical codes.
  ⟨.duty, "Adequate lighting and ventilation", .yes, .no, "be provided at all times for the safe use and sanitary maintenance of all buildings and all stairways in accordance with applicable state and local building, plumbing and electrical codes", [], (.fact "be provided at all times for the safe use and sanitary maintenance of all buildings and all stairways in accordance with applicable state and local building, plumbing and electrical codes"), .review, 52647⟩,
  -- (3) The floors in allbuildings used for food preparation or food service shall be kept smooth, clean, and free from chronic dampness.
  ⟨.duty, "The floors in allbuildings used for food preparation or food service", .yes, .no, "be kept smooth, clean, and free from chronic dampness", [], (.fact "be kept smooth, clean, and free from chronic dampness"), .review, 52648⟩
]
def art4001 : Article := ⟨4001,"105 CMR 440.03",art4001p0⟩

-- 105 CMR 440.04 https://www.mass.gov/regulations/105-CMR-44000-state-sanitary-code-chapter-vi-minimum-standards-for-developed-family-type-camp-grounds
def art4002p0 : Array Rule := #[
  -- If an eating and/or drinking establishment is operated in conjunction with the camp, it shall be operated and maintained in a sanitary manner and in accordance with the provisions of 105 CMR 590.000 and 105 CMR 595.000.
  ⟨.duty, "it", (.fact "If an eating and/or drinking establishment is operated in conjunction with the camp"), .no, "be operated and maintained in a sanitary manner and in accordance with the provisions of 105 CMR 590.000 and 105 CMR 595.000", [], (.fact "be operated and maintained in a sanitary manner and in accordance with the provisions of 105 CMR 590.000 and 105 CMR 595.000"), .review, 52649⟩
]
def art4002 : Article := ⟨4002,"105 CMR 440.04",art4002p0⟩

-- 105 CMR 440.05 https://www.mass.gov/regulations/105-CMR-44000-state-sanitary-code-chapter-vi-minimum-standards-for-developed-family-type-camp-grounds
def art4003p0 : Array Rule := #[
  -- (1) For each camp site, there shall be a minimum width of 25 feet, a minimum area of 1200 square feet, plus an additional 200 square feet for parking area.
  ⟨.construction, "For each camp site, there", .yes, .no, "be a minimum width of 25 feet, a minimum area of 1200 square feet, plus an additional 200 square feet for parking area", [], (.fact "be a minimum width of 25 feet, a minimum area of 1200 square feet, plus an additional 200 square feet for parking area"), .review, 52650⟩,
  -- Sufficient area must be level enough to accommodate camping units and other vehicles safely in the opinion of the approving authority.
  ⟨.duty, "Sufficient area", .yes, .no, "be level enough to accommodate camping units and other vehicles safely in the opinion of the approving authority", [], (.fact "be level enough to accommodate camping units and other vehicles safely in the opinion of the approving authority"), .review, 52651⟩,
  -- (2) Poison ivy, poison oak, poison sumac and other plants which produce toxic resins shall be eradicated within 50 feet of all campsites, safari fields and all toilet, bathing and recreation areas.
  ⟨.duty, "Poison ivy, poison oak, poison sumac and other plants", (.fact "which produce toxic resins"), .no, "be eradicated within 50 feet of all campsites, safari fields and all toilet, bathing and recreation areas", [], (.fact "be eradicated within 50 feet of all campsites, safari fields and all toilet, bathing and recreation areas"), .review, 52652⟩
]
def art4003 : Article := ⟨4003,"105 CMR 440.05",art4003p0⟩

-- 105 CMR 440.06 https://www.mass.gov/regulations/105-CMR-44000-state-sanitary-code-chapter-vi-minimum-standards-for-developed-family-type-camp-grounds
def art4004p0 : Array Rule := #[
  -- (1) Concentration. There shall be no more than 60 camping units per acre of safari field.
  ⟨.duty, "Concentration. There", .yes, .no, "be no more than 60 camping units per acre of safari field", [], (.fact "be no more than 60 camping units per acre of safari field"), .review, 52653⟩,
  -- (2) Exits. Camping units shall be so placed that any one camping unit may exit at any time.
  ⟨.duty, "Exits. Camping units", .yes, .no, "be so placed that any one camping unit may exit at any time", [], (.fact "be so placed that any one camping unit may exit at any time"), .review, 52654⟩,
  -- (3) Toilet facilities. If any part of the safari field is located more than 500 feet from the toilet facilities, a chemical toilet shall be provided for each 15 non-self-contained units or fraction thereof which may be located within said area in accordance with 105 CMR 440.08(3).
  ⟨.duty, "Toilet facilities. a chemical toilet", (.fact "If any part of the safari field is located more than 500 feet from the toilet facilities"), .no, "be provided for each 15 non-self-contained units or fraction thereof which may be located within said area in accordance with 105 CMR 440.08(3)", [⟨"more than 500 feet",.gt,500,1,"feet"⟩], (.fact "be provided for each 15 non-self-contained units or fraction thereof which may be located within said area in accordance with 105 CMR 440.08(3)"), .review, 52655⟩,
  -- (4) Gray water dumping facilities.
  ⟨.statement, "", .yes, .no, "(4) Gray water dumping facilities.", [], (.fact "(4) Gray water dumping facilities."), .nonoperative, 52656⟩,
  -- No sink wastes shall be thrown on the surface of the ground.
  ⟨.ban, "sink wastes", .yes, .no, "be thrown on the surface of the ground", [], (.fact "be thrown on the surface of the ground"), .review, 52657⟩,
  -- Each safari field shall have a gray water dumping station provided with a 12" funnel-shaped receiver located at least 12" but not more than 30" above ground level.
  ⟨.duty, "Each safari field", .yes, .no, "have a gray water dumping station provided with a 12\" funnel-shaped receiver located at least 12\" but not more than 30\" above ground level", [], (.fact "have a gray water dumping station provided with a 12\" funnel-shaped receiver located at least 12\" but not more than 30\" above ground level"), .draft, 52658⟩,
  -- There should be at least one such station for each 100 campsites or fraction thereof.
  ⟨.procedure, "There", .yes, .no, "be at least one such station for each 100 campsites or fraction thereof", [], (.fact "be at least one such station for each 100 campsites or fraction thereof"), .review, 52659⟩,
  -- The receiver should be equipped with a one inch mesh screen to exclude bottles and other bulky items.
  ⟨.procedure, "The receiver", .yes, .no, "be equipped with a one inch mesh screen to exclude bottles and other bulky items", [], (.fact "be equipped with a one inch mesh screen to exclude bottles and other bulky items"), .review, 52660⟩,
  -- (Refer to 105 CMR 440.10, Sewage Disposal.)
  ⟨.statement, "", .yes, .no, "(Refer to 105 CMR 440.10, Sewage Disposal.)", [], (.fact "(Refer to 105 CMR 440.10, Sewage Disposal.)"), .nonoperative, 52661⟩
]
def art4004 : Article := ⟨4004,"105 CMR 440.06",art4004p0⟩

-- 105 CMR 440.07 https://www.mass.gov/regulations/105-CMR-44000-state-sanitary-code-chapter-vi-minimum-standards-for-developed-family-type-camp-grounds
def art4005p0 : Array Rule := #[
  -- (1) An adequate quantity of water of safe potable quality shall be piped to each campsite.
  ⟨.duty, "An adequate quantity of water of safe potable quality", .yes, .no, "be piped to each campsite", [], (.fact "be piped to each campsite"), .review, 52662⟩,
  -- The water supply shall be obtained only from a source approved by the Department.
  ⟨.duty, "The water supply", .yes, .no, "be obtained only from a source approved by the Department", [], (.fact "be obtained only from a source approved by the Department"), .review, 52663⟩,
  -- Any campground restricted to tent camping and backpacking shall be exempt from 105 CMR 440.00 if an approved water supply is available within 1000 feet.
  ⟨.duty, "Any campground restricted to tent camping and backpacking", (.fact "if an approved water supply is available within 1000 feet"), .no, "be exempt from 105 CMR 440.00", [], (.fact "be exempt from 105 CMR 440.00"), .review, 52664⟩,
  -- (2) 310 CMR 22.00: Drinking Water Regulations shall be complied with.
  ⟨.duty, "310 CMR 22.00: Drinking Water Regulations", .yes, .no, "be complied with", [], (.fact "be complied with"), .review, 52665⟩,
  -- Copies of 310 CMR 22.00 are available for inspection at the regional offices of the Department of Environmental Quality Engineering, at any local Water Department or Board of Health.
  ⟨.statement, "", .yes, .no, "Copies of 310 CMR 22.00 are available for inspection at the regional offices of the Department of Environmental Quality Engineering, at any local Water Department or Board of Health.", [], (.fact "Copies of 310 CMR 22.00 are available for inspection at the regional offices of the Department of Environmental Quality Engineering, at any local Water Department or Board of Health."), .nonoperative, 52666⟩,
  -- Copies of 310 CMR 22.00 and 105 CMR 440.000 may be purchased from the Secretary of the Commonwealth.
  ⟨.permission, "Copies of 310 CMR 22.00 and 105 CMR 440.000", .yes, .no, "be purchased from the Secretary of the Commonwealth", [], (.fact "be purchased from the Secretary of the Commonwealth"), .review, 52667⟩,
  -- (3) No physical connection may exist between any pipe carrying water from a source approved in accordance with 105 CMR 440.07(1) and any pipe carrying water from any other source without the written approval of the Department.
  ⟨.ban, "physical connection", .yes, .no, "exist between any pipe carrying water from a source approved in accordance with 105 CMR 440.07(1) and any pipe carrying water from any other source without the written approval of the Department", [], (.fact "exist between any pipe carrying water from a source approved in accordance with 105 CMR 440.07(1) and any pipe carrying water from any other source without the written approval of the Department"), .review, 52668⟩,
  -- Such approval shall be subject to 310 CMR 22.22: Cross-Connection.
  ⟨.status, "Such approval", (.fact "subject to 310 CMR 22.22: Cross-Connection"), .no, "shall be", [], (.fact "shall be"), .review, 52669⟩,
  -- (4) All pipes and pumps delivering drinking water shall be installed and maintained in good working order and in accordance with 248 CMR 2.00 State Plumbing Code.
  ⟨.duty, "All pipes and pumps delivering drinking water", .yes, .no, "be installed and maintained in good working order and in accordance with 248 CMR 2.00 State Plumbing Code", [], (.fact "be installed and maintained in good working order and in accordance with 248 CMR 2.00 State Plumbing Code"), .review, 52670⟩,
  -- The area surrounding a pump or hydrant used for water supply shall be maintained in a properly drained and sanitary condition.
  ⟨.duty, "The area surrounding a pump or hydrant used for water supply", .yes, .no, "be maintained in a properly drained and sanitary condition", [], (.fact "be maintained in a properly drained and sanitary condition"), .review, 52671⟩
]
def art4005 : Article := ⟨4005,"105 CMR 440.07",art4005p0⟩

-- 105 CMR 440.08 https://www.mass.gov/regulations/105-CMR-44000-state-sanitary-code-chapter-vi-minimum-standards-for-developed-family-type-camp-grounds
def art4006p0 : Array Rule := #[
  -- (1) At least two water closets or privy seats shall be provided for each sex.
  ⟨.duty, "At least two water closets or privy seats", .yes, .no, "be provided for each sex", [], (.fact "be provided for each sex"), .review, 52672⟩,
  -- Where the number of individual camp sites is in excess of 30, one additional water closet or privyseat for each sex shall be provided for each additional 30 camp sites or fraction thereof.
  ⟨.duty, "one additional water closet or privyseat for each sex", (.fact "Where the number of individual camp sites is in excess of 30"), .no, "be provided for each additional 30 camp sites or fraction thereof", [], (.fact "be provided for each additional 30 camp sites or fraction thereof"), .review, 52673⟩,
  -- One urinal may be substituted for up to a of the number of water closets or privy seats required for males.
  ⟨.permission, "One urinal", .yes, .no, "be substituted for up to a of the number of water closets or privy seats required for males", [], (.fact "be substituted for up to a of the number of water closets or privy seats required for males"), .review, 52674⟩,
  -- Campgrounds with areas dedicated to self-contained units and which areas have water, electricity and sewer hookups may have a reduced number of public toilets depending on actual operating experience and at the discretion of the approving authority.
  ⟨.permission, "Campgrounds with areas dedicated to self-contained units and", (.fact "which areas have water, electricity and sewer hookups"), .no, "have a reduced number of public toilets depending on actual operating experience and at the discretion of the approving authority", [], (.fact "have a reduced number of public toilets depending on actual operating experience and at the discretion of the approving authority"), .review, 52675⟩,
  -- (2) The toilets shall be so located that they are not more than 500 feet from the camp sites of those people who are expected to use them.
  ⟨.duty, "The toilets", .yes, .no, "be so located that they are not more than 500 feet from the camp sites of those people who are expected to use them", [⟨"not more than 500 feet",.le,500,1,"feet"⟩], (.fact "be so located that they are not more than 500 feet from the camp sites of those people who are expected to use them"), .review, 52676⟩,
  -- Self contained units are exempt from this 500 feet requirement.
  ⟨.exceptionRule, "Self contained units", .yes, .no, "this 500 feet requirement", [], (.fact "this 500 feet requirement"), .draft, 52677⟩,
  -- The operator shall provide an adequate supplyof water and toilet paper.
  ⟨.duty, "The operator", .yes, .no, "provide an adequate supplyof water and toilet paper", [], (.fact "provide an adequate supplyof water and toilet paper"), .review, 52678⟩,
  -- The operator shall provide for the ventilation of each toilet room to the outdoors and shall screen each window or other exterior opening with screens containing not less then 16 meshes per inch.
  ⟨.duty, "The operator", .yes, .no, "provide for the ventilation of each toilet room to the outdoors and shall screen each window or other exterior opening with screens containing not less then 16 meshes per inch", [], (.both (.fact "provide for the ventilation of each toilet room to the outdoors") (.fact "screen each window or other exterior opening with screens containing not less then 16 meshes per inch")), .review, 52679⟩,
  -- A self-closing solid door shall be considered as satisfying this requirement.
  ⟨.construction, "A self-closing solid door", .yes, .no, "be considered as satisfying this requirement", [], (.fact "be considered as satisfying this requirement"), .review, 52680⟩,
  -- (3) The use ofeveryprivyor chemicaltoilet is prohibited unless it is approved in writing by the board of health in conformance with 310 CMR 15.00: Subsurface Disposal of Sanitary Sewage (Title V) and with 105 CMR 435.06.
  ⟨.ban, "The use ofeveryprivyor chemicaltoilet", .yes, .no, "unless it is approved in writing by the board of health in conformance with 310 CMR 15.00: Subsurface Disposal of Sanitary Sewage (Title V) and with 105 CMR 435.06", [], (.fact "unless it is approved in writing by the board of health in conformance with 310 CMR 15.00: Subsurface Disposal of Sanitary Sewage (Title V) and with 105 CMR 435.06"), .review, 52681⟩,
  -- (4) Toilet facilities shall be constructed and located so that privacy is maintained between sexes.
  ⟨.duty, "Toilet facilities", .yes, .no, "be constructed and located so that privacy is maintained between sexes", [], (.fact "be constructed and located so that privacy is maintained between sexes"), .review, 52682⟩
]
def art4006 : Article := ⟨4006,"105 CMR 440.08",art4006p0⟩

-- 105 CMR 440.09 https://www.mass.gov/regulations/105-CMR-44000-state-sanitary-code-chapter-vi-minimum-standards-for-developed-family-type-camp-grounds
def art4007p0 : Array Rule := #[
  -- (1) At least one shower and one lavatory or wash basin shall be provided for every 30 sites, or fraction thereof.
  ⟨.duty, "At least one shower and one lavatory or wash basin", .yes, .no, "be provided for every 30 sites, or fraction thereof", [], (.fact "be provided for every 30 sites, or fraction thereof"), .review, 52683⟩,
  -- Campgrounds with areas dedicated to self-contained units and which areas have water, electricity and sewer hookups may have a reduced number of lavatories, wash basins and showers depending on actual operating experience and at the discretion of the approving authority.
  ⟨.permission, "Campgrounds with areas dedicated to self-contained units and", (.fact "which areas have water, electricity and sewer hookups"), .no, "have a reduced number of lavatories, wash basins and showers depending on actual operating experience and at the discretion of the approving authority", [], (.fact "have a reduced number of lavatories, wash basins and showers depending on actual operating experience and at the discretion of the approving authority"), .review, 52684⟩,
  -- Wash basins shall be so located as to facilitate their use, particularly after use of toilets.
  ⟨.duty, "Wash basins", .yes, .no, "be so located as to facilitate their use, particularly after use of toilets", [], (.fact "be so located as to facilitate their use, particularly after use of toilets"), .review, 52685⟩,
  -- (2) If indoor showers are provided, every indoor shower room floor shall be washed daily with a suitable washing agent and water.
  ⟨.duty, "every indoor shower room floor", (.fact "If indoor showers are provided"), .no, "be washed daily with a suitable washing agent and water", [], (.fact "be washed daily with a suitable washing agent and water"), .review, 52686⟩,
  -- It is recommended that a rinse with a chlorine solution having a strength of not less than .05% available chlorine be used as an additional safeguard.
  ⟨.statement, "", .yes, .no, "It is recommended that a rinse with a chlorine solution having a strength of not less than .05% available chlorine be used as an additional safeguard.", [], (.fact "It is recommended that a rinse with a chlorine solution having a strength of not less than .05% available chlorine be used as an additional safeguard."), .nonoperative, 52687⟩,
  -- (3) The use of wooden or metal duckboards is prohibited.
  ⟨.ban, "The use of wooden or metal duckboards", .yes, .no, "(3) The use of wooden or metal duckboards is prohibited.", [], (.fact "(3) The use of wooden or metal duckboards is prohibited."), .review, 52688⟩,
  -- Only materials approved by the approving authority may be used.
  ⟨.permission, "Only materials approved by the approving authority", .yes, .no, "be used", [], (.fact "be used"), .review, 52689⟩,
  -- (4) Each shower room and bathroom shall be ventilated to the outdoors.
  ⟨.duty, "Each shower room and bathroom", .yes, .no, "be ventilated to the outdoors", [], (.fact "be ventilated to the outdoors"), .review, 52690⟩,
  -- (5) All lavatories, wash basins, showers, and bathtubs shall be maintained in good working order and in a clean and sanitary condition.
  ⟨.duty, "All lavatories, wash basins, showers, and bathtubs", .yes, .no, "be maintained in good working order and in a clean and sanitary condition", [], (.fact "be maintained in good working order and in a clean and sanitary condition"), .review, 52691⟩
]
def art4007 : Article := ⟨4007,"105 CMR 440.09",art4007p0⟩

-- 105 CMR 440.10 https://www.mass.gov/regulations/105-CMR-44000-state-sanitary-code-chapter-vi-minimum-standards-for-developed-family-type-camp-grounds
def art4008p0 : Array Rule := #[
  -- (1) All gray and black waste water shall be discharged to a sanitary drainage system connected to a public sewerage system;
  ⟨.duty, "All gray and black waste water", .yes, .no, "be discharged to a sanitary drainage system connected to a public sewerage system", [], (.fact "be discharged to a sanitary drainage system connected to a public sewerage system"), .review, 52692⟩,
  -- provided, that if because of non-availability, distance, or ground conditions, connection to a public sewerage system is not practicable, any other means of sub-surface disposal of sewage may be installed after approval by the board of health and incompliancewith 310 CMR 15.00: Subsurface Disposal of Sanitary Sewage (Title V).
  ⟨.definition, "provided", (.both (.fact "if because of non-availability") (.fact "that distance, or ground conditions, connection to a public sewerage system is not practicable, any other")), .no, "of sub-surface disposal of sewage may be installed after approval by the board of health and incompliancewith 310 CMR 15.00: Subsurface Disposal of Sanitary Sewage (Title V)", [], (.fact "of sub-surface disposal of sewage may be installed after approval by the board of health and incompliancewith 310 CMR 15.00: Subsurface Disposal of Sanitary Sewage (Title V)"), .review, 52693⟩,
  -- (2) Holding tank dumping station (a) Holding tank dumping stations shall be connected to a municipal sewerage system or to subsurface facilities designed in accordance with 310 CMR 15.00: Subsurface Disposal of Sanitary Sewage (Title V) and shall consist of a four inchesdiameter inlet with a hinged or chained cover.
  ⟨.duty, "Holding tank dumping station (a) Holding tank dumping stations", .yes, .no, "be connected to a municipal sewerage system or to subsurface facilities designed in accordance with 310 CMR 15.00: Subsurface Disposal of Sanitary Sewage (Title V) and shall consist of a four inchesdiameter inlet with a hinged or chained cover", [], (.both (.fact "be connected to a municipal sewerage system or to subsurface facilities designed in accordance with 310 CMR 15.00: Subsurface Disposal of Sanitary Sewage (Title V)") (.fact "consist of a four inchesdiameter inlet with a hinged or chained cover")), .review, 52694⟩,
  -- The inlet shall be surrounded by a concrete apron pitched to drain into the inlet and curbed to exclude adjacent surface water.
  ⟨.duty, "The inlet", .yes, .no, "be surrounded by a concrete apron pitched to drain into the inlet and curbed to exclude adjacent surface water", [], (.fact "be surrounded by a concrete apron pitched to drain into the inlet and curbed to exclude adjacent surface water"), .review, 52695⟩,
  -- (b) A water tap and hose shall be provided for cleanup of the area as necessary.
  ⟨.duty, "A water tap and hose", .yes, .no, "be provided for cleanup of the area as necessary", [], (.fact "be provided for cleanup of the area as necessary"), .review, 52696⟩,
  -- This tap shall be equipped with a vacuum breaker to prevent back siphonage and be posted as not to be used for drinking or filling of water tanks.
  ⟨.duty, "This tap", .yes, .no, "be equipped with a vacuum breaker to prevent back siphonage and be posted as not to be used for drinking or filling of water tanks", [], (.fact "be equipped with a vacuum breaker to prevent back siphonage and be posted as not to be used for drinking or filling of water tanks"), .review, 52697⟩,
  -- (c) At least one accessible and operable dumping station inlet shall be provided for each 100 camp sites or fraction thereof except sites with a sewer connection.
  ⟨.duty, "At least one accessible and operable dumping station inlet", .yes, (.fact "except sites with a sewer connection"), "be provided for each 100 camp sites or fraction thereof", [], (.fact "be provided for each 100 camp sites or fraction thereof"), .review, 52698⟩,
  -- Septic tanks at dumping stations may have properly designed multiple inlets to conform to 105 CMR 440.00.
  ⟨.permission, "Septic tanks at dumping stations", .yes, .no, "have properly designed multiple inlets to conform to 105 CMR 440.00", [], (.fact "have properly designed multiple inlets to conform to 105 CMR 440.00"), .review, 52699⟩,
  -- Any campground restricted strictly to tent camping and backpackers shall be exempt from 105 CMR 440.00.
  ⟨.duty, "Any campground restricted strictly to tent camping and backpackers", .yes, .no, "be exempt from 105 CMR 440.00", [], (.fact "be exempt from 105 CMR 440.00"), .review, 52700⟩,
  -- (d) Mobile Units, if provided for pumping out holding tanks on self-contained units, shall be constructed and operated to prevent any leakage, odors, or other nuisance.
  ⟨.duty, "Mobile Units", (.fact "if provided for pumping out holding tanks on self-contained units"), .no, "be constructed and operated to prevent any leakage, odors, or other nuisance", [], (.fact "be constructed and operated to prevent any leakage, odors, or other nuisance"), .review, 52701⟩,
  -- (e) No sink wastes may be thrown on the surface of the ground or disposed of in open pits.
  ⟨.ban, "sink wastes", .yes, .no, "be thrown on the surface of the ground or disposed of in open pits", [], (.fact "be thrown on the surface of the ground or disposed of in open pits"), .review, 52702⟩,
  -- At least one leaching pit for sink wastes only shall be provided for each four camp sites where other convenientlylocated dumping stations are not available.
  ⟨.duty, "At least one leaching pit for sink wastes only", (.fact "where other convenientlylocated dumping stations are not available"), .no, "be provided for each four camp sites", [], (.fact "be provided for each four camp sites"), .review, 52703⟩,
  -- The leaching pit shall be covered and be in accordance with 105 CMR 440.06(5).
  ⟨.duty, "The leaching pit", .yes, .no, "be covered and be in accordance with 105 CMR 440.06(5)", [], (.fact "be covered and be in accordance with 105 CMR 440.06(5)"), .review, 52704⟩
]
def art4008 : Article := ⟨4008,"105 CMR 440.10",art4008p0⟩

-- 105 CMR 440.11 https://www.mass.gov/regulations/105-CMR-44000-state-sanitary-code-chapter-vi-minimum-standards-for-developed-family-type-camp-grounds
def art4009p0 : Array Rule := #[
  -- (1) The operator shall provide and maintain in a clean and sanitary condition as many receptacles for the storage of refuse as are necessary to contain the accumulation between collections, and shall so locate them that no objectionable odors are noticeable at anycamp site.
  ⟨.duty, "The operator", .yes, .no, "provide and maintain in a clean and sanitary condition as many receptacles for the storage of refuse as are necessary to contain the accumulation between collections, and shall so locate them that no objectionable odors are noticeable at anycamp site", [], (.both (.fact "provide and maintain in a clean and sanitary condition as many receptacles for the storage of refuse as are necessary to contain the accumulation between collections,") (.fact "so locate them that no objectionable odors are noticeable at anycamp site")), .review, 52705⟩,
  -- Refuse shall be disposed of at least once each week or more often if necessary in the opinion of the approving authority.
  ⟨.duty, "Refuse", (.fact "if necessary in the opinion of the approving authority"), .no, "be disposed of at least once each week or more often", [], (.fact "be disposed of at least once each week or more often"), .review, 52706⟩,
  -- (2) Refuse shall be stored in watertight receptacles of metal or other durable material with tight-fitting covers.
  ⟨.duty, "Refuse", .yes, .no, "be stored in watertight receptacles of metal or other durable material with tight-fitting covers", [], (.fact "be stored in watertight receptacles of metal or other durable material with tight-fitting covers"), .review, 52707⟩,
  -- Plastic bags shall be used only as liners in the container and not for the storage of refuse.
  ⟨.duty, "Plastic bags", .yes, .no, "be used only as liners in the container and not for the storage of refuse", [], (.fact "be used only as liners in the container and not for the storage of refuse"), .review, 52708⟩,
  -- (3) No refuse is to be disposed of on the camp ground unless the area has been assigned and approved under the provisions of M.G.L. c. 111, § 150A, and 310 CMR 19.00: Solid Waste Management.
  ⟨.statement, "", .yes, .no, "(3) No refuse is to be disposed of on the camp ground unless the area has been assigned and approved under the provisions of M.G.L. c. 111, § 150A, and 310 CMR 19.00: Solid Waste Management.", [], (.fact "(3) No refuse is to be disposed of on the camp ground unless the area has been assigned and approved under the provisions of M.G.L. c. 111, § 150A, and 310 CMR 19.00: Solid Waste Management."), .nonoperative, 52709⟩,
  -- (4) The operator shall inspect camp areas daily, and keep same in a clean, sanitary condition.
  ⟨.duty, "The operator", .yes, .no, "inspect camp areas daily, and keep same in a clean, sanitary condition", [], (.both (.fact "inspect camp areas daily,") (.fact "keep same in a clean, sanitary condition")), .draft, 52710⟩
]
def art4009 : Article := ⟨4009,"105 CMR 440.11",art4009p0⟩

-- 105 CMR 440.12 https://www.mass.gov/regulations/105-CMR-44000-state-sanitary-code-chapter-vi-minimum-standards-for-developed-family-type-camp-grounds
def art4010p0 : Array Rule := #[
  -- Swimming pools and bathing areas, where provided, shall be operated in accordance with 105 CMR 435.000: Minimum Standards for Swimming Pools (State Sanitary Code: Chapter V) and/or 105 CMR 445.000: Minimum Standards for Bathing Beaches (State Sanitary Code: Chapter VII).
  ⟨.duty, "Swimming pools and bathing areas", (.fact "where provided"), .no, "be operated in accordance with 105 CMR 435.000: Minimum Standards for Swimming Pools (State Sanitary Code: Chapter V) and/or 105 CMR 445.000: Minimum Standards for Bathing Beaches (State Sanitary Code: Chapter VII)", [], (.fact "be operated in accordance with 105 CMR 435.000: Minimum Standards for Swimming Pools (State Sanitary Code: Chapter V) and/or 105 CMR 445.000: Minimum Standards for Bathing Beaches (State Sanitary Code: Chapter VII)"), .review, 52711⟩
]
def art4010 : Article := ⟨4010,"105 CMR 440.12",art4010p0⟩

-- 105 CMR 440.13 https://www.mass.gov/regulations/105-CMR-44000-state-sanitary-code-chapter-vi-minimum-standards-for-developed-family-type-camp-grounds
def art4011p0 : Array Rule := #[
  -- (1) Facilities, equipment, and fire breaks for fire prevention and fire fighting shall be provided as may be recommended by the local fire department or fire warden.
  ⟨.duty, "Facilities, equipment, and fire breaks for fire prevention and fire fighting", .yes, .no, "be provided as may be recommended by the local fire department or fire warden", [], (.fact "be provided as may be recommended by the local fire department or fire warden"), .review, 52712⟩,
  -- If fireplaces are provided, an area of six feet in every direction from each fireplace shall be maintained clear of debris and growth.
  ⟨.duty, "an area of six feet in every direction from each fireplace", (.fact "If fireplaces are provided"), .no, "be maintained clear of debris and growth", [], (.fact "be maintained clear of debris and growth"), .review, 52713⟩,
  -- (2) Suitable emergencyexits approved bythe local fire department or fire warden shall be provided from every family type camp ground.
  ⟨.duty, "Suitable emergencyexits approved bythe local fire department or fire warden", .yes, .no, "be provided from every family type camp ground", [], (.fact "be provided from every family type camp ground"), .review, 52714⟩,
  -- Individualspaces shall be designed to prevent key-locking one another.
  ⟨.duty, "Individualspaces", .yes, .no, "be designed to prevent key-locking one another", [], (.fact "be designed to prevent key-locking one another"), .review, 52715⟩
]
def art4011 : Article := ⟨4011,"105 CMR 440.13",art4011p0⟩

-- 105 CMR 440.14 https://www.mass.gov/regulations/105-CMR-44000-state-sanitary-code-chapter-vi-minimum-standards-for-developed-family-type-camp-grounds
def art4012p0 : Array Rule := #[
  -- No personshallcause the water, or other utility, service facility, or equipment whichis required to be made available under these minimum standards to be shut off or removed fromoccupied camping units except for such temporary period as may be necessary during actual repairs or alterations or during temporary emergencies when curtailment of service is approved by the board of health.
  ⟨.ban, "personshallcause the water, or other utility, service facility, or equipment whichis required to be made available under these minimum standards to be shut off or removed fromoccupied camping units", (.fact "when curtailment of service is approved by the board of health"), (.fact "except for such temporary period as"), "be necessary during actual repairs or alterations or during temporary emergencies", [], (.fact "be necessary during actual repairs or alterations or during temporary emergencies"), .review, 52716⟩
]
def art4012 : Article := ⟨4012,"105 CMR 440.14",art4012p0⟩

-- 105 CMR 440.20 https://www.mass.gov/regulations/105-CMR-44000-state-sanitary-code-chapter-vi-minimum-standards-for-developed-family-type-camp-grounds
def art4013p0 : Array Rule := #[
  -- Theprovisionsof 105 CMR 400.000: State Sanitary Code Chapter I: General Administrative Procedures, shall govern the administration and enforcement of 105 CMR 440.00 except as supplemented by the 105 CMR 440.21 through 440.28.
  ⟨.duty, "Theprovisionsof 105 CMR 400.000: State Sanitary Code Chapter I: General Administrative Procedures", .yes, (.fact "except as supplemented by the 105 CMR 440.21 through 440.28"), "govern the administration and enforcement of 105 CMR 440.00", [], (.fact "govern the administration and enforcement of 105 CMR 440.00"), .review, 52717⟩
]
def art4013 : Article := ⟨4013,"105 CMR 440.20",art4013p0⟩

-- 105 CMR 440.21 https://www.mass.gov/regulations/105-CMR-44000-state-sanitary-code-chapter-vi-minimum-standards-for-developed-family-type-camp-grounds
def art4014p0 : Array Rule := #[
  -- (1) No family type camp ground shall be operated without a license granted by the Board of Health under M.G.L. c. 140, § 32B, or inthe case ofan agency of the Commonwealth without the approval of the Department.
  ⟨.ban, "family type camp ground", .yes, .no, "be operated without a license granted by the Board of Health under M.G.L. c. 140, § 32B, or inthe case ofan agency of the Commonwealth without the approval of the Department", [], (.fact "be operated without a license granted by the Board of Health under M.G.L. c. 140, § 32B, or inthe case ofan agency of the Commonwealth without the approval of the Department"), .review, 52718⟩,
  -- Licenses shall expire on July 1st and must be renewed annually.
  ⟨.duty, "Licenses", .yes, .no, "expire on July 1st and must be renewed annually", [], (.both (.fact "expire on July 1st") (.fact "be renewed annually")), .review, 52719⟩,
  -- (2) The approving authority may grant, suspend, or revoke such licenses for non-compliance with 105 CMR 440.00.
  ⟨.permission, "The approving authority", .yes, .no, "grant, suspend, or revoke such licenses for non-compliance with 105 CMR 440.00", [], (.fact "grant, suspend, or revoke such licenses for non-compliance with 105 CMR 440.00"), .review, 52720⟩,
  -- All licenses for family type camps granted under these provisions shall state the maximum number of camp sites which may be occupied at anytimeat such camp sites and this capacity shall not be exceeded by the operator at any time.
  ⟨.duty, "All licenses for family type camps granted under these provisions", .yes, .no, "state the maximum number of camp sites which may be occupied at anytimeat such camp sites and this capacity shall not be exceeded by the operator at any time", [], (.fact "state the maximum number of camp sites which may be occupied at anytimeat such camp sites and this capacity shall not be exceeded by the operator at any time"), .review, 52721⟩,
  -- The capacity of safari fields, if provided, shall be listed separately on the license.
  ⟨.duty, "The capacity of safari fields", (.fact "if provided"), .no, "be listed separately on the license", [], (.fact "be listed separately on the license"), .review, 52722⟩,
  -- The number of self-contained unit sites shall be listed separately on the license.
  ⟨.duty, "The number of self-contained unit sites", .yes, .no, "be listed separately on the license", [], (.fact "be listed separately on the license"), .review, 52723⟩,
  -- (3) An applicant for an original license under 105 CMR 440.00 for a family type camp shall file with the approving authority a plan showing the buildings, structures, fixtures, and facilities, including the proposed source of water supply and works for the disposal of sewage and waste water, which he plans to have upon said premises if and when the license may issue.
  ⟨.duty, "An applicant for an original license under 105 CMR 440.00 for a family type camp", (.both (.fact "upon said premises if") (.fact "when the license may issue")), .no, "file with the approving authority a plan showing the buildings, structures, fixtures, and facilities, including the proposed source of water supply and works for the disposal of sewage and waste water, which he plans to have", [], (.fact "file with the approving authority a plan showing the buildings, structures, fixtures, and facilities, including the proposed source of water supply and works for the disposal of sewage and waste water, which he plans to have"), .review, 52724⟩,
  -- The plans for the proposed source of water supply shall be submitted to the Massachusetts Department of Environmental Quality Engineering for approval.
  ⟨.duty, "The plans for the proposed source of water supply", .yes, .no, "be submitted to the Massachusetts Department of Environmental Quality Engineering for approval", [], (.fact "be submitted to the Massachusetts Department of Environmental Quality Engineering for approval"), .review, 52725⟩,
  -- Works for the disposal of waste water shall be in accordance with 310 CMR 15.000: Subsurface Disposal of Sanitary Sewage (Title V).
  ⟨.duty, "Works for the disposal of waste water", .yes, .no, "be in accordance with 310 CMR 15.000: Subsurface Disposal of Sanitary Sewage (Title V)", [], (.fact "be in accordance with 310 CMR 15.000: Subsurface Disposal of Sanitary Sewage (Title V)"), .review, 52726⟩,
  -- No license maybe issued without such approvals.
  ⟨.statement, "", .yes, .no, "No license maybe issued without such approvals.", [], (.fact "No license maybe issued without such approvals."), .nonoperative, 52727⟩,
  -- Work must commence within one year of the date of approval to be valid.
  ⟨.duty, "Work", .yes, .no, "commence within one year of the date of approval to be valid", [⟨"within one year",.le,1,1,"year"⟩], (.both (.fact "commence") (.quantity "elapsed | within one year of the date of approval to be valid" ⟨"within one year",.le,1,1,"year"⟩)), .review, 52728⟩,
  -- Extensions may be granted for good cause upon request.
  ⟨.permission, "Extensions", (.fact "upon request"), .no, "be granted for good cause", [], (.fact "be granted for good cause"), .review, 52729⟩
]
def art4014 : Article := ⟨4014,"105 CMR 440.21",art4014p0⟩

-- 105 CMR 440.22 https://www.mass.gov/regulations/105-CMR-44000-state-sanitary-code-chapter-vi-minimum-standards-for-developed-family-type-camp-grounds
def art4015p0 : Array Rule := #[
  -- (1) If an examination as provided for in 105 CMR 400.000: State Sanitary Code Chapter I: General Administrative Procedures, reveals that a family type camp does not comply with the provisions of 105 CMR 440.00, the board of health or the Department shall order the operator to comply with the violated provisions.
  ⟨.duty, "reveals", (.both (.fact "If an examination as provided for in 105 CMR 400.000: State Sanitary Code Chapter I: General Administrative Procedures") (.fact "that a family type camp does not comply with the provisions of 105 CMR 440.00, the board of health or the Department")), .no, "order the operator to comply with the violated provisions", [], (.fact "order the operator to comply with the violated provisions"), .review, 52730⟩,
  -- (2) Every order shall be in writing and shall be served on the operator or his authorized agent:
  ⟨.duty, "Every order", .yes, .no, "be in writing and shall be served on the operator or his authorized agent", [], (.both (.fact "be in writing") (.fact "be served on the operator or his authorized agent")), .review, 52731⟩,
  -- (a) personally, by any person authorized to serve civil process, or
  ⟨.statement, "", .yes, .no, "(a) personally, by any person authorized to serve civil process, or", [], (.fact "(a) personally, by any person authorized to serve civil process, or"), .nonoperative, 52732⟩,
  -- (b) by leaving a copy of the order at his last and usual place of abode, or
  ⟨.statement, "", .yes, .no, "(b) by leaving a copy of the order at his last and usual place of abode, or", [], (.fact "(b) by leaving a copy of the order at his last and usual place of abode, or"), .nonoperative, 52733⟩,
  -- (c) by sending him a copy of the order by registered or certified mail, return receipt requested, if he is within the United States, or
  ⟨.statement, "", .yes, .no, "(c) by sending him a copy of the order by registered or certified mail, return receipt requested, if he is within the United States, or", [], (.fact "(c) by sending him a copy of the order by registered or certified mail, return receipt requested, if he is within the United States, or"), .nonoperative, 52734⟩,
  -- (d) if his last and usual place of abode is unknown or outside the United States, by posting a copy of the order in a conspicuous place on or about the building or portion thereof affected.
  ⟨.statement, "", .yes, .no, "(d) if his last and usual place of abode is unknown or outside the United States, by posting a copy of the order in a conspicuous place on or about the building or portion thereof affected.", [], (.fact "(d) if his last and usual place of abode is unknown or outside the United States, by posting a copy of the order in a conspicuous place on or about the building or portion thereof affected."), .nonoperative, 52735⟩,
  -- (3) Subject to the emergency provisions of 105 CMR 400.000: State Sanitary Code Chapter I: General Provisions, any order issued under the provisions of 105 CMR 440.000, shall
  ⟨.duty, "any order issued under the provisions of 105 CMR 440.000", (.fact "Subject to the emergency provisions of 105 CMR 400.000: State Sanitary Code Chapter I: General Provisions"), .no, "(3) Subject to the emergency provisions of 105 CMR 400.000: State Sanitary Code Chapter I: General Provisions, any order issued under the provisions of 105 CMR 440.000, shall", [], (.fact "(3) Subject to the emergency provisions of 105 CMR 400.000: State Sanitary Code Chapter I: General Provisions, any order issued under the provisions of 105 CMR 440.000, shall"), .review, 52736⟩,
  -- (a) include a statement of the violation or defect, and may suggest action which, if taken, will affect compliance and
  ⟨.permission, "include a statement of the violation or defect, and", (.fact "if taken, will affect compliance and"), .no, "suggest action which", [], (.fact "suggest action which"), .review, 52737⟩,
  -- (b) allot a reasonable time for any action required, and
  ⟨.statement, "", .yes, .no, "(b) allot a reasonable time for any action required, and", [], (.fact "(b) allot a reasonable time for any action required, and"), .nonoperative, 52738⟩,
  -- (c) inform the person to whom it is directed of his right to a hearing, and of his responsibility to request the hearing, and to whom the request shall be made.
  ⟨.duty, "inform the person to whom it is directed of his right to a hearing, and of his responsibility to request the hearing, and to whom the request", .yes, .no, "be made", [], (.fact "be made"), .review, 52739⟩
]
def art4015 : Article := ⟨4015,"105 CMR 440.22",art4015p0⟩

-- 105 CMR 440.23 https://www.mass.gov/regulations/105-CMR-44000-state-sanitary-code-chapter-vi-minimum-standards-for-developed-family-type-camp-grounds
def art4016p0 : Array Rule := #[
  -- (1) The person or persons to whom any order has been directed may request a hearing before the approving authority by filing, within seven days after the day the order was served, in the office of the approving authority, a written request for a hearing on the matter.
  ⟨.permission, "The person or persons to whom any order has been directed", .yes, .no, "request a hearing before the approving authority by filing, within seven days after the day the order was served, in the office of the approving authority, a written request for a hearing on the matter", [⟨"within seven days",.le,7,1,"day"⟩], (.fact "request a hearing before the approving authority by filing, within seven days after the day the order was served, in the office of the approving authority, a written request for a hearing on the matter"), .draft, 52740⟩,
  -- Upon receipt of such request, the approving authority shall set a time and a place for such a hearing and shall inform the applicant thereof in writing.
  ⟨.duty, "the approving authority", (.fact "Upon receipt of such request"), .no, "set a time and a place for such a hearing and shall inform the applicant thereof in writing", [], (.both (.fact "set a time and a place for such a hearing") (.fact "inform the applicant thereof in writing")), .review, 52741⟩,
  -- The hearing shallbe commenced not later then ten days after the day on which the request was filed;
  ⟨.statement, "", .yes, .no, "The hearing shallbe commenced not later then ten days after the day on which the request was filed;", [], (.fact "The hearing shallbe commenced not later then ten days after the day on which the request was filed;"), .nonoperative, 52742⟩,
  -- provided, that upon applicationthe approving authority may postpone the date of the hearing for a reasonable time beyond such ten-day period for good and sufficient reason.
  ⟨.permission, "provided", (.both (.fact "upon applicationthe approving authority") (.fact "that")), .no, "postpone the date of the hearing for a reasonable time beyond such ten-day period for good and sufficient reason", [], (.fact "postpone the date of the hearing for a reasonable time beyond such ten-day period for good and sufficient reason"), .review, 52743⟩,
  -- (2) At the hearing the petitioner shall be given an opportunity to be heard to show why the order should be modified or withdrawn.
  ⟨.duty, "At the hearing the petitioner", .yes, .no, "be given an opportunity to be heard to show why the order should be modified or withdrawn", [], (.fact "be given an opportunity to be heard to show why the order should be modified or withdrawn"), .review, 52744⟩,
  -- Where appropriate, a consolidated hearing may be held.
  ⟨.permission, "a consolidated hearing", (.fact "Where appropriate"), .no, "be held", [], (.fact "be held"), .review, 52745⟩,
  -- (3) After the hearing, the approving authority shall sustain, modify, or withdraw the order, and may suspend or revoke the license, and shall inform the petitioner in writing of the decision.
  ⟨.duty, "the approving authority", (.fact "After the hearing"), .no, "sustain, modify, or withdraw the order, and may suspend or revoke the license, and shall inform the petitioner in writing of the decision", [], (.fact "sustain, modify, or withdraw the order, and may suspend or revoke the license, and shall inform the petitioner in writing of the decision"), .review, 52746⟩,
  -- If the approving authority sustains or modifies the order, it shall be carried out within the time period allotted in the original order or in the modifications.
  ⟨.duty, "it", (.fact "If the approving authority sustains or modifies the order"), .no, "be carried out within the time period allotted in the original order or in the modifications", [], (.fact "be carried out within the time period allotted in the original order or in the modifications"), .review, 52747⟩,
  -- (4) Every notice, order, and other record prepared by the approving authority in connection with the hearing shall be entered as a matter of public record in the office of the approving authority and the Board of Health.
  ⟨.duty, "Every notice, order, and other record prepared by the approving authority in connection with the hearing", .yes, .no, "be entered as a matter of public record in the office of the approving authority and the Board of Health", [], (.fact "be entered as a matter of public record in the office of the approving authority and the Board of Health"), .review, 52748⟩,
  -- (5) Any operator or other person aggrieved by the decision of the approving authority may seek relief therefrom in any court of competent jurisdiction, as provided by the laws of the Commonwealth.
  ⟨.permission, "Any operator or other person aggrieved by the decision of the approving authority", .yes, .no, "seek relief therefrom in any court of competent jurisdiction, as provided by the laws of the Commonwealth", [], (.fact "seek relief therefrom in any court of competent jurisdiction, as provided by the laws of the Commonwealth"), .draft, 52749⟩,
  -- (6) If a written petition for a hearing is not filed in the office of the approving authority within seven days after an order as provided in 105 CMR 440.23(1) has been issued, or if after a hearing the order has beensustained in any part, each day's failure to comply with the order as issued or modified shall constitute an additional offense.
  ⟨.construction, "or each day's failure to comply with the order as issued or modified", (.both (.fact "If a written petition for a hearing is not filed in the office of the approving authority within seven days after an order as provided in 105 CMR 440.23(1) has been issued") (.fact "if after a hearing the order has beensustained in any part")), .no, "constitute an additional offense", [⟨"within seven days",.le,7,1,"day"⟩], (.fact "constitute an additional offense"), .review, 52750⟩,
  -- (See 105 CMR 440.24(2)). (7) Any request for hearing before the Department shall be subject to 310 CMR 1.00: Rules for Adjudicatory Proceedings, except as modified or superseded herein.
  ⟨.status, "(See 105 CMR 440.24(2)). (7) Any request for hearing before the Department", (.fact "subject to 310 CMR 1.00: Rules for Adjudicatory Proceedings, except as modified or superseded herein"), .no, "shall be", [], (.fact "shall be"), .review, 52751⟩
]
def art4016 : Article := ⟨4016,"105 CMR 440.23",art4016p0⟩

-- 105 CMR 440.24 https://www.mass.gov/regulations/105-CMR-44000-state-sanitary-code-chapter-vi-minimum-standards-for-developed-family-type-camp-grounds
def art4017p0 : Array Rule := #[
  -- Pursuant to M.G.L. c. 111, § 127A, any operator who shall violate any provision of 105 CMR 440.00, or who shall fail to comply with any order issued pursuant thereto, shall, upon conviction, be fined not less than $10, no more than $500.
  ⟨.duty, "Pursuant to M.G.L. c. 111, § 127A, any operator", (.both (.fact "upon conviction, be fined not less than $10, no more than $500") (.fact "who")), .no, "violate any provision of 105 CMR 440.00, or who shall fail to comply with any order issued pursuant thereto, shall", [⟨"not less than $10",.ge,10,1,"dollar"⟩, ⟨"no more than $500",.le,500,1,"dollar"⟩], (.fact "violate any provision of 105 CMR 440.00, or who shall fail to comply with any order issued pursuant thereto, shall"), .review, 52752⟩,
  -- Each day's failure to comply with an order shall constitute a separate violation.
  ⟨.construction, "Each day's failure to comply with an order", .yes, .no, "constitute a separate violation", [], (.fact "constitute a separate violation"), .review, 52753⟩,
  -- (See 105 CMR 440.23(6)).
  ⟨.statement, "", .yes, .no, "(See 105 CMR 440.23(6)).", [], (.fact "(See 105 CMR 440.23(6))."), .nonoperative, 52754⟩
]
def art4017 : Article := ⟨4017,"105 CMR 440.24",art4017p0⟩

-- 105 CMR 440.25 https://www.mass.gov/regulations/105-CMR-44000-state-sanitary-code-chapter-vi-minimum-standards-for-developed-family-type-camp-grounds
def art4018p0 : Array Rule := #[
  -- The approving authority may vary the application of any provision of 105 CMR 440.00, with respect to any particular case when, in its opinion, the enforcement thereof would do manifest injustice, provided, that the decision of the approving authority shall not conflict with the spirit of these minimum standards.
  ⟨.permission, "The approving authority", (.fact "when, in its opinion, the enforcement thereof would do manifest injustice, provided, that the decision of the approving authority shall not conflict with the spirit of these minimum standards"), .no, "vary the application of any provision of 105 CMR 440.00, with respect to any particular case", [], (.fact "vary the application of any provision of 105 CMR 440.00, with respect to any particular case"), .review, 52755⟩,
  -- Any variance granted by the Board of Health shallbe inwriting.
  ⟨.statement, "", .yes, .no, "Any variance granted by the Board of Health shallbe inwriting.", [], (.fact "Any variance granted by the Board of Health shallbe inwriting."), .nonoperative, 52756⟩,
  -- Any denial of a variance shall also be in writing and shall contain a brief statement of the reasons for the denial.
  ⟨.duty, "Any denial of a variance", .yes, .no, "also be in writing and shall contain a brief statement of the reasons for the denial", [], (.both (.fact "also be in writing") (.fact "contain a brief statement of the reasons for the denial")), .review, 52757⟩,
  -- A copy of each variance shall be conspicuously posted for 30 days followingits issuance;
  ⟨.duty, "A copy of each variance", .yes, .no, "be conspicuously posted for 30 days followingits issuance", [], (.fact "be conspicuously posted for 30 days followingits issuance"), .review, 52758⟩,
  -- and shallbe available to the public at allreasonable hours in the office of the city or town clerk or the office ofthe Board ofHealth while it is in effect.
  ⟨.statement, "", .yes, .no, "and shallbe available to the public at allreasonable hours in the office of the city or town clerk or the office ofthe Board ofHealth while it is in effect.", [], (.fact "and shallbe available to the public at allreasonable hours in the office of the city or town clerk or the office ofthe Board ofHealth while it is in effect."), .nonoperative, 52759⟩,
  -- Notice of the grant of each variance shall be filed with the Department of Public Health, which shall approve, disapprove, or modify the variance within 30 days from receipt thereof.
  ⟨.duty, "Notice of the grant of each variance", .yes, .no, "be filed with the Department of Public Health, which shall approve, disapprove, or modify the variance within 30 days from receipt thereof", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "be filed with the Department of Public Health, which shall approve, disapprove, or modify the variance within 30 days from receipt thereof"), .review, 52760⟩,
  -- If the Department fails to comment within 30 days, its approval will be presumed.
  ⟨.procedure, "its approval", (.fact "If the Department fails to comment within 30 days"), .no, "be presumed", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "be presumed"), .review, 52761⟩,
  -- No work shall be done under any variance until the Department approved it or 30 days elapse without its comment, unless the Board of Health or the Department certifies in writing that an emergency exists.
  ⟨.ban, "work", .yes, (.fact "unless the Board of Health or the Department certifies in writing that an emergency exists"), "be done under any variance until the Department approved it or 30 days elapse without its comment", [], (.fact "be done under any variance until the Department approved it or 30 days elapse without its comment"), .review, 52762⟩
]
def art4018 : Article := ⟨4018,"105 CMR 440.25",art4018p0⟩

-- 105 CMR 440.26 https://www.mass.gov/regulations/105-CMR-44000-state-sanitary-code-chapter-vi-minimum-standards-for-developed-family-type-camp-grounds
def art4019p0 : Array Rule := #[
  -- Any variance or other modification authorized to be made by 105 CMR 440.000, may be subject to such qualification, revocation, suspension, or expiration as the approving authority expresses in its grant.
  ⟨.permission, "Any variance or other modification authorized to be made by 105 CMR 440.000", (.fact "subject to such qualification, revocation, suspension, or expiration as the approving authority expresses in its grant"), .no, "be", [], (.fact "be"), .review, 52763⟩,
  -- A variance or other modification authorized to be made by 105 CMR 440.000, may otherwise by revoked, modified, or suspended, in whole or in part, only after the holder thereof has been notified in writing and has been given an opportunity to be heard, in conformity with the requirements for an order and hearing, 105 CMR 440.22 and 440.23.
  ⟨.permission, "A variance or other modification authorized to be made by 105 CMR 440.000", .yes, .no, "otherwise by revoked, modified, or suspended, in whole or in part, only after the holder thereof has been notified in writing and has been given an opportunity to be heard, in conformity with the requirements for an order and hearing, 105 CMR 440.22 and 440.23", [], (.fact "otherwise by revoked, modified, or suspended, in whole or in part, only after the holder thereof has been notified in writing and has been given an opportunity to be heard, in conformity with the requirements for an order and hearing, 105 CMR 440.22 and 440.23"), .review, 52764⟩
]
def art4019 : Article := ⟨4019,"105 CMR 440.26",art4019p0⟩

-- 105 CMR 440.27 https://www.mass.gov/regulations/105-CMR-44000-state-sanitary-code-chapter-vi-minimum-standards-for-developed-family-type-camp-grounds
def art4020p0 : Array Rule := #[
  -- The operators of allfamilytype camp grounds licensed and in existence on the effective date of 105 CMR 440.00, shall be allowed a grace period of two years from said effective date to bring their facilities into compliance with any requirement not in effect on said effective date.
  ⟨.duty, "The operators of allfamilytype camp grounds licensed and in existence on the effective date of 105 CMR 440.00", .yes, .no, "be allowed a grace period of two years from said effective date to bring their facilities into compliance with any requirement not in effect on said effective date", [], (.fact "be allowed a grace period of two years from said effective date to bring their facilities into compliance with any requirement not in effect on said effective date"), .review, 52765⟩
]
def art4020 : Article := ⟨4020,"105 CMR 440.27",art4020p0⟩

-- 105 CMR 440.28 https://www.mass.gov/regulations/105-CMR-44000-state-sanitary-code-chapter-vi-minimum-standards-for-developed-family-type-camp-grounds
def art4021p0 : Array Rule := #[
  -- Each regulation of 105 CMR 440.000, shall be construed as separate to the end that if any regulation, sentence, clause or phrase thereof shall be held invalid for any reason, the remainder of 105 CMR 440.00 and all other regulations shall continue in full force.
  ⟨.construction, "Each regulation of 105 CMR 440.000", (.fact "if any regulation, sentence, clause or phrase thereof shall be held invalid for any reason, the remainder of 105 CMR 440.00 and all other regulations shall continue in full force"), .no, "shall be construed as separate to the end that", [], (.fact "shall be construed as separate to the end that"), .review, 52766⟩,
  -- REGULATORY AUTHORITY 105 CMR 440.00: M.G.L. c. 111, § 127A.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 105 CMR 440.00: M.G.L. c. 111, § 127A.", [], (.fact "REGULATORY AUTHORITY 105 CMR 440.00: M.G.L. c. 111, § 127A."), .nonoperative, 52767⟩
]
def art4021 : Article := ⟨4021,"105 CMR 440.28",art4021p0⟩

-- 105 CMR 445.001 https://www.mass.gov/regulations/105-CMR-44500-state-sanitary-code-chapter-vii-minimum-standards-for-bathing-beaches
def art4022p0 : Array Rule := #[
  -- The purpose of 105 CMR 445.000 is to protect the health, safety and well-being of the users of bathing beaches, to establish acceptable standards for the operation of bathing water and to establish a procedure for informing the public of any bathing water closures.
  ⟨.purpose, "The", .yes, .no, "105 CMR 445.000 is to protect the health, safety and well-being of the users of bathing beaches, to establish acceptable standards for the operation of bathing water and to establish a procedure for informing the public of any bathing water closures", [], (.fact "105 CMR 445.000 is to protect the health, safety and well-being of the users of bathing beaches, to establish acceptable standards for the operation of bathing water and to establish a procedure for informing the public of any bathing water closures"), .review, 52768⟩
]
def art4022 : Article := ⟨4022,"105 CMR 445.001",art4022p0⟩

-- 105 CMR 445.002 https://www.mass.gov/regulations/105-CMR-44500-state-sanitary-code-chapter-vii-minimum-standards-for-bathing-beaches
def art4023p0 : Array Rule := #[
  -- 105 CMR 445.000 is adopted under the authority of M.G.L. c. 111, §§ 3, 5S and 127A.
  ⟨.statement, "", .yes, .no, "105 CMR 445.000 is adopted under the authority of M.G.L. c. 111, §§ 3, 5S and 127A.", [], (.fact "105 CMR 445.000 is adopted under the authority of M.G.L. c. 111, §§ 3, 5S and 127A."), .nonoperative, 52769⟩
]
def art4023 : Article := ⟨4023,"105 CMR 445.002",art4023p0⟩

-- 105 CMR 445.003 https://www.mass.gov/regulations/105-CMR-44500-state-sanitary-code-chapter-vii-minimum-standards-for-bathing-beaches
def art4024p0 : Array Rule := #[
  -- 105 CMR 445.000 shall be known and may be cited as 105 CMR 445.000: Minimum Standards for Bathing Beaches (State Sanitary Code, Chapter VII).
  ⟨.construction, "105 CMR 445.000", .yes, .no, "be known and may be cited as 105 CMR 445.000: Minimum Standards for Bathing Beaches (State Sanitary Code, Chapter VII)", [], (.fact "be known and may be cited as 105 CMR 445.000: Minimum Standards for Bathing Beaches (State Sanitary Code, Chapter VII)"), .review, 52770⟩
]
def art4024 : Article := ⟨4024,"105 CMR 445.003",art4024p0⟩

-- 105 CMR 445.004 https://www.mass.gov/regulations/105-CMR-44500-state-sanitary-code-chapter-vii-minimum-standards-for-bathing-beaches
def art4025p0 : Array Rule := #[
  -- 105 CMR 445.000 shall apply to all public and semi-public bathing beaches.
  ⟨.construction, "105 CMR 445.000", .yes, .no, "apply to all public and semi-public bathing beaches", [], (.fact "apply to all public and semi-public bathing beaches"), .review, 52771⟩
]
def art4025 : Article := ⟨4025,"105 CMR 445.004",art4025p0⟩

-- 105 CMR 445.010 https://www.mass.gov/regulations/105-CMR-44500-state-sanitary-code-chapter-vii-minimum-standards-for-bathing-beaches
def art4026p0 : Array Rule := #[
  -- The words, terms or phrases listed in 105 CMR 445.010, for the purpose of 105 CMR 445.000, shall be defined and interpreted as follows: Bathing Beach means the land where access to the bathing water is provided.
  ⟨.duty, "The words, terms or phrases listed in 105 CMR 445.010, for the purpose of 105 CMR 445.000", (.fact "where access to the bathing water is provided"), .no, "be defined and interpreted as follows: Bathing Beach means the land", [], (.fact "be defined and interpreted as follows: Bathing Beach means the land"), .review, 52772⟩,
  -- It shall not mean a swimming pool as defined in 105 CMR 435.000: Minimum Standards for Swimming Pools (MA REG. #1262, Dated 6-6-14) (State Sanitary Code, Chapter V).
  ⟨.construction, "It", .yes, .no, "mean a swimming pool as defined in 105 CMR 435.000: Minimum Standards for Swimming Pools (MA REG. #1262, Dated 6-6-14) (State Sanitary Code, Chapter V)", [], (.fact "mean a swimming pool as defined in 105 CMR 435.000: Minimum Standards for Swimming Pools (MA REG. #1262, Dated 6-6-14) (State Sanitary Code, Chapter V)"), .review, 52773⟩,
  -- Bathing Water means fresh or salt water adjacent to any public bathing beach or semi-public bathing beach at the location where it is used for bathing and swimming purposes.
  ⟨.definition, "Bathing Water", (.fact "where it is used for bathing and swimming purposes"), .no, "fresh or salt water adjacent to any public bathing beach or semi-public bathing beach at the location", [], (.fact "fresh or salt water adjacent to any public bathing beach or semi-public bathing beach at the location"), .review, 52774⟩,
  -- Board of Health means the appropriate and legally designated health authority of the city, town, or other legally constituted governmental unit within the Commonwealth having the usual powers and duties of the board of health of a city or town, or its authorized agent or representative.
  ⟨.definition, "Board of Health", .yes, .no, "the appropriate and legally designated health authority of the city, town, or other legally constituted governmental unit within the Commonwealth having the usual powers and duties of the board of health of a city or town, or its authorized agent or representative", [], (.fact "the appropriate and legally designated health authority of the city, town, or other legally constituted governmental unit within the Commonwealth having the usual powers and duties of the board of health of a city or town, or its authorized agent or representative"), .review, 52775⟩,
  -- Department means the Department of Public Health.
  ⟨.definition, "Department", .yes, .no, "the Department of Public Health", [], (.fact "the Department of Public Health"), .draft, 52776⟩,
  -- Operator means any person who (1) alone or jointly or severally with others has legal title to a bathing beach, whether or not that person has legal title or control of the bathing water;
  ⟨.definition, "Operator", .yes, .no, "any person who (1) alone or jointly or severally with others has legal title to a bathing beach, whether or not that person has legal title or control of the bathing water", [], (.fact "any person who (1) alone or jointly or severally with others has legal title to a bathing beach, whether or not that person has legal title or control of the bathing water"), .review, 52777⟩,
  -- or (2) has care, charge or control of such bathing beach as agent or lessee of the owner or an independent contractor.
  ⟨.statement, "", .yes, .no, "or (2) has care, charge or control of such bathing beach as agent or lessee of the owner or an independent contractor.", [], (.fact "or (2) has care, charge or control of such bathing beach as agent or lessee of the owner or an independent contractor."), .nonoperative, 52778⟩,
  -- Person means any individual or any partnership, corporation, firm, association or group, or the Commonwealth, or any of its agencies, authorities or departments or any political subdivisions of the Commonwealth, including municipalities or other legal entity.
  ⟨.definition, "Person", .yes, .no, "any individual or any partnership, corporation, firm, association or group, or the Commonwealth, or any of its agencies, authorities or departments or any political subdivisions of the Commonwealth, including municipalities or other legal entity", [], (.fact "any individual or any partnership, corporation, firm, association or group, or the Commonwealth, or any of its agencies, authorities or departments or any political subdivisions of the Commonwealth, including municipalities or other legal entity"), .review, 52779⟩,
  -- Public Bathing Beach means any bathing beach open to the general public, whether or not any entry fee is charged, that permits access to bathing waters.
  ⟨.definition, "Public Bathing Beach", .yes, .no, "any bathing beach open to the general public, whether or not any entry fee is charged, that permits access to bathing waters", [], (.fact "any bathing beach open to the general public, whether or not any entry fee is charged, that permits access to bathing waters"), .review, 52780⟩,
  -- Semi-public Bathing Beach means any bathing beach that has common access and/or common use by a group or organization, which includes:
  ⟨.definition, "Semi-public Bathing Beach", .yes, .no, "any bathing beach that has common access and/or common use by a group or organization, which includes", [], (.fact "any bathing beach that has common access and/or common use by a group or organization, which includes"), .review, 52781⟩,
  -- (1) any bathing beach used in connection with a hotel, motel, a manufactured home park, campground, apartment house, condominium, country club, youth club, school, camp or other similar establishment where the primary purpose of the establishment is not the operation of the bathing beach, and where admission to the use of the bathing beach is included in the fee or consideration paid or given for the primary use of the premises;
  ⟨.purpose, "any bathing beach used in connection with a hotel, motel, a manufactured home park, campground, apartment house, condominium, country club, youth club, school, camp or other similar establishment", (.both (.fact "where the primary") (.fact "where admission to the use of the bathing beach is included in the fee or consideration paid or given for the primary use of the premises")), .no, "the establishment is not the operation of the bathing beach, and", [], (.fact "the establishment is not the operation of the bathing beach, and"), .review, 52782⟩,
  -- or (2) any bathing beach used in connection with a neighborhood or residential association;
  ⟨.statement, "", .yes, .no, "or (2) any bathing beach used in connection with a neighborhood or residential association;", [], (.fact "or (2) any bathing beach used in connection with a neighborhood or residential association;"), .nonoperative, 52783⟩,
  -- or (3) any bathing beach operated solely for the use of members and guests of an organization that maintains such a bathing beach.
  ⟨.statement, "", .yes, .no, "or (3) any bathing beach operated solely for the use of members and guests of an organization that maintains such a bathing beach.", [], (.fact "or (3) any bathing beach operated solely for the use of members and guests of an organization that maintains such a bathing beach."), .nonoperative, 52784⟩,
  -- Private Bathing Beach means any bathing beach not considered to be a public or semi-public bathing beach.
  ⟨.definition, "Private Bathing Beach", .yes, .no, "any bathing beach not considered to be a public or semi-public bathing beach", [], (.fact "any bathing beach not considered to be a public or semi-public bathing beach"), .review, 52785⟩,
  -- Sanitary Survey means a written report, conducted by a Massachusetts Registered Sanitary Engineer, Certified Health Officer or Registered Sanitarian, documenting an examination of the bathing water and contiguous land masses for the purpose of identifying actual or potential sources of microbiological or chemical contamination.
  ⟨.definition, "Sanitary Survey", .yes, .no, "a written report, conducted by a Massachusetts Registered Sanitary Engineer, Certified Health Officer or Registered Sanitarian, documenting an examination of the bathing water and contiguous land masses for the purpose of identifying actual or potential sources of microbiological or chemical contamination", [], (.fact "a written report, conducted by a Massachusetts Registered Sanitary Engineer, Certified Health Officer or Registered Sanitarian, documenting an examination of the bathing water and contiguous land masses for the purpose of identifying actual or potential sources of microbiological or chemical contamination"), .review, 52786⟩,
  -- The sanitary survey shall also include a description of the water circulation associated with the bathing area, the impact of bather load on the bathing beach area and any natural or artificial physical hazards.
  ⟨.duty, "The sanitary survey", .yes, .no, "also include a description of the water circulation associated with the bathing area, the impact of bather load on the bathing beach area and any natural or artificial physical hazards", [], (.fact "also include a description of the water circulation associated with the bathing area, the impact of bather load on the bathing beach area and any natural or artificial physical hazards"), .review, 52787⟩
]
def art4026 : Article := ⟨4026,"105 CMR 445.010",art4026p0⟩

-- 105 CMR 445.020 https://www.mass.gov/regulations/105-CMR-44500-state-sanitary-code-chapter-vii-minimum-standards-for-bathing-beaches
def art4027p0 : Array Rule := #[
  -- No operator shall allow bathing or swimming in bathing water whenever in the opinion of the Board of Health or the Department the bathing water is or may be hazardous or unsafe for bathing or swimming.
  ⟨.ban, "operator", (.fact "whenever in the opinion of the Board of Health or the Department the bathing water is or may be hazardous or unsafe for bathing or swimming"), .no, "allow bathing or swimming in bathing water", [], (.fact "allow bathing or swimming in bathing water"), .review, 52788⟩,
  -- Bathing and swimming at public and semi-public beaches shall be limited to water areas that meet the requirements of 105 CMR 445.030.
  ⟨.duty, "Bathing and swimming at public and semi-public beaches", .yes, .no, "be limited to water areas that meet the requirements of 105 CMR 445.030", [], (.fact "be limited to water areas that meet the requirements of 105 CMR 445.030"), .review, 52789⟩,
  -- Any operator of a public or semi-public bathing beach shall comply with the requirements of 105 CMR 445.000.
  ⟨.duty, "Any operator of a public or semi-public bathing beach", .yes, .no, "comply with the requirements of 105 CMR 445.000", [], (.fact "comply with the requirements of 105 CMR 445.000"), .review, 52790⟩,
  -- (A) No bathing beach shall be operated without a permanent sign posted at the entrance to each parking lot and/or each entrance to the beach.
  ⟨.ban, "bathing beach", .yes, .no, "be operated without a permanent sign posted at the entrance to each parking lot and/or each entrance to the beach", [], (.fact "be operated without a permanent sign posted at the entrance to each parking lot and/or each entrance to the beach"), .review, 52791⟩,
  -- At minimum, the sign must state the dates of operation, the name and telephone number for the beach operator, permit number, and note that the beach is not monitored for bacteria outside of the specified date range.
  ⟨.duty, "At minimum, the sign", .yes, .no, "state the dates of operation, the name and telephone number for the beach operator, permit number, and note that the beach is not monitored for bacteria outside of the specified date range", [], (.fact "state the dates of operation, the name and telephone number for the beach operator, permit number, and note that the beach is not monitored for bacteria outside of the specified date range"), .review, 52792⟩,
  -- (B) The bathing beach operator is responsible for providing and maintaining the sign required in 105 CMR 445.020(A).
  ⟨.statement, "", .yes, .no, "(B) The bathing beach operator is responsible for providing and maintaining the sign required in 105 CMR 445.020(A).", [], (.fact "(B) The bathing beach operator is responsible for providing and maintaining the sign required in 105 CMR 445.020(A)."), .nonoperative, 52793⟩
]
def art4027 : Article := ⟨4027,"105 CMR 445.020",art4027p0⟩

-- 105 CMR 445.030 https://www.mass.gov/regulations/105-CMR-44500-state-sanitary-code-chapter-vii-minimum-standards-for-bathing-beaches
def art4028p0 : Array Rule := #[
  -- Bathing or swimming shall not be permitted in any bathing water where the quality of the water does not meet the standards established in 105 CMR 445.030(A), 445.030(B), or 445.030(C), and no bathing or swimming shall be allowed when the bathing water is determined by the Board of Health or the Department to be unfit or so subject to contamination as to constitute a menace to health.
  ⟨.ban, "Bathing or swimming", (.fact "where the quality of the water does not meet the standards established in 105 CMR 445.030(A), 445.030(B), or 445.030(C), and no bathing or swimming shall be allowed when the bathing water is determined by the Board of Health or the Department to be unfit or so subject to contamination as to constitute a menace to health"), .no, "be permitted in any bathing water", [], (.fact "be permitted in any bathing water"), .review, 52794⟩,
  -- Bathing or swimming shall not be permitted in bathing waters when:
  ⟨.ban, "Bathing or swimming", (.fact "when"), .no, "be permitted in bathing waters", [], (.fact "be permitted in bathing waters"), .review, 52795⟩,
  -- (A) Physical Quality. (1) Sludge deposits, solid refuse, floating waste solids, oils, grease or scum are present;
  ⟨.statement, "", .yes, .no, "(A) Physical Quality. (1) Sludge deposits, solid refuse, floating waste solids, oils, grease or scum are present;", [], (.fact "(A) Physical Quality. (1) Sludge deposits, solid refuse, floating waste solids, oils, grease or scum are present;"), .nonoperative, 52796⟩,
  -- or (2) There are safety hazards including, but not limited to, fast currents, sharp drop-offs or an unstable bottom in the wading area(s), or lack of water clarity.
  ⟨.statement, "", .yes, .no, "or (2) There are safety hazards including, but not limited to, fast currents, sharp drop-offs or an unstable bottom in the wading area(s), or lack of water clarity.", [], (.fact "or (2) There are safety hazards including, but not limited to, fast currents, sharp drop-offs or an unstable bottom in the wading area(s), or lack of water clarity."), .nonoperative, 52797⟩,
  -- (B) Bacteriological Quality. (1) The results of a sanitary survey or other information indicates that sewage or other hazardous substances may be discharged into the bathing water to a degree considered by the Board of Health or the Department to be of public health significance;
  ⟨.permission, "Bacteriological Quality. (1) The results of a sanitary survey or other information indicates", (.fact "that sewage or other hazardous substances"), .no, "be discharged into the bathing water to a degree considered by the Board of Health or the Department to be of public health significance", [], (.fact "be discharged into the bathing water to a degree considered by the Board of Health or the Department to be of public health significance"), .review, 52798⟩,
  -- or (2) Epidemiological evidence discloses the prevalence of an infectious disease or other health condition which is considered to be related to the use of the bathing water and is considered by the Board of Health or the Department to be of public health significance;
  ⟨.statement, "", .yes, .no, "or (2) Epidemiological evidence discloses the prevalence of an infectious disease or other health condition which is considered to be related to the use of the bathing water and is considered by the Board of Health or the Department to be of public health significance;", [], (.fact "or (2) Epidemiological evidence discloses the prevalence of an infectious disease or other health condition which is considered to be related to the use of the bathing water and is considered by the Board of Health or the Department to be of public health significance;"), .nonoperative, 52799⟩,
  -- or (3) The bacteriological quality of the bathing water is unacceptable based on the standards specified in 105 CMR 445.031 and the following criteria:
  ⟨.statement, "", .yes, .no, "or (3) The bacteriological quality of the bathing water is unacceptable based on the standards specified in 105 CMR 445.031 and the following criteria:", [], (.fact "or (3) The bacteriological quality of the bathing water is unacceptable based on the standards specified in 105 CMR 445.031 and the following criteria:"), .nonoperative, 52800⟩,
  -- (a) two samples of bathing water, collected on two consecutive days, that both exceed the single sample water quality standard, or one sample of bathing water that exceeds the single sample water quality standard when an additional sample is not collected on the following day;
  ⟨.statement, "", .yes, .no, "(a) two samples of bathing water, collected on two consecutive days, that both exceed the single sample water quality standard, or one sample of bathing water that exceeds the single sample water quality standard when an additional sample is not collected on the following day;", [], (.fact "(a) two samples of bathing water, collected on two consecutive days, that both exceed the single sample water quality standard, or one sample of bathing water that exceeds the single sample water quality standard when an additional sample is not collected on the following day;"), .nonoperative, 52801⟩,
  -- or (b) one sample of bathing water that exceeds the single sample standard at beaches where, in two or more of the last four full beach seasons, samples collected on two consecutive days both exceeded the single sample water quality standard;
  ⟨.statement, "", .yes, .no, "or (b) one sample of bathing water that exceeds the single sample standard at beaches where, in two or more of the last four full beach seasons, samples collected on two consecutive days both exceeded the single sample water quality standard;", [], (.fact "or (b) one sample of bathing water that exceeds the single sample standard at beaches where, in two or more of the last four full beach seasons, samples collected on two consecutive days both exceeded the single sample water quality standard;"), .nonoperative, 52802⟩,
  -- or (c) any bathing water sample that exceeds the geomean water quality standard.
  ⟨.statement, "", .yes, .no, "or (c) any bathing water sample that exceeds the geomean water quality standard.", [], (.fact "or (c) any bathing water sample that exceeds the geomean water quality standard."), .nonoperative, 52803⟩,
  -- (C) Oil, Hazardous Materials, or Heavy Metals.
  ⟨.statement, "", .yes, .no, "(C) Oil, Hazardous Materials, or Heavy Metals.", [], (.fact "(C) Oil, Hazardous Materials, or Heavy Metals."), .nonoperative, 52804⟩,
  -- Oil, hazardous materials, or heavy metals are present in excess of surface water quality standards or guidelines established by the United States Environmental Protection Agency or the Massachusetts Department of Environmental Protection.
  ⟨.statement, "", .yes, .no, "Oil, hazardous materials, or heavy metals are present in excess of surface water quality standards or guidelines established by the United States Environmental Protection Agency or the Massachusetts Department of Environmental Protection.", [], (.fact "Oil, hazardous materials, or heavy metals are present in excess of surface water quality standards or guidelines established by the United States Environmental Protection Agency or the Massachusetts Department of Environmental Protection."), .nonoperative, 52805⟩
]
def art4028 : Article := ⟨4028,"105 CMR 445.030",art4028p0⟩

-- 105 CMR 445.031 https://www.mass.gov/regulations/105-CMR-44500-state-sanitary-code-chapter-vii-minimum-standards-for-bathing-beaches
def art4029p0 : Array Rule := #[
  -- (A) For marine water, the indicator organism shall be Enterococci.
  ⟨.duty, "For marine water, the indicator organism", .yes, .no, "be Enterococci", [], (.fact "be Enterococci"), .review, 52806⟩,
  -- No single Enterococci sample shall exceed 104 colonies per 100 ml. and the geometric mean of the most recent five Enterococci levels within the same bathing season shall not exceed 35 colonies per 100 ml.
  ⟨.ban, "single Enterococci sample", .yes, .no, "exceed 104 colonies per 100 ml. and the geometric mean of the most recent five Enterococci levels within the same bathing season shall not exceed 35 colonies per 100 ml", [], (.fact "exceed 104 colonies per 100 ml. and the geometric mean of the most recent five Enterococci levels within the same bathing season shall not exceed 35 colonies per 100 ml"), .review, 52807⟩,
  -- (B) For fresh water, the indicator organisms shall be E.
  ⟨.duty, "For fresh water, the indicator organisms", .yes, .no, "be E", [], (.fact "be E"), .review, 52808⟩,
  -- Coli or Enterococci. (1) No single E.
  ⟨.statement, "", .yes, .no, "Coli or Enterococci. (1) No single E.", [], (.fact "Coli or Enterococci. (1) No single E."), .nonoperative, 52809⟩,
  -- Coli sample shall exceed 235 colonies per 100 ml. and the geometric mean of the most recent five E.
  ⟨.duty, "Coli sample", .yes, .no, "exceed 235 colonies per 100 ml. and the geometric mean of the most recent five E", [], (.fact "exceed 235 colonies per 100 ml. and the geometric mean of the most recent five E"), .review, 52810⟩,
  -- Coli samples within the same bathing season shall not exceed 126 colonies per 100 ml;
  ⟨.ban, "Coli samples within the same bathing season", .yes, .no, "exceed 126 colonies per 100 ml", [], (.fact "exceed 126 colonies per 100 ml"), .review, 52811⟩,
  -- or (2) No single Enterococci sample shall exceed 61 colonies per 100 ml. and the geometric mean of the most recent five Enterococci samples within the same bathing season shall not exceed 33 colonies per 100 ml.
  ⟨.duty, "or (2) No single Enterococci sample", .yes, .no, "exceed 61 colonies per 100 ml. and the geometric mean of the most recent five Enterococci samples within the same bathing season shall not exceed 33 colonies per 100 ml", [], (.fact "exceed 61 colonies per 100 ml. and the geometric mean of the most recent five Enterococci samples within the same bathing season shall not exceed 33 colonies per 100 ml"), .review, 52812⟩
]
def art4029 : Article := ⟨4029,"105 CMR 445.031",art4029p0⟩

-- 105 CMR 445.032 https://www.mass.gov/regulations/105-CMR-44500-state-sanitary-code-chapter-vii-minimum-standards-for-bathing-beaches
def art4030p0 : Array Rule := #[
  -- (A) Location. (1) The Board of Health, for public and semi-public bathing beaches that are not operated by the Commonwealth, shall approve sampling locations at each bathing beach in its jurisdiction.
  ⟨.duty, "Location. (1) The Board of Health, for public and semi-public bathing beaches", (.fact "that are not operated by the Commonwealth"), .no, "approve sampling locations at each bathing beach in its jurisdiction", [], (.fact "approve sampling locations at each bathing beach in its jurisdiction"), .review, 52813⟩,
  -- (2) The Department, for bathing beaches that are operated by the Commonwealth, shall approve sampling locations at each bathing beach in its jurisdiction.
  ⟨.duty, "The Department, for bathing beaches", (.fact "that are operated by the Commonwealth"), .no, "approve sampling locations at each bathing beach in its jurisdiction", [], (.fact "approve sampling locations at each bathing beach in its jurisdiction"), .review, 52814⟩,
  -- (3) Samples of bathing water shall be taken at locations within areas of greatest bather load.
  ⟨.duty, "Samples of bathing water", .yes, .no, "be taken at locations within areas of greatest bather load", [], (.fact "be taken at locations within areas of greatest bather load"), .review, 52815⟩,
  -- (4) Additional samples shall also be obtained at any critical location subject to contamination from business developments, dwellings, streams, sewer outfall pipes or other sources.
  ⟨.duty, "Additional samples", (.fact "subject to contamination from business developments, dwellings, streams, sewer outfall pipes or other sources"), .no, "also be obtained at any critical location", [], (.fact "also be obtained at any critical location"), .review, 52816⟩,
  -- (5) At locations where there are multiple beach operators within 500 meters of shoreline, the beach operators may designate a single sampling location, known as a surrogate sampling point, which will provide sufficient protection to public health as approved by the local Board of Health.
  ⟨.permission, "At locations the beach operators", (.fact "where there are multiple beach operators within 500 meters of shoreline"), .no, "designate a single sampling location, known as a surrogate sampling point, which will provide sufficient protection to public health as approved by the local Board of Health", [], (.fact "designate a single sampling location, known as a surrogate sampling point, which will provide sufficient protection to public health as approved by the local Board of Health"), .review, 52817⟩,
  -- These locations must meet the following criteria:
  ⟨.duty, "These locations", .yes, .no, "meet the following criteria", [], (.fact "meet the following criteria"), .review, 52818⟩,
  -- (a) Bathing beaches must not be physically separated from the surrogate sampling point by natural or man-made formations.
  ⟨.ban, "Bathing beaches", .yes, .no, "be physically separated from the surrogate sampling point by natural or man-made formations", [], (.fact "be physically separated from the surrogate sampling point by natural or man-made formations"), .review, 52819⟩,
  -- These may include: 1. embayments or peninsulas;
  ⟨.permission, "These", .yes, .no, "include: 1. embayments or peninsulas", [], (.fact "include: 1. embayments or peninsulas"), .review, 52820⟩,
  -- 2. streams, rivers, or creeks; 3. jetties or other bounding structures;
  ⟨.statement, "", .yes, .no, "2. streams, rivers, or creeks; 3. jetties or other bounding structures;", [], (.fact "2. streams, rivers, or creeks; 3. jetties or other bounding structures;"), .nonoperative, 52821⟩,
  -- 4. stormwater or combined-sewer overflow outfalls.
  ⟨.statement, "", .yes, .no, "4. stormwater or combined-sewer overflow outfalls.", [], (.fact "4. stormwater or combined-sewer overflow outfalls."), .nonoperative, 52822⟩,
  -- (b) At any time the results of a bacterial test exceed the levels in 105 CMR 445.030, all beach operators using a surrogate sampling point must comply with 445.040.
  ⟨.duty, "At any time the results of a bacterial test exceed the levels in 105 CMR 445.030, all beach operators using a surrogate sampling point", .yes, .no, "comply with 445.040", [], (.fact "comply with 445.040"), .review, 52823⟩,
  -- (c) Each beach operator utilizing a surrogate sampling point will be equally responsible for the costs of testing, monitoring and analysis.
  ⟨.procedure, "Each beach operator utilizing a surrogate sampling point", .yes, .no, "be equally responsible for the costs of testing, monitoring and analysis", [], (.fact "be equally responsible for the costs of testing, monitoring and analysis"), .review, 52824⟩,
  -- (d) 30 days prior to the beginning of the beach season, the local Board of Health must notify the Department of the beach operators utilizing a surrogate sampling point, their location, and the location of the surrogate sampling point.
  ⟨.duty, "30 days prior to the beginning of the beach season, the local Board of Health", .yes, .no, "notify the Department of the beach operators utilizing a surrogate sampling point, their location, and the location of the surrogate sampling point", [], (.fact "notify the Department of the beach operators utilizing a surrogate sampling point, their location, and the location of the surrogate sampling point"), .review, 52825⟩,
  -- (e) The local Board of Health or the Department may require any or all of the beach operators to discontinue the use of surrogate sampling points at any time the bathing waters are found to be unfit, subject to contamination as to constitute a menace to public health, or do not provide sufficient protection to protect public health.
  ⟨.permission, "The local Board of Health or the Department", (.fact "subject to contamination as to constitute a menace to public health, or do not provide sufficient protection to protect public health"), .no, "require any or all of the beach operators to discontinue the use of surrogate sampling points at any time the bathing waters are found to be unfit", [], (.fact "require any or all of the beach operators to discontinue the use of surrogate sampling points at any time the bathing waters are found to be unfit"), .review, 52826⟩,
  -- (B) Sample Collection. Samples shall be obtained in accordance with the procedures recommended by the most recent edition of the Standard Methods for the Examination of Water and Waste Water of the American Public Health Association or as approved by the United States Environmental Protection Agency.
  ⟨.duty, "Sample Collection. Samples", .yes, .no, "be obtained in accordance with the procedures recommended by the most recent edition of the Standard Methods for the Examination of Water and Waste Water of the American Public Health Association or as approved by the United States Environmental Protection Agency", [], (.fact "be obtained in accordance with the procedures recommended by the most recent edition of the Standard Methods for the Examination of Water and Waste Water of the American Public Health Association or as approved by the United States Environmental Protection Agency"), .review, 52827⟩,
  -- (C) Frequency. (1) The Board of Health, its agent, or any other authorized person shall collect the bacteriologic samples:
  ⟨.duty, "Frequency. (1) The Board of Health, its agent, or any other authorized person", .yes, .no, "collect the bacteriologic samples", [], (.fact "collect the bacteriologic samples"), .review, 52828⟩,
  -- (a) Within the five days immediately preceding the opening of the bathing season;
  ⟨.statement, "", .yes, .no, "(a) Within the five days immediately preceding the opening of the bathing season;", [], (.fact "(a) Within the five days immediately preceding the opening of the bathing season;"), .nonoperative, 52829⟩,
  -- and (b) At least weekly during the bathing season at a time and day approved by the Board of Health or the Department;
  ⟨.statement, "", .yes, .no, "and (b) At least weekly during the bathing season at a time and day approved by the Board of Health or the Department;", [], (.fact "and (b) At least weekly during the bathing season at a time and day approved by the Board of Health or the Department;"), .nonoperative, 52830⟩,
  -- and (c) Prior to reopening a beach after closure due to the presence or suspected presence of any of the conditions specified in 105 CMR 445.030(B)
  ⟨.statement, "", .yes, .no, "and (c) Prior to reopening a beach after closure due to the presence or suspected presence of any of the conditions specified in 105 CMR 445.030(B)", [], (.fact "and (c) Prior to reopening a beach after closure due to the presence or suspected presence of any of the conditions specified in 105 CMR 445.030(B)"), .nonoperative, 52831⟩,
  -- (2) Testing for oil, hazardous materials, or heavy metals shall only be required if the operator, the Board of Health, or the Department has information indicating possible contamination of the bathing beach or bathing waters from oil, hazardous materials or heavy metals.
  ⟨.duty, "Testing for oil, hazardous materials, or heavy metals", (.fact "if the operator, the Board of Health, or the Department has information indicating possible contamination of the bathing beach or bathing waters from oil, hazardous materials or heavy metals"), .no, "only be required", [], (.fact "only be required"), .review, 52832⟩,
  -- (D) Field Data. Physical conditions noted at the time of sampling shall be recorded on a form provided by the Department.
  ⟨.duty, "Field Data. Physical conditions noted at the time of sampling", .yes, .no, "be recorded on a form provided by the Department", [], (.fact "be recorded on a form provided by the Department"), .review, 52833⟩,
  -- (E) Personnel. Samples shall be taken by the Board of Health, the Department, their duly authorized representatives or other qualified persons as determined bythe Board of Health or the Department.
  ⟨.duty, "Personnel. Samples", .yes, .no, "be taken by the Board of Health, the Department, their duly authorized representatives or other qualified persons as determined bythe Board of Health or the Department", [], (.fact "be taken by the Board of Health, the Department, their duly authorized representatives or other qualified persons as determined bythe Board of Health or the Department"), .review, 52834⟩
]
def art4030 : Article := ⟨4030,"105 CMR 445.032",art4030p0⟩

-- 105 CMR 445.033 https://www.mass.gov/regulations/105-CMR-44500-state-sanitary-code-chapter-vii-minimum-standards-for-bathing-beaches
def art4031p0 : Array Rule := #[
  -- (A) Laboratory Analysis. Laboratory analysis of bathing water as required by 105 CMR 445.000 shall be conducted in accordance with the most recent edition of the Standard Methods for Examination of Water and Waste Water of the American Public Health Association or as approved by the United States Environmental Protection Agency.
  ⟨.duty, "Laboratory Analysis. Laboratory analysis of bathing water as required by 105 CMR 445.000", .yes, .no, "be conducted in accordance with the most recent edition of the Standard Methods for Examination of Water and Waste Water of the American Public Health Association or as approved by the United States Environmental Protection Agency", [], (.fact "be conducted in accordance with the most recent edition of the Standard Methods for Examination of Water and Waste Water of the American Public Health Association or as approved by the United States Environmental Protection Agency"), .review, 52835⟩,
  -- (B) Reporting. (1) Routine Reporting by Operators.
  ⟨.statement, "", .yes, .no, "(B) Reporting. (1) Routine Reporting by Operators.", [], (.fact "(B) Reporting. (1) Routine Reporting by Operators."), .nonoperative, 52836⟩,
  -- Any operator or authorized agent of a public bathing beach, except public bathing beaches operated by the Commonwealth, and any operator or authorized agent of a semi-public bathing beach shall report the certified results of all testing, monitoring and analysis of bathing water to the Board of Health within five days of receipt of the results from the laboratory.
  ⟨.duty, "Any operator or authorized agent of a public bathing beach, and any operator or authorized agent of a semi-public bathing beach", .yes, (.fact "except public bathing beaches operated by the Commonwealth"), "report the certified results of all testing, monitoring and analysis of bathing water to the Board of Health within five days of receipt of the results from the laboratory", [⟨"within five days",.le,5,1,"day"⟩], (.fact "report the certified results of all testing, monitoring and analysis of bathing water to the Board of Health within five days of receipt of the results from the laboratory"), .review, 52837⟩,
  -- (2) Reporting by Operators of Levels Exceeding the Established Standards.
  ⟨.statement, "", .yes, .no, "(2) Reporting by Operators of Levels Exceeding the Established Standards.", [], (.fact "(2) Reporting by Operators of Levels Exceeding the Established Standards."), .nonoperative, 52838⟩,
  -- Any operator or authorized agent of a public or semi-public bathing beach shall immediately, and in no event later than 12 hours of the results being validated, report to the Board of Health the results of all testing, monitoring and analysis of bathing water found to exceed the standards established in 105 CMR 445.030.
  ⟨.duty, "Any operator or authorized agent of a public or semi-public bathing beach", .yes, .no, "immediately, and in no event later than 12 hours of the results being validated, report to the Board of Health the results of all testing, monitoring and analysis of bathing water found to exceed the standards established in 105 CMR 445.030", [], (.fact "immediately, and in no event later than 12 hours of the results being validated, report to the Board of Health the results of all testing, monitoring and analysis of bathing water found to exceed the standards established in 105 CMR 445.030"), .review, 52839⟩,
  -- (3) Reporting by the Board of Health.
  ⟨.statement, "", .yes, .no, "(3) Reporting by the Board of Health.", [], (.fact "(3) Reporting by the Board of Health."), .nonoperative, 52840⟩,
  -- The Board of Health or its authorized agent shall report the results of all testing, monitoring and analysis of bathing water to the Department no later than October 31st of each year.
  ⟨.duty, "The Board of Health or its authorized agent", .yes, .no, "report the results of all testing, monitoring and analysis of bathing water to the Department no later than October 31st of each year", [], (.fact "report the results of all testing, monitoring and analysis of bathing water to the Department no later than October 31st of each year"), .review, 52841⟩
]
def art4031 : Article := ⟨4031,"105 CMR 445.033",art4031p0⟩

-- 105 CMR 445.034 https://www.mass.gov/regulations/105-CMR-44500-state-sanitary-code-chapter-vii-minimum-standards-for-bathing-beaches
def art4032p0 : Array Rule := #[
  -- State agencies that own or operate a bathing beach shall conduct or cause to be conducted all testing, monitoring, and analysis of bathing water at such bathing beach in accordance with 105 CMR 445.000.
  ⟨.duty, "State agencies", (.fact "that own or operate a bathing beach"), .no, "conduct or cause to be conducted all testing, monitoring, and analysis of bathing water at such bathing beach in accordance with 105 CMR 445.000", [], (.fact "conduct or cause to be conducted all testing, monitoring, and analysis of bathing water at such bathing beach in accordance with 105 CMR 445.000"), .review, 52842⟩,
  -- If the results of such testing, monitoring and analysis are found to exceed the standards established in 105 CMR 445.030, state agencies shall immediately, and in no event later than 24 hours, report the results of such testing, monitoring and analysis to the Department and the Board of Health in the city or town where the bathing beach is located.
  ⟨.duty, "monitoring and analysis are found to exceed the standards established in 105 CMR 445.030, state agencies", (.both (.fact "If the results of such testing") (.fact "where the bathing beach is located")), .no, "immediately, and in no event later than 24 hours, report the results of such testing, monitoring and analysis to the Department and the Board of Health in the city or town", [], (.fact "immediately, and in no event later than 24 hours, report the results of such testing, monitoring and analysis to the Department and the Board of Health in the city or town"), .review, 52843⟩,
  -- All other results shall be reported to the Department no later than October 31st of each year.
  ⟨.duty, "All other results", .yes, .no, "be reported to the Department no later than October 31st of each year", [], (.fact "be reported to the Department no later than October 31st of each year"), .review, 52844⟩
]
def art4032 : Article := ⟨4032,"105 CMR 445.034",art4032p0⟩

-- 105 CMR 445.035 https://www.mass.gov/regulations/105-CMR-44500-state-sanitary-code-chapter-vii-minimum-standards-for-bathing-beaches
def art4033p0 : Array Rule := #[
  -- (A) The operators of semi-public bathing beaches shall pay for the costs of testing, monitoring and analysis of bathing waters adjacent to such semi-public bathing beaches.
  ⟨.duty, "The operators of semi-public bathing beaches", .yes, .no, "pay for the costs of testing, monitoring and analysis of bathing waters adjacent to such semi-public bathing beaches", [], (.fact "pay for the costs of testing, monitoring and analysis of bathing waters adjacent to such semi-public bathing beaches"), .review, 52845⟩,
  -- (B) Operators of semi-public bathing beaches may enter into contractual agreements with the Board of Health to have the testing, monitoring and analysis of bathing water conducted by the Board of Health, the Department or other qualified persons as determined by the Board of Health or the Department.
  ⟨.permission, "Operators of semi-public bathing beaches", .yes, .no, "enter into contractual agreements with the Board of Health to have the testing, monitoring and analysis of bathing water conducted by the Board of Health, the Department or other qualified persons as determined by the Board of Health or the Department", [], (.fact "enter into contractual agreements with the Board of Health to have the testing, monitoring and analysis of bathing water conducted by the Board of Health, the Department or other qualified persons as determined by the Board of Health or the Department"), .review, 52846⟩
]
def art4033 : Article := ⟨4033,"105 CMR 445.035",art4033p0⟩

-- 105 CMR 445.036 https://www.mass.gov/regulations/105-CMR-44500-state-sanitary-code-chapter-vii-minimum-standards-for-bathing-beaches
def art4034p0 : Array Rule := #[
  -- Any person may request that the Board of Health, or in the case of a bathing beach operated by the Commonwealth, the state agency or the Department, conduct testing, monitoring, and analysis of public and semi-public bathing waters when there is reasonable basis to believe that an alleged violation of 105 CMR 445.000 has occurred.
  ⟨.permission, "Any person", (.fact "when there is reasonable basis to believe that an alleged violation of 105 CMR 445.000 has occurred"), .no, "request that the Board of Health, or in the case of a bathing beach operated by the Commonwealth, the state agency or the Department, conduct testing, monitoring, and analysis of public and semi-public bathing waters", [], (.fact "request that the Board of Health, or in the case of a bathing beach operated by the Commonwealth, the state agency or the Department, conduct testing, monitoring, and analysis of public and semi-public bathing waters"), .review, 52847⟩,
  -- The Board of Health or the Department, as appropriate, shall promptly review such requests and determine whether any such testing, monitoring, and analysis is necessary to ensure the public health and safety of bathing waters.
  ⟨.duty, "The Board of Health or the Department, as appropriate", .yes, .no, "promptly review such requests and determine whether any such testing, monitoring, and analysis is necessary to ensure the public health and safety of bathing waters", [], (.fact "promptly review such requests and determine whether any such testing, monitoring, and analysis is necessary to ensure the public health and safety of bathing waters"), .review, 52848⟩
]
def art4034 : Article := ⟨4034,"105 CMR 445.036",art4034p0⟩

-- 105 CMR 445.040 https://www.mass.gov/regulations/105-CMR-44500-state-sanitary-code-chapter-vii-minimum-standards-for-bathing-beaches
def art4035p0 : Array Rule := #[
  -- (A) Posting. Whenever the bathing water quality does not meet the requirements of 105 CMR 445.030, 105 CMR 445.032, or after any significant rainstorm at a bathing beach where there has been a history of violations of the water quality requirements contained in 105 CMR 445.030, the Board of Health, its agent, or any other authorized person shall immediately, and in no event later than 24 hours, notify the Department, and post or cause to be posted, a sign, or signs, at the entrance to each parking lot and each entrance to the beach stating: WARNING!
  ⟨.duty, "Posting. 105 CMR 445.032, or after any significant rainstorm at a bathing beach the Board of Health, its agent, or any other authorized person", (.both (.fact "Whenever the bathing water quality does not meet the requirements of 105 CMR 445.030") (.fact "where there has been a history of violations of the water quality requirements contained in 105 CMR 445.030")), .no, "immediately, and in no event later than 24 hours, notify the Department, and post or cause to be posted, a sign, or signs, at the entrance to each parking lot and each entrance to the beach stating: WARNING!", [], (.fact "immediately, and in no event later than 24 hours, notify the Department, and post or cause to be posted, a sign, or signs, at the entrance to each parking lot and each entrance to the beach stating: WARNING!"), .review, 52849⟩,
  -- NO SWIMMING SWIMMING MAY CAUSE ILLNESS and a graphic depiction of a swimmer in a red circle with a diagonal hatch mark.
  ⟨.ban, "SWIMMING SWIMMING", .yes, .no, "CAUSE ILLNESS and a graphic depiction of a swimmer in a red circle with a diagonal hatch mark", [], (.fact "CAUSE ILLNESS and a graphic depiction of a swimmer in a red circle with a diagonal hatch mark"), .review, 52850⟩,
  -- The sign shall also contain the reason for the warning, the date of the posting and the name and telephone number of the Board of Health.
  ⟨.duty, "The sign", .yes, .no, "also contain the reason for the warning, the date of the posting and the name and telephone number of the Board of Health", [], (.fact "also contain the reason for the warning, the date of the posting and the name and telephone number of the Board of Health"), .review, 52851⟩,
  -- For conditions solely related to physical hazards, the word “injury” may be substituted for “illness” in the required notification.
  ⟨.permission, "For conditions solely related to physical hazards, the word “injury”", .yes, .no, "be substituted for “illness” in the required notification", [], (.fact "be substituted for “illness” in the required notification"), .review, 52852⟩,
  -- (B) Reopening. Prior to reopening bathing water posted due to a violation or an assumption of a violation of the standards established in 105 CMR 445.030(B), the Board of Health, its agent, or any other authorized person shall verify that the certified results of the laboratory analysis are less than the standard specified in 105 CMR 445.031.
  ⟨.duty, "Reopening. Prior to reopening bathing water posted due to a violation or an assumption of a violation of the standards established in 105 CMR 445.030(B), the Board of Health, its agent, or any other authorized person", .yes, .no, "verify that the certified results of the laboratory analysis are less than the standard specified in 105 CMR 445.031", [], (.fact "verify that the certified results of the laboratory analysis are less than the standard specified in 105 CMR 445.031"), .review, 52853⟩,
  -- Prior to reopening bathing water posted due to a violation or an assumption of a violation of the standards established in 105 CMR 445.030(A) or 105 CMR 445.030(C), the Board of Health, its agent, or any other authorized person shall confirm by analytic testing or other verifiable means that conditions no longer constitute a threat to human health or safety.
  ⟨.duty, "Prior to reopening bathing water posted due to a violation or an assumption of a violation of the standards established in 105 CMR 445.030(A) or 105 CMR 445.030(C), the Board of Health, its agent, or any other authorized person", .yes, .no, "confirm by analytic testing or other verifiable means that conditions no longer constitute a threat to human health or safety", [], (.fact "confirm by analytic testing or other verifiable means that conditions no longer constitute a threat to human health or safety"), .review, 52854⟩,
  -- The operator of any state operated bathing beach shall notify the Department and the Board of Health within 24 hours, or the next business day, of the reopening of the bathing water.
  ⟨.duty, "The operator of any state operated bathing beach", .yes, .no, "notify the Department and the Board of Health within 24 hours, or the next business day, of the reopening of the bathing water", [⟨"within 24 hours",.le,24,1,"hour"⟩], (.fact "notify the Department and the Board of Health within 24 hours, or the next business day, of the reopening of the bathing water"), .review, 52855⟩
]
def art4035 : Article := ⟨4035,"105 CMR 445.040",art4035p0⟩

-- 105 CMR 445.100 https://www.mass.gov/regulations/105-CMR-44500-state-sanitary-code-chapter-vii-minimum-standards-for-bathing-beaches
def art4036p0 : Array Rule := #[
  -- (A) The Board of Health may grant a variance from the provisions of 105 CMR 445.000 for any public or semi-public bathing beach not operated by the Commonwealth.
  ⟨.permission, "The Board of Health", .yes, .no, "grant a variance from the provisions of 105 CMR 445.000 for any public or semi-public bathing beach not operated by the Commonwealth", [], (.fact "grant a variance from the provisions of 105 CMR 445.000 for any public or semi-public bathing beach not operated by the Commonwealth"), .review, 52856⟩,
  -- The Department may grant a variance for any bathing beach operated by the Commonwealth.
  ⟨.permission, "The Department", .yes, .no, "grant a variance for any bathing beach operated by the Commonwealth", [], (.fact "grant a variance for any bathing beach operated by the Commonwealth"), .draft, 52857⟩,
  -- In granting a variance, the Board of Health and the Department shall review available epidemiological data and a written sanitary survey of the bathing beach, as provided by the operator.
  ⟨.duty, "In granting a variance, the Board of Health and the Department", .yes, .no, "review available epidemiological data and a written sanitary survey of the bathing beach, as provided by the operator", [], (.fact "review available epidemiological data and a written sanitary survey of the bathing beach, as provided by the operator"), .review, 52858⟩,
  -- The survey shall include: (1) All possible sources of contamination, both bacterial and chemical on the watershed tributary to the bathing beach including the location and volume of:
  ⟨.inclusion, "The survey", .yes, .no, "(1) All possible sources of contamination, both bacterial and chemical on the watershed tributary to the bathing beach including the location and volume of", [], (.fact "(1) All possible sources of contamination, both bacterial and chemical on the watershed tributary to the bathing beach including the location and volume of"), .review, 52859⟩,
  -- (a) sewage and industrial waste water discharges;
  ⟨.statement, "", .yes, .no, "(a) sewage and industrial waste water discharges;", [], (.fact "(a) sewage and industrial waste water discharges;"), .nonoperative, 52860⟩,
  -- (b) storm water overflows; (c) bird and animal populations;
  ⟨.statement, "", .yes, .no, "(b) storm water overflows; (c) bird and animal populations;", [], (.fact "(b) storm water overflows; (c) bird and animal populations;"), .nonoperative, 52861⟩,
  -- and (d) commercial and agricultural drainage.
  ⟨.statement, "", .yes, .no, "and (d) commercial and agricultural drainage.", [], (.fact "and (d) commercial and agricultural drainage."), .nonoperative, 52862⟩,
  -- (2) The volume and quality of the diluting water, water depth, water surface area, tides and confluence of tributaries, water currents and prevailing winds.
  ⟨.statement, "", .yes, .no, "(2) The volume and quality of the diluting water, water depth, water surface area, tides and confluence of tributaries, water currents and prevailing winds.", [], (.fact "(2) The volume and quality of the diluting water, water depth, water surface area, tides and confluence of tributaries, water currents and prevailing winds."), .nonoperative, 52863⟩,
  -- (B) Any variance granted by the Board of Health shall specify the required bacteriological testing schedule, provided that the frequencyof bacteriological testing shall not be less than once prior to the bathing season and at least every 30 days thereafter throughout the duration of the bathing season.
  ⟨.duty, "Any variance granted by the Board of Health", (.fact "provided that the frequencyof bacteriological testing shall not be less than once prior to the bathing season and at least every 30 days thereafter throughout the duration of the bathing season"), .no, "specify the required bacteriological testing schedule", [], (.fact "specify the required bacteriological testing schedule"), .review, 52864⟩,
  -- (C) Any variance granted by a Board of Health or the Department shall expire:
  ⟨.duty, "Any variance granted by a Board of Health or the Department", .yes, .no, "expire", [], (.fact "expire"), .review, 52865⟩,
  -- (1) at any time as determined by the Board of Health or the Department, but in no instance greater than four years, at which time the operator may apply for an extension;
  ⟨.permission, "at any time as determined by the Board of Health or the Department, but in no instance greater than four years, at", (.fact "which time the operator"), .no, "apply for an extension", [⟨"greater than four years",.gt,4,1,"year"⟩], (.fact "apply for an extension"), .review, 52866⟩,
  -- or (2) at any time the results of bacterial test exceed the levels at 105 CMR 445.031.
  ⟨.statement, "", .yes, .no, "or (2) at any time the results of bacterial test exceed the levels at 105 CMR 445.031.", [], (.fact "or (2) at any time the results of bacterial test exceed the levels at 105 CMR 445.031."), .nonoperative, 52867⟩,
  -- (D) No variance from the requirement of weekly testing shall be granted until the applicant provides the Board of Health or the Department with water quality data collected for at least two complete and consecutive bathing seasons.
  ⟨.ban, "variance from the requirement of weekly testing", .yes, .no, "be granted until the applicant provides the Board of Health or the Department with water quality data collected for at least two complete and consecutive bathing seasons", [], (.fact "be granted until the applicant provides the Board of Health or the Department with water quality data collected for at least two complete and consecutive bathing seasons"), .review, 52868⟩,
  -- (E) In granting a variance, the Board of Health or the Department must determine that the enforcement of 105 CMR 445.000 would not serve a significant public health purpose and that the granting of the variance will not conflict with the intent and spirit of these minimum standards.
  ⟨.duty, "In granting a variance, the Board of Health or the Department", .yes, .no, "determine that the enforcement of 105 CMR 445.000 would not serve a significant public health purpose and that the granting of the variance will not conflict with the intent and spirit of these minimum standards", [], (.fact "determine that the enforcement of 105 CMR 445.000 would not serve a significant public health purpose and that the granting of the variance will not conflict with the intent and spirit of these minimum standards"), .review, 52869⟩,
  -- Any variance or other modification authorized to be made by 105 CMR 445.000 may be subject to such qualification, revocation, suspension, or other expiration as the Board of Health or the Department expresses in its grant.
  ⟨.permission, "Any variance or other modification authorized to be made by 105 CMR 445.000", (.fact "subject to such qualification, revocation, suspension, or other expiration as the Board of Health or the Department expresses in its grant"), .no, "be", [], (.fact "be"), .review, 52870⟩,
  -- A variance or other modification authorized to be made by 105 CMR 445.000 may otherwise be revoked, modified, or suspended in whole or in part, only after the holder thereof has been notified in writing and has been given the opportunity to be heard.
  ⟨.permission, "A variance or other modification authorized to be made by 105 CMR 445.000", .yes, .no, "otherwise be revoked, modified, or suspended in whole or in part, only after the holder thereof has been notified in writing and has been given the opportunity to be heard", [], (.fact "otherwise be revoked, modified, or suspended in whole or in part, only after the holder thereof has been notified in writing and has been given the opportunity to be heard"), .review, 52871⟩
]
def art4036 : Article := ⟨4036,"105 CMR 445.100",art4036p0⟩

-- 105 CMR 445.101 https://www.mass.gov/regulations/105-CMR-44500-state-sanitary-code-chapter-vii-minimum-standards-for-bathing-beaches
def art4037p0 : Array Rule := #[
  -- (A) Any variance granted by the Board of Health or the Department shall be in writing.
  ⟨.duty, "Any variance granted by the Board of Health or the Department", .yes, .no, "be in writing", [], (.fact "be in writing"), .review, 52872⟩,
  -- Any denial for a variance shall also be in writing and shall contain a brief statement of the reasons for denial.
  ⟨.duty, "Any denial for a variance", .yes, .no, "also be in writing and shall contain a brief statement of the reasons for denial", [], (.both (.fact "also be in writing") (.fact "contain a brief statement of the reasons for denial")), .review, 52873⟩,
  -- A copy of each variance shall be conspicuously posted for 30 days following its issuance and shall, while it is in effect, be available to the public at all reasonable hours in the office of the clerk of the city or town, or in the office of the Board of Health and in the case of a variance by the Department, at the Department.
  ⟨.duty, "A copy of each variance", .yes, .no, "be conspicuously posted for 30 days following its issuance and shall, while it is in effect, be available to the public at all reasonable hours in the office of the clerk of the city or town, or in the office of the Board of Health and in the case of a variance by the Department, at the Department", [], (.fact "be conspicuously posted for 30 days following its issuance and shall, while it is in effect, be available to the public at all reasonable hours in the office of the clerk of the city or town, or in the office of the Board of Health and in the case of a variance by the Department, at the Department"), .review, 52874⟩,
  -- (B) The Board of Health shall submit to the Department a notice of the intent to grant a variance.
  ⟨.duty, "The Board of Health", .yes, .no, "submit to the Department a notice of the intent to grant a variance", [], (.fact "submit to the Department a notice of the intent to grant a variance"), .draft, 52875⟩,
  -- The Department shall approve, disapprove, or modify the variance within 45 days from receipt thereof.
  ⟨.duty, "The Department", .yes, .no, "approve, disapprove, or modify the variance within 45 days from receipt thereof", [⟨"within 45 days",.le,45,1,"day"⟩], (.fact "approve, disapprove, or modify the variance within 45 days from receipt thereof"), .review, 52876⟩,
  -- If the Department fails to comment within 45 days, its approval shall be presumed.
  ⟨.duty, "its approval", (.fact "If the Department fails to comment within 45 days"), .no, "be presumed", [⟨"within 45 days",.le,45,1,"day"⟩], (.fact "be presumed"), .review, 52877⟩,
  -- No alteration of any requirement in 105 CMR 445.000 shall be made under any variance until the Department approves it or 45 days has elapsed without comment, unless the Board of Health certifies in writing to the Department that an emergency exists.
  ⟨.ban, "alteration of any requirement in 105 CMR 445.000", .yes, (.fact "unless the Board of Health certifies in writing to the Department that an emergency exists"), "be made under any variance until the Department approves it or 45 days has elapsed without comment", [], (.fact "be made under any variance until the Department approves it or 45 days has elapsed without comment"), .review, 52878⟩
]
def art4037 : Article := ⟨4037,"105 CMR 445.101",art4037p0⟩

-- 105 CMR 445.300 https://www.mass.gov/regulations/105-CMR-44500-state-sanitary-code-chapter-vii-minimum-standards-for-bathing-beaches
def art4038p0 : Array Rule := #[
  -- (A) Permit Required to Operate. After May 26, 2009 no person shall commence the operation of, or continue to operate, a bathing beach unless the operator is the holder of a valid permit issued by the Board of Health or the Department.
  ⟨.duty, "Permit Required to Operate. After May 26, 2009 no person", .yes, (.fact "unless the operator is the holder of a valid permit issued by the Board of Health or the Department"), "commence the operation of, or continue to operate, a bathing beach", [], (.fact "commence the operation of, or continue to operate, a bathing beach"), .review, 52879⟩,
  -- (B) Application. By no later than April 26, 2009, any person operating a bathing beach desiring to continue operating said beach shall file a written application for a permit with the Board of Health, on forms prepared by the Department and obtained from the Board of Health.
  ⟨.duty, "Application. By no later than April 26, 2009, any person operating a bathing beach desiring to continue operating said beach", .yes, .no, "file a written application for a permit with the Board of Health, on forms prepared by the Department and obtained from the Board of Health", [], (.fact "file a written application for a permit with the Board of Health, on forms prepared by the Department and obtained from the Board of Health"), .review, 52880⟩,
  -- Any information as required by the Board of Health and payment of any fee required by local bylaw, ordinance or regulation shall accompany the application.
  ⟨.duty, "Any information as required by the Board of Health and payment of any fee required by local bylaw, ordinance or regulation", .yes, .no, "accompany the application", [], (.fact "accompany the application"), .draft, 52881⟩,
  -- (C) Permit. Upon receipt of a completed application form and any applicable fee, the Board of Health shall review the information to determine if the beach meets the criteria established in 105 CMR 445.000.
  ⟨.duty, "Permit. the Board of Health", (.both (.fact "Upon receipt of a completed application form and any applicable fee") (.fact "if the beach meets the criteria established in 105 CMR 445.000")), .no, "review the information to determine", [], (.fact "review the information to determine"), .review, 52882⟩,
  -- If so, the Board of Health shall make a determination within 30 days for existing applicants or 60 days for new applicants whether to issue a permit to the operator or the proposed operator to operate a bathing beach, on a form provided by the Department.
  ⟨.duty, "the Board of Health", (.fact "If so"), .no, "make a determination within 30 days for existing applicants or 60 days for new applicants whether to issue a permit to the operator or the proposed operator to operate a bathing beach, on a form provided by the Department", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "make a determination within 30 days for existing applicants or 60 days for new applicants whether to issue a permit to the operator or the proposed operator to operate a bathing beach, on a form provided by the Department"), .review, 52883⟩,
  -- (D) Expiration and Renewal of Permit.
  ⟨.statement, "", .yes, .no, "(D) Expiration and Renewal of Permit.", [], (.fact "(D) Expiration and Renewal of Permit."), .nonoperative, 52884⟩,
  -- (1) A permit shall expire no later than two years from the date issued.
  ⟨.duty, "A permit", .yes, .no, "expire no later than two years from the date issued", [⟨"no later than two years",.le,2,1,"year"⟩], (.both (.fact "expire") (.quantity "elapsed | no later than two years from the date issued" ⟨"no later than two years",.le,2,1,"year"⟩)), .review, 52885⟩,
  -- (2) A bathing beach permit may be renewed by applying at least 30 days prior to the expiration of the permit.
  ⟨.permission, "A bathing beach permit", .yes, .no, "be renewed by applying at least 30 days prior to the expiration of the permit", [⟨"at least 30 days",.ge,30,1,"day"⟩], (.fact "be renewed by applying at least 30 days prior to the expiration of the permit"), .review, 52886⟩,
  -- Renewal application forms prepared by the Department shall be obtained from the Board of Health.
  ⟨.duty, "Renewal application forms prepared by the Department", .yes, .no, "be obtained from the Board of Health", [], (.fact "be obtained from the Board of Health"), .review, 52887⟩,
  -- (3) Upon receipt of a completed renewal application form and any applicable fee, the Board of Health shall issue a renewal permit, provided that the conditions for operation set forth in 105 CMR 445.000 are satisfied.
  ⟨.duty, "the Board of Health", (.both (.fact "Upon receipt of a completed renewal application form and any applicable fee") (.fact "provided that the conditions for operation set forth in 105 CMR 445.000 are satisfied")), .no, "issue a renewal permit", [], (.fact "issue a renewal permit"), .review, 52888⟩,
  -- The Board of Health may suspend, revoke, or refuse to renew a permit to an operator who is in repeated non-compliance with 105 CMR 445.000.
  ⟨.permission, "The Board of Health", .yes, .no, "suspend, revoke, or refuse to renew a permit to an operator who is in repeated non-compliance with 105 CMR 445.000", [], (.fact "suspend, revoke, or refuse to renew a permit to an operator who is in repeated non-compliance with 105 CMR 445.000"), .review, 52889⟩,
  -- (4) If a permit expires while a timely filed application for renewal is pending, the bathing beach shall continue to operate under the expired permit until a new permit is issued or the renewal application is denied.
  ⟨.duty, "the bathing beach", (.fact "If a permit expires while a timely filed application for renewal is pending"), .no, "continue to operate under the expired permit until a new permit is issued or the renewal application is denied", [], (.fact "continue to operate under the expired permit until a new permit is issued or the renewal application is denied"), .review, 52890⟩
]
def art4038 : Article := ⟨4038,"105 CMR 445.300",art4038p0⟩

-- 105 CMR 445.400 https://www.mass.gov/regulations/105-CMR-44500-state-sanitary-code-chapter-vii-minimum-standards-for-bathing-beaches
def art4039p0 : Array Rule := #[
  -- The provisions of 105 CMR 400.000 shall govern the administration and enforcement of 105 CMR 445.000.
  ⟨.duty, "The provisions of 105 CMR 400.000", .yes, .no, "govern the administration and enforcement of 105 CMR 445.000", [], (.fact "govern the administration and enforcement of 105 CMR 445.000"), .review, 52891⟩
]
def art4039 : Article := ⟨4039,"105 CMR 445.400",art4039p0⟩

-- 105 CMR 445.500 https://www.mass.gov/regulations/105-CMR-44500-state-sanitary-code-chapter-vii-minimum-standards-for-bathing-beaches
def art4040p0 : Array Rule := #[
  -- In the event that any section of 105 CMR 445.000 is found to be invalid or unconstitutional, the remaining sections shall not be affected and shall remain in full force and effect.
  ⟨.ban, "the remaining sections", (.fact "In the event that any section of 105 CMR 445.000 is found to be invalid or unconstitutional"), .no, "be affected and shall remain in full force and effect", [], (.fact "be affected and shall remain in full force and effect"), .review, 52892⟩,
  -- To this end, the provisions of 105 CMR 445.000 are hereby declared severable.
  ⟨.statement, "", .yes, .no, "To this end, the provisions of 105 CMR 445.000 are hereby declared severable.", [], (.fact "To this end, the provisions of 105 CMR 445.000 are hereby declared severable."), .nonoperative, 52893⟩,
  -- REGULATORY AUTHORITY 105 CMR 445.000: M.G.L. c. 111, §§ 3, 5S and 127A.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 105 CMR 445.000: M.G.L. c. 111, §§ 3, 5S and 127A.", [], (.fact "REGULATORY AUTHORITY 105 CMR 445.000: M.G.L. c. 111, §§ 3, 5S and 127A."), .nonoperative, 52894⟩,
  -- (PAGES 1829 THROUGH 1832 ARE RESERVED FOR FUTURE USE.)
  ⟨.statement, "", .yes, .no, "(PAGES 1829 THROUGH 1832 ARE RESERVED FOR FUTURE USE.)", [], (.fact "(PAGES 1829 THROUGH 1832 ARE RESERVED FOR FUTURE USE.)"), .nonoperative, 52895⟩
]
def art4040 : Article := ⟨4040,"105 CMR 445.500",art4040p0⟩

-- 105 CMR 450.001 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4041p0 : Array Rule := #[
  -- The purpose of 105CMR 450.000 is to provide minimum health and sanitation standards for DYS secure residentialfacilities.
  ⟨.purpose, "The", .yes, .no, "105CMR 450.000 is to provide minimum health and sanitation standards for DYS secure residentialfacilities", [], (.fact "105CMR 450.000 is to provide minimum health and sanitation standards for DYS secure residentialfacilities"), .review, 52896⟩,
  -- The Department is required to take cognizance of the health, comfort and convenience of all of the citizens of the Commonwealth and to advise the government concerning the location and other sanitary condition of any public institution.
  ⟨.duty, "The Department", .yes, .no, "take cognizance of the health, comfort and convenience of all of the citizens of the Commonwealth and to advise the government concerning the location and other sanitary condition of any public institution", [], (.fact "take cognizance of the health, comfort and convenience of all of the citizens of the Commonwealth and to advise the government concerning the location and other sanitary condition of any public institution"), .review, 52897⟩,
  -- Pursuant to M.G.L. c. 111, § 21 the Department is required to make rules for houses ofdetention, and reformatories regarding the care and use of eating and drinking cups and dishes used for food, bedding, appropriate clothing for residents, ventilation of buildings, and minimum plumbing facilities for human habitation, and the generalhealthand safety of the resident.
  ⟨.duty, "Pursuant to M.G.L. c. 111, § 21 the Department", .yes, .no, "make rules for houses ofdetention, and reformatories regarding the care and use of eating and drinking cups and dishes used for food, bedding, appropriate clothing for residents, ventilation of buildings, and minimum plumbing facilities for human habitation, and the generalhealthand safety of the resident", [], (.fact "make rules for houses ofdetention, and reformatories regarding the care and use of eating and drinking cups and dishes used for food, bedding, appropriate clothing for residents, ventilation of buildings, and minimum plumbing facilities for human habitation, and the generalhealthand safety of the resident"), .review, 52898⟩
]
def art4041 : Article := ⟨4041,"105 CMR 450.001",art4041p0⟩

-- 105 CMR 450.002 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4042p0 : Array Rule := #[
  -- 105 CMR 450.000 is adopted under authority of M.G.L. c. 111, §§ 2, 5, and 21 and c. 30A, § 3.
  ⟨.statement, "", .yes, .no, "105 CMR 450.000 is adopted under authority of M.G.L. c. 111, §§ 2, 5, and 21 and c. 30A, § 3.", [], (.fact "105 CMR 450.000 is adopted under authority of M.G.L. c. 111, §§ 2, 5, and 21 and c. 30A, § 3."), .nonoperative, 52899⟩
]
def art4042 : Article := ⟨4042,"105 CMR 450.002",art4042p0⟩

-- 105 CMR 450.003 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4043p0 : Array Rule := #[
  -- 105 CMR 450.000 shall be known, and cited as, 105 CMR 450.000: Minimum Health and Sanitation Standards and Inspection Procedures for DYS Secure Residential Facilities.
  ⟨.construction, "105 CMR 450.000", .yes, .no, "be known, and cited as, 105 CMR 450.000: Minimum Health and Sanitation Standards and Inspection Procedures for DYS Secure Residential Facilities", [], (.fact "be known, and cited as, 105 CMR 450.000: Minimum Health and Sanitation Standards and Inspection Procedures for DYS Secure Residential Facilities"), .review, 52900⟩
]
def art4043 : Article := ⟨4043,"105 CMR 450.003",art4043p0⟩

-- 105 CMR 450.010 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4044p0 : Array Rule := #[
  -- 105 CMR 450.000 applies to every DYS Secure Residential Facility operated by, or for, the Department of Youth Services.
  ⟨.scope, "105 CMR 450.000", .yes, .no, "every DYS Secure Residential Facility operated by, or for, the Department of Youth Services", [], (.fact "every DYS Secure Residential Facility operated by, or for, the Department of Youth Services"), .review, 52901⟩
]
def art4044 : Article := ⟨4044,"105 CMR 450.010",art4044p0⟩

-- 105 CMR 450.020 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4045p0 : Array Rule := #[
  -- The words, terms or phrases listed in 105 CMR 450.020, for the purpose of 105 CMR 450.000, shall be defined as follows: Administrator means the chief administrative officer of a DYS secure residential facility.
  ⟨.duty, "The words, terms or phrases listed in 105 CMR 450.020, for the purpose of 105 CMR 450.000", .yes, .no, "be defined as follows: Administrator means the chief administrative officer of a DYS secure residential facility", [], (.fact "be defined as follows: Administrator means the chief administrative officer of a DYS secure residential facility"), .review, 52902⟩,
  -- Commissioner means the Commissioner of the Department of Public Health appointed pursuant to M.G.L. c. 17, § 2.
  ⟨.definition, "Commissioner", .yes, .no, "the Commissioner of the Department of Public Health appointed pursuant to M.G.L. c. 17, § 2", [], (.fact "the Commissioner of the Department of Public Health appointed pursuant to M.G.L. c. 17, § 2"), .review, 52903⟩,
  -- Department means the Department of Public Health established pursuant to M.G.L. c. 17.
  ⟨.definition, "Department", .yes, .no, "the Department of Public Health established pursuant to M.G.L. c. 17", [], (.fact "the Department of Public Health established pursuant to M.G.L. c. 17"), .review, 52904⟩,
  -- DYS means the Department of Youth Services established pursuant to M.G.L. c. 18A.
  ⟨.definition, "DYS", .yes, .no, "the Department of Youth Services established pursuant to M.G.L. c. 18A", [], (.fact "the Department of Youth Services established pursuant to M.G.L. c. 18A"), .review, 52905⟩,
  -- DYS Secure Residential Facility means any facility, building, enclosure, operated by, or under contract to, the Department of Youth Services and characterized by locked entrances and exits, and other physically restrictive construction intended to prevent a resident from departing without the approval of the Department of Youth Services.
  ⟨.definition, "DYS Secure Residential Facility", .yes, .no, "any facility, building, enclosure, operated by, or under contract to, the Department of Youth Services and characterized by locked entrances and exits, and other physically restrictive construction intended to prevent a resident from departing without the approval of the Department of Youth Services", [], (.fact "any facility, building, enclosure, operated by, or under contract to, the Department of Youth Services and characterized by locked entrances and exits, and other physically restrictive construction intended to prevent a resident from departing without the approval of the Department of Youth Services"), .review, 52906⟩,
  -- Said facility may include space within a house of detention, detention center, house of correction or reformatory operated by, or under contract to the Department of Youth Services pursuant to M.G.L., c. 120, § 1, for the secure detention of committed juvenile offenders and of such other juveniles as may be placed in custody therein.
  ⟨.permission, "Said facility", .yes, .no, "include space within a house of detention, detention center, house of correction or reformatory operated by, or under contract to the Department of Youth Services pursuant to M.G.L., c. 120, § 1, for the secure detention of committed juvenile offenders and of such other juveniles as may be placed in custody therein", [], (.fact "include space within a house of detention, detention center, house of correction or reformatory operated by, or under contract to the Department of Youth Services pursuant to M.G.L., c. 120, § 1, for the secure detention of committed juvenile offenders and of such other juveniles as may be placed in custody therein"), .review, 52907⟩,
  -- Easily Cleanable means readily accessible and ofsuchmaterialand finish, and so fabricated that residue may be completely removed by normal cleaning methods.
  ⟨.definition, "Easily Cleanable", .yes, .no, "readily accessible and ofsuchmaterialand finish, and so fabricated that residue may be completely removed by normal cleaning methods", [], (.fact "readily accessible and ofsuchmaterialand finish, and so fabricated that residue may be completely removed by normal cleaning methods"), .review, 52908⟩,
  -- Existing Facility means a DYS secure residential facility in operation on January 2, 2003, but does not include portions of the facility not in operation on January 2, 2003, nor a facility or portion of a facility temporarily taken out of use after January 2, 2003 for major construction or renovations.
  ⟨.definition, "Existing Facility", .yes, .no, "a DYS secure residential facility in operation on January 2, 2003, but does not include portions of the facility not in operation on January 2, 2003, nor a facility or portion of a facility temporarily taken out of use after January 2, 2003 for major construction or renovations", [], (.fact "a DYS secure residential facility in operation on January 2, 2003, but does not include portions of the facility not in operation on January 2, 2003, nor a facility or portion of a facility temporarily taken out of use after January 2, 2003 for major construction or renovations"), .review, 52909⟩,
  -- Exterminate means to eliminate insects, rodents, and other pests.
  ⟨.definition, "Exterminate", .yes, .no, "to eliminate insects, rodents, and other pests", [], (.fact "to eliminate insects, rodents, and other pests"), .review, 52910⟩,
  -- Facility means a DYS secure residential facility.
  ⟨.definition, "Facility", .yes, .no, "a DYS secure residential facility", [], (.fact "a DYS secure residential facility"), .draft, 52911⟩,
  -- Fire Retardant means having or providing comparatively low flammability or flame spread properties.
  ⟨.definition, "Fire Retardant", .yes, .no, "having or providing comparatively low flammability or flame spread properties", [], (.fact "having or providing comparatively low flammability or flame spread properties"), .review, 52912⟩,
  -- Garbage means the animal, vegetable, or other organic waste resulting from the handling, preparing, cooking, consumption or cultivation of food, and containers and cans which have contained food, unless such containers and cans have been cleaned or prepared for recycling.
  ⟨.definition, "Garbage", .yes, (.fact "unless such containers and cans have been cleaned or prepared for recycling"), "the animal, vegetable, or other organic waste resulting from the handling, preparing, cooking, consumption or cultivation of food, and containers and cans which have contained food", [], (.fact "the animal, vegetable, or other organic waste resulting from the handling, preparing, cooking, consumption or cultivation of food, and containers and cans which have contained food"), .review, 52913⟩,
  -- Habitable Space means any space used or intended to be used for living, sleeping, cooking, or eating purposes.
  ⟨.definition, "Habitable Space", .yes, .no, "any space used or intended to be used for living, sleeping, cooking, or eating purposes", [], (.fact "any space used or intended to be used for living, sleeping, cooking, or eating purposes"), .review, 52914⟩,
  -- New Facility means any facility first used as a DYS secure residential facility after January 2, 2003.
  ⟨.definition, "New Facility", .yes, .no, "any facility first used as a DYS secure residential facility after January 2, 2003", [], (.fact "any facility first used as a DYS secure residential facility after January 2, 2003"), .draft, 52915⟩,
  -- Occupiable Space means a room or enclosed space in which individuals congregate for educational, recreational or similar purposes, or in which individuals are engaged at labor.
  ⟨.definition, "Occupiable Space", .yes, .no, "a room or enclosed space in which individuals congregate for educational, recreational or similar purposes, or in which individuals are engaged at labor", [], (.fact "a room or enclosed space in which individuals congregate for educational, recreational or similar purposes, or in which individuals are engaged at labor"), .review, 52916⟩,
  -- Program Director means the employee of the Department of Youth Services who, under delegation from and under the supervision of the Commissioner, is responsible with subordinate staff for carrying outthe functionsassigned by the Department relative to DYS secure residential facilities.
  ⟨.definition, "Program Director", .yes, .no, "the employee of the Department of Youth Services who, under delegation from and under the supervision of the Commissioner, is responsible with subordinate staff for carrying outthe functionsassigned by the Department relative to DYS secure residential facilities", [], (.fact "the employee of the Department of Youth Services who, under delegation from and under the supervision of the Commissioner, is responsible with subordinate staff for carrying outthe functionsassigned by the Department relative to DYS secure residential facilities"), .review, 52917⟩,
  -- Said program director shall also mean a contractor serving in this capacity in a secure residential facility under contract with DYS.
  ⟨.duty, "Said program director", .yes, .no, "also mean a contractor serving in this capacity in a secure residential facility under contract with DYS", [], (.fact "also mean a contractor serving in this capacity in a secure residential facility under contract with DYS"), .draft, 52918⟩,
  -- Renovations means major remodeling or structural repairs such as the subdivision, expansion or gutting and reconstruction of habitable or occupiable space for DYS secure residential facility purposes.
  ⟨.definition, "Renovations", .yes, .no, "major remodeling or structural repairs such as the subdivision, expansion or gutting and reconstruction of habitable or occupiable space for DYS secure residential facility purposes", [], (.fact "major remodeling or structural repairs such as the subdivision, expansion or gutting and reconstruction of habitable or occupiable space for DYS secure residential facility purposes"), .review, 52919⟩,
  -- Resident means a client of the Department of Youth Services who is a juvenile offender in the care and custody of a DYS secure residential facility Rubbish means combustible and noncombustible waste material, except garbage, and includes but is not limited to such material as paper, rags, cartons, boxes, wood, excelsior, rubber, leather, tree branches, yard trimmings, grass clippings, cans, metal, mineral matter, glass, crockery, dust, and the residue from the burning of wood, coal, coke and other combustible materials.
  ⟨.definition, "Resident", .yes, (.fact "except garbage, and includes but is not limited to such material as paper, rags, cartons, boxes, wood, excelsior, rubber, leather, tree branches, yard trimmings, grass clippings, cans, metal, mineral matter, glass, crockery, dust, and the residue from the burning of wood, coal, coke and other combustible materials"), "a client of the Department of Youth Services who is a juvenile offender in the care and custody of a DYS secure residential facility Rubbish means combustible and noncombustible waste material", [], (.fact "a client of the Department of Youth Services who is a juvenile offender in the care and custody of a DYS secure residential facility Rubbish means combustible and noncombustible waste material"), .review, 52920⟩,
  -- Sanitize means to apply effective bactericidaltreatment to cleansurfaces by a process that is effective in destroying microorganisms, including pathogens.
  ⟨.definition, "Sanitize", .yes, .no, "to apply effective bactericidaltreatment to cleansurfaces by a process that is effective in destroying microorganisms, including pathogens", [], (.fact "to apply effective bactericidaltreatment to cleansurfaces by a process that is effective in destroying microorganisms, including pathogens"), .draft, 52921⟩,
  -- Stairway means any group of three or more risers.
  ⟨.definition, "Stairway", .yes, .no, "any group of three or more risers", [], (.fact "any group of three or more risers"), .review, 52922⟩
]
def art4045 : Article := ⟨4045,"105 CMR 450.020",art4045p0⟩

-- 105 CMR 450.101 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4046p0 : Array Rule := #[
  -- Each resident shall be provided with blankets sufficient to maintainpersonalcomfort.
  ⟨.duty, "Each resident", .yes, .no, "be provided with blankets sufficient to maintainpersonalcomfort", [], (.fact "be provided with blankets sufficient to maintainpersonalcomfort"), .review, 52923⟩,
  -- Blankets shall be replaced when worn.
  ⟨.duty, "Blankets", (.fact "when worn"), .no, "be replaced", [], (.fact "be replaced"), .review, 52924⟩,
  -- Each blanket shall be cleaned between use by different residents.
  ⟨.duty, "Each blanket", .yes, .no, "be cleaned between use by different residents", [], (.fact "be cleaned between use by different residents"), .review, 52925⟩,
  -- If used continuously by one individual, each blanket shall be cleaned at least every three months, and more often if needed.
  ⟨.duty, "each blanket", (.both (.fact "If used continuously by one individual") (.fact "if needed")), .no, "be cleaned at least every three months, and more often", [], (.fact "be cleaned at least every three months, and more often"), .review, 52926⟩
]
def art4046 : Article := ⟨4046,"105 CMR 450.101",art4046p0⟩

-- 105 CMR 450.102 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4047p0 : Array Rule := #[
  -- Each resident shall be provided with two clean sheets, a pillow case, and two towels.
  ⟨.duty, "Each resident", .yes, .no, "be provided with two clean sheets, a pillow case, and two towels", [], (.fact "be provided with two clean sheets, a pillow case, and two towels"), .review, 52927⟩,
  -- This linen shall be in good condition and cleaned at least once each week or more often if necessary.
  ⟨.duty, "This linen", (.fact "if necessary"), .no, "be in good condition and cleaned at least once each week or more often", [], (.fact "be in good condition and cleaned at least once each week or more often"), .review, 52928⟩
]
def art4047 : Article := ⟨4047,"105 CMR 450.102",art4047p0⟩

-- 105 CMR 450.103 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4048p0 : Array Rule := #[
  -- Each resident shall be provided with at least one fire-retardant pillow, in good condition.
  ⟨.duty, "Each resident", .yes, .no, "be provided with at least one fire-retardant pillow, in good condition", [], (.fact "be provided with at least one fire-retardant pillow, in good condition"), .review, 52929⟩,
  -- Every pillow shall be cleaned between use by different residents.
  ⟨.duty, "Every pillow", .yes, .no, "be cleaned between use by different residents", [], (.fact "be cleaned between use by different residents"), .review, 52930⟩
]
def art4048 : Article := ⟨4048,"105 CMR 450.103",art4048p0⟩

-- 105 CMR 450.104 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4049p0 : Array Rule := #[
  -- Each resident shall be provided with a clean, comfortable and fire-retardant mattress in good condition.
  ⟨.duty, "Each resident", .yes, .no, "be provided with a clean, comfortable and fire-retardant mattress in good condition", [], (.fact "be provided with a clean, comfortable and fire-retardant mattress in good condition"), .review, 52931⟩,
  -- Mattresses that produce toxic gases when ignited are not allowed.
  ⟨.ban, "Mattresses", (.both (.fact "when ignited") (.fact "that produce toxic gases")), .no, "Mattresses that produce toxic gases when ignited are not allowed.", [], (.fact "Mattresses that produce toxic gases when ignited are not allowed."), .review, 52932⟩,
  -- Each mattress shall be renovated or replaced when soiled or when otherwise necessary.
  ⟨.duty, "Each mattress", (.either (.fact "when soiled") (.fact "when otherwise necessary")), .no, "be renovated or replaced", [], (.fact "be renovated or replaced"), .review, 52933⟩,
  -- Each mattress shall be covered with a material that is easily cleanable, fire-retardant and does not produce toxic gases when burned.
  ⟨.duty, "Each mattress", (.fact "when burned"), .no, "be covered with a material that is easily cleanable, fire-retardant and does not produce toxic gases", [], (.fact "be covered with a material that is easily cleanable, fire-retardant and does not produce toxic gases"), .review, 52934⟩
]
def art4049 : Article := ⟨4049,"105 CMR 450.104",art4049p0⟩

-- 105 CMR 450.105 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4050p0 : Array Rule := #[
  -- Each resident shallbe provided witha bed in good condition, elevated at least eight inches off the floor.
  ⟨.statement, "", .yes, .no, "Each resident shallbe provided witha bed in good condition, elevated at least eight inches off the floor.", [⟨"at least eight inches",.ge,8,1,"inch"⟩], (.fact "Each resident shallbe provided witha bed in good condition, elevated at least eight inches off the floor."), .nonoperative, 52935⟩
]
def art4050 : Article := ⟨4050,"105 CMR 450.105",art4050p0⟩

-- 105 CMR 450.110 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4051p0 : Array Rule := #[
  -- Adequate and conveniently located toilet and handwashing facilities shall be provided for all residents and employees of each facility.
  ⟨.duty, "Adequate and conveniently located toilet and handwashing facilities", .yes, .no, "be provided for all residents and employees of each facility", [], (.fact "be provided for all residents and employees of each facility"), .review, 52936⟩,
  -- A handwashing sink shall be located near each toilet.
  ⟨.duty, "A handwashing sink", .yes, .no, "be located near each toilet", [], (.fact "be located near each toilet"), .review, 52937⟩
]
def art4051 : Article := ⟨4051,"105 CMR 450.110",art4051p0⟩

-- 105 CMR 450.111 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4052p0 : Array Rule := #[
  -- At all times each toilet shall be supplied with toilet paper and each handwashing sink shall be supplied with soap and disposable towels or electric hand dryers.
  ⟨.duty, "At all times each toilet", .yes, .no, "be supplied with toilet paper and each handwashing sink shall be supplied with soap and disposable towels or electric hand dryers", [], (.fact "be supplied with toilet paper and each handwashing sink shall be supplied with soap and disposable towels or electric hand dryers"), .review, 52938⟩,
  -- Adequate waste receptacles shall be conveniently located near all handwashing facilities.
  ⟨.duty, "Adequate waste receptacles", .yes, .no, "be conveniently located near all handwashing facilities", [], (.fact "be conveniently located near all handwashing facilities"), .review, 52939⟩
]
def art4052 : Article := ⟨4052,"105 CMR 450.111",art4052p0⟩

-- 105 CMR 450.112 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4053p0 : Array Rule := #[
  -- Each resident and each employee shall have access to a toilet and handwashing facility at all times.
  ⟨.duty, "Each resident and each employee", .yes, .no, "have access to a toilet and handwashing facility at all times", [], (.fact "have access to a toilet and handwashing facility at all times"), .review, 52940⟩
]
def art4053 : Article := ⟨4053,"105 CMR 450.112",art4053p0⟩

-- 105 CMR 450.115 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4054p0 : Array Rule := #[
  -- Each facility shall have at least one workingtoilet and one workinghandwashingsink with hot and cold running water for every six male residents and for every six female residents.
  ⟨.duty, "Each facility", .yes, .no, "have at least one workingtoilet and one workinghandwashingsink with hot and cold running water for every six male residents and for every six female residents", [], (.fact "have at least one workingtoilet and one workinghandwashingsink with hot and cold running water for every six male residents and for every six female residents"), .review, 52941⟩,
  -- Urinals may constitute up to one third of the number of male toilets required, but every bathroom shall contain at least one full toilet.
  ⟨.permission, "Urinals", .yes, .no, "constitute up to one third of the number of male toilets required, but every bathroom shall contain at least one full toilet", [], (.fact "constitute up to one third of the number of male toilets required, but every bathroom shall contain at least one full toilet"), .review, 52942⟩
]
def art4054 : Article := ⟨4054,"105 CMR 450.115",art4054p0⟩

-- 105 CMR 450.116 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4055p0 : Array Rule := #[
  -- All required toilet and handwash fixtures shall be located within 75 feet from the room of each resident expected to use them.
  ⟨.duty, "All required toilet and handwash fixtures", .yes, .no, "be located within 75 feet from the room of each resident expected to use them", [], (.fact "be located within 75 feet from the room of each resident expected to use them"), .review, 52943⟩
]
def art4055 : Article := ⟨4055,"105 CMR 450.116",art4055p0⟩

-- 105 CMR 450.118 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4056p0 : Array Rule := #[
  -- Toilet and handwash fixtures shall be of sanitary design, free from defects and easily cleanable.
  ⟨.duty, "Toilet and handwash fixtures", .yes, .no, "be of sanitary design, free from defects and easily cleanable", [], (.fact "be of sanitary design, free from defects and easily cleanable"), .review, 52944⟩,
  -- Said fixtures shall be kept clean and free of objectionable odors.
  ⟨.duty, "Said fixtures", .yes, .no, "be kept clean and free of objectionable odors", [], (.fact "be kept clean and free of objectionable odors"), .review, 52945⟩
]
def art4056 : Article := ⟨4056,"105 CMR 450.118",art4056p0⟩

-- 105 CMR 450.119 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4057p0 : Array Rule := #[
  -- Night soil pots are prohibited.
  ⟨.ban, "Night soil pots", .yes, .no, "Night soil pots are prohibited.", [], (.fact "Night soil pots are prohibited."), .review, 52946⟩
]
def art4057 : Article := ⟨4057,"105 CMR 450.119",art4057p0⟩

-- 105 CMR 450.120 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4058p0 : Array Rule := #[
  -- Each new facility, and each part ofanexistingfacilitythat has beenconstructed or renovated after January 2, 2003, shall have at least one shower or bathtub with hot and cold running water for each six residents.
  ⟨.duty, "Each new facility, and each part ofanexistingfacilitythat has beenconstructed or renovated after January 2, 2003", .yes, .no, "have at least one shower or bathtub with hot and cold running water for each six residents", [], (.fact "have at least one shower or bathtub with hot and cold running water for each six residents"), .review, 52947⟩,
  -- Showerheads shall be spaced at least three feet apart with a minimum of nine square feet of floor space per unit.
  ⟨.duty, "Showerheads", .yes, .no, "be spaced at least three feet apart with a minimum of nine square feet of floor space per unit", [⟨"at least three feet",.ge,3,1,"feet"⟩], (.fact "be spaced at least three feet apart with a minimum of nine square feet of floor space per unit"), .review, 52948⟩,
  -- Showerheads shall be provided with flow control regulators allowing a flow of not more than three gallons per minute.
  ⟨.duty, "Showerheads", .yes, .no, "be provided with flow control regulators allowing a flow of not more than three gallons per minute", [], (.fact "be provided with flow control regulators allowing a flow of not more than three gallons per minute"), .review, 52949⟩
]
def art4058 : Article := ⟨4058,"105 CMR 450.120",art4058p0⟩

-- 105 CMR 450.122 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4059p0 : Array Rule := #[
  -- Separate toilet and shower rooms shall be provided for males and females.
  ⟨.duty, "Separate toilet and shower rooms", .yes, .no, "be provided for males and females", [], (.fact "be provided for males and females"), .review, 52950⟩
]
def art4059 : Article := ⟨4059,"105 CMR 450.122",art4059p0⟩

-- 105 CMR 450.123 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4060p0 : Array Rule := #[
  -- Shower floors shall be constructed of nonabsorbent, nonslippery material and sloped towards properly installed floor drains.
  ⟨.duty, "Shower floors", .yes, .no, "be constructed of nonabsorbent, nonslippery material and sloped towards properly installed floor drains", [], (.fact "be constructed of nonabsorbent, nonslippery material and sloped towards properly installed floor drains"), .review, 52951⟩,
  -- The use of duckboards in a shower room shall not be permitted.
  ⟨.ban, "The use of duckboards in a shower room", .yes, .no, "be permitted", [], (.fact "be permitted"), .review, 52952⟩
]
def art4060 : Article := ⟨4060,"105 CMR 450.123",art4060p0⟩

-- 105 CMR 450.124 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4061p0 : Array Rule := #[
  -- Each toilet, handwash sink, bathing facility, and the surrounding area, shall be cleaned daily, and more often if needed, with hot water and an effective detergent and disinfectant and kept in good repair.
  ⟨.duty, "Each toilet, handwash sink, bathing facility, and the surrounding area", (.fact "if needed, with hot water and an effective detergent and disinfectant and kept in good repair"), .no, "be cleaned daily, and more often", [], (.fact "be cleaned daily, and more often"), .review, 52953⟩
]
def art4061 : Article := ⟨4061,"105 CMR 450.124",art4061p0⟩

-- 105 CMR 450.125 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4062p0 : Array Rule := #[
  -- Each facility shall have a water supply that is adequate in pressure and quantity from a source approved by the Department of Environmental Protection.
  ⟨.duty, "Each facility", .yes, .no, "have a water supply that is adequate in pressure and quantity from a source approved by the Department of Environmental Protection", [], (.fact "have a water supply that is adequate in pressure and quantity from a source approved by the Department of Environmental Protection"), .review, 52954⟩
]
def art4062 : Article := ⟨4062,"105 CMR 450.125",art4062p0⟩

-- 105 CMR 450.126 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4063p0 : Array Rule := #[
  -- Each resident and each employee shall have access at all times to water, meeting the conditions of 105 CMR 450.125, for normal drinking needs.
  ⟨.duty, "Each resident and each employee", .yes, .no, "have access at all times to water, meeting the conditions of 105 CMR 450.125, for normal drinking needs", [], (.fact "have access at all times to water, meeting the conditions of 105 CMR 450.125, for normal drinking needs"), .review, 52955⟩
]
def art4063 : Article := ⟨4063,"105 CMR 450.126",art4063p0⟩

-- 105 CMR 450.127 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4064p0 : Array Rule := #[
  -- Every shower shall be provided with a shower control valve calibrated to provide hot water at a temperature of 112°F in sufficient quantity and pressure to meet the ordinary hygiene needs of the residents.
  ⟨.duty, "Every shower", .yes, .no, "be provided with a shower control valve calibrated to provide hot water at a temperature of 112°F in sufficient quantity and pressure to meet the ordinary hygiene needs of the residents", [], (.fact "be provided with a shower control valve calibrated to provide hot water at a temperature of 112°F in sufficient quantity and pressure to meet the ordinary hygiene needs of the residents"), .review, 52956⟩
]
def art4064 : Article := ⟨4064,"105 CMR 450.127",art4064p0⟩

-- 105 CMR 450.128 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4065p0 : Array Rule := #[
  -- Everyhandwashsink and every bathtub shall be provided with hot water between the temperatures of 110°F to 130°F in sufficient quantity and pressure to meet the ordinary hygiene needs of the residents.
  ⟨.duty, "Everyhandwashsink and every bathtub", .yes, .no, "be provided with hot water between the temperatures of 110°F to 130°F in sufficient quantity and pressure to meet the ordinary hygiene needs of the residents", [], (.fact "be provided with hot water between the temperatures of 110°F to 130°F in sufficient quantity and pressure to meet the ordinary hygiene needs of the residents"), .review, 52957⟩
]
def art4065 : Article := ⟨4065,"105 CMR 450.128",art4065p0⟩

-- 105 CMR 450.130 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4066p0 : Array Rule := #[
  -- Eachfacilityshallhave a sanitary drainage system connected to a public sanitarysewer system, or a private sewage disposal system approved by the Department of Environmental Protection.
  ⟨.statement, "", .yes, .no, "Eachfacilityshallhave a sanitary drainage system connected to a public sanitarysewer system, or a private sewage disposal system approved by the Department of Environmental Protection.", [], (.fact "Eachfacilityshallhave a sanitary drainage system connected to a public sanitarysewer system, or a private sewage disposal system approved by the Department of Environmental Protection."), .nonoperative, 52958⟩
]
def art4066 : Article := ⟨4066,"105 CMR 450.130",art4066p0⟩

-- 105 CMR 450.131 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4067p0 : Array Rule := #[
  -- All plumbing and gasfitting shall be maintained in good repair and free from leaks.
  ⟨.duty, "All plumbing and gasfitting", .yes, .no, "be maintained in good repair and free from leaks", [], (.fact "be maintained in good repair and free from leaks"), .review, 52959⟩,
  -- All plumbing and gasfitting shall conform to the State Plumbing Code at 248 CMR 2.00 et seq.
  ⟨.duty, "All plumbing and gasfitting", .yes, .no, "conform to the State Plumbing Code at 248 CMR 2.00 et seq", [], (.fact "conform to the State Plumbing Code at 248 CMR 2.00 et seq"), .review, 52960⟩
]
def art4067 : Article := ⟨4067,"105 CMR 450.131",art4067p0⟩

-- 105 CMR 450.132 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4068p0 : Array Rule := #[
  -- Where the water supplyofthe facilityused for drinking or culinary purposes is physically connected with another water supply, both water supplies and the cross-connection shall be approved by the Department of Environmental Protection.
  ⟨.duty, "both water supplies and the cross-connection", (.fact "Where the water supplyofthe facilityused for drinking or culinary purposes is physically connected with another water supply"), .no, "be approved by the Department of Environmental Protection", [], (.fact "be approved by the Department of Environmental Protection"), .review, 52961⟩
]
def art4068 : Article := ⟨4068,"105 CMR 450.132",art4068p0⟩

-- 105 CMR 450.140 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4069p0 : Array Rule := #[
  -- Each resident and employee shall have adequate ventilation at all times.
  ⟨.duty, "Each resident and employee", .yes, .no, "have adequate ventilation at all times", [], (.fact "have adequate ventilation at all times"), .draft, 52962⟩,
  -- Each facility shall have ventilation of each habitable and occupiable space, bathroom and toilet compartment in compliance with 780 CMR: The State Building Code.
  ⟨.duty, "Each facility", .yes, .no, "have ventilation of each habitable and occupiable space, bathroom and toilet compartment in compliance with 780 CMR: The State Building Code", [], (.fact "have ventilation of each habitable and occupiable space, bathroom and toilet compartment in compliance with 780 CMR: The State Building Code"), .review, 52963⟩,
  -- 440.141: Screens (A) Each window and door used for ventilation to the exterior shall have tight-fitting screens with a minimumof 16 mesh per square inch.
  ⟨.duty, "440.141: Screens (A) Each window and door used for ventilation to the exterior", .yes, .no, "have tight-fitting screens with a minimumof 16 mesh per square inch", [], (.fact "have tight-fitting screens with a minimumof 16 mesh per square inch"), .review, 52964⟩,
  -- Each screen door shall be equipped with a self-closing device unless the door is designed to slide from side to side.
  ⟨.duty, "Each screen door", .yes, (.fact "unless the door is designed to slide from side to side"), "be equipped with a self-closing device", [], (.fact "be equipped with a self-closing device"), .review, 52965⟩,
  -- (B) Every required window screen other than those in a food preparation, service or storage area shall be in place and in good repair from April 15 through October 30.
  ⟨.duty, "Every required window screen service or storage area", .yes, (.fact "other than those in a food preparation"), "be in place and in good repair from April 15 through October 30", [], (.fact "be in place and in good repair from April 15 through October 30"), .review, 52966⟩
]
def art4069 : Article := ⟨4069,"105 CMR 450.140",art4069p0⟩

-- 105 CMR 450.141 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4070p0 : Array Rule := #[
  -- 450.150: Food Service 450.151: Common Cup Prohibited 450.173: Tobacco 450.216: Toxic Materials Identified 450.217: Storage of Toxic Materials 450.301: Necessary Clothing 450.302: Laundry 450.310: Recreational Opportunities 450.311: Recreational Space and Equipment 450.320: Bedroom Size 450.321: Bed Configuration 450.329: Friable Asbestos 450.330: Heating 450.340: Illumination 450.341: Natural Light in Bedrooms 450.343: Electric Fixtures in Bedrooms 450.344: Illumination in Habitable and Occupiable Areas 450.346: Safe Wiring 450.350: Structural Maintenance 450.351: Handrails 450.352: Bathroom Floors and Walls 450.353: Maintenance 450.360: Protective Measures Against Pests 450.361: Extermination 450.370: Garbage Storage 450.371: Rubbish Storage 450.372: Cleaning of Garbage and Rubbish Containers 450.374: Disposal Section: continued 450.380: Access to Exits 450.381: Unlocking of Doors 450.382: Evacuation Plan 450.384: Certificate of Inspection 450.390: Noise Levels 450.502: Severability 450.600: Variances
  ⟨.statement, "", .yes, .no, "450.150: Food Service 450.151: Common Cup Prohibited 450.173: Tobacco 450.216: Toxic Materials Identified 450.217: Storage of Toxic Materials 450.301: Necessary Clothing 450.302: Laundry 450.310: Recreational Opportunities 450.311: Recreational Space and Equipment 450.320: Bedroom Size 450.321: Bed Configuration 450.329: Friable Asbestos 450.330: Heating 450.340: Illumination 450.341: Natural Light in Bedrooms 450.343: Electric Fixtures in Bedrooms 450.344: Illumination in Habitable and Occupiable Areas 450.346: Safe Wiring 450.350: Structural Maintenance 450.351: Handrails 450.352: Bathroom Floors and Walls 450.353: Maintenance 450.360: Protective Measures Against Pests 450.361: Extermination 450.370: Garbage Storage 450.371: Rubbish Storage 450.372: Cleaning of Garbage and Rubbish Containers 450.374: Disposal Section: continued 450.380: Access to Exits 450.381: Unlocking of Doors 450.382: Evacuation Plan 450.384: Certificate of Inspection 450.390: Noise Levels 450.502: Severability 450.600: Variances", [], (.fact "450.150: Food Service 450.151: Common Cup Prohibited 450.173: Tobacco 450.216: Toxic Materials Identified 450.217: Storage of Toxic Materials 450.301: Necessary Clothing 450.302: Laundry 450.310: Recreational Opportunities 450.311: Recreational Space and Equipment 450.320: Bedroom Size 450.321: Bed Configuration 450.329: Friable Asbestos 450.330: Heating 450.340: Illumination 450.341: Natural Light in Bedrooms 450.343: Electric Fixtures in Bedrooms 450.344: Illumination in Habitable and Occupiable Areas 450.346: Safe Wiring 450.350: Structural Maintenance 450.351: Handrails 450.352: Bathroom Floors and Walls 450.353: Maintenance 450.360: Protective Measures Against Pests 450.361: Extermination 450.370: Garbage Storage 450.371: Rubbish Storage 450.372: Cleaning of Garbage and Rubbish Containers 450.374: Disposal Section: continued 450.380: Access to Exits 450.381: Unlocking of Doors 450.382: Evacuation Plan 450.384: Certificate of Inspection 450.390: Noise Levels 450.502: Severability 450.600: Variances"), .nonoperative, 52967⟩
]
def art4070 : Article := ⟨4070,"105 CMR 450.141",art4070p0⟩

-- 105 CMR 450.150 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4071p0 : Array Rule := #[
  -- All facilities shall comply with the provisions of 105 CMR 590.000 et seq.: State Sanitary Code Chapter X – Minimum Sanitation Standards for Food Establishments.
  ⟨.duty, "All facilities", .yes, .no, "comply with the provisions of 105 CMR 590.000 et seq.: State Sanitary Code Chapter X – Minimum Sanitation Standards for Food Establishments", [], (.fact "comply with the provisions of 105 CMR 590.000 et seq.: State Sanitary Code Chapter X – Minimum Sanitation Standards for Food Establishments"), .review, 52968⟩
]
def art4071 : Article := ⟨4071,"105 CMR 450.150",art4071p0⟩

-- 105 CMR 450.151 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4072p0 : Array Rule := #[
  -- Common drinking cups are prohibited.
  ⟨.ban, "Common drinking cups", .yes, .no, "Common drinking cups are prohibited.", [], (.fact "Common drinking cups are prohibited."), .review, 52969⟩
]
def art4072 : Article := ⟨4072,"105 CMR 450.151",art4072p0⟩

-- 105 CMR 450.173 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4073p0 : Array Rule := #[
  -- Employees and residents shall not use tobacco in any form within a facility.
  ⟨.ban, "Employees and residents", .yes, .no, "use tobacco in any form within a facility", [], (.fact "use tobacco in any form within a facility"), .draft, 52970⟩
]
def art4073 : Article := ⟨4073,"105 CMR 450.173",art4073p0⟩

-- 105 CMR 450.216 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4074p0 : Array Rule := #[
  -- Poisonous and toxic materials shall be prominently identified and used only in such manner and under such conditions as will not contaminate food or constitute a hazard to employees or residents.
  ⟨.duty, "Poisonous and toxic materials", .yes, .no, "be prominently identified and used only in such manner and under such conditions as will not contaminate food or constitute a hazard to employees or residents", [], (.fact "be prominently identified and used only in such manner and under such conditions as will not contaminate food or constitute a hazard to employees or residents"), .review, 52971⟩
]
def art4074 : Article := ⟨4074,"105 CMR 450.216",art4074p0⟩

-- 105 CMR 450.217 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4075p0 : Array Rule := #[
  -- When not in use, toxic materials shall be stored in labeled containers in cabinets equipped with locks which are used forno otherpurpose.
  ⟨.duty, "toxic materials", (.fact "When not in use"), .no, "be stored in labeled containers in cabinets equipped with locks which are used forno otherpurpose", [], (.fact "be stored in labeled containers in cabinets equipped with locks which are used forno otherpurpose"), .review, 52972⟩,
  -- Disinfectants, sanitizers and other cleaning compounds shall not be stored in the same cabinet or area of the room with insecticides, rodenticides, or other poisonous materials.
  ⟨.ban, "Disinfectants, sanitizers and other cleaning compounds", .yes, .no, "be stored in the same cabinet or area of the room with insecticides, rodenticides, or other poisonous materials", [], (.fact "be stored in the same cabinet or area of the room with insecticides, rodenticides, or other poisonous materials"), .review, 52973⟩
]
def art4075 : Article := ⟨4075,"105 CMR 450.217",art4075p0⟩

-- 105 CMR 450.301 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4076p0 : Array Rule := #[
  -- Each resident shallbe provided with adequate clothing to preserve health and comfort at all times of the year.
  ⟨.statement, "", .yes, .no, "Each resident shallbe provided with adequate clothing to preserve health and comfort at all times of the year.", [], (.fact "Each resident shallbe provided with adequate clothing to preserve health and comfort at all times of the year."), .nonoperative, 52974⟩
]
def art4076 : Article := ⟨4076,"105 CMR 450.301",art4076p0⟩

-- 105 CMR 450.302 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4077p0 : Array Rule := #[
  -- Each resident shall be provided access onno less than a weekly basis, to adequate laundry facilities for the purpose of washing personal laundry.
  ⟨.duty, "Each resident", .yes, .no, "be provided access onno less than a weekly basis, to adequate laundry facilities for the purpose of washing personal laundry", [], (.fact "be provided access onno less than a weekly basis, to adequate laundry facilities for the purpose of washing personal laundry"), .review, 52975⟩,
  -- If access to laundry facilities cannot be provided to the resident, the administrator shall provide at a minimum, weekly laundry service.
  ⟨.ban, "", (.fact "If access to laundry facilities"), .no, "be provided to the resident, the administrator shall provide at a minimum, weekly laundry service", [], (.fact "be provided to the resident, the administrator shall provide at a minimum, weekly laundry service"), .review, 52976⟩
]
def art4077 : Article := ⟨4077,"105 CMR 450.302",art4077p0⟩

-- 105 CMR 450.310 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4078p0 : Array Rule := #[
  -- Each resident shall be afforded a variety of opportunities for recreation and exercise sufficient for personal enjoyment and physical exercise outside of his bedroom.
  ⟨.duty, "Each resident", .yes, .no, "be afforded a variety of opportunities for recreation and exercise sufficient for personal enjoyment and physical exercise outside of his bedroom", [], (.fact "be afforded a variety of opportunities for recreation and exercise sufficient for personal enjoyment and physical exercise outside of his bedroom"), .review, 52977⟩,
  -- Outdoor exercise and recreation shall be provided when weather permits.
  ⟨.duty, "Outdoor exercise and recreation", (.fact "when weather permits"), .no, "be provided", [], (.fact "be provided"), .review, 52978⟩
]
def art4078 : Article := ⟨4078,"105 CMR 450.310",art4078p0⟩

-- 105 CMR 450.311 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4079p0 : Array Rule := #[
  -- The facilityshall provide the residents with indoor and outdoor space and equipment that is clean, safe and adequate for active sports.
  ⟨.statement, "", .yes, .no, "The facilityshall provide the residents with indoor and outdoor space and equipment that is clean, safe and adequate for active sports.", [], (.fact "The facilityshall provide the residents with indoor and outdoor space and equipment that is clean, safe and adequate for active sports."), .nonoperative, 52979⟩
]
def art4079 : Article := ⟨4079,"105 CMR 450.311",art4079p0⟩

-- 105 CMR 450.320 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4080p0 : Array Rule := #[
  -- A single occupancy bedroom shall contain at least 70 square feet of floor space.
  ⟨.duty, "A single occupancy bedroom", .yes, .no, "contain at least 70 square feet of floor space", [], (.fact "contain at least 70 square feet of floor space"), .draft, 52980⟩,
  -- A multiple occupancy bedroom shall contain at least 50 square feet of floor space for each occupant.
  ⟨.duty, "A multiple occupancy bedroom", .yes, .no, "contain at least 50 square feet of floor space for each occupant", [], (.fact "contain at least 50 square feet of floor space for each occupant"), .draft, 52981⟩,
  -- Measurements shall be calculated on the basis of total habitable room area, which does not include areas where floor-to-ceiling height is less than eight feet.
  ⟨.duty, "Measurements", (.fact "where floor-to-ceiling height is less than eight feet"), .no, "be calculated on the basis of total habitable room area, which does not include areas", [⟨"less than eight feet",.lt,8,1,"feet"⟩], (.fact "be calculated on the basis of total habitable room area, which does not include areas"), .review, 52982⟩
]
def art4080 : Article := ⟨4080,"105 CMR 450.320",art4080p0⟩

-- 105 CMR 450.321 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4081p0 : Array Rule := #[
  -- Beds shall be configured to provide a minimum of three feet between residents if single decked and 4½ feet if double decked.
  ⟨.duty, "Beds", (.fact "if single decked and 4½ feet if double decked"), .no, "be configured to provide a minimum of three feet between residents", [], (.fact "be configured to provide a minimum of three feet between residents"), .review, 52983⟩,
  -- A distance of at least six feet shall be provided between the heads of sleepers.
  ⟨.duty, "A distance of at least six feet", .yes, .no, "be provided between the heads of sleepers", [⟨"at least six feet",.ge,6,1,"feet"⟩], (.fact "be provided between the heads of sleepers"), .review, 52984⟩,
  -- Triple bunks are prohibited.
  ⟨.ban, "Triple bunks", .yes, .no, "Triple bunks are prohibited.", [], (.fact "Triple bunks are prohibited."), .review, 52985⟩
]
def art4081 : Article := ⟨4081,"105 CMR 450.321",art4081p0⟩

-- 105 CMR 450.329 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4082p0 : Array Rule := #[
  -- All asbestos containing material shallbemaintained in good repair and free of any defects including, but not limited to, holes, cracks, tears or any looseness that may allow the release of asbestos dust, or any powdered, crumbled or pulverized asbestos material.
  ⟨.permission, "All asbestos containing material shallbemaintained in good repair and free of any defects including, but not limited to, holes, cracks, tears or any looseness", (.fact "that"), .no, "allow the release of asbestos dust, or any powdered, crumbled or pulverized asbestos material", [], (.fact "allow the release of asbestos dust, or any powdered, crumbled or pulverized asbestos material"), .review, 52986⟩,
  -- Any violation of 105 CMR 450.329 shall be corrected in accordance with regulations of the Department of Environmental Protection appearing at 310 CMR 7.15 and the regulations of the Department of Labor and Workforce Development appearing at 453 CMR 6.00 and with any other applicable statutes and regulations.
  ⟨.duty, "Any violation of 105 CMR 450.329", .yes, .no, "be corrected in accordance with regulations of the Department of Environmental Protection appearing at 310 CMR 7.15 and the regulations of the Department of Labor and Workforce Development appearing at 453 CMR 6.00 and with any other applicable statutes and regulations", [], (.fact "be corrected in accordance with regulations of the Department of Environmental Protection appearing at 310 CMR 7.15 and the regulations of the Department of Labor and Workforce Development appearing at 453 CMR 6.00 and with any other applicable statutes and regulations"), .review, 52987⟩
]
def art4082 : Article := ⟨4082,"105 CMR 450.329",art4082p0⟩

-- 105 CMR 450.330 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4083p0 : Array Rule := #[
  -- Each facility shall provide heat for every bed room, bathroom and toilet compartment, and other habitable area, at a temperature of at least 68°F between 7:00 A.M. and 11:00 P.M. and at least 64°F between 11:01 P.M. and 6:59 A.M., every day other than during the period of June 15th through th September 15 , in each year.
  ⟨.duty, "Each facility", .yes, (.fact "other than during the period of June 15th through th September 15 , in each year"), "provide heat for every bed room, bathroom and toilet compartment, and other habitable area, at a temperature of at least 68°F between 7:00 A.M. and 11:00 P.M. and at least 64°F between 11:01 P.M. and 6:59 A.M., every day", [], (.fact "provide heat for every bed room, bathroom and toilet compartment, and other habitable area, at a temperature of at least 68°F between 7:00 A.M. and 11:00 P.M. and at least 64°F between 11:01 P.M. and 6:59 A.M., every day"), .review, 52988⟩,
  -- The temperature shall at no time exceed 78OF during the heating season.
  ⟨.duty, "The temperature", .yes, .no, "at no time exceed 78OF during the heating season", [], (.fact "at no time exceed 78OF during the heating season"), .draft, 52989⟩,
  -- For each degree less than -15°F that the temperature falls, the minimum temperature requirements may likewise be reduced by 1°F.
  ⟨.permission, "For each degree less than -15°F", (.fact "that the temperature falls, the minimum temperature requirements"), .no, "likewise be reduced by 1°F", [], (.fact "likewise be reduced by 1°F"), .review, 52990⟩,
  -- The temperature shallbe read at a height of three feet above floor level at any point in the room more than two feet from the inside of every exterior wall.
  ⟨.statement, "", .yes, .no, "The temperature shallbe read at a height of three feet above floor level at any point in the room more than two feet from the inside of every exterior wall.", [⟨"more than two feet",.gt,2,1,"feet"⟩], (.fact "The temperature shallbe read at a height of three feet above floor level at any point in the room more than two feet from the inside of every exterior wall."), .nonoperative, 52991⟩
]
def art4083 : Article := ⟨4083,"105 CMR 450.330",art4083p0⟩

-- 105 CMR 450.340 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4084p0 : Array Rule := #[
  -- Each facility shall provide natural and artificial illumination for eachhabitable space in accordance with 780 CMR: The State Building Code and 105 CMR 450.341 through 105 CMR 450.346.
  ⟨.duty, "Each facility", .yes, .no, "provide natural and artificial illumination for eachhabitable space in accordance with 780 CMR: The State Building Code and 105 CMR 450.341 through 105 CMR 450.346", [], (.fact "provide natural and artificial illumination for eachhabitable space in accordance with 780 CMR: The State Building Code and 105 CMR 450.341 through 105 CMR 450.346"), .review, 52992⟩
]
def art4084 : Article := ⟨4084,"105 CMR 450.340",art4084p0⟩

-- 105 CMR 450.341 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4085p0 : Array Rule := #[
  -- Each bedroom shall be located so that each resident can see natural light from his/her bedroom.
  ⟨.duty, "Each bedroom", .yes, .no, "be located so that each resident can see natural light from his/her bedroom", [], (.fact "be located so that each resident can see natural light from his/her bedroom"), .review, 52993⟩
]
def art4085 : Article := ⟨4085,"105 CMR 450.341",art4085p0⟩

-- 105 CMR 450.343 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4086p0 : Array Rule := #[
  -- Each bedroom shall contain for each resident, at least one wall convenience electric outlet and at least one electric light fixture containing a bulb of at least 60 watts that is conveniently located for reading, providing at least 100 foot-candles at desk level.
  ⟨.duty, "Each bedroom", .yes, .no, "contain for each resident, at least one wall convenience electric outlet and at least one electric light fixture containing a bulb of at least 60 watts that is conveniently located for reading, providing at least 100 foot-candles at desk level", [], (.fact "contain for each resident, at least one wall convenience electric outlet and at least one electric light fixture containing a bulb of at least 60 watts that is conveniently located for reading, providing at least 100 foot-candles at desk level"), .review, 52994⟩
]
def art4086 : Article := ⟨4086,"105 CMR 450.343",art4086p0⟩

-- 105 CMR 450.344 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4087p0 : Array Rule := #[
  -- Each facility shall have working electric fixtures, with bulbs, located so that illumination is available for the safe and reasonable use of every laundry, stairs, bathroom or toilet room, food service department, pantry, foyer, community corridor, recreation area, closet, and storage space.
  ⟨.duty, "Each facility", .yes, .no, "have working electric fixtures, with bulbs, located so that illumination is available for the safe and reasonable use of every laundry, stairs, bathroom or toilet room, food service department, pantry, foyer, community corridor, recreation area, closet, and storage space", [], (.fact "have working electric fixtures, with bulbs, located so that illumination is available for the safe and reasonable use of every laundry, stairs, bathroom or toilet room, food service department, pantry, foyer, community corridor, recreation area, closet, and storage space"), .review, 52995⟩
]
def art4087 : Article := ⟨4087,"105 CMR 450.344",art4087p0⟩

-- 105 CMR 450.346 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4088p0 : Array Rule := #[
  -- No wiring shall lie under a rug or other floor covering, nor extend through a doorway or other opening in a structural element.
  ⟨.ban, "wiring", .yes, .no, "lie under a rug or other floor covering, nor extend through a doorway or other opening in a structural element", [], (.fact "lie under a rug or other floor covering, nor extend through a doorway or other opening in a structural element"), .review, 52996⟩,
  -- No temporary wiring shall be used or made available for use by residents or employees;
  ⟨.ban, "temporary wiring", .yes, .no, "be used or made available for use by residents or employees", [], (.fact "be used or made available for use by residents or employees"), .review, 52997⟩,
  -- provided, that extension cords which connect portable electric appliances to convenience outlets within the same room shall not be considered temporary wiring.
  ⟨.construction, "provided", (.fact "that extension cords which connect portable electric appliances to convenience outlets within the same room"), .no, "be considered temporary wiring", [], (.fact "be considered temporary wiring"), .review, 52998⟩
]
def art4088 : Article := ⟨4088,"105 CMR 450.346",art4088p0⟩

-- 105 CMR 450.350 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4089p0 : Array Rule := #[
  -- The foundations, floors, walls, doors, windows, ceiling, roofs, staircases, porches, chimneys, and other structural elements of the facility shall be maintained so that the facility excludes wind, rain, snow, and is rodent-proof, watertight and free from chronic dampness, weathertight, in good repair, and in every way fit for the use intended.
  ⟨.duty, "The foundations, floors, walls, doors, windows, ceiling, roofs, staircases, porches, chimneys, and other structural elements of the facility", .yes, .no, "be maintained so that the facility excludes wind, rain, snow, and is rodent-proof, watertight and free from chronic dampness, weathertight, in good repair, and in every way fit for the use intended", [], (.fact "be maintained so that the facility excludes wind, rain, snow, and is rodent-proof, watertight and free from chronic dampness, weathertight, in good repair, and in every way fit for the use intended"), .review, 52999⟩,
  -- Further, every interior structural element shall be maintained free from holes, cracks, loose plaster, or other defect which renders the area difficult to keep clean, or which constitutes an accident hazard or provides insect or rodent harborage.
  ⟨.duty, "Further, every interior structural element", .yes, .no, "be maintained free from holes, cracks, loose plaster, or other defect which renders the area difficult to keep clean, or which constitutes an accident hazard or provides insect or rodent harborage", [], (.fact "be maintained free from holes, cracks, loose plaster, or other defect which renders the area difficult to keep clean, or which constitutes an accident hazard or provides insect or rodent harborage"), .review, 53000⟩
]
def art4089 : Article := ⟨4089,"105 CMR 450.350",art4089p0⟩

-- 105 CMR 450.351 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4090p0 : Array Rule := #[
  -- Asafe handrailand supportingbaluster or other protective device shall be provided on both sides of every stairway meeting the requirements of 780 CMR: The State Building Code.
  ⟨.duty, "Asafe handrailand supportingbaluster or other protective device", .yes, .no, "be provided on both sides of every stairway meeting the requirements of 780 CMR: The State Building Code", [], (.fact "be provided on both sides of every stairway meeting the requirements of 780 CMR: The State Building Code"), .review, 53001⟩
]
def art4090 : Article := ⟨4090,"105 CMR 450.351",art4090p0⟩

-- 105 CMR 450.352 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4091p0 : Array Rule := #[
  -- The floors of every bathroom or toilet compartment and the walls to a height of 48" of every bathing place shall be constructed of non-absorbent material that is easily cleanable.
  ⟨.duty, "The floors of every bathroom or toilet compartment and the walls to a height of 48\" of every bathing place", .yes, .no, "be constructed of non-absorbent material that is easily cleanable", [], (.fact "be constructed of non-absorbent material that is easily cleanable"), .review, 53002⟩
]
def art4091 : Article := ⟨4091,"105 CMR 450.352",art4091p0⟩

-- 105 CMR 450.353 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4092p0 : Array Rule := #[
  -- The interior and exterior of the facility shall be maintained in good repair and in a safe, clean, orderly and sanitary condition, free from accumulation of dirt, garbage and rubbish.
  ⟨.duty, "The interior and exterior of the facility", .yes, .no, "be maintained in good repair and in a safe, clean, orderly and sanitary condition, free from accumulation of dirt, garbage and rubbish", [], (.fact "be maintained in good repair and in a safe, clean, orderly and sanitary condition, free from accumulation of dirt, garbage and rubbish"), .review, 53003⟩
]
def art4092 : Article := ⟨4092,"105 CMR 450.353",art4092p0⟩

-- 105 CMR 450.360 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4093p0 : Array Rule := #[
  -- Effective measures shall be taken to protect against the entrance of, and the breedingor presence on the premises of rodents, flies, roaches, and other vermin and pests into the facility, and to exterminate such pests when they exist.
  ⟨.duty, "Effective measures", (.fact "when they exist"), .no, "be taken to protect against the entrance of, and the breedingor presence on the premises of rodents, flies, roaches, and other vermin and pests into the facility, and to exterminate such pests", [], (.fact "be taken to protect against the entrance of, and the breedingor presence on the premises of rodents, flies, roaches, and other vermin and pests into the facility, and to exterminate such pests"), .review, 53004⟩
]
def art4093 : Article := ⟨4093,"105 CMR 450.360",art4093p0⟩

-- 105 CMR 450.361 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4094p0 : Array Rule := #[
  -- Extermination shall be accomplished by eliminating the harborage places of insects and rodents, by removing or making inaccessible, materials that may serve as their food or breeding ground, by poisoning, spraying, fumigating, trapping, or by any other recognized and legalpestelimination method.
  ⟨.duty, "Extermination", .yes, .no, "be accomplished by eliminating the harborage places of insects and rodents, by removing or making inaccessible, materials that may serve as their food or breeding ground, by poisoning, spraying, fumigating, trapping, or by any other recognized and legalpestelimination method", [], (.fact "be accomplished by eliminating the harborage places of insects and rodents, by removing or making inaccessible, materials that may serve as their food or breeding ground, by poisoning, spraying, fumigating, trapping, or by any other recognized and legalpestelimination method"), .review, 53005⟩,
  -- Extermination shall be undertaken in a manner that is not hazardous to the health of residents or employees, and only by a person licensed to apply pesticides pursuant to M.G.L. c. 132B, § 10.
  ⟨.duty, "Extermination", .yes, .no, "be undertaken in a manner that is not hazardous to the health of residents or employees, and only by a person licensed to apply pesticides pursuant to M.G.L. c. 132B, § 10", [], (.fact "be undertaken in a manner that is not hazardous to the health of residents or employees, and only by a person licensed to apply pesticides pursuant to M.G.L. c. 132B, § 10"), .review, 53006⟩
]
def art4094 : Article := ⟨4094,"105 CMR 450.361",art4094p0⟩

-- 105 CMR 450.370 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4095p0 : Array Rule := #[
  -- Garbage or mixed garbage and rubbish shall be stored in a sanitary manner in watertight easily cleanable receptacles of metal or other durable non-absorbent material.
  ⟨.duty, "Garbage or mixed garbage and rubbish", .yes, .no, "be stored in a sanitary manner in watertight easily cleanable receptacles of metal or other durable non-absorbent material", [], (.fact "be stored in a sanitary manner in watertight easily cleanable receptacles of metal or other durable non-absorbent material"), .review, 53007⟩,
  -- The receptacles shall have tight-fitting covers and be inaccessible to insects and rodents.
  ⟨.duty, "The receptacles", .yes, .no, "have tight-fitting covers and be inaccessible to insects and rodents", [], (.fact "have tight-fitting covers and be inaccessible to insects and rodents"), .review, 53008⟩
]
def art4095 : Article := ⟨4095,"105 CMR 450.370",art4095p0⟩

-- 105 CMR 450.371 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4096p0 : Array Rule := #[
  -- All rubbish shall be stored in a sanitary manner in rooms, enclosures, areas or containers which are adequate for the storage of all rubbish accumulating between periods of removal from the premises, and are constructed or lined with metal or other durable material which is non-absorbent, easily cleanable, and insect and rodent-proof.
  ⟨.duty, "All rubbish", .yes, .no, "be stored in a sanitary manner in rooms, enclosures, areas or containers which are adequate for the storage of all rubbish accumulating between periods of removal from the premises, and are constructed or lined with metal or other durable material which is non-absorbent, easily cleanable, and insect and rodent-proof", [], (.fact "be stored in a sanitary manner in rooms, enclosures, areas or containers which are adequate for the storage of all rubbish accumulating between periods of removal from the premises, and are constructed or lined with metal or other durable material which is non-absorbent, easily cleanable, and insect and rodent-proof"), .review, 53009⟩
]
def art4096 : Article := ⟨4096,"105 CMR 450.371",art4096p0⟩

-- 105 CMR 450.372 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4097p0 : Array Rule := #[
  -- Each container, room or area used to store garbage or rubbish shall be thoroughly cleaned after each emptying or removal of garbage or rubbish.
  ⟨.duty, "Each container, room or area used to store garbage or rubbish", .yes, .no, "be thoroughly cleaned after each emptying or removal of garbage or rubbish", [], (.fact "be thoroughly cleaned after each emptying or removal of garbage or rubbish"), .review, 53010⟩,
  -- Each container shall be cleaned on the inside and outside in a way that does not contaminate food, equipment, utensils, or food preparation areas.
  ⟨.duty, "Each container", .yes, .no, "be cleaned on the inside and outside in a way that does not contaminate food, equipment, utensils, or food preparation areas", [], (.fact "be cleaned on the inside and outside in a way that does not contaminate food, equipment, utensils, or food preparation areas"), .review, 53011⟩,
  -- Suitable facilities and equipment, including hot water and detergent, shall be provided and used for washing such containers, rooms and areas.
  ⟨.duty, "Suitable facilities and equipment, including hot water and detergent", .yes, .no, "be provided and used for washing such containers, rooms and areas", [], (.fact "be provided and used for washing such containers, rooms and areas"), .review, 53012⟩
]
def art4097 : Article := ⟨4097,"105 CMR 450.372",art4097p0⟩

-- 105 CMR 450.374 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4098p0 : Array Rule := #[
  -- All garbage and rubbish shall be disposed of with sufficient frequency and in such manner as to prevent the creation of objectionable conditions, such as odor or the breeding of insects and rodents.
  ⟨.duty, "All garbage and rubbish", .yes, .no, "be disposed of with sufficient frequency and in such manner as to prevent the creation of objectionable conditions, such as odor or the breeding of insects and rodents", [], (.fact "be disposed of with sufficient frequency and in such manner as to prevent the creation of objectionable conditions, such as odor or the breeding of insects and rodents"), .review, 53013⟩,
  -- In sleeping rooms, kitchens, and other habitable areas, daily removal must occur.
  ⟨.duty, "In sleeping rooms, kitchens, and other habitable areas, daily removal", .yes, .no, "occur", [], (.fact "occur"), .review, 53014⟩,
  -- Ultimate disposal of garbage and rubbish shall be accomplished at locations approved by the Department of Environmental Protection.
  ⟨.duty, "Ultimate disposal of garbage and rubbish", .yes, .no, "be accomplished at locations approved by the Department of Environmental Protection", [], (.fact "be accomplished at locations approved by the Department of Environmental Protection"), .review, 53015⟩
]
def art4098 : Article := ⟨4098,"105 CMR 450.374",art4098p0⟩

-- 105 CMR 450.380 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4099p0 : Array Rule := #[
  -- Each resident and employee shall have immediate access to at least two exit passages in the event of fire or other emergency.
  ⟨.duty, "Each resident and employee", .yes, .no, "have immediate access to at least two exit passages in the event of fire or other emergency", [], (.fact "have immediate access to at least two exit passages in the event of fire or other emergency"), .review, 53016⟩,
  -- Access to common exits or passageways shall not be obstructed by any material or equipment not necessary for security purposes.
  ⟨.ban, "Access to common exits or passageways", .yes, .no, "be obstructed by any material or equipment not necessary for security purposes", [], (.fact "be obstructed by any material or equipment not necessary for security purposes"), .review, 53017⟩,
  -- (See 780 CMR: The State Building Code.)
  ⟨.statement, "", .yes, .no, "(See 780 CMR: The State Building Code.)", [], (.fact "(See 780 CMR: The State Building Code.)"), .nonoperative, 53018⟩
]
def art4099 : Article := ⟨4099,"105 CMR 450.380",art4099p0⟩

-- 105 CMR 450.381 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4100p0 : Array Rule := #[
  -- Each facility shall have a system whereby all doors may be promptly unlocked to allow the rapid exit of the occupants in the event of fire or other emergency.
  ⟨.duty, "Each facility", .yes, .no, "have a system whereby all doors may be promptly unlocked to allow the rapid exit of the occupants in the event of fire or other emergency", [], (.fact "have a system whereby all doors may be promptly unlocked to allow the rapid exit of the occupants in the event of fire or other emergency"), .review, 53019⟩
]
def art4100 : Article := ⟨4100,"105 CMR 450.381",art4100p0⟩

-- 105 CMR 450.382 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4101p0 : Array Rule := #[
  -- Each facility shall have a writtenand rehearsed planfor fire and emergency evacuation.
  ⟨.duty, "Each facility", .yes, .no, "have a writtenand rehearsed planfor fire and emergency evacuation", [], (.fact "have a writtenand rehearsed planfor fire and emergency evacuation"), .review, 53020⟩,
  -- Said plan shall be submitted to the local fire department with a request for review and approval.
  ⟨.duty, "Said plan", .yes, .no, "be submitted to the local fire department with a request for review and approval", [], (.fact "be submitted to the local fire department with a request for review and approval"), .review, 53021⟩
]
def art4101 : Article := ⟨4101,"105 CMR 450.382",art4101p0⟩

-- 105 CMR 450.384 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4102p0 : Array Rule := #[
  -- Each facility shall have a current Certificate of Inspection.
  ⟨.duty, "Each facility", .yes, .no, "have a current Certificate of Inspection", [], (.fact "have a current Certificate of Inspection"), .draft, 53022⟩,
  -- (See 780 CMR: The State Building Code.)
  ⟨.statement, "", .yes, .no, "(See 780 CMR: The State Building Code.)", [], (.fact "(See 780 CMR: The State Building Code.)"), .nonoperative, 53023⟩
]
def art4102 : Article := ⟨4102,"105 CMR 450.384",art4102p0⟩

-- 105 CMR 450.390 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4103p0 : Array Rule := #[
  -- Noise levels shall be kept to a level not psychologically or physically harmful to the residents.
  ⟨.duty, "Noise levels", .yes, .no, "be kept to a level not psychologically or physically harmful to the residents", [], (.fact "be kept to a level not psychologically or physically harmful to the residents"), .review, 53024⟩
]
def art4103 : Article := ⟨4103,"105 CMR 450.390",art4103p0⟩

-- 105 CMR 450.502 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4104p0 : Array Rule := #[
  -- The Provisions of105 CMR 450.000 are severable.
  ⟨.construction, "The Provisions of105 CMR 450.000", .yes, .no, "The Provisions of105 CMR 450.000 are severable.", [], (.fact "The Provisions of105 CMR 450.000 are severable."), .review, 53025⟩,
  -- If any provision shall be determined invalid by any court, such provision shall be null and void and such determination shall not affect or impair any of the remaining provisions.
  ⟨.duty, "", (.fact "If any provision"), .no, "be determined invalid by any court, such provision shall be null and void and such determination shall not affect or impair any of the remaining provisions", [], (.fact "be determined invalid by any court, such provision shall be null and void and such determination shall not affect or impair any of the remaining provisions"), .review, 53026⟩
]
def art4104 : Article := ⟨4104,"105 CMR 450.502",art4104p0⟩

-- 105 CMR 450.600 https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
def art4105p0 : Array Rule := #[
  -- The Commissioner or his/her designee may vary the application of any provision of 105 CMR 450.000 with respect to any particular case when in his/her opinion, the enforcement thereof would do manifest injustice;
  ⟨.permission, "The Commissioner or his/her designee", (.fact "when in his/her opinion, the enforcement thereof would do manifest injustice"), .no, "vary the application of any provision of 105 CMR 450.000 with respect to any particular case", [], (.fact "vary the application of any provision of 105 CMR 450.000 with respect to any particular case"), .review, 53027⟩,
  -- provided that the decision of the Department shall not conflict with the spirit of these minimum standards or an other applicable statute, code or regulation.
  ⟨.ban, "", (.fact "provided that the decision of the Department"), .no, "conflict with the spirit of these minimum standards or an other applicable statute, code or regulation", [], (.fact "conflict with the spirit of these minimum standards or an other applicable statute, code or regulation"), .review, 53028⟩,
  -- REGULATORY AUTHORITY 105 CMR 450.000: M.G.L. c. 111, §§ 2, 5, and 21.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 105 CMR 450.000: M.G.L. c. 111, §§ 2, 5, and 21.", [], (.fact "REGULATORY AUTHORITY 105 CMR 450.000: M.G.L. c. 111, §§ 2, 5, and 21."), .nonoperative, 53029⟩,
  -- (PAGES 1861 THROUGH 1872 ARE RESERVED FOR FUTURE USE.)
  ⟨.statement, "", .yes, .no, "(PAGES 1861 THROUGH 1872 ARE RESERVED FOR FUTURE USE.)", [], (.fact "(PAGES 1861 THROUGH 1872 ARE RESERVED FOR FUTURE USE.)"), .nonoperative, 53030⟩
]
def art4105 : Article := ⟨4105,"105 CMR 450.600",art4105p0⟩

-- 105 CMR 451.001 https://www.mass.gov/regulations/105-CMR-45100-minimum-health-and-sanitation-standards-and-inspection-procedures-for-correctional-facilities
def art4106p0 : Array Rule := #[
  -- Whereas, the Department is required by M.G.L. c. 111, § 5 to take cognizance of the health, comfort and convenience of all citizens of the Commonwealth and toadvisethegovernment concerning the location and other sanitary condition of any public institution;
  ⟨.statement, "", .yes, .no, "Whereas, the Department is required by M.G.L. c. 111, § 5 to take cognizance of the health, comfort and convenience of all citizens of the Commonwealth and toadvisethegovernment concerning the location and other sanitary condition of any public institution;", [], (.fact "Whereas, the Department is required by M.G.L. c. 111, § 5 to take cognizance of the health, comfort and convenience of all citizens of the Commonwealth and toadvisethegovernment concerning the location and other sanitary condition of any public institution;"), .nonoperative, 53031⟩,
  -- and the Department is required by M.G.L. c. 111, § 21 to make rules for correctional facilities and detention centers regarding the care and use of eating and drinking utensils, bedding, ventilation of buildings, minimum plumbing facilities for human habitation, and for the general health and safety of the detainees;
  ⟨.statement, "", .yes, .no, "and the Department is required by M.G.L. c. 111, § 21 to make rules for correctional facilities and detention centers regarding the care and use of eating and drinking utensils, bedding, ventilation of buildings, minimum plumbing facilities for human habitation, and for the general health and safety of the detainees;", [], (.fact "and the Department is required by M.G.L. c. 111, § 21 to make rules for correctional facilities and detention centers regarding the care and use of eating and drinking utensils, bedding, ventilation of buildings, minimum plumbing facilities for human habitation, and for the general health and safety of the detainees;"), .nonoperative, 53032⟩,
  -- and the Department is in addition required by M.G.L. c. 111, § 20 to inspect each correctional facility twice annually and to report on its findings and recommendations, 105 CMR 451.000 are adopted to establish required minimum standards for correctional facilities under M.G.L. c. 111, § 21;
  ⟨.statement, "", .yes, .no, "and the Department is in addition required by M.G.L. c. 111, § 20 to inspect each correctional facility twice annually and to report on its findings and recommendations, 105 CMR 451.000 are adopted to establish required minimum standards for correctional facilities under M.G.L. c. 111, § 21;", [], (.fact "and the Department is in addition required by M.G.L. c. 111, § 20 to inspect each correctional facility twice annually and to report on its findings and recommendations, 105 CMR 451.000 are adopted to establish required minimum standards for correctional facilities under M.G.L. c. 111, § 21;"), .nonoperative, 53033⟩,
  -- to recommend additional minimum standards necessary to ensure adequate health and sanitation in correctional facilities under M.G.L. c. 111, § 5;and to establish inspectional procedures for a more fair and effective administration of the Department's inspectional and advisory responsibilities under M.G.L. c. 111, §§ 5 and 20.
  ⟨.statement, "", .yes, .no, "to recommend additional minimum standards necessary to ensure adequate health and sanitation in correctional facilities under M.G.L. c. 111, § 5;and to establish inspectional procedures for a more fair and effective administration of the Department's inspectional and advisory responsibilities under M.G.L. c. 111, §§ 5 and 20.", [], (.fact "to recommend additional minimum standards necessary to ensure adequate health and sanitation in correctional facilities under M.G.L. c. 111, § 5;and to establish inspectional procedures for a more fair and effective administration of the Department's inspectional and advisory responsibilities under M.G.L. c. 111, §§ 5 and 20."), .nonoperative, 53034⟩
]
def art4106 : Article := ⟨4106,"105 CMR 451.001",art4106p0⟩

-- 105 CMR 451.002 https://www.mass.gov/regulations/105-CMR-45100-minimum-health-and-sanitation-standards-and-inspection-procedures-for-correctional-facilities
def art4107p0 : Array Rule := #[
  -- 105 CMR 451.000 are adopted under authority of M.G.L. c. 111, §§ 5, 20 and 21, c. 30A, § 2, c. 270, §§ 21 and 22, and St. 1987, c. 759, § 4.
  ⟨.statement, "", .yes, .no, "105 CMR 451.000 are adopted under authority of M.G.L. c. 111, §§ 5, 20 and 21, c. 30A, § 2, c. 270, §§ 21 and 22, and St. 1987, c. 759, § 4.", [], (.fact "105 CMR 451.000 are adopted under authority of M.G.L. c. 111, §§ 5, 20 and 21, c. 30A, § 2, c. 270, §§ 21 and 22, and St. 1987, c. 759, § 4."), .nonoperative, 53035⟩
]
def art4107 : Article := ⟨4107,"105 CMR 451.002",art4107p0⟩

-- 105 CMR 451.003 https://www.mass.gov/regulations/105-CMR-45100-minimum-health-and-sanitation-standards-and-inspection-procedures-for-correctional-facilities
def art4108p0 : Array Rule := #[
  -- 105 CMR 451.000 shall be known, and may be cited as, 105 CMR 451.000: Minimum Health and Sanitation Standards and Inspection Procedures for Correctional Facilities.
  ⟨.construction, "105 CMR 451.000", .yes, .no, "be known, and may be cited as, 105 CMR 451.000: Minimum Health and Sanitation Standards and Inspection Procedures for Correctional Facilities", [], (.fact "be known, and may be cited as, 105 CMR 451.000: Minimum Health and Sanitation Standards and Inspection Procedures for Correctional Facilities"), .review, 53036⟩
]
def art4108 : Article := ⟨4108,"105 CMR 451.003",art4108p0⟩

-- 105 CMR 451.010 https://www.mass.gov/regulations/105-CMR-45100-minimum-health-and-sanitation-standards-and-inspection-procedures-for-correctional-facilities
def art4109p0 : Array Rule := #[
  -- 105 CMR 451.000 apply to every correctional facility operated by the Department of Correction or the Counties.
  ⟨.scope, "105 CMR 451.000", .yes, .no, "every correctional facility operated by the Department of Correction or the Counties", [], (.fact "every correctional facility operated by the Department of Correction or the Counties"), .review, 53037⟩
]
def art4109 : Article := ⟨4109,"105 CMR 451.010",art4109p0⟩

-- 105 CMR 451.011 https://www.mass.gov/regulations/105-CMR-45100-minimum-health-and-sanitation-standards-and-inspection-procedures-for-correctional-facilities
def art4110p0 : Array Rule := #[
  -- Each correctional facility is required by M.G.L. c. 111, § 21 to comply with Required Minimum Health and Sanitation Standards set forth in 105 CMR 451.101 through 105 CMR451.214 (.100and .200 Series).
  ⟨.statement, "", .yes, .no, "Each correctional facility is required by M.G.L. c. 111, § 21 to comply with Required Minimum Health and Sanitation Standards set forth in 105 CMR 451.101 through 105 CMR451.214 (.100and .200 Series).", [], (.fact "Each correctional facility is required by M.G.L. c. 111, § 21 to comply with Required Minimum Health and Sanitation Standards set forth in 105 CMR 451.101 through 105 CMR451.214 (.100and .200 Series)."), .nonoperative, 53038⟩,
  -- Officials responsible for maintaining correctional facilities are responsible, under M.G.L. c. 111, § 21, for enforcing these Required Standards.
  ⟨.statement, "", .yes, .no, "Officials responsible for maintaining correctional facilities are responsible, under M.G.L. c. 111, § 21, for enforcing these Required Standards.", [], (.fact "Officials responsible for maintaining correctional facilities are responsible, under M.G.L. c. 111, § 21, for enforcing these Required Standards."), .nonoperative, 53039⟩
]
def art4110 : Article := ⟨4110,"105 CMR 451.011",art4110p0⟩

-- 105 CMR 451.012 https://www.mass.gov/regulations/105-CMR-45100-minimum-health-and-sanitation-standards-and-inspection-procedures-for-correctional-facilities
def art4111p0 : Array Rule := #[
  -- In addition, in order to provide physical living conditions adequate to maintain the health and safety of inmates of correctional facilities, the Department, pursuant to M.G.L. c. 111, § 5, recommends that each correctional facility comply with the Recommended Minimum Health and Sanitation Standards set forth in 105 CMR 451.320 through 105 CMR 451.390 (.300 Series).
  ⟨.statement, "", .yes, .no, "In addition, in order to provide physical living conditions adequate to maintain the health and safety of inmates of correctional facilities, the Department, pursuant to M.G.L. c. 111, § 5, recommends that each correctional facility comply with the Recommended Minimum Health and Sanitation Standards set forth in 105 CMR 451.320 through 105 CMR 451.390 (.300 Series).", [], (.fact "In addition, in order to provide physical living conditions adequate to maintain the health and safety of inmates of correctional facilities, the Department, pursuant to M.G.L. c. 111, § 5, recommends that each correctional facility comply with the Recommended Minimum Health and Sanitation Standards set forth in 105 CMR 451.320 through 105 CMR 451.390 (.300 Series)."), .nonoperative, 53040⟩
]
def art4111 : Article := ⟨4111,"105 CMR 451.012",art4111p0⟩

-- 105 CMR 451.013 https://www.mass.gov/regulations/105-CMR-45100-minimum-health-and-sanitation-standards-and-inspection-procedures-for-correctional-facilities
def art4112p0 : Array Rule := #[
  -- 105 CMR 451.400 through 105 CMR 451.411 (.400 Series) set forth procedures to be used by the Department to carry out its inspection and advisory responsibilities under M.G.L. c. 111, §§ 5 and 20, and recommend procedures to be used by individuals responsible for maintaining facilities in responding to the Department's inspections and recommendations.
  ⟨.statement, "", .yes, .no, "105 CMR 451.400 through 105 CMR 451.411 (.400 Series) set forth procedures to be used by the Department to carry out its inspection and advisory responsibilities under M.G.L. c. 111, §§ 5 and 20, and recommend procedures to be used by individuals responsible for maintaining facilities in responding to the Department's inspections and recommendations.", [], (.fact "105 CMR 451.400 through 105 CMR 451.411 (.400 Series) set forth procedures to be used by the Department to carry out its inspection and advisory responsibilities under M.G.L. c. 111, §§ 5 and 20, and recommend procedures to be used by individuals responsible for maintaining facilities in responding to the Department's inspections and recommendations."), .nonoperative, 53041⟩
]
def art4112 : Article := ⟨4112,"105 CMR 451.013",art4112p0⟩

-- 105 CMR 451.020 https://www.mass.gov/regulations/105-CMR-45100-minimum-health-and-sanitation-standards-and-inspection-procedures-for-correctional-facilities
def art4113p0 : Array Rule := #[
  -- Terms as used in 105 CMR451.000 shallbe interpreted as set forth below unless the context or subject matter clearly requires a different interpretation.
  ⟨.statement, "", .yes, .no, "Terms as used in 105 CMR451.000 shallbe interpreted as set forth below unless the context or subject matter clearly requires a different interpretation.", [], (.fact "Terms as used in 105 CMR451.000 shallbe interpreted as set forth below unless the context or subject matter clearly requires a different interpretation."), .nonoperative, 53042⟩,
  -- Words and phrases not expressly defined in 105 CMR 451.000 shallbe interpreted according to the common and approved usage of the language, but technical words and phrases and such others as may have acquired a peculiar and appropriate meaninginsanitaryscience or in Department practice shall be interpreted according to such meaning.
  ⟨.permission, "Words and phrases not expressly defined in 105 CMR 451.000 shallbe interpreted according to the common and approved usage of the language, but technical words and phrases and such others as", .yes, .no, "have acquired a peculiar and appropriate meaninginsanitaryscience or in Department practice shall be interpreted according to such meaning", [], (.fact "have acquired a peculiar and appropriate meaninginsanitaryscience or in Department practice shall be interpreted according to such meaning"), .review, 53043⟩,
  -- Cell means any room or group of rooms within a correctional facility used or intended to be used by a prisoner for living and sleeping.
  ⟨.definition, "Cell", .yes, .no, "any room or group of rooms within a correctional facility used or intended to be used by a prisoner for living and sleeping", [], (.fact "any room or group of rooms within a correctional facility used or intended to be used by a prisoner for living and sleeping"), .review, 53044⟩,
  -- Commissioner means the Commissioner of Public Health appointed pursuant to M.G.L. c. 17, § 2.
  ⟨.definition, "Commissioner", .yes, .no, "the Commissioner of Public Health appointed pursuant to M.G.L. c. 17, § 2", [], (.fact "the Commissioner of Public Health appointed pursuant to M.G.L. c. 17, § 2"), .review, 53045⟩,
  -- Committed Offender means a person convicted of a crime and committed under sentence to a correctional facility.
  ⟨.definition, "Committed Offender", .yes, .no, "a person convicted of a crime and committed under sentence to a correctional facility", [], (.fact "a person convicted of a crime and committed under sentence to a correctional facility"), .review, 53046⟩,
  -- Correctional Facility means any building, enclosure, space or structure used for the custody, control, and rehabilitation of committed offenders and of such other persons as may be placed in custody therein in accordance with law, as defined by M.G.L. c. 125, § 1. "Correctional facility" includes state and county correctional facilities, but does not include facilities operated under the jurisdiction of the Department of Youth Services.
  ⟨.definition, "Correctional Facility", .yes, .no, "any building, enclosure, space or structure used for the custody, control, and rehabilitation of committed offenders and of such other persons as may be placed in custody therein in accordance with law, as defined by M.G.L. c. 125, § 1. \"Correctional facility\" includes state and county correctional facilities, but does not include facilities operated under the jurisdiction of the Department of Youth Services", [], (.fact "any building, enclosure, space or structure used for the custody, control, and rehabilitation of committed offenders and of such other persons as may be placed in custody therein in accordance with law, as defined by M.G.L. c. 125, § 1. \"Correctional facility\" includes state and county correctional facilities, but does not include facilities operated under the jurisdiction of the Department of Youth Services"), .review, 53047⟩,
  -- Corrosion-ResistantMaterialmeansa material which maintains its original surface characteristicsunder prolonged influence of food, cleaning compounds, and sanitizingsolutions whichmaycome in contact with it.
  ⟨.statement, "", .yes, .no, "Corrosion-ResistantMaterialmeansa material which maintains its original surface characteristicsunder prolonged influence of food, cleaning compounds, and sanitizingsolutions whichmaycome in contact with it.", [], (.fact "Corrosion-ResistantMaterialmeansa material which maintains its original surface characteristicsunder prolonged influence of food, cleaning compounds, and sanitizingsolutions whichmaycome in contact with it."), .nonoperative, 53048⟩,
  -- Department means the Department of Public Health established pursuant to M.G.L. c. 17.
  ⟨.definition, "Department", .yes, .no, "the Department of Public Health established pursuant to M.G.L. c. 17", [], (.fact "the Department of Public Health established pursuant to M.G.L. c. 17"), .review, 53049⟩,
  -- Detainee means a person placed in custody in a correctional facility who is accused ofa crime but not yet tried.
  ⟨.definition, "Detainee", .yes, .no, "a person placed in custody in a correctional facility who is accused ofa crime but not yet tried", [], (.fact "a person placed in custody in a correctional facility who is accused ofa crime but not yet tried"), .draft, 53050⟩,
  -- EasilyCleanablemeansreadilyaccessible and of such material and finish, and so fabricated that residue may be completely removed by normal cleaning methods.
  ⟨.permission, "EasilyCleanablemeansreadilyaccessible and of such material and finish, and so fabricated", (.fact "that residue"), .no, "be completely removed by normal cleaning methods", [], (.fact "be completely removed by normal cleaning methods"), .review, 53051⟩,
  -- Employee means any person who works in correctional facility, but who is not an inmate.
  ⟨.definition, "Employee", .yes, .no, "any person who works in correctional facility, but who is not an inmate", [], (.fact "any person who works in correctional facility, but who is not an inmate"), .draft, 53052⟩,
  -- Existing Facility means a correctionalfacilityinoperationonthe effective date of 105 CMR 451.000. but does not include portions of the facility not inoperationon the effective date of 105 CMR 451.000, nor a facility or portion of a facility temporarily taken out of use after the effective date of 105 CMR 451.000 for major construction or renovations.
  ⟨.definition, "Existing Facility", .yes, .no, "a correctionalfacilityinoperationonthe effective date of 105 CMR 451.000. but does not include portions of the facility not inoperationon the effective date of 105 CMR 451.000, nor a facility or portion of a facility temporarily taken out of use after the effective date of 105 CMR 451.000 for major construction or renovations", [], (.fact "a correctionalfacilityinoperationonthe effective date of 105 CMR 451.000. but does not include portions of the facility not inoperationon the effective date of 105 CMR 451.000, nor a facility or portion of a facility temporarily taken out of use after the effective date of 105 CMR 451.000 for major construction or renovations"), .review, 53053⟩,
  -- Exterminate means to eliminate insects and rodents.
  ⟨.definition, "Exterminate", .yes, .no, "to eliminate insects and rodents", [], (.fact "to eliminate insects and rodents"), .review, 53054⟩,
  -- Facility means a state or county correctional facility.
  ⟨.definition, "Facility", .yes, .no, "a state or county correctional facility", [], (.fact "a state or county correctional facility"), .review, 53055⟩,
  -- Fire Retardant means having or providing comparatively low flammability or flame spread properties.
  ⟨.definition, "Fire Retardant", .yes, .no, "having or providing comparatively low flammability or flame spread properties", [], (.fact "having or providing comparatively low flammability or flame spread properties"), .review, 53056⟩,
  -- Food Service Department means the food preparation, storage and service areas of a correctional facility.
  ⟨.definition, "Food Service Department", .yes, .no, "the food preparation, storage and service areas of a correctional facility", [], (.fact "the food preparation, storage and service areas of a correctional facility"), .review, 53057⟩,
  -- Garbage means the animal, vegetable, or other organic waste resulting from the handling, preparing, cooking, consumption or cultivation of food, and containers and cans which have contained food, unless such containers and cans have been cleaned or prepared for recycling.
  ⟨.definition, "Garbage", .yes, (.fact "unless such containers and cans have been cleaned or prepared for recycling"), "the animal, vegetable, or other organic waste resulting from the handling, preparing, cooking, consumption or cultivation of food, and containers and cans which have contained food", [], (.fact "the animal, vegetable, or other organic waste resulting from the handling, preparing, cooking, consumption or cultivation of food, and containers and cans which have contained food"), .review, 53058⟩,
  -- Habitable Space means any space used or intended to be used for living, sleeping, cooking, or eating purposes.
  ⟨.definition, "Habitable Space", .yes, .no, "any space used or intended to be used for living, sleeping, cooking, or eating purposes", [], (.fact "any space used or intended to be used for living, sleeping, cooking, or eating purposes"), .review, 53059⟩,
  -- Inmate means a committed offender, detainee, or such other person as is placed in custody in a correctional facility.
  ⟨.definition, "Inmate", .yes, .no, "a committed offender, detainee, or such other person as is placed in custody in a correctional facility", [], (.fact "a committed offender, detainee, or such other person as is placed in custody in a correctional facility"), .review, 53060⟩,
  -- Jail or House of Correction means any correctional facility operated by one of the counties of the Commonwealth.
  ⟨.definition, "Jail or House of Correction", .yes, .no, "any correctional facility operated by one of the counties of the Commonwealth", [], (.fact "any correctional facility operated by one of the counties of the Commonwealth"), .draft, 53061⟩,
  -- Newfacilitymeans any facility first used as a correctional facility after the effective date of105 CMR 451.000.
  ⟨.statement, "", .yes, .no, "Newfacilitymeans any facility first used as a correctional facility after the effective date of105 CMR 451.000.", [], (.fact "Newfacilitymeans any facility first used as a correctional facility after the effective date of105 CMR 451.000."), .nonoperative, 53062⟩,
  -- Occupiable space means a room or enclosed space in which individuals congregate for educational, recreational or similar purposes, or in which individuals are engaged at labor.
  ⟨.definition, "Occupiable space", .yes, .no, "a room or enclosed space in which individuals congregate for educational, recreational or similar purposes, or in which individuals are engaged at labor", [], (.fact "a room or enclosed space in which individuals congregate for educational, recreational or similar purposes, or in which individuals are engaged at labor"), .review, 53063⟩,
  -- Pre-Release Facility means a separate correctional facility, or part of a correctional facility, which houses inmates who are eligible for participation in work and other community release programs.
  ⟨.definition, "Pre-Release Facility", .yes, .no, "a separate correctional facility, or part of a correctional facility, which houses inmates who are eligible for participation in work and other community release programs", [], (.fact "a separate correctional facility, or part of a correctional facility, which houses inmates who are eligible for participation in work and other community release programs"), .review, 53064⟩,
  -- Program Director means the employee of the Department who, under delegation from and under the supervision of the Commissioner, is responsible with subordinate staff for carrying out the functions assigned the Department relative to correctional facilities.
  ⟨.definition, "Program Director", .yes, .no, "the employee of the Department who, under delegation from and under the supervision of the Commissioner, is responsible with subordinate staff for carrying out the functions assigned the Department relative to correctional facilities", [], (.fact "the employee of the Department who, under delegation from and under the supervision of the Commissioner, is responsible with subordinate staff for carrying out the functions assigned the Department relative to correctional facilities"), .review, 53065⟩
]
def art4113p1 : Array Rule := #[
  -- Renovations means major structural repairs or major remodeling, such as the subdivision of a large open room into cells, bathing or toilet facilities, a food service area, or rooms for other correctional uses;
  ⟨.definition, "Renovations", .yes, .no, "major structural repairs or major remodeling, such as the subdivision of a large open room into cells, bathing or toilet facilities, a food service area, or rooms for other correctional uses", [], (.fact "major structural repairs or major remodeling, such as the subdivision of a large open room into cells, bathing or toilet facilities, a food service area, or rooms for other correctional uses"), .review, 53066⟩,
  -- or the gutting of interior space and reconstruction for correctional uses.
  ⟨.statement, "", .yes, .no, "or the gutting of interior space and reconstruction for correctional uses.", [], (.fact "or the gutting of interior space and reconstruction for correctional uses."), .nonoperative, 53067⟩,
  -- Rubbish means combustible and noncombustible waste material, paper, rags, cartons, boxes, wood, excelsior, rubber, leather, tree branches, yardtrimmings,grass clippings,tincans,metal, mineral matter, glass, crockery, dust, and the residue from the burning of wood, coal, coke and other combustible materials.
  ⟨.definition, "Rubbish", .yes, .no, "combustible and noncombustible waste material, paper, rags, cartons, boxes, wood, excelsior, rubber, leather, tree branches, yardtrimmings,grass clippings,tincans,metal, mineral matter, glass, crockery, dust, and the residue from the burning of wood, coal, coke and other combustible materials", [], (.fact "combustible and noncombustible waste material, paper, rags, cartons, boxes, wood, excelsior, rubber, leather, tree branches, yardtrimmings,grass clippings,tincans,metal, mineral matter, glass, crockery, dust, and the residue from the burning of wood, coal, coke and other combustible materials"), .review, 53068⟩,
  -- Sanitize means to apply effective bactericidaltreatment to cleansurfaces ofequipment and utensils by a process which is effective in destroying microorganisms, including pathogens.
  ⟨.definition, "Sanitize", .yes, .no, "to apply effective bactericidaltreatment to cleansurfaces ofequipment and utensils by a process which is effective in destroying microorganisms, including pathogens", [], (.fact "to apply effective bactericidaltreatment to cleansurfaces ofequipment and utensils by a process which is effective in destroying microorganisms, including pathogens"), .review, 53069⟩,
  -- State Correctional Facility means any correctional facility owned, operated, administered or subject to control of the Department of Correction.
  ⟨.definition, "State Correctional Facility", (.fact "subject to control of the Department of Correction"), .no, "any correctional facility owned, operated, administered or", [], (.fact "any correctional facility owned, operated, administered or"), .review, 53070⟩,
  -- Stairway means any group of three or more risers.
  ⟨.definition, "Stairway", .yes, .no, "any group of three or more risers", [], (.fact "any group of three or more risers"), .review, 53071⟩,
  -- Superintendent means the chief administrative officer of a state correctional facility.
  ⟨.definition, "Superintendent", .yes, .no, "the chief administrative officer of a state correctional facility", [], (.fact "the chief administrative officer of a state correctional facility"), .draft, 53072⟩
]
def art4113 : Article := ⟨4113,"105 CMR 451.020",(art4113p0 ++ art4113p1)⟩

-- 105 CMR 451.100 https://www.mass.gov/regulations/105-CMR-45100-minimum-health-and-sanitation-standards-and-inspection-procedures-for-correctional-facilities
def art4114p0 : Array Rule := #[
  -- Each correctional facility shall comply with the minimum health and sanitation standards set forth in sections 105 CMR 451.101 through 105 CMR 451.214.
  ⟨.duty, "Each correctional facility", .yes, .no, "comply with the minimum health and sanitation standards set forth in sections 105 CMR 451.101 through 105 CMR 451.214", [], (.fact "comply with the minimum health and sanitation standards set forth in sections 105 CMR 451.101 through 105 CMR 451.214"), .review, 53073⟩
]
def art4114 : Article := ⟨4114,"105 CMR 451.100",art4114p0⟩

-- 105 CMR 451.101 https://www.mass.gov/regulations/105-CMR-45100-minimum-health-and-sanitation-standards-and-inspection-procedures-for-correctional-facilities
def art4115p0 : Array Rule := #[
  -- Each inmate shall be supplied with fire retardant, non-toxic blankets sufficient to maintain personal comfort.
  ⟨.duty, "Each inmate", .yes, .no, "be supplied with fire retardant, non-toxic blankets sufficient to maintain personal comfort", [], (.fact "be supplied with fire retardant, non-toxic blankets sufficient to maintain personal comfort"), .review, 53074⟩,
  -- Blankets shall be replaced when worn.
  ⟨.duty, "Blankets", (.fact "when worn"), .no, "be replaced", [], (.fact "be replaced"), .review, 53075⟩,
  -- Each blanket shall be laundered between use by different individuals.
  ⟨.duty, "Each blanket", .yes, .no, "be laundered between use by different individuals", [], (.fact "be laundered between use by different individuals"), .review, 53076⟩,
  -- If used continuously by one individual, each blanket shall be cleaned at least every three months, and more often if needed.
  ⟨.duty, "each blanket", (.both (.fact "If used continuously by one individual") (.fact "if needed")), .no, "be cleaned at least every three months, and more often", [], (.fact "be cleaned at least every three months, and more often"), .review, 53077⟩
]
def art4115 : Article := ⟨4115,"105 CMR 451.101",art4115p0⟩

-- 105 CMR 451.102 https://www.mass.gov/regulations/105-CMR-45100-minimum-health-and-sanitation-standards-and-inspection-procedures-for-correctional-facilities
def art4116p0 : Array Rule := #[
  -- Each inmate shall be supplied with two clean sheets, a pillow, pillow case, two towels and a washcloth.
  ⟨.duty, "Each inmate", .yes, .no, "be supplied with two clean sheets, a pillow, pillow case, two towels and a washcloth", [], (.fact "be supplied with two clean sheets, a pillow, pillow case, two towels and a washcloth"), .review, 53078⟩,
  -- This linen shall be laundered at least once each week.
  ⟨.duty, "This linen", .yes, .no, "be laundered at least once each week", [], (.fact "be laundered at least once each week"), .review, 53079⟩,
  -- Common towels are prohibited. Each pillow shall be laundered between use by different individuals, and more often if needed.
  ⟨.duty, "Common towels are prohibited. Each pillow", (.fact "if needed"), .no, "be laundered between use by different individuals, and more often", [], (.fact "be laundered between use by different individuals, and more often"), .review, 53080⟩
]
def art4116 : Article := ⟨4116,"105 CMR 451.102",art4116p0⟩

-- 105 CMR 451.103 https://www.mass.gov/regulations/105-CMR-45100-minimum-health-and-sanitation-standards-and-inspection-procedures-for-correctional-facilities
def art4117p0 : Array Rule := #[
  -- Eachinmate shall be supplied with a clean, comfortable fire-retardant mattress in good condition.
  ⟨.duty, "Eachinmate", .yes, .no, "be supplied with a clean, comfortable fire-retardant mattress in good condition", [], (.fact "be supplied with a clean, comfortable fire-retardant mattress in good condition"), .review, 53081⟩,
  -- Mattresses which produce toxic gases whenignited are prohibited.
  ⟨.ban, "Mattresses", (.fact "which produce toxic gases whenignited"), .no, "Mattresses which produce toxic gases whenignited are prohibited.", [], (.fact "Mattresses which produce toxic gases whenignited are prohibited."), .review, 53082⟩,
  -- Each mattress shall be renovated or replaced when soiled or when otherwise necessary.
  ⟨.duty, "Each mattress", (.either (.fact "when soiled") (.fact "when otherwise necessary")), .no, "be renovated or replaced", [], (.fact "be renovated or replaced"), .review, 53083⟩,
  -- Each mattress pad shall be cleaned at least every three months, or more often if needed.
  ⟨.duty, "Each mattress pad", (.fact "if needed"), .no, "be cleaned at least every three months, or more often", [], (.fact "be cleaned at least every three months, or more often"), .review, 53084⟩
]
def art4117 : Article := ⟨4117,"105 CMR 451.103",art4117p0⟩

-- 105 CMR 451.104 https://www.mass.gov/regulations/105-CMR-45100-minimum-health-and-sanitation-standards-and-inspection-procedures-for-correctional-facilities
def art4118p0 : Array Rule := #[
  -- Each inmate shall be supplied with a bed and bedspring or platform raised above the floor and in good condition.
  ⟨.duty, "Each inmate", .yes, .no, "be supplied with a bed and bedspring or platform raised above the floor and in good condition", [], (.fact "be supplied with a bed and bedspring or platform raised above the floor and in good condition"), .review, 53085⟩
]
def art4118 : Article := ⟨4118,"105 CMR 451.104",art4118p0⟩

-- 105 CMR 451.109 https://www.mass.gov/regulations/105-CMR-45100-minimum-health-and-sanitation-standards-and-inspection-procedures-for-correctional-facilities
def art4119p0 : Array Rule := #[
  -- Adequate and convenientlylocated toilet and handwash facilities shall be provided for all inmates and employees of each facility.
  ⟨.duty, "Adequate and convenientlylocated toilet and handwash facilities", .yes, .no, "be provided for all inmates and employees of each facility", [], (.fact "be provided for all inmates and employees of each facility"), .review, 53086⟩,
  -- A handwash sink shall be located near each toilet.
  ⟨.duty, "A handwash sink", .yes, .no, "be located near each toilet", [], (.fact "be located near each toilet"), .review, 53087⟩
]
def art4119 : Article := ⟨4119,"105 CMR 451.109",art4119p0⟩

-- 105 CMR 451.110 https://www.mass.gov/regulations/105-CMR-45100-minimum-health-and-sanitation-standards-and-inspection-procedures-for-correctional-facilities
def art4120p0 : Array Rule := #[
  -- (A) At any toilet and/or handwash sink intended for use by staff, and at all toilets and/or handwash sinks outside of an inmate’s sleeping area, there shall be at all times at each toilet, toilet paper, and at all handwash sinks, soap and disposable towels.
  ⟨.duty, "At any toilet and/or handwash sink intended for use by staff, and at all toilets and/or handwash sinks outside of an inmate’s sleeping area, there", .yes, .no, "be at all times at each toilet, toilet paper, and at all handwash sinks, soap and disposable towels", [], (.fact "be at all times at each toilet, toilet paper, and at all handwash sinks, soap and disposable towels"), .review, 53088⟩,
  -- (B) Adequate waste receptacles shall be located near all handwash sinks.
  ⟨.duty, "Adequate waste receptacles", .yes, .no, "be located near all handwash sinks", [], (.fact "be located near all handwash sinks"), .review, 53089⟩
]
def art4120 : Article := ⟨4120,"105 CMR 451.110",art4120p0⟩

-- 105 CMR 451.111 https://www.mass.gov/regulations/105-CMR-45100-minimum-health-and-sanitation-standards-and-inspection-procedures-for-correctional-facilities
def art4121p0 : Array Rule := #[
  -- Each inmate shall be provided with toilet paper and soap necessary to maintain proper personal hygiene at all times.
  ⟨.duty, "Each inmate", .yes, .no, "be provided with toilet paper and soap necessary to maintain proper personal hygiene at all times", [], (.fact "be provided with toilet paper and soap necessary to maintain proper personal hygiene at all times"), .review, 53090⟩
]
def art4121 : Article := ⟨4121,"105 CMR 451.111",art4121p0⟩

-- 105 CMR 451.112 https://www.mass.gov/regulations/105-CMR-45100-minimum-health-and-sanitation-standards-and-inspection-procedures-for-correctional-facilities
def art4122p0 : Array Rule := #[
  -- Each inmate and each employee shall have access to a toilet and handwash sink at all times.
  ⟨.duty, "Each inmate and each employee", .yes, .no, "have access to a toilet and handwash sink at all times", [], (.fact "have access to a toilet and handwash sink at all times"), .review, 53091⟩
]
def art4122 : Article := ⟨4122,"105 CMR 451.112",art4122p0⟩

-- 105 CMR 451.113 https://www.mass.gov/regulations/105-CMR-45100-minimum-health-and-sanitation-standards-and-inspection-procedures-for-correctional-facilities
def art4123p0 : Array Rule := #[
  -- Each cell within which an individual may be locked for any part of a 24-hour day shall have a workingtoilet and working handwash sink with hot and cold running water.
  ⟨.permission, "Each cell within", (.fact "which an individual"), .no, "be locked for any part of a 24-hour day shall have a workingtoilet and working handwash sink with hot and cold running water", [], (.fact "be locked for any part of a 24-hour day shall have a workingtoilet and working handwash sink with hot and cold running water"), .review, 53092⟩,
  -- Each toilet bowl shallbe raised off the floor of the inmate's cell and shall be capable of being flushed from the interior of the cell.
  ⟨.duty, "Each toilet bowl shallbe raised off the floor of the inmate's cell and", .yes, .no, "be capable of being flushed from the interior of the cell", [], (.fact "be capable of being flushed from the interior of the cell"), .review, 53093⟩
]
def art4123 : Article := ⟨4123,"105 CMR 451.113",art4123p0⟩

-- 105 CMR 451.114 https://www.mass.gov/regulations/105-CMR-45100-minimum-health-and-sanitation-standards-and-inspection-procedures-for-correctional-facilities
def art4124p0 : Array Rule := #[
  -- Each facility, where toilet and handwash sinks are not required for each individual by 105 CMR 451.113 and where the inmate has continuous access without assistance, shall have at least one working toilet and one working handwash sink for every 12 male inmates, one working toilet for every eight females inmates and one working handwash sink for every 12 female inmates.
  ⟨.duty, "Each facility", (.both (.fact "where toilet and handwash sinks are not required for each individual by 105 CMR 451.113") (.fact "where the inmate has continuous access without assistance")), .no, "have at least one working toilet and one working handwash sink for every 12 male inmates, one working toilet for every eight females inmates and one working handwash sink for every 12 female inmates", [], (.fact "have at least one working toilet and one working handwash sink for every 12 male inmates, one working toilet for every eight females inmates and one working handwash sink for every 12 female inmates"), .review, 53094⟩,
  -- Urinals may constitute up to a of the number of men's toilets required, but every bathroom shallcontain at least one full toilet.
  ⟨.permission, "Urinals", .yes, .no, "constitute up to a of the number of men's toilets required, but every bathroom shallcontain at least one full toilet", [], (.fact "constitute up to a of the number of men's toilets required, but every bathroom shallcontain at least one full toilet"), .draft, 53095⟩
]
def art4124 : Article := ⟨4124,"105 CMR 451.114",art4124p0⟩

-- 105 CMR 451.115 https://www.mass.gov/regulations/105-CMR-45100-minimum-health-and-sanitation-standards-and-inspection-procedures-for-correctional-facilities
def art4125p0 : Array Rule := #[
  -- Toilet and handwash sinks required by 105 CMR 451.114 shall be located within 75 feet from the cell or room of each inmate expected to use them.
  ⟨.duty, "Toilet and handwash sinks required by 105 CMR 451.114", .yes, .no, "be located within 75 feet from the cell or room of each inmate expected to use them", [], (.fact "be located within 75 feet from the cell or room of each inmate expected to use them"), .review, 53096⟩
]
def art4125 : Article := ⟨4125,"105 CMR 451.115",art4125p0⟩

-- 105 CMR 451.116 https://www.mass.gov/regulations/105-CMR-45100-minimum-health-and-sanitation-standards-and-inspection-procedures-for-correctional-facilities
def art4126p0 : Array Rule := #[
  -- (A) Each food service department shall have conveniently located toilets and handwashfacilities for use by employees and inmates working in the department.
  ⟨.duty, "Each food service department", .yes, .no, "have conveniently located toilets and handwashfacilities for use by employees and inmates working in the department", [], (.fact "have conveniently located toilets and handwashfacilities for use by employees and inmates working in the department"), .review, 53097⟩,
  -- (B) At all times each toilet shall be provided with toilet paper and each handwash sink shall be supplied with liquid soap and disposable towels.
  ⟨.duty, "At all times each toilet", .yes, .no, "be provided with toilet paper and each handwash sink shall be supplied with liquid soap and disposable towels", [], (.fact "be provided with toilet paper and each handwash sink shall be supplied with liquid soap and disposable towels"), .review, 53098⟩,
  -- All required paper towels and liquid soap shall be kept in appropriate dispensers.
  ⟨.duty, "All required paper towels and liquid soap", .yes, .no, "be kept in appropriate dispensers", [], (.fact "be kept in appropriate dispensers"), .review, 53099⟩,
  -- (C) Adequate waste receptacles shall be conveniently located near all handwash sinks.
  ⟨.duty, "Adequate waste receptacles", .yes, .no, "be conveniently located near all handwash sinks", [], (.fact "be conveniently located near all handwash sinks"), .review, 53100⟩
]
def art4126 : Article := ⟨4126,"105 CMR 451.116",art4126p0⟩

-- 105 CMR 451.117 https://www.mass.gov/regulations/105-CMR-45100-minimum-health-and-sanitation-standards-and-inspection-procedures-for-correctional-facilities
def art4127p0 : Array Rule := #[
  -- Toilet fixtures shall be of sanitary design and easily cleanable.
  ⟨.duty, "Toilet fixtures", .yes, .no, "be of sanitary design and easily cleanable", [], (.fact "be of sanitary design and easily cleanable"), .review, 53101⟩,
  -- They shall be kept clean and free of objectionable odors.
  ⟨.duty, "They", .yes, .no, "be kept clean and free of objectionable odors", [], (.fact "be kept clean and free of objectionable odors"), .review, 53102⟩
]
def art4127 : Article := ⟨4127,"105 CMR 451.117",art4127p0⟩

-- 105 CMR 451.118 https://www.mass.gov/regulations/105-CMR-45100-minimum-health-and-sanitation-standards-and-inspection-procedures-for-correctional-facilities
def art4128p0 : Array Rule := #[
  -- Night soil pots are not permitted.
  ⟨.ban, "Night soil pots", .yes, .no, "Night soil pots are not permitted.", [], (.fact "Night soil pots are not permitted."), .review, 53103⟩
]
def art4128 : Article := ⟨4128,"105 CMR 451.118",art4128p0⟩

-- 105 CMR 451.119 https://www.mass.gov/regulations/105-CMR-45100-minimum-health-and-sanitation-standards-and-inspection-procedures-for-correctional-facilities
def art4129p0 : Array Rule := #[
  -- Each facility shall have at least one shower or bathtub with hot and cold running water for the first twelve inmates and then one for each additional 15 inmates.
  ⟨.duty, "Each facility", .yes, .no, "have at least one shower or bathtub with hot and cold running water for the first twelve inmates and then one for each additional 15 inmates", [], (.fact "have at least one shower or bathtub with hot and cold running water for the first twelve inmates and then one for each additional 15 inmates"), .review, 53104⟩,
  -- The Program Director may grant a waiver to 105 CMR 451.119 to allow a higher ratio in a particular area of an existing facility, if he/she finds that in the area affected, inmates must be individually supervised for securityreasons whenbathing or showering, and bathing or showering facilities are adequate to allow daily bathing or showering at reasonable times of the day.
  ⟨.permission, "The Program Director", (.fact "if he/she finds that in the area affected, inmates must be individually supervised for securityreasons whenbathing or showering, and bathing or showering facilities are adequate to allow daily bathing or showering at reasonable times of the day"), .no, "grant a waiver to 105 CMR 451.119 to allow a higher ratio in a particular area of an existing facility", [], (.fact "grant a waiver to 105 CMR 451.119 to allow a higher ratio in a particular area of an existing facility"), .review, 53105⟩
]
def art4129 : Article := ⟨4129,"105 CMR 451.119",art4129p0⟩

-- Check artificial fact patterns against the actual declarations above.
#eval Bench.checkAll #[art3854, art3855, art3856, art3857, art3858, art3859, art3860, art3861, art3862, art3863, art3864, art3865, art3866, art3867, art3868, art3869, art3870, art3871, art3872, art3873, art3874, art3875, art3876, art3877, art3878, art3879, art3880, art3881, art3882, art3883, art3884, art3885, art3886, art3887, art3888, art3889, art3890, art3891, art3892, art3893, art3894, art3895, art3896, art3897, art3898, art3899, art3900, art3901, art3902, art3903, art3904, art3905, art3906, art3907, art3908, art3909, art3910, art3911, art3912, art3913, art3914, art3915, art3916, art3917, art3918, art3919, art3920, art3921, art3922, art3923, art3924, art3925, art3926, art3927, art3928, art3929, art3930, art3931, art3932, art3933, art3934, art3935, art3936, art3937, art3938, art3939, art3940, art3941, art3942, art3943, art3944, art3945, art3946, art3947, art3948, art3949, art3950, art3951, art3952, art3953, art3954, art3955, art3956, art3957, art3958, art3959, art3960, art3961, art3962, art3963, art3964, art3965, art3966, art3967, art3968, art3969, art3970, art3971, art3972, art3973, art3974, art3975, art3976, art3977, art3978, art3979, art3980, art3981, art3982, art3983, art3984, art3985, art3986, art3987, art3988, art3989, art3990, art3991, art3992, art3993, art3994, art3995, art3996, art3997, art3998, art3999, art4000, art4001, art4002, art4003, art4004, art4005, art4006, art4007, art4008, art4009, art4010, art4011, art4012, art4013, art4014, art4015, art4016, art4017, art4018, art4019, art4020, art4021, art4022, art4023, art4024, art4025, art4026, art4027, art4028, art4029, art4030, art4031, art4032, art4033, art4034, art4035, art4036, art4037, art4038, art4039, art4040, art4041, art4042, art4043, art4044, art4045, art4046, art4047, art4048, art4049, art4050, art4051, art4052, art4053, art4054, art4055, art4056, art4057, art4058, art4059, art4060, art4061, art4062, art4063, art4064, art4065, art4066, art4067, art4068, art4069, art4070, art4071, art4072, art4073, art4074, art4075, art4076, art4077, art4078, art4079, art4080, art4081, art4082, art4083, art4084, art4085, art4086, art4087, art4088, art4089, art4090, art4091, art4092, art4093, art4094, art4095, art4096, art4097, art4098, art4099, art4100, art4101, art4102, art4103, art4104, art4105, art4106, art4107, art4108, art4109, art4110, art4111, art4112, art4113, art4114, art4115, art4116, art4117, art4118, art4119, art4120, art4121, art4122, art4123, art4124, art4125, art4126, art4127, art4128, art4129]

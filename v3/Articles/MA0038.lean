import Bench
open MADepth
namespace MADepth.Library
set_option maxRecDepth 8000
set_option maxHeartbeats 5000000

-- 105 CMR 365.004 https://www.mass.gov/regulations/105-CMR-36500-standards-for-management-of-tuberculosis-outside-hospitals
def art3631p0 : Array Rule := #[
  -- Active Tuberculosis. Tuberculosis is a state of active disease in any organ or tissue, with active reproduction of Mycobacterium tuberculosis as determined by positive culture for M. tuberculosis or a diagnostic nucleic acid or other definitive laboratory test (in distinction to latent tuberculosis infection).
  ⟨.statement, "", .yes, .no, "Active Tuberculosis. Tuberculosis is a state of active disease in any organ or tissue, with active reproduction of Mycobacterium tuberculosis as determined by positive culture for M. tuberculosis or a diagnostic nucleic acid or other definitive laboratory test (in distinction to latent tuberculosis infection).", [], (.fact "Active Tuberculosis. Tuberculosis is a state of active disease in any organ or tissue, with active reproduction of Mycobacterium tuberculosis as determined by positive culture for M. tuberculosis or a diagnostic nucleic acid or other definitive laboratory test (in distinction to latent tuberculosis infection)."), .nonoperative, 50332⟩,
  -- The individual with active tuberculosis may or may not be infectious.
  ⟨.permission, "The individual with active tuberculosis", .yes, .no, "or may not be infectious", [], (.fact "or may not be infectious"), .review, 50333⟩,
  -- Adherence. The extent to which a patient continues an agreed upon treatment plan for active or clinically suspected tuberculosis, including taking anti-tuberculosis medications and keeping health care appointments.
  ⟨.definition, "Adherence", (.fact "upon treatment plan for active or clinically suspected tuberculosis, including taking anti-tuberculosis medications and keeping health care appointments"), .no, "The extent to which a patient continues an agreed", [], (.fact "The extent to which a patient continues an agreed"), .review, 50334⟩,
  -- Adherence Support. Any measures or interventions that assist an individual in achieving adherence with a regimen of treatment and care for tuberculosis.
  ⟨.definition, "Adherence Support", .yes, .no, "Any measures or interventions that assist an individual in achieving adherence with a regimen of treatment and care for tuberculosis", [], (.fact "Any measures or interventions that assist an individual in achieving adherence with a regimen of treatment and care for tuberculosis"), .review, 50335⟩,
  -- This may include, but is not limited to, assistance with food and shelter, incentives, enablers, and substance abuse and mental health treatment.
  ⟨.permission, "This", .yes, .no, "include, but is not limited to, assistance with food and shelter, incentives, enablers, and substance abuse and mental health treatment", [], (.fact "include, but is not limited to, assistance with food and shelter, incentives, enablers, and substance abuse and mental health treatment"), .review, 50336⟩,
  -- Case Assessment. The investigation conducted by the local board of health nurse to determine the potential the patient has to transmit disease to others, based on level and duration of exposure, and the medical, environmental, economic and social factors which may influence adherence to the prescribed treatment plan.
  ⟨.permission, "Case Assessment. The investigation conducted by the local board of health nurse to determine the potential the patient has to transmit disease to others, based on level and duration of exposure, and the medical, environmental, economic and social factors", (.fact "which"), .no, "influence adherence to the prescribed treatment plan", [], (.fact "influence adherence to the prescribed treatment plan"), .review, 50337⟩,
  -- Clinically Suspected Tuberculosis.
  ⟨.statement, "", .yes, .no, "Clinically Suspected Tuberculosis.", [], (.fact "Clinically Suspected Tuberculosis."), .nonoperative, 50338⟩,
  -- A condition in which the individual has laboratory evidence (smear or culture or other test) consistent with, but not confirmatory of, tuberculosis;
  ⟨.statement, "", .yes, .no, "A condition in which the individual has laboratory evidence (smear or culture or other test) consistent with, but not confirmatory of, tuberculosis;", [], (.fact "A condition in which the individual has laboratory evidence (smear or culture or other test) consistent with, but not confirmatory of, tuberculosis;"), .nonoperative, 50339⟩,
  -- or has chest X-ray findings interpreted as probable tuberculosis by a qualified medical authority.
  ⟨.statement, "", .yes, .no, "or has chest X-ray findings interpreted as probable tuberculosis by a qualified medical authority.", [], (.fact "or has chest X-ray findings interpreted as probable tuberculosis by a qualified medical authority."), .nonoperative, 50340⟩,
  -- Communicable. The ability to transmit disease from one person or animal to another.
  ⟨.definition, "Communicable", .yes, .no, "The ability to transmit disease from one person or animal to another", [], (.fact "The ability to transmit disease from one person or animal to another"), .review, 50341⟩,
  -- Confirmed Case of Tuberculosis. An individual who meets the Centers for Disease Control and Prevention (CDC) criteria to verify a case as tuberculosis disease.
  ⟨.definition, "Confirmed Case of Tuberculosis", .yes, .no, "An individual who meets the Centers for Disease Control and Prevention (CDC) criteria to verify a case as tuberculosis disease", [], (.fact "An individual who meets the Centers for Disease Control and Prevention (CDC) criteria to verify a case as tuberculosis disease"), .review, 50342⟩,
  -- Contact. An individual who has been exposed to a person with communicable infectious tuberculosis sufficient in both duration and proximity that there is increased risk for transmission of tuberculosis.
  ⟨.definition, "Contact", .yes, .no, "An individual who has been exposed to a person with communicable infectious tuberculosis sufficient in both duration and proximity that there is increased risk for transmission of tuberculosis", [], (.fact "An individual who has been exposed to a person with communicable infectious tuberculosis sufficient in both duration and proximity that there is increased risk for transmission of tuberculosis"), .review, 50343⟩,
  -- Contact Investigation. The procedure of tracing, testing, evaluating, and treating persons who have been in contact with a person who potentially has infectious tuberculosis.
  ⟨.definition, "Contact Investigation", .yes, .no, "The procedure of tracing, testing, evaluating, and treating persons who have been in contact with a person who potentially has infectious tuberculosis", [], (.fact "The procedure of tracing, testing, evaluating, and treating persons who have been in contact with a person who potentially has infectious tuberculosis"), .review, 50344⟩,
  -- Drug Resistant Tuberculosis. Tuberculosis caused by tubercle bacilli that are not susceptible to one or more anti-tuberculosis drugs.
  ⟨.statement, "", .yes, .no, "Drug Resistant Tuberculosis. Tuberculosis caused by tubercle bacilli that are not susceptible to one or more anti-tuberculosis drugs.", [], (.fact "Drug Resistant Tuberculosis. Tuberculosis caused by tubercle bacilli that are not susceptible to one or more anti-tuberculosis drugs."), .nonoperative, 50345⟩,
  -- Enablers. A term used to describe those things that make it possible or easier for patients to receive treatment by overcoming barriers such as transportation difficulties.
  ⟨.definition, "Enablers", .yes, .no, "A term used to describe those things that make it possible or easier for patients to receive treatment by overcoming barriers such as transportation difficulties", [], (.fact "A term used to describe those things that make it possible or easier for patients to receive treatment by overcoming barriers such as transportation difficulties"), .review, 50346⟩,
  -- Incentives. Small rewards given to patients to encourage them to take their own medicines, keep their clinic appointments, or follow their directly observed therapy plan.
  ⟨.statement, "", .yes, .no, "Incentives. Small rewards given to patients to encourage them to take their own medicines, keep their clinic appointments, or follow their directly observed therapy plan.", [], (.fact "Incentives. Small rewards given to patients to encourage them to take their own medicines, keep their clinic appointments, or follow their directly observed therapy plan."), .nonoperative, 50347⟩,
  -- (MA REG. # 1316, Dated 7-1-16) Latent Tuberculosis Infection.
  ⟨.statement, "", .yes, .no, "(MA REG. # 1316, Dated 7-1-16) Latent Tuberculosis Infection.", [], (.fact "(MA REG. # 1316, Dated 7-1-16) Latent Tuberculosis Infection."), .nonoperative, 50348⟩,
  -- Condition in which living Mycobacterium tuberculosis bacteria are present in an individual as evidenced by skin test or other test for determining the presence of tuberculosis infection.
  ⟨.statement, "", .yes, .no, "Condition in which living Mycobacterium tuberculosis bacteria are present in an individual as evidenced by skin test or other test for determining the presence of tuberculosis infection.", [], (.fact "Condition in which living Mycobacterium tuberculosis bacteria are present in an individual as evidenced by skin test or other test for determining the presence of tuberculosis infection."), .nonoperative, 50349⟩,
  -- A person with latent tuberculosis infection does not have an illness and is not infectious until and unless they develop active tuberculosis.
  ⟨.statement, "", .yes, .no, "A person with latent tuberculosis infection does not have an illness and is not infectious until and unless they develop active tuberculosis.", [], (.fact "A person with latent tuberculosis infection does not have an illness and is not infectious until and unless they develop active tuberculosis."), .nonoperative, 50350⟩,
  -- Nurse Case Manager. A registered nurse, designated by the local board of health, who has the overall responsibility of monitoring and coordinating the implementation of the patient's treatment plan until the completion of therapy.
  ⟨.definition, "Nurse Case Manager", .yes, .no, "A registered nurse, designated by the local board of health, who has the overall responsibility of monitoring and coordinating the implementation of the patient's treatment plan until the completion of therapy", [], (.fact "A registered nurse, designated by the local board of health, who has the overall responsibility of monitoring and coordinating the implementation of the patient's treatment plan until the completion of therapy"), .review, 50351⟩,
  -- The nurse case manager also assists the patient in obtaining other community resources, such as social services, that will assist him or her with adherence to therapy.
  ⟨.procedure, "The nurse case manager also assists the patient in obtaining other community resources, such as social services", (.fact "that"), .no, "assist him or her with adherence to therapy", [], (.fact "assist him or her with adherence to therapy"), .review, 50352⟩,
  -- Tubercle Bacillus/Bacilli. A bacillus (bacteria) causing tuberculosis;
  ⟨.definition, "Tubercle Bacillus/Bacilli", .yes, .no, "A bacillus (bacteria) causing tuberculosis", [], (.fact "A bacillus (bacteria) causing tuberculosis"), .review, 50353⟩,
  -- usually refers to Mycobacterium tuberculosis.
  ⟨.statement, "", .yes, .no, "usually refers to Mycobacterium tuberculosis.", [], (.fact "usually refers to Mycobacterium tuberculosis."), .nonoperative, 50354⟩,
  -- Tuberculosis Program. The program within the Department of Public Health that administers the provisions of 105 CMR 365.000.
  ⟨.definition, "Tuberculosis Program", .yes, .no, "The program within the Department of Public Health that administers the provisions of 105 CMR 365.000", [], (.fact "The program within the Department of Public Health that administers the provisions of 105 CMR 365.000"), .review, 50355⟩
]
def art3631p1 : Array Rule := #[
  -- Tuberculosis Surveillance Nurse. A Public Health Nurse who works for the Tuberculosis Program.
  ⟨.definition, "Tuberculosis Surveillance Nurse", .yes, .no, "A Public Health Nurse who works for the Tuberculosis Program", [], (.fact "A Public Health Nurse who works for the Tuberculosis Program"), .review, 50356⟩
]
def art3631 : Article := ⟨3631,"105 CMR 365.004",(art3631p0 ++ art3631p1)⟩

-- 105 CMR 365.100 https://www.mass.gov/regulations/105-CMR-36500-standards-for-management-of-tuberculosis-outside-hospitals
def art3632p0 : Array Rule := #[
  -- (A) The period of infectivity for tuberculosis is defined in 105 CMR 300.200: Isolation and Quarantine Regulations.
  ⟨.definition, "The period of infectivity for tuberculosis", .yes, .no, "in 105 CMR 300.200: Isolation and Quarantine Regulations", [], (.fact "in 105 CMR 300.200: Isolation and Quarantine Regulations"), .review, 50357⟩,
  -- 105 CMR 300.200 determines when health care providers may discontinue isolation precautions and when individuals with confirmed or clinically suspected tuberculosis may resume community activities and community living.
  ⟨.permission, "105 CMR 300.200 determines", (.both (.fact "when health care providers") (.fact "when individuals with confirmed or clinically suspected tuberculosis may resume community activities and community living")), .no, "discontinue isolation precautions and", [], (.fact "discontinue isolation precautions and"), .review, 50358⟩,
  -- This includes but is not limited to resuming employment, school attendance, shelter living or other residential living arrangements.
  ⟨.inclusion, "This", .yes, .no, "but is not limited to resuming employment, school attendance, shelter living or other residential living arrangements", [], (.fact "but is not limited to resuming employment, school attendance, shelter living or other residential living arrangements"), .review, 50359⟩,
  -- (B) Outpatient facilities (including but not limited to, hospital outpatient departments, clinics and medical office buildings where active tuberculosis cases are seen for treatment) shall follow current national and local infection control guidelines for the isolation of individuals who are excreting tubercle bacilli into the room air and who may be infectious to others.
  ⟨.duty, "Outpatient facilities (including but not limited to, hospital outpatient departments, clinics and medical office buildings", (.fact "where active tuberculosis cases are seen for treatment)"), .no, "follow current national and local infection control guidelines for the isolation of individuals who are excreting tubercle bacilli into the room air and who may be infectious to others", [], (.fact "follow current national and local infection control guidelines for the isolation of individuals who are excreting tubercle bacilli into the room air and who may be infectious to others"), .review, 50360⟩
]
def art3632 : Article := ⟨3632,"105 CMR 365.100",art3632p0⟩

-- 105 CMR 365.200 https://www.mass.gov/regulations/105-CMR-36500-standards-for-management-of-tuberculosis-outside-hospitals
def art3633p0 : Array Rule := #[
  -- (A) Case management for tuberculosis is defined as the coordination of the medical, nursing, outreach, adherence support, and social service systems that will ensure that all persons with confirmed and clinically suspected tuberculosis are started on appropriate therapy, and that all persons with confirmed tuberculosis complete an appropriate and effective course of treatment.
  ⟨.definition, "Case management for tuberculosis", .yes, .no, "the coordination of the medical, nursing, outreach, adherence support, and social service systems that will ensure that all persons with confirmed and clinically suspected tuberculosis are started on appropriate therapy, and that all persons with confirmed tuberculosis complete an appropriate and effective course of treatment", [], (.fact "the coordination of the medical, nursing, outreach, adherence support, and social service systems that will ensure that all persons with confirmed and clinically suspected tuberculosis are started on appropriate therapy, and that all persons with confirmed tuberculosis complete an appropriate and effective course of treatment"), .review, 50361⟩,
  -- (B)(1) All persons with confirmed or clinically suspected tuberculosis shall have a nurse case manager designated by the local board of health who will work in consultation and cooperation with the Tuberculosis Program, as necessary.
  ⟨.duty, "All persons with confirmed or clinically suspected tuberculosis", .yes, .no, "have a nurse case manager designated by the local board of health who will work in consultation and cooperation with the Tuberculosis Program, as necessary", [], (.fact "have a nurse case manager designated by the local board of health who will work in consultation and cooperation with the Tuberculosis Program, as necessary"), .review, 50362⟩,
  -- This case management is required regardless of the source of health care (public or private) and the ability to pay for the services or medications.
  ⟨.statement, "", .yes, .no, "This case management is required regardless of the source of health care (public or private) and the ability to pay for the services or medications.", [], (.fact "This case management is required regardless of the source of health care (public or private) and the ability to pay for the services or medications."), .nonoperative, 50363⟩,
  -- The Tuberculosis Program shall assign Tuberculosis Surveillance Nurses and epidemiologists, as necessary, to work cooperatively and in consultation with local board of health authorities and the nurse case manager designated by the local board of health, to ensure that a case management system is in place for every confirmed or clinically suspected case of tuberculosis.
  ⟨.duty, "The Tuberculosis Program", .yes, .no, "assign Tuberculosis Surveillance Nurses and epidemiologists, as necessary, to work cooperatively and in consultation with local board of health authorities and the nurse case manager designated by the local board of health, to ensure that a case management system is in place for every confirmed or clinically suspected case of tuberculosis", [], (.fact "assign Tuberculosis Surveillance Nurses and epidemiologists, as necessary, to work cooperatively and in consultation with local board of health authorities and the nurse case manager designated by the local board of health, to ensure that a case management system is in place for every confirmed or clinically suspected case of tuberculosis"), .review, 50364⟩,
  -- (2) In consultation with the treating health care provider, the nurse case manager, designated by the local board of health, determines that a medical treatment plan is in place and is in accordance with the current American Thoracic Society (ATS), CDC, and the Infectious Disease Society of America (IDSA) treatment standards.
  ⟨.statement, "", .yes, .no, "(2) In consultation with the treating health care provider, the nurse case manager, designated by the local board of health, determines that a medical treatment plan is in place and is in accordance with the current American Thoracic Society (ATS), CDC, and the Infectious Disease Society of America (IDSA) treatment standards.", [], (.fact "(2) In consultation with the treating health care provider, the nurse case manager, designated by the local board of health, determines that a medical treatment plan is in place and is in accordance with the current American Thoracic Society (ATS), CDC, and the Infectious Disease Society of America (IDSA) treatment standards."), .nonoperative, 50365⟩,
  -- (3) The initial case assessment and contact investigation by the local board of health shall begin within three working days of notification of a potential case of infectious tuberculosis.
  ⟨.duty, "The initial case assessment and contact investigation by the local board of health", .yes, .no, "begin within three working days of notification of a potential case of infectious tuberculosis", [⟨"within three working days",.le,3,1,"working day"⟩], (.both (.fact "begin") (.quantity "elapsed | within three working days of notification of a potential case of infectious tuberculosis" ⟨"within three working days",.le,3,1,"working day"⟩)), .review, 50366⟩,
  -- Contacts to the case shall be identified and categorized for their risk of tuberculosis infection as determined by their level of exposure and the person's potential for infectiousness.
  ⟨.duty, "Contacts to the case", .yes, .no, "be identified and categorized for their risk of tuberculosis infection as determined by their level of exposure and the person's potential for infectiousness", [], (.fact "be identified and categorized for their risk of tuberculosis infection as determined by their level of exposure and the person's potential for infectiousness"), .review, 50367⟩,
  -- Contacts shall be investigated according to current ATS, CDC, and the IDSA standards and the policies of the Tuberculosis Program.
  ⟨.duty, "Contacts", .yes, .no, "be investigated according to current ATS, CDC, and the IDSA standards and the policies of the Tuberculosis Program", [], (.fact "be investigated according to current ATS, CDC, and the IDSA standards and the policies of the Tuberculosis Program"), .review, 50368⟩,
  -- Contact investigation reports shall be prepared and updated in accordance with the Tuberculosis Program policies and procedures.
  ⟨.duty, "Contact investigation reports", .yes, .no, "be prepared and updated in accordance with the Tuberculosis Program policies and procedures", [], (.fact "be prepared and updated in accordance with the Tuberculosis Program policies and procedures"), .review, 50369⟩,
  -- (4) An individualized nursing care plan shall be developed by the nurse case manager designated by the board of health to advance the individual needs of the person who has confirmed or clinically suspected tuberculosis.
  ⟨.duty, "An individualized nursing care plan", .yes, .no, "be developed by the nurse case manager designated by the board of health to advance the individual needs of the person who has confirmed or clinically suspected tuberculosis", [], (.fact "be developed by the nurse case manager designated by the board of health to advance the individual needs of the person who has confirmed or clinically suspected tuberculosis"), .review, 50370⟩,
  -- The nursing care plan content, and standards of care management, shall be consistent with standards established by the Tuberculosis Program.
  ⟨.duty, "The nursing care plan content, and standards of care management", .yes, .no, "be consistent with standards established by the Tuberculosis Program", [], (.fact "be consistent with standards established by the Tuberculosis Program"), .review, 50371⟩
]
def art3633 : Article := ⟨3633,"105 CMR 365.200",art3633p0⟩

-- 105 CMR 365.300 https://www.mass.gov/regulations/105-CMR-36500-standards-for-management-of-tuberculosis-outside-hospitals
def art3634p0 : Array Rule := #[
  -- (A) All persons with confirmed or clinically suspected tuberculosis shall have an identified responsible physician, qualified and licensed to practice medicine, or a nurse practitioner licensed to practice in the expanded role under supervision, to provide medical supervision.
  ⟨.duty, "All persons with confirmed or clinically suspected tuberculosis", .yes, .no, "have an identified responsible physician, qualified and licensed to practice medicine, or a nurse practitioner licensed to practice in the expanded role under supervision, to provide medical supervision", [], (.fact "have an identified responsible physician, qualified and licensed to practice medicine, or a nurse practitioner licensed to practice in the expanded role under supervision, to provide medical supervision"), .review, 50372⟩,
  -- Medical treatment for tuberculosis shall be according to the current standards set forth by the ATS, CDC, and the IDSA or other qualified medical authority, for chemotherapy and follow-up.
  ⟨.duty, "Medical treatment for tuberculosis", .yes, .no, "be according to the current standards set forth by the ATS, CDC, and the IDSA or other qualified medical authority, for chemotherapy and follow-up", [], (.fact "be according to the current standards set forth by the ATS, CDC, and the IDSA or other qualified medical authority, for chemotherapy and follow-up"), .review, 50373⟩,
  -- The Tuberculosis Program shall make these standards available and provide consultation regarding appropriate therapy, when necessary.
  ⟨.duty, "The Tuberculosis Program", (.fact "when necessary"), .no, "make these standards available and provide consultation regarding appropriate therapy", [], (.both (.fact "make these standards available") (.fact "provide consultation regarding appropriate therapy")), .draft, 50374⟩,
  -- (B) Providers responsible for medical management of persons with confirmed or clinically suspected tuberculosis disease shall work in cooperation with the local board of health and the Tuberculosis Program for the purposes of case management as outlined in 105 CMR 365.200.
  ⟨.duty, "Providers responsible for medical management of persons with confirmed or clinically suspected tuberculosis disease", .yes, .no, "work in cooperation with the local board of health and the Tuberculosis Program for the purposes of case management as outlined in 105 CMR 365.200", [], (.fact "work in cooperation with the local board of health and the Tuberculosis Program for the purposes of case management as outlined in 105 CMR 365.200"), .review, 50375⟩,
  -- (C) Providers must also notify the local board of health in the town where the patient resides and the Tuberculosis Program of any person with confirmed or clinically suspected tuberculosis, in a communicable form, who is unable or unwilling to receive proper medical care and, as such, poses a threat to the public health.
  ⟨.duty, "Providers", (.fact "where the patient resides and the Tuberculosis Program of any person with confirmed or clinically suspected tuberculosis, in a communicable form, who is unable or unwilling to receive proper medical care and, as such, poses a threat to the public health"), .no, "also notify the local board of health in the town", [], (.fact "also notify the local board of health in the town"), .review, 50376⟩
]
def art3634 : Article := ⟨3634,"105 CMR 365.300",art3634p0⟩

-- 105 CMR 365.400 https://www.mass.gov/regulations/105-CMR-36500-standards-for-management-of-tuberculosis-outside-hospitals
def art3635p0 : Array Rule := #[
  -- Management and treatment of persons infected with tuberculosis, but without active disease, shall be provided in accordance with the current standards set forth by the ATS, CDC, and the ISDA or other qualified medical authority.
  ⟨.duty, "Management and treatment of persons infected with tuberculosis, but without active disease", .yes, .no, "be provided in accordance with the current standards set forth by the ATS, CDC, and the ISDA or other qualified medical authority", [], (.fact "be provided in accordance with the current standards set forth by the ATS, CDC, and the ISDA or other qualified medical authority"), .review, 50377⟩
]
def art3635 : Article := ⟨3635,"105 CMR 365.400",art3635p0⟩

-- 105 CMR 365.600 https://www.mass.gov/regulations/105-CMR-36500-standards-for-management-of-tuberculosis-outside-hospitals
def art3636p0 : Array Rule := #[
  -- Any acute or chronic care hospital or any other institution which provides health care to residents, including but not limited to: prisons;
  ⟨.statement, "", .yes, .no, "Any acute or chronic care hospital or any other institution which provides health care to residents, including but not limited to: prisons;", [], (.fact "Any acute or chronic care hospital or any other institution which provides health care to residents, including but not limited to: prisons;"), .nonoperative, 50378⟩,
  -- jails; residential treatment centers;
  ⟨.statement, "", .yes, .no, "jails; residential treatment centers;", [], (.fact "jails; residential treatment centers;"), .nonoperative, 50379⟩,
  -- nursing homes and rest homes, which plan to discharge a person with confirmed or clinically suspected tuberculosis into the community, shall do discharge planning in collaboration with the Tuberculosis Program.
  ⟨.duty, "nursing homes and rest homes", (.fact "which plan to discharge a person with confirmed or clinically suspected tuberculosis into the community"), .no, "do discharge planning in collaboration with the Tuberculosis Program", [], (.fact "do discharge planning in collaboration with the Tuberculosis Program"), .review, 50380⟩,
  -- The Tuberculosis Program shall be notified of such persons with confirmed or clinically suspected tuberculosis, upon his or her admission to the hospital or institution, or upon recognition of their confirmed or suspected state, in order to begin the process of outpatient case management planning.
  ⟨.duty, "The Tuberculosis Program", (.either (.fact "upon his or her admission to the hospital or institution,") (.fact "upon recognition of their confirmed or suspected state, in order to begin the process of outpatient case management planning")), .no, "be notified of such persons with confirmed or clinically suspected tuberculosis", [], (.fact "be notified of such persons with confirmed or clinically suspected tuberculosis"), .review, 50381⟩,
  -- A pre-discharge conference regarding case management shall be held and shall include the designated board of health case manager, the discharge planner and medical providers, and the Tuberculosis Surveillance Nurse from the Tuberculosis Program, as necessary.
  ⟨.duty, "A pre-discharge conference regarding case management", .yes, .no, "be held and shall include the designated board of health case manager, the discharge planner and medical providers, and the Tuberculosis Surveillance Nurse from the Tuberculosis Program, as necessary", [], (.both (.fact "be held") (.fact "include the designated board of health case manager, the discharge planner and medical providers, and the Tuberculosis Surveillance Nurse from the Tuberculosis Program, as necessary")), .review, 50382⟩,
  -- A plan for appropriate medical, nursing, and community agency follow-up shall be made prior to discharge into the community.
  ⟨.duty, "A plan for appropriate medical, nursing, and community agency follow-up", .yes, .no, "be made prior to discharge into the community", [], (.fact "be made prior to discharge into the community"), .review, 50383⟩,
  -- REGULATORY AUTHORITY 105 CMR 365.000: M.G.L. c. 111, §§ 3, 5, 6, 7, 18, 81, 94H, 95;
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 105 CMR 365.000: M.G.L. c. 111, §§ 3, 5, 6, 7, 18, 81, 94H, 95;", [], (.fact "REGULATORY AUTHORITY 105 CMR 365.000: M.G.L. c. 111, §§ 3, 5, 6, 7, 18, 81, 94H, 95;"), .nonoperative, 50384⟩,
  -- c. 111D, § 6.
  ⟨.statement, "", .yes, .no, "c. 111D, § 6.", [], (.fact "c. 111D, § 6."), .nonoperative, 50385⟩
]
def art3636 : Article := ⟨3636,"105 CMR 365.600",art3636p0⟩

-- 105 CMR 400.001 https://www.mass.gov/regulations/105-CMR-40000-state-sanitary-code-chapter-i-general-administrative-procedures
def art3637p0 : Array Rule := #[
  -- The purpose of 105 CMR 400.000 is to set forth administrative procedures to be followed in enforcement of the State Sanitary Code established underM.G.L. c. 111, § 127A.
  ⟨.purpose, "The", .yes, .no, "105 CMR 400.000 is to set forth administrative procedures to be followed in enforcement of the State Sanitary Code established underM.G.L. c. 111, § 127A", [], (.fact "105 CMR 400.000 is to set forth administrative procedures to be followed in enforcement of the State Sanitary Code established underM.G.L. c. 111, § 127A"), .review, 50386⟩,
  -- It shall supplement procedures set forth in other chapters of the State Sanitary Code.
  ⟨.duty, "It", .yes, .no, "supplement procedures set forth in other chapters of the State Sanitary Code", [], (.fact "supplement procedures set forth in other chapters of the State Sanitary Code"), .review, 50387⟩
]
def art3637 : Article := ⟨3637,"105 CMR 400.001",art3637p0⟩

-- 105 CMR 400.002 https://www.mass.gov/regulations/105-CMR-40000-state-sanitary-code-chapter-i-general-administrative-procedures
def art3638p0 : Array Rule := #[
  -- 105 CMR 400.000 is adopted under authority of M.G.L. c. 111, § 3 and 127A.
  ⟨.statement, "", .yes, .no, "105 CMR 400.000 is adopted under authority of M.G.L. c. 111, § 3 and 127A.", [], (.fact "105 CMR 400.000 is adopted under authority of M.G.L. c. 111, § 3 and 127A."), .nonoperative, 50388⟩
]
def art3638 : Article := ⟨3638,"105 CMR 400.002",art3638p0⟩

-- 105 CMR 400.003 https://www.mass.gov/regulations/105-CMR-40000-state-sanitary-code-chapter-i-general-administrative-procedures
def art3639p0 : Array Rule := #[
  -- 105 CMR 400.000 shall be known, and may be cited as, 105 CMR 400.000: State Sanitary Code, Chapter I: General Administrative Procedures.
  ⟨.construction, "105 CMR 400.000", .yes, .no, "be known, and may be cited as, 105 CMR 400.000: State Sanitary Code, Chapter I: General Administrative Procedures", [], (.fact "be known, and may be cited as, 105 CMR 400.000: State Sanitary Code, Chapter I: General Administrative Procedures"), .review, 50389⟩
]
def art3639 : Article := ⟨3639,"105 CMR 400.003",art3639p0⟩

-- 105 CMR 400.010 https://www.mass.gov/regulations/105-CMR-40000-state-sanitary-code-chapter-i-general-administrative-procedures
def art3640p0 : Array Rule := #[
  -- The State Sanitary Code, shall apply throughout the Commonwealth unless and to the extent the provisions of any chapter are expressly limited.
  ⟨.construction, "The State Sanitary Code", .yes, (.fact "unless and to the extent the provisions of any chapter are expressly limited"), "apply throughout the Commonwealth", [], (.fact "apply throughout the Commonwealth"), .review, 50390⟩
]
def art3640 : Article := ⟨3640,"105 CMR 400.010",art3640p0⟩

-- 105 CMR 400.015 https://www.mass.gov/regulations/105-CMR-40000-state-sanitary-code-chapter-i-general-administrative-procedures
def art3641p0 : Array Rule := #[
  -- Unless otherwise expresslyprovided inany other article, the legally designated health authority of any city, town, country, or other legally constituted governmental unitwithin the Commonwealth having the usual powers and duties of the board of health may, as it considers necessary to promote and protect the health and well being of the particular locality under its jurisdiction, adopt under its own legal power as exists in the General Laws any rules or regulations containing requirements stricter than those contained in the State Sanitary Code.
  ⟨.permission, "the legally designated health authority of any city, town, country, or other legally constituted governmental unitwithin the Commonwealth having the usual powers and duties of the board of health", .yes, (.fact "Unless otherwise expresslyprovided inany other article"), "as it considers necessary to promote and protect the health and well being of the particular locality under its jurisdiction, adopt under its own legal power as exists in the General Laws any rules or regulations containing requirements stricter than those contained in the State Sanitary Code", [], (.fact "as it considers necessary to promote and protect the health and well being of the particular locality under its jurisdiction, adopt under its own legal power as exists in the General Laws any rules or regulations containing requirements stricter than those contained in the State Sanitary Code"), .review, 50391⟩,
  -- Nor should the existence of the State Sanitary Code limit or otherwise affect the power of any health authority with respect to any matter for which the State Sanitary Code makes no provision.
  ⟨.procedure, "Nor", .yes, .no, "the existence of the State Sanitary Code limit or otherwise affect the power of any health authority with respect to any matter for which the State Sanitary Code makes no provision", [], (.fact "the existence of the State Sanitary Code limit or otherwise affect the power of any health authority with respect to any matter for which the State Sanitary Code makes no provision"), .review, 50392⟩
]
def art3641 : Article := ⟨3641,"105 CMR 400.015",art3641p0⟩

-- 105 CMR 400.100 https://www.mass.gov/regulations/105-CMR-40000-state-sanitary-code-chapter-i-general-administrative-procedures
def art3642p0 : Array Rule := #[
  -- (A) Inspection Authority. In order to properly carry out their respective responsibilities under the State Sanitary Code and properly to protect the health and well-being of the people of the Commonwealth, the board of health and the Department of Public Health or the authorized agent or representative of either are authorized to enter, examine, or survey at any reasonable time such places as they consider necessary, and otherwise to conduct such examination or survey as is expressly provided in any other chapter of the State Sanitary Code.
  ⟨.permission, "Inspection Authority. In order to properly carry out their respective responsibilities under the State Sanitary Code and properly to protect the health and well-being of the people of the Commonwealth, the board of health and the Department of Public Health or the authorized agent or representative of either", .yes, .no, "enter, examine, or survey at any reasonable time such places as they consider necessary, and otherwise to conduct such examination or survey as is expressly provided in any other chapter of the State Sanitary Code", [], (.fact "enter, examine, or survey at any reasonable time such places as they consider necessary, and otherwise to conduct such examination or survey as is expressly provided in any other chapter of the State Sanitary Code"), .review, 50393⟩,
  -- (B) Systematic Area Inspections. The board of health and the Department of Public Health or the authorized agent or representative of either are authorized to develop and adopt plans for the systematic, periodic area inspection of dwellings, dwelling units, rooming houses, and rooming units.
  ⟨.permission, "Systematic Area Inspections. The board of health and the Department of Public Health or the authorized agent or representative of either", .yes, .no, "develop and adopt plans for the systematic, periodic area inspection of dwellings, dwelling units, rooming houses, and rooming units", [], (.fact "develop and adopt plans for the systematic, periodic area inspection of dwellings, dwelling units, rooming houses, and rooming units"), .review, 50394⟩,
  -- (C) Interference. If any owner, occupant, or other person refuses, impedes, inhibits, interferes with, restricts, or obstructs entryand free access to every part of the structure, operationor premise where inspection authorized by the State Sanitary Code is sought, the board of health or the Commissioner of Public Health or the authorized agent or representative of either may:
  ⟨.permission, "Interference. occupant, or other person refuses, impedes, inhibits, interferes with, restricts, or obstructs entryand free access to every part of the structure, operationor premise the board of health or the Commissioner of Public Health or the authorized agent or representative of either", (.both (.fact "If any owner") (.fact "where inspection authorized by the State Sanitary Code is sought")), .no, "(C) Interference. If any owner, occupant, or other person refuses, impedes, inhibits, interferes with, restricts, or obstructs entryand free access to every part of the structure, operationor premise where inspection authorized by the State Sanitary Code is sought, the board of health or the Commissioner of Public Health or the authorized agent or representative of either may:", [], (.fact "(C) Interference. If any owner, occupant, or other person refuses, impedes, inhibits, interferes with, restricts, or obstructs entryand free access to every part of the structure, operationor premise where inspection authorized by the State Sanitary Code is sought, the board of health or the Commissioner of Public Health or the authorized agent or representative of either may:"), .review, 50395⟩,
  -- (1) seek in a court of competent jurisdiction a search warrant so as to apprise the owner, occupant or other person concerning the nature of the inspection and justification for it and may seek the assistance of police authorities in presenting said warrant and/or
  ⟨.permission, "seek in a court of competent jurisdiction a search warrant so as to apprise the owner, occupant or other person concerning the nature of the inspection and justification for it and", .yes, .no, "seek the assistance of police authorities in presenting said warrant and/or", [], (.fact "seek the assistance of police authorities in presenting said warrant and/or"), .review, 50396⟩,
  -- (2) revoke or suspend any license, permit or other permission regulated under the State Sanitary Code where inspection of the structure, operation or premises is sought to determine compliance with the State Sanitary Code.
  ⟨.statement, "", .yes, .no, "(2) revoke or suspend any license, permit or other permission regulated under the State Sanitary Code where inspection of the structure, operation or premises is sought to determine compliance with the State Sanitary Code.", [], (.fact "(2) revoke or suspend any license, permit or other permission regulated under the State Sanitary Code where inspection of the structure, operation or premises is sought to determine compliance with the State Sanitary Code."), .nonoperative, 50397⟩
]
def art3642 : Article := ⟨3642,"105 CMR 400.100",art3642p0⟩

-- 105 CMR 400.200 https://www.mass.gov/regulations/105-CMR-40000-state-sanitary-code-chapter-i-general-administrative-procedures
def art3643p0 : Array Rule := #[
  -- (A) General Procedures. Unless otherwise expressly provided in any article of the State Sanitary Code, each board of health may enforce the State Sanitary Code by fine inaccordance with 105 CMR 400.700, or otherwise at law or in equity in the same manner that local rules and regulations are enforced;
  ⟨.permission, "General Procedures. each board of health", .yes, (.fact "Unless otherwise expressly provided in any article of the State Sanitary Code"), "enforce the State Sanitary Code by fine inaccordance with 105 CMR 400.700, or otherwise at law or in equity in the same manner that local rules and regulations are enforced", [], (.fact "enforce the State Sanitary Code by fine inaccordance with 105 CMR 400.700, or otherwise at law or in equity in the same manner that local rules and regulations are enforced"), .review, 50398⟩,
  -- except however, 105 CMR 400.000 does not authorize a bill in equity in lieu of 105 CMR 400.100(C).
  ⟨.exclusion, "105 CMR 400.000", .yes, (.fact "except however"), "a bill in equity in lieu of 105 CMR 400.100(C)", [], (.fact "a bill in equity in lieu of 105 CMR 400.100(C)"), .review, 50399⟩,
  -- (B) Emergency Procedures. (1) Whenever an emergency exists in which the interest of protecting the public health requires that ordinary procedures be dispensed with, the board of health or its authorized agent, acting in accordance with the provisions of M.G.L. c. 111, § 30, may, without notice or hearing, issue an order reciting the existence of the emergency and requiring that such action be taken as the board of health deems necessary to meet the emergency.
  ⟨.permission, "Emergency Procedures. (1) the board of health or its authorized agent, acting in accordance with the provisions of M.G.L. c. 111, § 30", (.fact "Whenever an emergency exists in which the interest of protecting the public health requires that ordinary procedures be dispensed with"), .no, "without notice or hearing, issue an order reciting the existence of the emergency and requiring that such action be taken as the board of health deems necessary to meet the emergency", [], (.fact "without notice or hearing, issue an order reciting the existence of the emergency and requiring that such action be taken as the board of health deems necessary to meet the emergency"), .review, 50400⟩,
  -- Notwithstanding any other provision of the State Sanitary Code, any person to whom such order is directed shall comply therewith within the time specified in the order.
  ⟨.duty, "any person to whom such order is directed", (.fact "Notwithstanding any other provision of the State Sanitary Code"), .no, "comply therewith within the time specified in the order", [], (.fact "comply therewith within the time specified in the order"), .review, 50401⟩,
  -- Each day's failure to comply with the order shall constitute a separate offense.
  ⟨.construction, "Each day's failure to comply with the order", .yes, .no, "constitute a separate offense", [], (.fact "constitute a separate offense"), .review, 50402⟩,
  -- Upon compliance with the order and within seven days after the day the order has been served, he may file a written petition in the office of the board of health requesting a hearing.
  ⟨.permission, "he", (.fact "Upon compliance with the order and within seven days after the day the order has been served"), .no, "file a written petition in the office of the board of health requesting a hearing", [⟨"within seven days",.le,7,1,"day"⟩], (.fact "file a written petition in the office of the board of health requesting a hearing"), .review, 50403⟩,
  -- He shall be granted a hearing as soon as possible but not later than ten days after the filing of the petition.
  ⟨.duty, "He", .yes, .no, "be granted a hearing as soon as possible but not later than ten days after the filing of the petition", [⟨"not later than ten days",.le,10,1,"day"⟩], (.both (.fact "be granted a hearing as soon as possible but") (.quantity "elapsed | not later than ten days after the filing of the petition" ⟨"not later than ten days",.le,10,1,"day"⟩)), .review, 50404⟩,
  -- The procedures for such hearing shall otherwise conform with the hearing requirements which would have existed had the order been issued under non-emergency circumstances.
  ⟨.duty, "The procedures for such hearing", .yes, .no, "otherwise conform with the hearing requirements which would have existed had the order been issued under non-emergency circumstances", [], (.fact "otherwise conform with the hearing requirements which would have existed had the order been issued under non-emergency circumstances"), .review, 50405⟩,
  -- (2) No provision of this subsection shall be construed as a limitation on the emergency powers of the Department of Public Health of the Commonwealth.
  ⟨.construction, "No provision of this subsection", .yes, .no, "shall be construed as a limitation on the emergency powers of the Department of Public Health of the Commonwealth", [], (.fact "shall be construed as a limitation on the emergency powers of the Department of Public Health of the Commonwealth"), .review, 50406⟩
]
def art3643 : Article := ⟨3643,"105 CMR 400.200",art3643p0⟩

-- 105 CMR 400.300 https://www.mass.gov/regulations/105-CMR-40000-state-sanitary-code-chapter-i-general-administrative-procedures
def art3644p0 : Array Rule := #[
  -- (A) If as a result of any study, inspection, or survey made under 105 CMR 400.000 or under the provisions of any other chapter of the State Sanitary Code the Commissioner of Public Health or his authorized representative determines that compliance with the State Sanitary Code has not been effected, he shall, in writing, notify the appropriate board of health of such determination, allotting a reasonable time in which compliance shall be effected, and requesting that the board of health, in writing, notify the Commissioner of Public Health of what action it has taken, and what other action has been taken to effect compliance with the State Sanitary Code.
  ⟨.duty, "inspection, or survey made under 105 CMR 400.000 or under the provisions of any other chapter of the State Sanitary Code the Commissioner of Public Health or his authorized representative determines", (.both (.fact "If as a result of any study") (.fact "that compliance with the State Sanitary Code has not been effected, he")), .no, "in writing, notify the appropriate board of health of such determination, allotting a reasonable time in which compliance shall be effected, and requesting that the board of health, in writing, notify the Commissioner of Public Health of what action it has taken, and what other action has been taken to effect compliance with the State Sanitary Code", [], (.fact "in writing, notify the appropriate board of health of such determination, allotting a reasonable time in which compliance shall be effected, and requesting that the board of health, in writing, notify the Commissioner of Public Health of what action it has taken, and what other action has been taken to effect compliance with the State Sanitary Code"), .review, 50407⟩,
  -- (B) Ifthe commissioner is not so notified, or if after notification he determines that action sufficient to effect compliance with the provisions of the State Sanitary Code has not been taken, the local board of health shall be deemed to have failed to effect compliance with the State Sanitary Code.
  ⟨.construction, "Ifthe commissioner is not so notified, or the local board of health", (.fact "if after notification he determines that action sufficient to effect compliance with the provisions of the State Sanitary Code has not been taken"), .no, "shall be deemed to have failed to effect compliance with the State Sanitary Code", [], (.fact "shall be deemed to have failed to effect compliance with the State Sanitary Code"), .review, 50408⟩,
  -- (C) Whenever any local board of health has failed after a reasonable length of time to enforce the State Sanitary Code, the Commissioner of Public Health of the Commonwealth or his designated representative may act for the Commonwealth in any way that the local board of health is authorized to act to effect compliance.
  ⟨.permission, "the Commissioner of Public Health of the Commonwealth or his designated representative", (.fact "Whenever any local board of health has failed after a reasonable length of time to enforce the State Sanitary Code"), .no, "act for the Commonwealth in any way that the local board of health is authorized to act to effect compliance", [], (.fact "act for the Commonwealth in any way that the local board of health is authorized to act to effect compliance"), .review, 50409⟩
]
def art3644 : Article := ⟨3644,"105 CMR 400.300",art3644p0⟩

-- 105 CMR 400.400 https://www.mass.gov/regulations/105-CMR-40000-state-sanitary-code-chapter-i-general-administrative-procedures
def art3645p0 : Array Rule := #[
  -- (A) Unless otherwise stated in any chapter in the State Sanitary Code, orders issued under the provisions of the State Sanitary Code shall be served on all persons responsible for the violation of regulations.
  ⟨.duty, "orders issued under the provisions of the State Sanitary Code", .yes, (.fact "Unless otherwise stated in any chapter in the State Sanitary Code"), "be served on all persons responsible for the violation of regulations", [], (.fact "be served on all persons responsible for the violation of regulations"), .review, 50410⟩,
  -- (B) These orders shall be served in the following manner:
  ⟨.duty, "These orders", .yes, .no, "be served in the following manner", [], (.fact "be served in the following manner"), .review, 50411⟩,
  -- (1) personally, by any person authorized to serve civil process, or
  ⟨.statement, "", .yes, .no, "(1) personally, by any person authorized to serve civil process, or", [], (.fact "(1) personally, by any person authorized to serve civil process, or"), .nonoperative, 50412⟩,
  -- (2) by any person authorized to serve civil process by leaving a copyofthe order at his last and usual place of abode, or
  ⟨.statement, "", .yes, .no, "(2) by any person authorized to serve civil process by leaving a copyofthe order at his last and usual place of abode, or", [], (.fact "(2) by any person authorized to serve civil process by leaving a copyofthe order at his last and usual place of abode, or"), .nonoperative, 50413⟩,
  -- (3) by sending him a copy of the order by registered or certified mail, return receipt requested, if he is within the Commonwealth, or
  ⟨.statement, "", .yes, .no, "(3) by sending him a copy of the order by registered or certified mail, return receipt requested, if he is within the Commonwealth, or", [], (.fact "(3) by sending him a copy of the order by registered or certified mail, return receipt requested, if he is within the Commonwealth, or"), .nonoperative, 50414⟩,
  -- (4) if his last and usual place of abode is unknown or outside the Commonwealth, by posting a copy of the order in a conspicuous place on or about the premises and by advertising it for at least three out of five consecutive days in one or more newspapers of general circulation within the municipality wherein the building or premises affected is situated.
  ⟨.statement, "", .yes, .no, "(4) if his last and usual place of abode is unknown or outside the Commonwealth, by posting a copy of the order in a conspicuous place on or about the premises and by advertising it for at least three out of five consecutive days in one or more newspapers of general circulation within the municipality wherein the building or premises affected is situated.", [], (.fact "(4) if his last and usual place of abode is unknown or outside the Commonwealth, by posting a copy of the order in a conspicuous place on or about the premises and by advertising it for at least three out of five consecutive days in one or more newspapers of general circulation within the municipality wherein the building or premises affected is situated."), .nonoperative, 50415⟩
]
def art3645 : Article := ⟨3645,"105 CMR 400.400",art3645p0⟩

-- 105 CMR 400.500 https://www.mass.gov/regulations/105-CMR-40000-state-sanitary-code-chapter-i-general-administrative-procedures
def art3646p0 : Array Rule := #[
  -- (A) Procedure for Requesting and Holding Hearing.
  ⟨.statement, "", .yes, .no, "(A) Procedure for Requesting and Holding Hearing.", [], (.fact "(A) Procedure for Requesting and Holding Hearing."), .nonoperative, 50416⟩,
  -- Unless otherwise specified in the State Sanitary Code, the person or persons to whom any order has been served pursuant to any regulation of the State Sanitary Code may request a hearing before the board of health by filing with the board of health within seven days after the day the order was served, a written petition requesting a hearing on the matter.
  ⟨.permission, "the person or persons to whom any order has been served pursuant to any regulation of the State Sanitary Code", .yes, (.fact "Unless otherwise specified in the State Sanitary Code"), "request a hearing before the board of health by filing with the board of health within seven days after the day the order was served, a written petition requesting a hearing on the matter", [⟨"within seven days",.le,7,1,"day"⟩], (.fact "request a hearing before the board of health by filing with the board of health within seven days after the day the order was served, a written petition requesting a hearing on the matter"), .review, 50417⟩,
  -- Upon receipt of such petition, the board of health shall set a time and place for such hearing and shall inform the petitioner thereof in writing.
  ⟨.duty, "the board of health", (.fact "Upon receipt of such petition"), .no, "set a time and place for such hearing and shall inform the petitioner thereof in writing", [], (.both (.fact "set a time and place for such hearing") (.fact "inform the petitioner thereof in writing")), .review, 50418⟩,
  -- The hearing shall be commenced not later than 30 days after the day on which the order was served.
  ⟨.duty, "The hearing", .yes, .no, "be commenced not later than 30 days after the day on which the order was served", [⟨"not later than 30 days",.le,30,1,"day"⟩], (.both (.fact "be commenced") (.quantity "elapsed | not later than 30 days after the day on which the order was served" ⟨"not later than 30 days",.le,30,1,"day"⟩)), .review, 50419⟩,
  -- The board of health, upon application of the petitioner, may postpone the date of hearing for a reasonable time beyond such 30-day period if in the judgment of the board of health the petitioner has submitted a good and sufficient reason for such postponement.
  ⟨.permission, "The board of health", (.both (.fact "upon application of the petitioner") (.fact "if in the judgment of the board of health the petitioner has submitted a good and sufficient reason for such postponement")), .no, "postpone the date of hearing for a reasonable time beyond such 30-day period", [], (.fact "postpone the date of hearing for a reasonable time beyond such 30-day period"), .review, 50420⟩,
  -- (B) Hearing ofPetitioner. At the hearingthe petitioner shall be given an opportunity to be heard and to show why the order should be modified or withdrawn.
  ⟨.duty, "Hearing ofPetitioner. At the hearingthe petitioner", .yes, .no, "be given an opportunity to be heard and to show why the order should be modified or withdrawn", [], (.fact "be given an opportunity to be heard and to show why the order should be modified or withdrawn"), .review, 50421⟩,
  -- (C) Procedure by the Board AfterHearing.
  ⟨.statement, "", .yes, .no, "(C) Procedure by the Board AfterHearing.", [], (.fact "(C) Procedure by the Board AfterHearing."), .nonoperative, 50422⟩,
  -- After the hearing the board of health shall sustain, modify, or withdraw the order and shall inform the petitioner in writing of its decision.
  ⟨.duty, "After the hearing the board of health", .yes, .no, "sustain, modify, or withdraw the order and shall inform the petitioner in writing of its decision", [], (.both (.fact "sustain, modify, or withdraw the order") (.fact "inform the petitioner in writing of its decision")), .review, 50423⟩,
  -- If the board of health sustains or modifies the order, it shall be carried out within the time period allotted in the original order or in the modification.
  ⟨.duty, "it", (.fact "If the board of health sustains or modifies the order"), .no, "be carried out within the time period allotted in the original order or in the modification", [], (.fact "be carried out within the time period allotted in the original order or in the modification"), .review, 50424⟩,
  -- (D) Public Record. Every notice, order, or other record prepared by the board of health in connection with the hearing shall be entered as a matter of public record in the office of the clerk of the city or town, or in the office of the board of health.
  ⟨.duty, "Public Record. Every notice, order, or other record prepared by the board of health in connection with the hearing", .yes, .no, "be entered as a matter of public record in the office of the clerk of the city or town, or in the office of the board of health", [], (.fact "be entered as a matter of public record in the office of the clerk of the city or town, or in the office of the board of health"), .review, 50425⟩,
  -- (E) Hearing Petition not Submitted, or Sustaining of Order.
  ⟨.statement, "", .yes, .no, "(E) Hearing Petition not Submitted, or Sustaining of Order.", [], (.fact "(E) Hearing Petition not Submitted, or Sustaining of Order."), .nonoperative, 50426⟩,
  -- If a written petition for a hearing is not filed with the board of health within seven days after the day an order has been served or if after a hearingthe order has been sustained in any part, each day's failure to comply with the order as issued or modified shall constitute an additional offense.
  ⟨.construction, "each day's failure to comply with the order as issued or modified", (.either (.fact "If a written petition for a hearing is not filed with the board of health within seven days after the day an order has been served") (.fact "if after a hearingthe order has been sustained in any part")), .no, "constitute an additional offense", [⟨"within seven days",.le,7,1,"day"⟩], (.fact "constitute an additional offense"), .review, 50427⟩
]
def art3646 : Article := ⟨3646,"105 CMR 400.500",art3646p0⟩

-- 105 CMR 400.600 https://www.mass.gov/regulations/105-CMR-40000-state-sanitary-code-chapter-i-general-administrative-procedures
def art3647p0 : Array Rule := #[
  -- Anypersonaggrieved by the final decision of the board of healthwithrespect to the denialofplan approval, the denial of revocation or failure to renew a license, or with respect to any order issued under the provisions of the State Sanitary Code may seek relief therefrom in any court of competent jurisdiction, as provided by the laws of this Commonwealth.
  ⟨.permission, "Anypersonaggrieved by the final decision of the board of healthwithrespect to the denialofplan approval, the denial of revocation or failure to renew a license, or with respect to any order issued under the provisions of the State Sanitary Code", .yes, .no, "seek relief therefrom in any court of competent jurisdiction, as provided by the laws of this Commonwealth", [], (.fact "seek relief therefrom in any court of competent jurisdiction, as provided by the laws of this Commonwealth"), .review, 50428⟩
]
def art3647 : Article := ⟨3647,"105 CMR 400.600",art3647p0⟩

-- 105 CMR 400.700 https://www.mass.gov/regulations/105-CMR-40000-state-sanitary-code-chapter-i-general-administrative-procedures
def art3648p0 : Array Rule := #[
  -- (A) Interference After Search Warrant Presented.
  ⟨.statement, "", .yes, .no, "(A) Interference After Search Warrant Presented.", [], (.fact "(A) Interference After Search Warrant Presented."), .nonoperative, 50429⟩,
  -- Any owner, occupant, or other person who refuses, impedes, inhibits, interferes with, restricts or obstructs entry and free access to every part of the structure, operation or premises where inspection authorized by the State Sanitary Code is sought after a search warrant has been obtained and presented in accordance with 105 CMR 400.100(C), shall be fined not less than ten nor more than $500.
  ⟨.duty, "Any owner, occupant, or other person", (.both (.fact "where inspection authorized by the State Sanitary Code is sought after a search warrant has been obtained and presented in accordance with 105 CMR 400.100(C)") (.fact "who refuses, impedes, inhibits, interferes with, restricts or obstructs entry and free access to every part of the structure, operation or premises")), .no, "be fined not less than ten nor more than $500", [⟨"nor more than $500",.le,500,1,"dollar"⟩], (.fact "be fined not less than ten nor more than $500"), .review, 50430⟩,
  -- (B) Failure to Comply With an Order.
  ⟨.statement, "", .yes, .no, "(B) Failure to Comply With an Order.", [], (.fact "(B) Failure to Comply With an Order."), .nonoperative, 50431⟩,
  -- Any person who shall fail to comply with any order issued pursuant to the provisions of the State Sanitary Code shall upon conviction be fined not less than ten nor more than $500.
  ⟨.duty, "Any person", (.both (.fact "upon conviction be fined not less than ten nor more than $500") (.fact "who")), .no, "fail to comply with any order issued pursuant to the provisions of the State Sanitary Code shall", [⟨"nor more than $500",.le,500,1,"dollar"⟩], (.fact "fail to comply with any order issued pursuant to the provisions of the State Sanitary Code shall"), .review, 50432⟩,
  -- Each day's failure to comply with an order shall constitute a separate violation.
  ⟨.construction, "Each day's failure to comply with an order", .yes, .no, "constitute a separate violation", [], (.fact "constitute a separate violation"), .review, 50433⟩,
  -- (C) Penalties not Otherwise Provided.
  ⟨.statement, "", .yes, .no, "(C) Penalties not Otherwise Provided.", [], (.fact "(C) Penalties not Otherwise Provided."), .nonoperative, 50434⟩,
  -- Any person who shall violate any provision of the State Sanitary Code for which penalty is not otherwise provided inanyofthe GeneralLaws or in any other provision of the State Sanitary Code shall upon conviction be fined not less than ten nor more than $500.
  ⟨.duty, "Any person", (.both (.fact "upon conviction be fined not less than ten nor more than $500") (.fact "who")), .no, "violate any provision of the State Sanitary Code for which penalty is not otherwise provided inanyofthe GeneralLaws or in any other provision of the State Sanitary Code shall", [⟨"nor more than $500",.le,500,1,"dollar"⟩], (.fact "violate any provision of the State Sanitary Code for which penalty is not otherwise provided inanyofthe GeneralLaws or in any other provision of the State Sanitary Code shall"), .review, 50435⟩
]
def art3648 : Article := ⟨3648,"105 CMR 400.700",art3648p0⟩

-- 105 CMR 400.800 https://www.mass.gov/regulations/105-CMR-40000-state-sanitary-code-chapter-i-general-administrative-procedures
def art3649p0 : Array Rule := #[
  -- (A) Variance Permitted. The board of health may vary the application of anyprovisionofthis article with respect to any particular case when, in its opinion, the enforcement thereof would do manifest injustice;
  ⟨.permission, "Variance Permitted. The board of health", (.fact "when, in its opinion, the enforcement thereof would do manifest injustice"), .no, "vary the application of anyprovisionofthis article with respect to any particular case", [], (.fact "vary the application of anyprovisionofthis article with respect to any particular case"), .review, 50436⟩,
  -- provided, that the decision of the board of health shall not conflict with the spirit of any minimum standard established by the State Sanitary Code.
  ⟨.ban, "provided", (.fact "that the decision of the board of health"), .no, "conflict with the spirit of any minimum standard established by the State Sanitary Code", [], (.fact "conflict with the spirit of any minimum standard established by the State Sanitary Code"), .review, 50437⟩,
  -- Any variance granted by the board of health shall be in writing.
  ⟨.duty, "Any variance granted by the board of health", .yes, .no, "be in writing", [], (.fact "be in writing"), .review, 50438⟩,
  -- A copy of any such variance shall, while it is in effect, be available to the public at allreasonable hours in the office of the clerk of the city or town, or in the office of the board of health, and notice of the grant of variance shall be filed with the Commissioner of Public Health of the Commonwealth.
  ⟨.duty, "A copy of any such variance", .yes, .no, "while it is in effect, be available to the public at allreasonable hours in the office of the clerk of the city or town, or in the office of the board of health, and notice of the grant of variance shall be filed with the Commissioner of Public Health of the Commonwealth", [], (.fact "while it is in effect, be available to the public at allreasonable hours in the office of the clerk of the city or town, or in the office of the board of health, and notice of the grant of variance shall be filed with the Commissioner of Public Health of the Commonwealth"), .review, 50439⟩,
  -- (B) Expiration, Modification, Suspension.
  ⟨.statement, "", .yes, .no, "(B) Expiration, Modification, Suspension.", [], (.fact "(B) Expiration, Modification, Suspension."), .nonoperative, 50440⟩,
  -- Any variance or other modification authorized to be made by this article may be subject to such qualification, revocation, suspension, or expiration as the board of health expresses in its grant.
  ⟨.permission, "Any variance or other modification authorized to be made by this article", (.fact "subject to such qualification, revocation, suspension, or expiration as the board of health expresses in its grant"), .no, "be", [], (.fact "be"), .review, 50441⟩,
  -- A variance or other modification authorized to be made by this article may otherwise be revoked, modified, or suspended, in whole or in part, only after the holder thereof has been notified in writing and has been given an opportunity to be heard, in conformity with the requirements for an order and hearing of 105 CMR 400.400 and 400.500.
  ⟨.permission, "A variance or other modification authorized to be made by this article", .yes, .no, "otherwise be revoked, modified, or suspended, in whole or in part, only after the holder thereof has been notified in writing and has been given an opportunity to be heard, in conformity with the requirements for an order and hearing of 105 CMR 400.400 and 400.500", [], (.fact "otherwise be revoked, modified, or suspended, in whole or in part, only after the holder thereof has been notified in writing and has been given an opportunity to be heard, in conformity with the requirements for an order and hearing of 105 CMR 400.400 and 400.500"), .review, 50442⟩
]
def art3649 : Article := ⟨3649,"105 CMR 400.800",art3649p0⟩

-- 105 CMR 400.900 https://www.mass.gov/regulations/105-CMR-40000-state-sanitary-code-chapter-i-general-administrative-procedures
def art3650p0 : Array Rule := #[
  -- If any chapter, section, paragraph, sentence, clause, phrase, or word of the State Sanitary Code shallbe declared invalid for any reason whatsoever, that decision shall not affect any other portionof the State Sanitary Code, which shall remain in full force and effect;
  ⟨.ban, "section, paragraph, sentence, clause, phrase, or word of the State Sanitary Code shallbe declared invalid for any reason whatsoever", (.both (.fact "If any chapter") (.fact "that decision")), .no, "affect any other portionof the State Sanitary Code, which shall remain in full force and effect", [], (.fact "affect any other portionof the State Sanitary Code, which shall remain in full force and effect"), .review, 50443⟩,
  -- and to this end the provisions of the State Sanitary Code are hereby declared severable.
  ⟨.statement, "", .yes, .no, "and to this end the provisions of the State Sanitary Code are hereby declared severable.", [], (.fact "and to this end the provisions of the State Sanitary Code are hereby declared severable."), .nonoperative, 50444⟩,
  -- REGULATORY AUTHORITY 105 CMR 400.000: M.G.L. c. 111, §§ 3 and 127A.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 105 CMR 400.000: M.G.L. c. 111, §§ 3 and 127A.", [], (.fact "REGULATORY AUTHORITY 105 CMR 400.000: M.G.L. c. 111, §§ 3 and 127A."), .nonoperative, 50445⟩
]
def art3650 : Article := ⟨3650,"105 CMR 400.900",art3650p0⟩

-- 105 CMR 410.001 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3651p0 : Array Rule := #[
  -- The purposes of 105 CMR 410.000 are to:
  ⟨.statement, "", .yes, .no, "The purposes of 105 CMR 410.000 are to:", [], (.fact "The purposes of 105 CMR 410.000 are to:"), .nonoperative, 50446⟩,
  -- (A) Establish minimum standards for housing to protect the health, safety, and well-being of occupants and the general public;
  ⟨.statement, "", .yes, .no, "(A) Establish minimum standards for housing to protect the health, safety, and well-being of occupants and the general public;", [], (.fact "(A) Establish minimum standards for housing to protect the health, safety, and well-being of occupants and the general public;"), .nonoperative, 50447⟩,
  -- (B) Provide enforcement procedures for boards of health to ensure compliance with 105 CMR 410.000;
  ⟨.statement, "", .yes, .no, "(B) Provide enforcement procedures for boards of health to ensure compliance with 105 CMR 410.000;", [], (.fact "(B) Provide enforcement procedures for boards of health to ensure compliance with 105 CMR 410.000;"), .nonoperative, 50448⟩,
  -- and (C) Facilitate the use of legal remedies available to occupants of substandard housing.
  ⟨.statement, "", .yes, .no, "and (C) Facilitate the use of legal remedies available to occupants of substandard housing.", [], (.fact "and (C) Facilitate the use of legal remedies available to occupants of substandard housing."), .nonoperative, 50449⟩
]
def art3651 : Article := ⟨3651,"105 CMR 410.001",art3651p0⟩

-- 105 CMR 410.002 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3652p0 : Array Rule := #[
  -- (A) The provisions of 105 CMR 410.000 apply to all residences as defined in 105 CMR 410.010, unless otherwise specified in 105 CMR 410.000.
  ⟨.scope, "The provisions of 105 CMR 410.000", .yes, (.fact "unless otherwise specified in 105 CMR 410.000"), "all residences as defined in 105 CMR 410.010", [], (.fact "all residences as defined in 105 CMR 410.010"), .review, 50450⟩,
  -- Applicable requirements of Massachusetts General Law, 780 CMR: State Board of Building Regulations and Standards and other specialized codes included in M.G.L. c. 143, § 96 shall be adhered to in the design, construction, and maintenance of buildings, structures and equipment.
  ⟨.duty, "Applicable requirements of Massachusetts General Law, 780 CMR: State Board of Building Regulations and Standards and other specialized codes included in M.G.L. c. 143, § 96", .yes, .no, "be adhered to in the design, construction, and maintenance of buildings, structures and equipment", [], (.fact "be adhered to in the design, construction, and maintenance of buildings, structures and equipment"), .review, 50451⟩,
  -- (B) The provisions of 105 CMR 410.000 shall not apply to any residence:
  ⟨.exceptionRule, "The provisions of 105 CMR 410.000", .yes, .no, "to any residence", [], (.fact "to any residence"), .review, 50452⟩,
  -- (1) Otherwise required to conform to minimum habitation standards specified in other chapters of the State Sanitary Code, or otherwise exempt by statute;
  ⟨.statement, "", .yes, .no, "(1) Otherwise required to conform to minimum habitation standards specified in other chapters of the State Sanitary Code, or otherwise exempt by statute;", [], (.fact "(1) Otherwise required to conform to minimum habitation standards specified in other chapters of the State Sanitary Code, or otherwise exempt by statute;"), .nonoperative, 50453⟩,
  -- (2) Used exclusively as a temporary overnight shelter;
  ⟨.statement, "", .yes, .no, "(2) Used exclusively as a temporary overnight shelter;", [], (.fact "(2) Used exclusively as a temporary overnight shelter;"), .nonoperative, 50454⟩,
  -- (3) Owned by an agency of the Commonwealth;
  ⟨.statement, "", .yes, .no, "(3) Owned by an agency of the Commonwealth;", [], (.fact "(3) Owned by an agency of the Commonwealth;"), .nonoperative, 50455⟩,
  -- (4) In any hospital, convalescent, nursing home, or rest home licensed by the Department of Public Health in accordance with the provisions of M.G.L. c. 111, § 51 or 71, unless regulations pertaining to such facilities require compliance with 105 CMR 410.000;
  ⟨.statement, "", .yes, .no, "(4) In any hospital, convalescent, nursing home, or rest home licensed by the Department of Public Health in accordance with the provisions of M.G.L. c. 111, § 51 or 71, unless regulations pertaining to such facilities require compliance with 105 CMR 410.000;", [], (.fact "(4) In any hospital, convalescent, nursing home, or rest home licensed by the Department of Public Health in accordance with the provisions of M.G.L. c. 111, § 51 or 71, unless regulations pertaining to such facilities require compliance with 105 CMR 410.000;"), .nonoperative, 50456⟩,
  -- or (5) On a federal militarybase or where enforcement is otherwise pre-empted by federal law.
  ⟨.statement, "", .yes, .no, "or (5) On a federal militarybase or where enforcement is otherwise pre-empted by federal law.", [], (.fact "or (5) On a federal militarybase or where enforcement is otherwise pre-empted by federal law."), .nonoperative, 50457⟩,
  -- (C) It is the duty of the local health official to identify violations and order correction of such violations pursuant to 105 CMR 410.640 through 105 CMR 410.680 and the legal obligation of the person to whom the order is issued to comply with such order.
  ⟨.statement, "", .yes, .no, "(C) It is the duty of the local health official to identify violations and order correction of such violations pursuant to 105 CMR 410.640 through 105 CMR 410.680 and the legal obligation of the person to whom the order is issued to comply with such order.", [], (.fact "(C) It is the duty of the local health official to identify violations and order correction of such violations pursuant to 105 CMR 410.640 through 105 CMR 410.680 and the legal obligation of the person to whom the order is issued to comply with such order."), .nonoperative, 50458⟩,
  -- (D) Nothing contained in 105 CMR 410.000 shall be construed to limit or otherwise restrict any person from seeking judicial relief in a court of competent jurisdiction notwithstanding any hearing, proceeding, or other administrative remedy set forth in 105 CMR 410.000.
  ⟨.construction, "Nothing contained in 105 CMR 410.000", (.fact "notwithstanding any hearing, proceeding, or other administrative remedy set forth in 105 CMR 410.000"), .no, "shall be construed to limit or otherwise restrict any person from seeking judicial relief in a court of competent jurisdiction", [], (.fact "shall be construed to limit or otherwise restrict any person from seeking judicial relief in a court of competent jurisdiction"), .review, 50459⟩,
  -- (E) The provisions of 105 CMR 400.000: State Sanitary Code, Chapter I shall govern the administration and enforcement of 105 CMR 410.000 except as supplemented by 105 CMR 410.600 through 105 CMR 410.950.
  ⟨.duty, "The provisions of 105 CMR 400.000: State Sanitary Code, Chapter I", .yes, (.fact "except as supplemented by 105 CMR 410.600 through 105 CMR 410.950"), "govern the administration and enforcement of 105 CMR 410.000", [], (.fact "govern the administration and enforcement of 105 CMR 410.000"), .review, 50460⟩
]
def art3652 : Article := ⟨3652,"105 CMR 410.002",art3652p0⟩

-- 105 CMR 410.003 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3653p0 : Array Rule := #[
  -- (A) No owner shall allow a person to occupy, offer to rent, or occupy as owner-occupant any residence which does not comply with the requirements of 105 CMR 410.000.
  ⟨.ban, "owner", .yes, .no, "allow a person to occupy, offer to rent, or occupy as owner-occupant any residence which does not comply with the requirements of 105 CMR 410.000", [], (.fact "allow a person to occupy, offer to rent, or occupy as owner-occupant any residence which does not comply with the requirements of 105 CMR 410.000"), .review, 50461⟩,
  -- (B) Unless otherwise specified in 105 CMR 410.000, the owner is responsible for providing all maintenance, repairs, and equipment necessary to achieve compliance with 105 CMR 410.000.
  ⟨.statement, "", .yes, .no, "(B) Unless otherwise specified in 105 CMR 410.000, the owner is responsible for providing all maintenance, repairs, and equipment necessary to achieve compliance with 105 CMR 410.000.", [], (.fact "(B) Unless otherwise specified in 105 CMR 410.000, the owner is responsible for providing all maintenance, repairs, and equipment necessary to achieve compliance with 105 CMR 410.000."), .nonoperative, 50462⟩,
  -- (C) No owner or occupant shall cause any service, facility, equipment, or utility which is required to be made available by 105 CMR 410.000, or any optional service, facility, equipment, or utility provided by the owner, to be removed from or shut off from any occupied residence except for such temporary period as may be necessary during actual repairs or alterations and where reasonable notice of curtailment of service is given to the occupant, or during temporary emergencies when curtailment of service is approved by the board of health.
  ⟨.ban, "owner or occupant", .yes, (.both (.fact "except for such temporary period as may be necessary during actual repairs or alterations") (.fact "where reasonable notice of curtailment of service is given to the occupant, or during temporary emergencies when curtailment of service is approved by the board of health")), "cause any service, facility, equipment, or utility which is required to be made available by 105 CMR 410.000, or any optional service, facility, equipment, or utility provided by the owner, to be removed from or shut off from any occupied residence", [], (.fact "cause any service, facility, equipment, or utility which is required to be made available by 105 CMR 410.000, or any optional service, facility, equipment, or utility provided by the owner, to be removed from or shut off from any occupied residence"), .review, 50463⟩,
  -- If any such service, facility, equipment, or utility becomes curtailed, the responsible partyshall take immediate steps to cause its restoration.
  ⟨.statement, "", .yes, .no, "If any such service, facility, equipment, or utility becomes curtailed, the responsible partyshall take immediate steps to cause its restoration.", [], (.fact "If any such service, facility, equipment, or utility becomes curtailed, the responsible partyshall take immediate steps to cause its restoration."), .nonoperative, 50464⟩,
  -- (See M.G.L. c. 186, § 14.) (D) An owner may only remove owner-installed optional equipment when a unit has been vacated or prior to a new tenancy.
  ⟨.permission, "(See M.G.L. c. 186, § 14.) (D) An owner", (.fact "when a unit has been vacated or prior to a new tenancy"), .no, "only remove owner-installed optional equipment", [], (.fact "only remove owner-installed optional equipment"), .review, 50465⟩,
  -- (E) Everyoccupant of a residence, upon reasonable notice and if possible by appointment, shall give the owner thereof, or the owner's representative, access to the residence for the purpose of effecting compliance with the provisions of 105 CMR 410.000.
  ⟨.duty, "Everyoccupant of a residence", (.both (.fact "upon reasonable notice") (.fact "if possible by appointment")), .no, "give the owner thereof, or the owner's representative, access to the residence for the purpose of effecting compliance with the provisions of 105 CMR 410.000", [], (.fact "give the owner thereof, or the owner's representative, access to the residence for the purpose of effecting compliance with the provisions of 105 CMR 410.000"), .review, 50466⟩,
  -- Access shall be at a reasonable time and shall include, but not be limited to, any cooperation required for repairs, alterations, pest elimination, and service of utilities.
  ⟨.duty, "Access", .yes, .no, "be at a reasonable time and shall include, but not be limited to, any cooperation required for repairs, alterations, pest elimination, and service of utilities", [], (.both (.fact "be at a reasonable time") (.fact "include, but not be limited to, any cooperation required for repairs, alterations, pest elimination, and service of utilities")), .review, 50467⟩,
  -- An owner shall provide at least 48 hours notice to the occupant, except for emergency repairs for which no notice is required.
  ⟨.duty, "An owner", .yes, (.fact "except for emergency repairs for which no notice is required"), "provide at least 48 hours notice to the occupant", [⟨"at least 48 hours",.ge,48,1,"hour"⟩], (.fact "provide at least 48 hours notice to the occupant"), .draft, 50468⟩,
  -- (F) Every occupant of a residence shall maintain the residence in a sanitary condition.
  ⟨.duty, "Every occupant of a residence", .yes, .no, "maintain the residence in a sanitary condition", [], (.fact "maintain the residence in a sanitary condition"), .draft, 50469⟩
]
def art3653 : Article := ⟨3653,"105 CMR 410.003",art3653p0⟩

-- 105 CMR 410.010 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3654p0 : Array Rule := #[
  -- Affected Person(s) means the occupants if the person responsible for correcting the violation is the owner, and the owner if the person responsible for correcting the violation is the occupant of any residence on which an order to correct has been served.
  ⟨.definition, "Affected Person(s)", (.fact "if the person responsible for correcting the violation is the owner, and the owner if the person responsible for correcting the violation is the occupant of any residence on which an order to correct has been served"), .no, "the occupants", [], (.fact "the occupants"), .review, 50470⟩,
  -- Alternative Housing means a single family, owner-occupied residence, whether mobile or permanent, that is approved by the board of health pursuant to 105 CMR 410.710 to alter standards set forth in 105 CMR 410.000 for heating, plumbing, electrical, and sanitary facilities and minimum square footage requirements in order to reduce energy use or environmental impact.
  ⟨.definition, "Alternative Housing", .yes, .no, "a single family, owner-occupied residence, whether mobile or permanent, that is approved by the board of health pursuant to 105 CMR 410.710 to alter standards set forth in 105 CMR 410.000 for heating, plumbing, electrical, and sanitary facilities and minimum square footage requirements in order to reduce energy use or environmental impact", [], (.fact "a single family, owner-occupied residence, whether mobile or permanent, that is approved by the board of health pursuant to 105 CMR 410.710 to alter standards set forth in 105 CMR 410.000 for heating, plumbing, electrical, and sanitary facilities and minimum square footage requirements in order to reduce energy use or environmental impact"), .review, 50471⟩,
  -- Asbestos means: (1) Chrysotile, amosite, crocidolite;
  ⟨.definition, "Asbestos", .yes, .no, "(1) Chrysotile, amosite, crocidolite", [], (.fact "(1) Chrysotile, amosite, crocidolite"), .review, 50472⟩,
  -- or (2) In fibrous form, tremolite-asbestos, anthophyllite-asbestos, or actinolite-asbestos.
  ⟨.statement, "", .yes, .no, "or (2) In fibrous form, tremolite-asbestos, anthophyllite-asbestos, or actinolite-asbestos.", [], (.fact "or (2) In fibrous form, tremolite-asbestos, anthophyllite-asbestos, or actinolite-asbestos."), .nonoperative, 50473⟩,
  -- Asbestos-containing Material (ACM) means any material containing 1% or more asbestos as determined by a laboratory using protocols set forth in the "Method for the Determination of Asbestos in Bulk Building Materials" found in EPA report EPA/600/R-93/116, or another method as directed by the Massachusetts Department of Environmental Protection.
  ⟨.definition, "Asbestos-containing Material (ACM)", .yes, .no, "any material containing 1% or more asbestos as determined by a laboratory using protocols set forth in the \"Method for the Determination of Asbestos in Bulk Building Materials\" found in EPA report EPA/600/R-93/116, or another method as directed by the Massachusetts Department of Environmental Protection", [], (.fact "any material containing 1% or more asbestos as determined by a laboratory using protocols set forth in the \"Method for the Determination of Asbestos in Bulk Building Materials\" found in EPA report EPA/600/R-93/116, or another method as directed by the Massachusetts Department of Environmental Protection"), .review, 50474⟩,
  -- Asbestos-containing Material (ACM) includes, but is not limited to, sprayed-on and troweled-on materials applied to ceilings, walls, and other surfaces;
  ⟨.inclusion, "Asbestos-containing Material (ACM)", .yes, .no, "but is not limited to, sprayed-on and troweled-on materials applied to ceilings, walls, and other surfaces", [], (.fact "but is not limited to, sprayed-on and troweled-on materials applied to ceilings, walls, and other surfaces"), .review, 50475⟩,
  -- insulation on pipes, boilers, tanks, ducts, and other equipment, structural and non-structural members;
  ⟨.statement, "", .yes, .no, "insulation on pipes, boilers, tanks, ducts, and other equipment, structural and non-structural members;", [], (.fact "insulation on pipes, boilers, tanks, ducts, and other equipment, structural and non-structural members;"), .nonoperative, 50476⟩,
  -- tiles; asphalt roofing or siding materials;
  ⟨.statement, "", .yes, .no, "tiles; asphalt roofing or siding materials;", [], (.fact "tiles; asphalt roofing or siding materials;"), .nonoperative, 50477⟩,
  -- or asbestos-containing paper. Bed and Breakfast Establishment means a private owner-occupied house where rooms are rented and a breakfast is included in the rent, and all accommodations are reserved in advance.
  ⟨.definition, "or asbestos-containing paper. Bed and Breakfast Establishment", (.fact "where rooms are rented and a breakfast is included in the rent, and all accommodations are reserved in advance"), .no, "a private owner-occupied house", [], (.fact "a private owner-occupied house"), .review, 50478⟩,
  -- Board of Health means a municipal board of health, a municipal health department, other municipal entity when acting under local authority to enforce 105 CMR 410.000, a regional health district, or any other legally constituted city, town, or county governmental unit within the Commonwealth serving as a public health agency, as established under M.G.L. c. 41, § 1, or M.G.L. c. 111, §§ 26, 26A, 27A or 27B, or its authorized agent or representative under M.G.L. c. 111, § 30.
  ⟨.definition, "Board of Health", (.fact "when acting under local authority to enforce 105 CMR 410.000, a regional health district, or any other legally constituted city, town, or county governmental unit within the Commonwealth serving as a public health agency, as established under M.G.L. c. 41, § 1, or M.G.L. c. 111, §§ 26, 26A, 27A or 27B, or its authorized agent or representative under M.G.L. c. 111, § 30"), .no, "a municipal board of health, a municipal health department, other municipal entity", [], (.fact "a municipal board of health, a municipal health department, other municipal entity"), .review, 50479⟩,
  -- Building and Structural Elements means any component of a residence including, but not limited to, the foundation, floors, walls, doors, windows, ceilings, roofs, gutters, soffits, siding, staircases, porches, decks, and chimneys.
  ⟨.definition, "Building and Structural Elements", .yes, .no, "any component of a residence including, but not limited to, the foundation, floors, walls, doors, windows, ceilings, roofs, gutters, soffits, siding, staircases, porches, decks, and chimneys", [], (.fact "any component of a residence including, but not limited to, the foundation, floors, walls, doors, windows, ceilings, roofs, gutters, soffits, siding, staircases, porches, decks, and chimneys"), .review, 50480⟩,
  -- Bulk Items means waste items which because of size or weight are not collected as part of routine household refuse collection and have been designated by the local community through rules and regulations to require specific disposal procedures.
  ⟨.definition, "Bulk Items", .yes, .no, "waste items which because of size or weight are not collected as part of routine household refuse collection and have been designated by the local community through rules and regulations to require specific disposal procedures", [], (.fact "waste items which because of size or weight are not collected as part of routine household refuse collection and have been designated by the local community through rules and regulations to require specific disposal procedures"), .review, 50481⟩,
  -- Bulk items may include, but are not limited to, mattresses, large appliances, furniture, large auto parts, stumps, and trees, as well as large branches or brush that exceeds local size restrictions for yard waste collection.
  ⟨.permission, "Bulk items", .yes, .no, "include, but are not limited to, mattresses, large appliances, furniture, large auto parts, stumps, and trees, as well as large branches or brush that exceeds local size restrictions for yard waste collection", [], (.fact "include, but are not limited to, mattresses, large appliances, furniture, large auto parts, stumps, and trees, as well as large branches or brush that exceeds local size restrictions for yard waste collection"), .review, 50482⟩,
  -- Chemical Toilet means a self-contained toilet where material is held in a sealed tank, containing chemicals and deodorizers, and which is emptied on a periodic basis.
  ⟨.definition, "Chemical Toilet", (.fact "where material is held in a sealed tank, containing chemicals and deodorizers, and which is emptied on a periodic basis"), .no, "a self-contained toilet", [], (.fact "a self-contained toilet"), .review, 50483⟩,
  -- Compliance with Accepted Standards means meeting all the requirements of 105 CMR 410.000 and correcting any violation of 105 CMR 410.000 in a work person-like manner and in accordance with accepted building, plumbing, heating, gas fitting, electrical wiring standards, or advisories issued by the Department, so that the residence or cited item or component is returned to its intended function or use.
  ⟨.definition, "Compliance with Accepted Standards", .yes, .no, "meeting all the requirements of 105 CMR 410.000 and correcting any violation of 105 CMR 410.000 in a work person-like manner and in accordance with accepted building, plumbing, heating, gas fitting, electrical wiring standards, or advisories issued by the Department, so that the residence or cited item or component is returned to its intended function or use", [], (.fact "meeting all the requirements of 105 CMR 410.000 and correcting any violation of 105 CMR 410.000 in a work person-like manner and in accordance with accepted building, plumbing, heating, gas fitting, electrical wiring standards, or advisories issued by the Department, so that the residence or cited item or component is returned to its intended function or use"), .review, 50484⟩,
  -- Materials and equipment shall be appropriate for the use intended and affected areas shall be left in a properly cleaned condition.
  ⟨.duty, "Materials and equipment", .yes, .no, "be appropriate for the use intended and affected areas shall be left in a properly cleaned condition", [], (.fact "be appropriate for the use intended and affected areas shall be left in a properly cleaned condition"), .review, 50485⟩,
  -- When licenses or permits are required to perform the work necessary to correct the violation including, but not limited to, building, plumbing, wiring/electrical, heating, gas fitting, asbestos removal, lead-based paint abatement, and elimination of pests, compliance shall also mean that such licenses and permits have been obtained and that any conditions or requirements imposed by such licenses and permits have been met.
  ⟨.duty, "", (.fact "When licenses or permits"), .no, "perform the work necessary to correct the violation including, but not limited to, building, plumbing, wiring/electrical, heating, gas fitting, asbestos removal, lead-based paint abatement, and elimination of pests, compliance shall also mean that such licenses and permits have been obtained and that any conditions or requirements imposed by such licenses and permits have been met", [], (.fact "perform the work necessary to correct the violation including, but not limited to, building, plumbing, wiring/electrical, heating, gas fitting, asbestos removal, lead-based paint abatement, and elimination of pests, compliance shall also mean that such licenses and permits have been obtained and that any conditions or requirements imposed by such licenses and permits have been met"), .review, 50486⟩,
  -- Compostable Material means an organic material excluding waste water treatment residuals which has the potential to be composted and which is presorted and is not contaminated by significant amounts of toxic substances, as those terms are or may be defined by 310 CMR 19.00: Solid Waste Management.
  ⟨.definition, "Compostable Material", .yes, .no, "an organic material excluding waste water treatment residuals which has the potential to be composted and which is presorted and is not contaminated by significant amounts of toxic substances, as those terms are or may be defined by 310 CMR 19.00: Solid Waste Management", [], (.fact "an organic material excluding waste water treatment residuals which has the potential to be composted and which is presorted and is not contaminated by significant amounts of toxic substances, as those terms are or may be defined by 310 CMR 19.00: Solid Waste Management"), .review, 50487⟩,
  -- Composting means a process of accelerated biodegradation and stabilization of organic material under controlled conditions yielding a product which can safely be used, as those terms are or may be defined by 310 CMR 19.00: Solid Waste Management.
  ⟨.definition, "Composting", .yes, .no, "a process of accelerated biodegradation and stabilization of organic material under controlled conditions yielding a product which can safely be used, as those terms are or may be defined by 310 CMR 19.00: Solid Waste Management", [], (.fact "a process of accelerated biodegradation and stabilization of organic material under controlled conditions yielding a product which can safely be used, as those terms are or may be defined by 310 CMR 19.00: Solid Waste Management"), .review, 50488⟩,
  -- A Condition Making a Unit Unfit for Human Habitation means a condition meeting the standard set forth in M.G.L. c 111, §§ 127A and 127B under which a board of health may justify closing down, securing, condemning, or demolishing a residence.
  ⟨.definition, "A Condition Making a Unit Unfit for Human Habitation", .yes, .no, "a condition meeting the standard set forth in M.G.L. c 111, §§ 127A and 127B under which a board of health may justify closing down, securing, condemning, or demolishing a residence", [], (.fact "a condition meeting the standard set forth in M.G.L. c 111, §§ 127A and 127B under which a board of health may justify closing down, securing, condemning, or demolishing a residence"), .review, 50489⟩,
  -- It shall mean a violation which poses such immediate harm or threat of harm to an occupant or to the public that other legal remedies cannot be reasonably expected to bring about removal of the condition with sufficient speed to prevent the serious harm or injury to the occupants or to the public.
  ⟨.definition, "It", .yes, .no, "a violation which poses such immediate harm or threat of harm to an occupant or to the public that other legal remedies cannot be reasonably expected to bring about removal of the condition with sufficient speed to prevent the serious harm or injury to the occupants or to the public", [], (.fact "a violation which poses such immediate harm or threat of harm to an occupant or to the public that other legal remedies cannot be reasonably expected to bring about removal of the condition with sufficient speed to prevent the serious harm or injury to the occupants or to the public"), .review, 50490⟩,
  -- A Condition Which May Endanger or Materially Impair the Health or Safety and/or Wellbeing of an Occupant means the existence of a condition, listed in 105 CMR 410.630 or any other condition so certified by the board of health to be a violation, which may expose or subject a person or persons to harm, or may materially impair the health, safety, or the well-being of an occupant or the public.
  ⟨.permission, "A Condition", (.fact "Which"), .no, "Endanger or Materially Impair the Health or Safety and/or Wellbeing of an Occupant means the existence of a condition, listed in 105 CMR 410.630 or any other condition so certified by the board of health to be a violation, which may expose or subject a person or persons to harm, or may materially impair the health, safety, or the well-being of an occupant or the public", [], (.fact "Endanger or Materially Impair the Health or Safety and/or Wellbeing of an Occupant means the existence of a condition, listed in 105 CMR 410.630 or any other condition so certified by the board of health to be a violation, which may expose or subject a person or persons to harm, or may materially impair the health, safety, or the well-being of an occupant or the public"), .review, 50491⟩,
  -- Condominium means the land or the lessee's interest in any lease of such land which is submitted pursuant to M.G.L. c. 183A, the building or buildings, all other improvements and structures thereon, and all easements, rights and appurtenances belonging thereto, which have been submitted pursuant to M.G.L. c. 183A.
  ⟨.definition, "Condominium", .yes, .no, "the land or the lessee's interest in any lease of such land which is submitted pursuant to M.G.L. c. 183A, the building or buildings, all other improvements and structures thereon, and all easements, rights and appurtenances belonging thereto, which have been submitted pursuant to M.G.L. c. 183A", [], (.fact "the land or the lessee's interest in any lease of such land which is submitted pursuant to M.G.L. c. 183A, the building or buildings, all other improvements and structures thereon, and all easements, rights and appurtenances belonging thereto, which have been submitted pursuant to M.G.L. c. 183A"), .review, 50492⟩,
  -- Department means the Massachusetts Department of Public Health.
  ⟨.definition, "Department", .yes, .no, "the Massachusetts Department of Public Health", [], (.fact "the Massachusetts Department of Public Health"), .draft, 50493⟩
]
def art3654p1 : Array Rule := #[
  -- Dwelling Unit means the room or group of rooms within a residence used or intended for use by an individual, family, or household for living, sleeping, cooking, and eating, and other areas of which the occupant has exclusive use.
  ⟨.definition, "Dwelling Unit", .yes, .no, "the room or group of rooms within a residence used or intended for use by an individual, family, or household for living, sleeping, cooking, and eating, and other areas of which the occupant has exclusive use", [], (.fact "the room or group of rooms within a residence used or intended for use by an individual, family, or household for living, sleeping, cooking, and eating, and other areas of which the occupant has exclusive use"), .review, 50494⟩,
  -- Entry Door of a Dwelling Unit means any door of a dwelling unit which provides access to the common areas of the residence or access to the outside of the residence.
  ⟨.definition, "Entry Door of a Dwelling Unit", .yes, .no, "any door of a dwelling unit which provides access to the common areas of the residence or access to the outside of the residence", [], (.fact "any door of a dwelling unit which provides access to the common areas of the residence or access to the outside of the residence"), .review, 50495⟩,
  -- Entry Door of a Residence means any door of a residence which provides access to the common areas of the residence from the exterior of the residence except that when there are two doors which enclose an entryway between the common areas of the residence and the exterior of the residence it shall mean either of the doors.
  ⟨.definition, "Entry Door of a Residence", .yes, (.fact "except that when there are two doors which enclose an entryway between the common areas of the residence and the exterior of the residence it shall mean either of the doors"), "any door of a residence which provides access to the common areas of the residence from the exterior of the residence", [], (.fact "any door of a residence which provides access to the common areas of the residence from the exterior of the residence"), .review, 50496⟩,
  -- Excess Moisture means the unwanted presence of moisture or water on permeable surfaces in a residence that occurs on a periodic, chronic or acute basis and presents a risk of mold growth.
  ⟨.definition, "Excess Moisture", .yes, .no, "the unwanted presence of moisture or water on permeable surfaces in a residence that occurs on a periodic, chronic or acute basis and presents a risk of mold growth", [], (.fact "the unwanted presence of moisture or water on permeable surfaces in a residence that occurs on a periodic, chronic or acute basis and presents a risk of mold growth"), .review, 50497⟩,
  -- Exterior Openable Window means any window designed and installed to open to the outside of the residence.
  ⟨.definition, "Exterior Openable Window", .yes, .no, "any window designed and installed to open to the outside of the residence", [], (.fact "any window designed and installed to open to the outside of the residence"), .review, 50498⟩,
  -- Exterminate means to eliminate pests.
  ⟨.definition, "Exterminate", .yes, .no, "to eliminate pests", [], (.fact "to eliminate pests"), .draft, 50499⟩,
  -- Fuel means the electricity or any combustible fuel such as oil, gas, coal, wood or biofuel pellets, or wood used in the provision of heat and/or hot water.
  ⟨.definition, "Fuel", .yes, .no, "the electricity or any combustible fuel such as oil, gas, coal, wood or biofuel pellets, or wood used in the provision of heat and/or hot water", [], (.fact "the electricity or any combustible fuel such as oil, gas, coal, wood or biofuel pellets, or wood used in the provision of heat and/or hot water"), .review, 50500⟩,
  -- Garbage means the animal, vegetable or other organic waste resulting from the handling, preparing, cooking, consumption or cultivation of food, and containers and cans which have contained food unless such containers and cans have been cleaned or prepared for recycling.
  ⟨.definition, "Garbage", .yes, (.fact "unless such containers and cans have been cleaned or prepared for recycling"), "the animal, vegetable or other organic waste resulting from the handling, preparing, cooking, consumption or cultivation of food, and containers and cans which have contained food", [], (.fact "the animal, vegetable or other organic waste resulting from the handling, preparing, cooking, consumption or cultivation of food, and containers and cans which have contained food"), .review, 50501⟩,
  -- Guard means a system of building components including, but not limited to, newel posts, upper and lower rails, and balusters, or solid construction.
  ⟨.definition, "Guard", .yes, .no, "a system of building components including, but not limited to, newel posts, upper and lower rails, and balusters, or solid construction", [], (.fact "a system of building components including, but not limited to, newel posts, upper and lower rails, and balusters, or solid construction"), .review, 50502⟩,
  -- Habitable Room means every room or enclosed floor space used or intended to be used for living, sleeping, cooking, or eating purposes, excluding rooms containing toilets, bathtubs or showers and excluding laundries, pantries, foyers, communicating corridors, closets and storage spaces.
  ⟨.definition, "Habitable Room", .yes, .no, "every room or enclosed floor space used or intended to be used for living, sleeping, cooking, or eating purposes, excluding rooms containing toilets, bathtubs or showers and excluding laundries, pantries, foyers, communicating corridors, closets and storage spaces", [], (.fact "every room or enclosed floor space used or intended to be used for living, sleeping, cooking, or eating purposes, excluding rooms containing toilets, bathtubs or showers and excluding laundries, pantries, foyers, communicating corridors, closets and storage spaces"), .review, 50503⟩,
  -- Handrail means a horizontal or sloping rail intended for grasping by the hand for guidance or support.
  ⟨.definition, "Handrail", .yes, .no, "a horizontal or sloping rail intended for grasping by the hand for guidance or support", [], (.fact "a horizontal or sloping rail intended for grasping by the hand for guidance or support"), .review, 50504⟩,
  -- Heating System means: (1) A central furnace, boiler or device that heats air or water which is distributed through vents, ducts, pipes, or radiators;
  ⟨.definition, "Heating System", .yes, .no, "(1) A central furnace, boiler or device that heats air or water which is distributed through vents, ducts, pipes, or radiators", [], (.fact "(1) A central furnace, boiler or device that heats air or water which is distributed through vents, ducts, pipes, or radiators"), .review, 50505⟩,
  -- (2) A series of hard-wired electrical heaters or heating/air conditioning units permanently installed and secured to a structural element;
  ⟨.statement, "", .yes, .no, "(2) A series of hard-wired electrical heaters or heating/air conditioning units permanently installed and secured to a structural element;", [], (.fact "(2) A series of hard-wired electrical heaters or heating/air conditioning units permanently installed and secured to a structural element;"), .nonoperative, 50506⟩,
  -- or (3) Gas-fired kitchen stoves with factory installed heaters.
  ⟨.statement, "", .yes, .no, "or (3) Gas-fired kitchen stoves with factory installed heaters.", [], (.fact "or (3) Gas-fired kitchen stoves with factory installed heaters."), .nonoperative, 50507⟩,
  -- Homeless Shelter means a residence operated by a service agency which provides temporary, overnight sleeping accommodations and offers transitional assistance to homeless individuals and families in need of permanent housing.
  ⟨.definition, "Homeless Shelter", .yes, .no, "a residence operated by a service agency which provides temporary, overnight sleeping accommodations and offers transitional assistance to homeless individuals and families in need of permanent housing", [], (.fact "a residence operated by a service agency which provides temporary, overnight sleeping accommodations and offers transitional assistance to homeless individuals and families in need of permanent housing"), .review, 50508⟩,
  -- Humus/Composting Toilet means a self-contained system, approved in accordance with 310 CMR 15.000: The State Environmental Code, Title 5: Standard Requirements for the Siting, Construction, Inspection, Upgrade and Expansion of On-site Sewage Treatment and Disposal Systems and for the Transport and Disposal of Septage, consisting of a composter with a separate toilet fixture from which no liquid or solid waste materials are discharged to the surface or subsurface environment and from which a humus/compost-like end product is produced.
  ⟨.definition, "Humus/Composting Toilet", .yes, .no, "a self-contained system, approved in accordance with 310 CMR 15.000: The State Environmental Code, Title 5: Standard Requirements for the Siting, Construction, Inspection, Upgrade and Expansion of On-site Sewage Treatment and Disposal Systems and for the Transport and Disposal of Septage, consisting of a composter with a separate toilet fixture from which no liquid or solid waste materials are discharged to the surface or subsurface environment and from which a humus/compost-like end product is produced", [], (.fact "a self-contained system, approved in accordance with 310 CMR 15.000: The State Environmental Code, Title 5: Standard Requirements for the Siting, Construction, Inspection, Upgrade and Expansion of On-site Sewage Treatment and Disposal Systems and for the Transport and Disposal of Septage, consisting of a composter with a separate toilet fixture from which no liquid or solid waste materials are discharged to the surface or subsurface environment and from which a humus/compost-like end product is produced"), .review, 50509⟩,
  -- Incinerating Toilet means a self-contained waterless system that does not require connection to a sewer system or in ground septic system, except to dispose of graywater, approved in accordance with 248 CMR 10.00: Uniform State Plumbing Code.
  ⟨.definition, "Incinerating Toilet", .yes, (.fact "except to dispose of graywater, approved in accordance with 248 CMR 10.00: Uniform State Plumbing Code"), "a self-contained waterless system that does not require connection to a sewer system or in ground septic system", [], (.fact "a self-contained waterless system that does not require connection to a sewer system or in ground septic system"), .review, 50510⟩,
  -- Manufactured Home means a structure, built in conformance to the National Manufactured Home Construction and Safety Standards which is transportable in one or more sections, which in the traveling mode, is eight body feet or more in width or 40 body feet or more in length, or, when erected on site, is 320 or more square feet, and which is built on a permanent chassis and designed to be used as a dwelling unit with or without a permanent foundation when connected to the required utilities, and includes the plumbing, heating, air conditioning, and electrical systems contained therein.
  ⟨.definition, "Manufactured Home", (.fact "when erected on site, is 320 or more square feet, and which is built on a permanent chassis and designed to be used as a dwelling unit with or without a permanent foundation when connected to the required utilities, and includes the plumbing, heating, air conditioning, and electrical systems contained therein"), .no, "a structure, built in conformance to the National Manufactured Home Construction and Safety Standards which is transportable in one or more sections, which in the traveling mode, is eight body feet or more in width or 40 body feet or more in length, or", [], (.fact "a structure, built in conformance to the National Manufactured Home Construction and Safety Standards which is transportable in one or more sections, which in the traveling mode, is eight body feet or more in width or 40 body feet or more in length, or"), .review, 50511⟩,
  -- Manufactured Housing Community means any lot or track of land upon which three or more manufactured homes occupied for dwelling purposes are located, including buildings, structures, fixtures and equipment used in connection with the manufactured home and licensed under M.G.L c. 140, § 32B.
  ⟨.definition, "Manufactured Housing Community", (.fact "upon which three or more manufactured homes occupied for dwelling purposes are located, including buildings, structures, fixtures and equipment used in connection with the manufactured home and licensed under M.G.L c. 140, § 32B"), .no, "any lot or track of land", [], (.fact "any lot or track of land"), .review, 50512⟩,
  -- Means of Egress means a continuous and unobstructed path providing a route of exit from the interior of a dwelling unit or rooming unit to a public way.
  ⟨.definition, "", .yes, .no, "of Egress means a continuous and unobstructed path providing a route of exit from the interior of a dwelling unit or rooming unit to a public way", [], (.fact "of Egress means a continuous and unobstructed path providing a route of exit from the interior of a dwelling unit or rooming unit to a public way"), .review, 50513⟩,
  -- Mechanical Ventilation means a system designed to remove air from a room or space to the outdoors by using a fan or other mechanical means and to provide active or passive make up air.
  ⟨.definition, "Mechanical Ventilation", .yes, .no, "a system designed to remove air from a room or space to the outdoors by using a fan or other mechanical means and to provide active or passive make up air", [], (.fact "a system designed to remove air from a room or space to the outdoors by using a fan or other mechanical means and to provide active or passive make up air"), .review, 50514⟩,
  -- Natural Ventilation means air exchange provided by a non-mechanical means.
  ⟨.definition, "Natural Ventilation", .yes, .no, "air exchange provided by a non-mechanical means", [], (.fact "air exchange provided by a non-mechanical means"), .review, 50515⟩,
  -- Sources of natural ventilation include, but are not limited to, windows or doors in exterior walls that are intended to supply or remove air from any space.
  ⟨.inclusion, "Sources of natural ventilation", .yes, .no, "but are not limited to, windows or doors in exterior walls that are intended to supply or remove air from any space", [], (.fact "but are not limited to, windows or doors in exterior walls that are intended to supply or remove air from any space"), .review, 50516⟩,
  -- Occupant means any person living or sleeping in a residence.
  ⟨.definition, "Occupant", .yes, .no, "any person living or sleeping in a residence", [], (.fact "any person living or sleeping in a residence"), .review, 50517⟩
]
def art3654p2 : Array Rule := #[
  -- Occupant's Representative means any adult person designated and duly authorized to act on the occupant's behalf including, but not limited to, any person or group designee from a tenant's organization or other community group.
  ⟨.definition, "Occupant's Representative", .yes, .no, "any adult person designated and duly authorized to act on the occupant's behalf including, but not limited to, any person or group designee from a tenant's organization or other community group", [], (.fact "any adult person designated and duly authorized to act on the occupant's behalf including, but not limited to, any person or group designee from a tenant's organization or other community group"), .review, 50518⟩,
  -- Owner means every person who alone or severally with others:
  ⟨.definition, "Owner", .yes, .no, "every person who alone or severally with others", [], (.fact "every person who alone or severally with others"), .review, 50519⟩,
  -- (1) Has legal title to any residence, or parcel of land, vacant or otherwise, including a manufactured housing community;
  ⟨.statement, "", .yes, .no, "(1) Has legal title to any residence, or parcel of land, vacant or otherwise, including a manufactured housing community;", [], (.fact "(1) Has legal title to any residence, or parcel of land, vacant or otherwise, including a manufactured housing community;"), .nonoperative, 50520⟩,
  -- (2) Has care, charge or control of any residence, or parcel of land, vacant or otherwise, including a manufactured housing community, in any capacity including, but not limited to, personal representative, agent, executor, executrix, administrator, administratrix, trustee or guardian of the estate of the holder of legal title;
  ⟨.statement, "", .yes, .no, "(2) Has care, charge or control of any residence, or parcel of land, vacant or otherwise, including a manufactured housing community, in any capacity including, but not limited to, personal representative, agent, executor, executrix, administrator, administratrix, trustee or guardian of the estate of the holder of legal title;", [], (.fact "(2) Has care, charge or control of any residence, or parcel of land, vacant or otherwise, including a manufactured housing community, in any capacity including, but not limited to, personal representative, agent, executor, executrix, administrator, administratrix, trustee or guardian of the estate of the holder of legal title;"), .nonoperative, 50521⟩,
  -- (3) Is a mortgagee in possession of any such property;
  ⟨.statement, "", .yes, .no, "(3) Is a mortgagee in possession of any such property;", [], (.fact "(3) Is a mortgagee in possession of any such property;"), .nonoperative, 50522⟩,
  -- (4) Is an agent, trustee or other person appointed by the courts and vested with possession or control of any such property;
  ⟨.statement, "", .yes, .no, "(4) Is an agent, trustee or other person appointed by the courts and vested with possession or control of any such property;", [], (.fact "(4) Is an agent, trustee or other person appointed by the courts and vested with possession or control of any such property;"), .nonoperative, 50523⟩,
  -- or (5) Is an officer or trustee of the association of unit owners of a condominium.
  ⟨.statement, "", .yes, .no, "or (5) Is an officer or trustee of the association of unit owners of a condominium.", [], (.fact "or (5) Is an officer or trustee of the association of unit owners of a condominium."), .nonoperative, 50524⟩,
  -- Owner's Representative means any adult person designated and duly authorized to act on the owner's behalf to effect compliance with the provisions of 105 CMR 410.000.
  ⟨.definition, "Owner's Representative", .yes, .no, "any adult person designated and duly authorized to act on the owner's behalf to effect compliance with the provisions of 105 CMR 410.000", [], (.fact "any adult person designated and duly authorized to act on the owner's behalf to effect compliance with the provisions of 105 CMR 410.000"), .review, 50525⟩,
  -- Person means every individual, partnership, corporation, firm, association, or group, including a city, town, county or other governmental unit, owning property or carrying on an activity regulated by 105 CMR 410.000.
  ⟨.definition, "Person", .yes, .no, "every individual, partnership, corporation, firm, association, or group, including a city, town, county or other governmental unit, owning property or carrying on an activity regulated by 105 CMR 410.000", [], (.fact "every individual, partnership, corporation, firm, association, or group, including a city, town, county or other governmental unit, owning property or carrying on an activity regulated by 105 CMR 410.000"), .review, 50526⟩,
  -- Pest means any of the following that may cause disease, injury or other health risk to humans or pets, or act as a disease vector, or cause damage to property:
  ⟨.definition, "Pest", .yes, .no, "any of the following that may cause disease, injury or other health risk to humans or pets, or act as a disease vector, or cause damage to property", [], (.fact "any of the following that may cause disease, injury or other health risk to humans or pets, or act as a disease vector, or cause damage to property"), .review, 50527⟩,
  -- (1) Insects including, but not limited to, mosquitoes, bees, flies, ants, termites, cockroaches and bed bugs;
  ⟨.statement, "", .yes, .no, "(1) Insects including, but not limited to, mosquitoes, bees, flies, ants, termites, cockroaches and bed bugs;", [], (.fact "(1) Insects including, but not limited to, mosquitoes, bees, flies, ants, termites, cockroaches and bed bugs;"), .nonoperative, 50528⟩,
  -- (2) Arachnids including, but not limited to, spiders, daddy long legs, scorpions, and ticks;
  ⟨.statement, "", .yes, .no, "(2) Arachnids including, but not limited to, spiders, daddy long legs, scorpions, and ticks;", [], (.fact "(2) Arachnids including, but not limited to, spiders, daddy long legs, scorpions, and ticks;"), .nonoperative, 50529⟩,
  -- (3) Rodents; or (4) Other unwanted animal life.
  ⟨.statement, "", .yes, .no, "(3) Rodents; or (4) Other unwanted animal life.", [], (.fact "(3) Rodents; or (4) Other unwanted animal life."), .nonoperative, 50530⟩,
  -- Pest Infestation means the recurrent presence of pests.
  ⟨.definition, "Pest Infestation", .yes, .no, "the recurrent presence of pests", [], (.fact "the recurrent presence of pests"), .draft, 50531⟩,
  -- Potable Water means water from any source that has been approved by the Department of Environmental Protection or board of health.
  ⟨.definition, "Potable Water", .yes, .no, "water from any source that has been approved by the Department of Environmental Protection or board of health", [], (.fact "water from any source that has been approved by the Department of Environmental Protection or board of health"), .review, 50532⟩,
  -- Provide means to supply and pay for.
  ⟨.definition, "Provide", .yes, .no, "to supply and pay for", [], (.fact "to supply and pay for"), .review, 50533⟩,
  -- Recyclable means any type of refuse designated by the local community through rules, regulations, or policies to be separated for recycling.
  ⟨.definition, "Recyclable", .yes, .no, "any type of refuse designated by the local community through rules, regulations, or policies to be separated for recycling", [], (.fact "any type of refuse designated by the local community through rules, regulations, or policies to be separated for recycling"), .review, 50534⟩,
  -- Refuse means discarded solid material resulting from household activities and shall include, but not be limited to, garbage, rubbish, recyclable materials, bulk items, or yard waste.
  ⟨.definition, "Refuse", .yes, .no, "discarded solid material resulting from household activities and shall include, but not be limited to, garbage, rubbish, recyclable materials, bulk items, or yard waste", [], (.fact "discarded solid material resulting from household activities and shall include, but not be limited to, garbage, rubbish, recyclable materials, bulk items, or yard waste"), .review, 50535⟩,
  -- Refuse shall not include items designated as household hazardous waste which require separate disposal.
  ⟨.ban, "Refuse", .yes, .no, "include items designated as household hazardous waste which require separate disposal", [], (.fact "include items designated as household hazardous waste which require separate disposal"), .draft, 50536⟩,
  -- Residence means every building or structure used for, or intended for, human habitation and every other structure or condition located within the physical boundaries of the same lot.
  ⟨.definition, "Residence", .yes, .no, "every building or structure used for, or intended for, human habitation and every other structure or condition located within the physical boundaries of the same lot", [], (.fact "every building or structure used for, or intended for, human habitation and every other structure or condition located within the physical boundaries of the same lot"), .review, 50537⟩,
  -- Residences include, but are not limited to, single or multi-unit structures, rooming houses, manufactured homes, homeless shelters, temporary housing, alternative housing, and condominiums.
  ⟨.inclusion, "Residences", .yes, .no, "but are not limited to, single or multi-unit structures, rooming houses, manufactured homes, homeless shelters, temporary housing, alternative housing, and condominiums", [], (.fact "but are not limited to, single or multi-unit structures, rooming houses, manufactured homes, homeless shelters, temporary housing, alternative housing, and condominiums"), .review, 50538⟩,
  -- Rooming House means everyresidence or part thereof which contains one or more rooming units in which space is rented for compensation by the owner or operator to four or more persons not within the second degree of kindred to the person compensated, rental of which is based on a contractual agreement between owner and an individual or household for rent of a rooming unit and use of shared facilities.
  ⟨.definition, "Rooming House", .yes, .no, "everyresidence or part thereof which contains one or more rooming units in which space is rented for compensation by the owner or operator to four or more persons not within the second degree of kindred to the person compensated, rental of which is based on a contractual agreement between owner and an individual or household for rent of a rooming unit and use of shared facilities", [], (.fact "everyresidence or part thereof which contains one or more rooming units in which space is rented for compensation by the owner or operator to four or more persons not within the second degree of kindred to the person compensated, rental of which is based on a contractual agreement between owner and an individual or household for rent of a rooming unit and use of shared facilities"), .review, 50539⟩,
  -- Rooming houses include, but are not limited to, boarding houses, hotels, motels, inns, lodging houses, bed and breakfast operations, dormitories, fraternity and sorority houses, hostels, and other similar residences.
  ⟨.inclusion, "Rooming houses", .yes, .no, "but are not limited to, boarding houses, hotels, motels, inns, lodging houses, bed and breakfast operations, dormitories, fraternity and sorority houses, hostels, and other similar residences", [], (.fact "but are not limited to, boarding houses, hotels, motels, inns, lodging houses, bed and breakfast operations, dormitories, fraternity and sorority houses, hostels, and other similar residences"), .review, 50540⟩,
  -- Rooming Unit means the room or group of rooms used for sleeping and living in a rooming house that are rented to an individual or household.
  ⟨.definition, "Rooming Unit", .yes, .no, "the room or group of rooms used for sleeping and living in a rooming house that are rented to an individual or household", [], (.fact "the room or group of rooms used for sleeping and living in a rooming house that are rented to an individual or household"), .review, 50541⟩
]
def art3654p3 : Array Rule := #[
  -- Rubbish means waste materials including, but not limited to, such material as paper, rags, cartons, boxes, wood, rubber, leather, tin cans, metals, machine or machine parts, mineral matter, glass, plastic bags and containers, crockery, dust, and the residue from the burning of wood, coal, coke and other combustible materials.
  ⟨.definition, "Rubbish", .yes, .no, "waste materials including, but not limited to, such material as paper, rags, cartons, boxes, wood, rubber, leather, tin cans, metals, machine or machine parts, mineral matter, glass, plastic bags and containers, crockery, dust, and the residue from the burning of wood, coal, coke and other combustible materials", [], (.fact "waste materials including, but not limited to, such material as paper, rags, cartons, boxes, wood, rubber, leather, tin cans, metals, machine or machine parts, mineral matter, glass, plastic bags and containers, crockery, dust, and the residue from the burning of wood, coal, coke and other combustible materials"), .review, 50542⟩,
  -- Rubbish does not include garbage, yard waste, recyclable material, or bulk items.
  ⟨.exclusion, "Rubbish", .yes, .no, "garbage, yard waste, recyclable material, or bulk items", [], (.fact "garbage, yard waste, recyclable material, or bulk items"), .review, 50543⟩,
  -- Shared Facilities means facilities shared by more than one dwelling unit or rooming unit and placed so as not to require the passing through any part of another dwelling unit or rooming unit for access.
  ⟨.definition, "Shared Facilities", .yes, .no, "facilities shared by more than one dwelling unit or rooming unit and placed so as not to require the passing through any part of another dwelling unit or rooming unit for access", [], (.fact "facilities shared by more than one dwelling unit or rooming unit and placed so as not to require the passing through any part of another dwelling unit or rooming unit for access"), .review, 50544⟩,
  -- Stairway means any group of stairs consisting of three or more risers.
  ⟨.definition, "Stairway", .yes, .no, "any group of stairs consisting of three or more risers", [], (.fact "any group of stairs consisting of three or more risers"), .review, 50545⟩,
  -- Temporary Emergency Shelter means any building, facility, or space therein designed and used primarily as a church or house of worship for religious services or instruction or related activities which is owned or operated by a religious organization and qualified for exemption under 26 U.S.C. § 501(c)(3) that may, on occasion, provide temporary overnight accommodation to a limited number of individuals for a limited period of time.
  ⟨.definition, "Temporary Emergency Shelter", .yes, .no, "any building, facility, or space therein designed and used primarily as a church or house of worship for religious services or instruction or related activities which is owned or operated by a religious organization and qualified for exemption under 26 U.S.C. § 501(c)(3) that may, on occasion, provide temporary overnight accommodation to a limited number of individuals for a limited period of time", [], (.fact "any building, facility, or space therein designed and used primarily as a church or house of worship for religious services or instruction or related activities which is owned or operated by a religious organization and qualified for exemption under 26 U.S.C. § 501(c)(3) that may, on occasion, provide temporary overnight accommodation to a limited number of individuals for a limited period of time"), .review, 50546⟩,
  -- Temporary Housing means any structure used for human habitation which is:
  ⟨.definition, "Temporary Housing", .yes, .no, "any structure used for human habitation which is", [], (.fact "any structure used for human habitation which is"), .review, 50547⟩,
  -- (1) A mobile structure, including a tent, that is attached to the ground, to another structure, or to any utility system, on the same premises for less than 30 calendar days;
  ⟨.statement, "", .yes, .no, "(1) A mobile structure, including a tent, that is attached to the ground, to another structure, or to any utility system, on the same premises for less than 30 calendar days;", [], (.fact "(1) A mobile structure, including a tent, that is attached to the ground, to another structure, or to any utility system, on the same premises for less than 30 calendar days;"), .nonoperative, 50548⟩,
  -- or (2) A mobile or permanent structure that provides basic shelter and contains at least one habitable room for living, sleeping, eating, cooking or sanitation that is intended to be occupied by a single family or household for intermittent periods of time not to exceed 90 consecutive days.
  ⟨.statement, "", .yes, .no, "or (2) A mobile or permanent structure that provides basic shelter and contains at least one habitable room for living, sleeping, eating, cooking or sanitation that is intended to be occupied by a single family or household for intermittent periods of time not to exceed 90 consecutive days.", [], (.fact "or (2) A mobile or permanent structure that provides basic shelter and contains at least one habitable room for living, sleeping, eating, cooking or sanitation that is intended to be occupied by a single family or household for intermittent periods of time not to exceed 90 consecutive days."), .nonoperative, 50549⟩,
  -- Violation means any condition in a residence, or upon a parcel of land, which fails to meet any requirement of 105 CMR 410.000.
  ⟨.definition, "Violation", (.fact "upon a parcel of land, which fails to meet any requirement of 105 CMR 410.000"), .no, "any condition in a residence, or", [], (.fact "any condition in a residence, or"), .review, 50550⟩,
  -- Water Conservation Device means for all showers, shower stalls, shower compartments or shower baths, a low-flow showerhead which shall have a maximum flow rate not exceeding two and ½ gallons of water per minute, for all faucets a maximum flow rate not exceeding two and 2/10 gallons of water per minute and for all water closets, ultra-low-flush water closets not exceeding one and 6/10 gallons of water per flush, contained within a residence.
  ⟨.definition, "Water Conservation Device", .yes, .no, "for all showers, shower stalls, shower compartments or shower baths, a low-flow showerhead which shall have a maximum flow rate not exceeding two and ½ gallons of water per minute, for all faucets a maximum flow rate not exceeding two and 2/10 gallons of water per minute and for all water closets, ultra-low-flush water closets not exceeding one and 6/10 gallons of water per flush, contained within a residence", [], (.fact "for all showers, shower stalls, shower compartments or shower baths, a low-flow showerhead which shall have a maximum flow rate not exceeding two and ½ gallons of water per minute, for all faucets a maximum flow rate not exceeding two and 2/10 gallons of water per minute and for all water closets, ultra-low-flush water closets not exceeding one and 6/10 gallons of water per flush, contained within a residence"), .review, 50551⟩,
  -- Water Submetering means the use of a meter by an owner who receives water from a water company, as defined in M.G.L. c. 186, § 22, which measures water supplied to a residence to enable the owner to charge the occupant of the dwelling unit separatelyfor water usage, or which meter measures water supplied to a common area.
  ⟨.definition, "Water Submetering", .yes, .no, "the use of a meter by an owner who receives water from a water company, as defined in M.G.L. c. 186, § 22, which measures water supplied to a residence to enable the owner to charge the occupant of the dwelling unit separatelyfor water usage, or which meter measures water supplied to a common area", [], (.fact "the use of a meter by an owner who receives water from a water company, as defined in M.G.L. c. 186, § 22, which measures water supplied to a residence to enable the owner to charge the occupant of the dwelling unit separatelyfor water usage, or which meter measures water supplied to a common area"), .review, 50552⟩,
  -- Wood or Pellet Stove means a stove that burns wood, compressed wood pellets, or biomass pellets and is designed to radiate heat from the stove wall to provide heat to a room.
  ⟨.definition, "Wood or Pellet Stove", .yes, .no, "a stove that burns wood, compressed wood pellets, or biomass pellets and is designed to radiate heat from the stove wall to provide heat to a room", [], (.fact "a stove that burns wood, compressed wood pellets, or biomass pellets and is designed to radiate heat from the stove wall to provide heat to a room"), .review, 50553⟩,
  -- A wood or pellet stove does not include the necessary vents, ducts, pipes, or radiators to distribute heat to the entire dwelling unit.
  ⟨.exclusion, "A wood or pellet stove", .yes, .no, "the necessary vents, ducts, pipes, or radiators to distribute heat to the entire dwelling unit", [], (.fact "the necessary vents, ducts, pipes, or radiators to distribute heat to the entire dwelling unit"), .review, 50554⟩,
  -- Work Person-like Manner means the way work is completed in accordance with accepted trade practices and regulatory requirements.
  ⟨.definition, "Work Person-like Manner", .yes, .no, "the way work is completed in accordance with accepted trade practices and regulatory requirements", [], (.fact "the way work is completed in accordance with accepted trade practices and regulatory requirements"), .review, 50555⟩,
  -- Yard Waste means grass clippings, leaves, weeds, hedge clippings, garden waste, and twigs, as well as brush or branches that meet size restrictions specified by the local community through rules and regulations relating to yard waste collection.
  ⟨.definition, "Yard Waste", .yes, .no, "grass clippings, leaves, weeds, hedge clippings, garden waste, and twigs, as well as brush or branches that meet size restrictions specified by the local community through rules and regulations relating to yard waste collection", [], (.fact "grass clippings, leaves, weeds, hedge clippings, garden waste, and twigs, as well as brush or branches that meet size restrictions specified by the local community through rules and regulations relating to yard waste collection"), .review, 50556⟩
]
def art3654 : Article := ⟨3654,"105 CMR 410.010",((art3654p0 ++ art3654p1) ++ (art3654p2 ++ art3654p3))⟩

-- 105 CMR 410.100 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3655p0 : Array Rule := #[
  -- (A) For dwelling units and shared kitchen facilities, the owner shall provide and maintain, in compliance with the manufacturer's intended use, the following facilities suitable to store, prepare and serve foods in a sanitary manner:
  ⟨.duty, "For dwelling units and shared kitchen facilities, the owner", .yes, .no, "provide and maintain, in compliance with the manufacturer's intended use, the following facilities suitable to store, prepare and serve foods in a sanitary manner", [], (.fact "provide and maintain, in compliance with the manufacturer's intended use, the following facilities suitable to store, prepare and serve foods in a sanitary manner"), .review, 50557⟩,
  -- (1) Cabinets, pantry or shelving; (2) A countertop;
  ⟨.statement, "", .yes, .no, "(1) Cabinets, pantry or shelving; (2) A countertop;", [], (.fact "(1) Cabinets, pantry or shelving; (2) A countertop;"), .nonoperative, 50558⟩,
  -- (3) A kitchen sink of sufficient size and capacity for washing dishes and kitchen utensils;
  ⟨.statement, "", .yes, .no, "(3) A kitchen sink of sufficient size and capacity for washing dishes and kitchen utensils;", [], (.fact "(3) A kitchen sink of sufficient size and capacity for washing dishes and kitchen utensils;"), .nonoperative, 50559⟩,
  -- (4) The space and proper facilities for the installation of a refrigerator with freezer, cooktop and oven;
  ⟨.statement, "", .yes, .no, "(4) The space and proper facilities for the installation of a refrigerator with freezer, cooktop and oven;", [], (.fact "(4) The space and proper facilities for the installation of a refrigerator with freezer, cooktop and oven;"), .nonoperative, 50560⟩,
  -- (5) A conventional cooktop and oven unit with at least 1.7 cubic feet of oven area except and to the extent the occupant is required to provide and maintain these items under a written rental agreement;
  ⟨.duty, "A conventional cooktop and oven unit with at least 1.7 cubic feet of oven area", .yes, (.fact "except and to the extent the occupant"), "provide and maintain these items under a written rental agreement", [], (.fact "provide and maintain these items under a written rental agreement"), .review, 50561⟩,
  -- and (6) A refrigerator with freezer containing a combined storage area of at least 11.0 cubic feet except and to the extent the occupant is required to provide and maintain these items under a written rental agreement.
  ⟨.duty, "and (6) A refrigerator with freezer containing a combined storage area of at least 11.0 cubic feet", .yes, (.fact "except and to the extent the occupant"), "provide and maintain these items under a written rental agreement", [], (.fact "provide and maintain these items under a written rental agreement"), .review, 50562⟩,
  -- (B) The facilities required by 105 CMR 410.100(A) shall have smooth and impervious surfaces and be free from defects which make them difficult to keep clean or create an accident hazard.
  ⟨.duty, "The facilities required by 105 CMR 410.100(A)", .yes, .no, "have smooth and impervious surfaces and be free from defects which make them difficult to keep clean or create an accident hazard", [], (.fact "have smooth and impervious surfaces and be free from defects which make them difficult to keep clean or create an accident hazard"), .review, 50563⟩,
  -- (C) The wall above the countertop containing a sink in a kitchen or pantry shall have a smooth, nonabsorbent, easily cleanable surface, and form a watertight seal with the countertop.
  ⟨.duty, "The wall above the countertop containing a sink in a kitchen or pantry", .yes, .no, "have a smooth, nonabsorbent, easily cleanable surface, and form a watertight seal with the countertop", [], (.fact "have a smooth, nonabsorbent, easily cleanable surface, and form a watertight seal with the countertop"), .review, 50564⟩,
  -- Gypsum board is an allowable substrate above the countertop provided it is coated with paint, or other appropriate material, applied in accordance with the manufacturer's recommendations.
  ⟨.statement, "", .yes, .no, "Gypsum board is an allowable substrate above the countertop provided it is coated with paint, or other appropriate material, applied in accordance with the manufacturer's recommendations.", [], (.fact "Gypsum board is an allowable substrate above the countertop provided it is coated with paint, or other appropriate material, applied in accordance with the manufacturer's recommendations."), .nonoperative, 50565⟩,
  -- The surface shall extend at least 24 inches above the countertop where practical.
  ⟨.duty, "The surface", (.fact "where practical"), .no, "extend at least 24 inches above the countertop", [⟨"at least 24 inches",.ge,24,1,"inch"⟩], (.fact "extend at least 24 inches above the countertop"), .draft, 50566⟩,
  -- (D) The floor surfaces of every kitchen and pantry shall be smooth, noncorrosive, and nonabsorbent.
  ⟨.duty, "The floor surfaces of every kitchen and pantry", .yes, .no, "be smooth, noncorrosive, and nonabsorbent", [], (.fact "be smooth, noncorrosive, and nonabsorbent"), .review, 50567⟩,
  -- Wood flooring is allowed provided the flooring has a water-resistant finish and is maintained so as to prevent the accumulation of dirt and food or the harborage of pests.
  ⟨.statement, "", .yes, .no, "Wood flooring is allowed provided the flooring has a water-resistant finish and is maintained so as to prevent the accumulation of dirt and food or the harborage of pests.", [], (.fact "Wood flooring is allowed provided the flooring has a water-resistant finish and is maintained so as to prevent the accumulation of dirt and food or the harborage of pests."), .nonoperative, 50568⟩,
  -- (E) If the owner of a residence provides use of shared facilities for cooking, the owner shall ensure these facilities are:
  ⟨.duty, "the owner", (.fact "If the owner of a residence provides use of shared facilities for cooking"), .no, "ensure these facilities are", [], (.fact "ensure these facilities are"), .review, 50569⟩,
  -- (1) Separate from any rooming unit;
  ⟨.statement, "", .yes, .no, "(1) Separate from any rooming unit;", [], (.fact "(1) Separate from any rooming unit;"), .nonoperative, 50570⟩,
  -- (2) Accessible without passing through any part of another dwelling unit or rooming unit;
  ⟨.statement, "", .yes, .no, "(2) Accessible without passing through any part of another dwelling unit or rooming unit;", [], (.fact "(2) Accessible without passing through any part of another dwelling unit or rooming unit;"), .nonoperative, 50571⟩,
  -- and (3) Maintained in a clean and sanitary condition and all food contact surfaces sanitized at least once every 24 hours and more often if necessary.
  ⟨.statement, "", .yes, .no, "and (3) Maintained in a clean and sanitary condition and all food contact surfaces sanitized at least once every 24 hours and more often if necessary.", [], (.fact "and (3) Maintained in a clean and sanitary condition and all food contact surfaces sanitized at least once every 24 hours and more often if necessary."), .nonoperative, 50572⟩
]
def art3655 : Article := ⟨3655,"105 CMR 410.100",art3655p0⟩

-- 105 CMR 410.110 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3656p0 : Array Rule := #[
  -- (A) The owner shall provide a bathroom which:
  ⟨.duty, "The owner", .yes, .no, "provide a bathroom which", [], (.fact "provide a bathroom which"), .review, 50573⟩,
  -- (1) Is not used for living, sleeping, cooking or eating purposes;
  ⟨.statement, "", .yes, .no, "(1) Is not used for living, sleeping, cooking or eating purposes;", [], (.fact "(1) Is not used for living, sleeping, cooking or eating purposes;"), .nonoperative, 50574⟩,
  -- (2) Is accessible from within the building without passing through any part of another dwelling unit or rooming unit;
  ⟨.statement, "", .yes, .no, "(2) Is accessible from within the building without passing through any part of another dwelling unit or rooming unit;", [], (.fact "(2) Is accessible from within the building without passing through any part of another dwelling unit or rooming unit;"), .nonoperative, 50575⟩,
  -- and (3) Has a door capable of being closed.
  ⟨.statement, "", .yes, .no, "and (3) Has a door capable of being closed.", [], (.fact "and (3) Has a door capable of being closed."), .nonoperative, 50576⟩,
  -- Bathrooms in homeless shelters shall not require a door capable of being closed provided the entry to the bathroom is designed to block the view from an adjacent room or common area.
  ⟨.ban, "Bathrooms in homeless shelters", .yes, .no, "require a door capable of being closed provided the entry to the bathroom is designed to block the view from an adjacent room or common area", [], (.fact "require a door capable of being closed provided the entry to the bathroom is designed to block the view from an adjacent room or common area"), .review, 50577⟩,
  -- (B) Each bathroom shall include: (1) A toilet with a toilet seat.
  ⟨.inclusion, "Each bathroom", .yes, .no, "(1) A toilet with a toilet seat", [], (.fact "(1) A toilet with a toilet seat"), .review, 50578⟩,
  -- When more than one toilet is required by 105 CMR 410.110(E), each toilet shall be separated by walls or partitions and a door, and each urinal shall be separated by walls or partitions to afford privacy;
  ⟨.duty, "each toilet", (.fact "When more than one toilet is required by 105 CMR 410.110(E)"), .no, "be separated by walls or partitions and a door, and each urinal shall be separated by walls or partitions to afford privacy", [], (.fact "be separated by walls or partitions and a door, and each urinal shall be separated by walls or partitions to afford privacy"), .review, 50579⟩,
  -- (2) A sink in the same room as the toilet provided that:
  ⟨.statement, "", .yes, .no, "(2) A sink in the same room as the toilet provided that:", [], (.fact "(2) A sink in the same room as the toilet provided that:"), .nonoperative, 50580⟩,
  -- (a) If the sink cannot be placed in the same room as the toilet, it shall be adjacent to the door leading directly into the room in which the toilet is located;
  ⟨.ban, "", (.fact "If the sink"), .no, "be placed in the same room as the toilet, it shall be adjacent to the door leading directly into the room in which the toilet is located", [], (.fact "be placed in the same room as the toilet, it shall be adjacent to the door leading directly into the room in which the toilet is located"), .review, 50581⟩,
  -- (b) The kitchen sink may not be substituted for the sink required by 105 CMR 410.110(B)(2);
  ⟨.ban, "The kitchen sink", .yes, .no, "be substituted for the sink required by 105 CMR 410.110(B)(2)", [], (.fact "be substituted for the sink required by 105 CMR 410.110(B)(2)"), .review, 50582⟩,
  -- and (3) A bathtub or shower. (C) Facilities required by 105 CMR 410.110 shall have smooth and impervious surfaces and be free from defects which make them difficult to keep clean or create a risk of injury.
  ⟨.duty, "and (3) A bathtub or shower. (C) Facilities required by 105 CMR 410.110", .yes, .no, "have smooth and impervious surfaces and be free from defects which make them difficult to keep clean or create a risk of injury", [], (.fact "have smooth and impervious surfaces and be free from defects which make them difficult to keep clean or create a risk of injury"), .review, 50583⟩,
  -- (D) For any residence in which the bathroom facilities required by 105 CMR 410.110 are shared facilities, the owner shall ensure the facilities are maintained in a clean and sanitary condition and the fixtures are sanitized at least once every 24 hours and more often if necessary.
  ⟨.duty, "For any residence in", (.both (.fact "if necessary") (.fact "which the bathroom facilities required by 105 CMR 410.110 are shared facilities, the owner")), .no, "ensure the facilities are maintained in a clean and sanitary condition and the fixtures are sanitized at least once every 24 hours and more often", [], (.fact "ensure the facilities are maintained in a clean and sanitary condition and the fixtures are sanitized at least once every 24 hours and more often"), .review, 50584⟩,
  -- (E) For every eight occupants of each rooming house in which bathroom facilities are not provided in each room, with the exception of Homeless shelters, the owner shall provide:
  ⟨.duty, "For every eight occupants of each rooming house in", (.fact "which bathroom facilities are not provided in each room, with the exception of Homeless shelters, the owner"), .no, "provide", [], (.fact "provide"), .review, 50585⟩,
  -- (1) One toilet with a toilet seat and sink.
  ⟨.statement, "", .yes, .no, "(1) One toilet with a toilet seat and sink.", [], (.fact "(1) One toilet with a toilet seat and sink."), .nonoperative, 50586⟩,
  -- One urinal may be substituted for each toilet for up to ½ of the total number of toilets required in any bathroom used exclusively by males;
  ⟨.permission, "One urinal", .yes, .no, "be substituted for each toilet for up to ½ of the total number of toilets required in any bathroom used exclusively by males", [], (.fact "be substituted for each toilet for up to ½ of the total number of toilets required in any bathroom used exclusively by males"), .review, 50587⟩,
  -- and (2) A bathtub or a shower.
  ⟨.statement, "", .yes, .no, "and (2) A bathtub or a shower.", [], (.fact "and (2) A bathtub or a shower."), .nonoperative, 50588⟩
]
def art3656 : Article := ⟨3656,"105 CMR 410.110",art3656p0⟩

-- 105 CMR 410.120 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3657p0 : Array Rule := #[
  -- The following are approved for residential use:
  ⟨.statement, "", .yes, .no, "The following are approved for residential use:", [], (.fact "The following are approved for residential use:"), .nonoperative, 50589⟩,
  -- (A) Flush toilets. (B) Humus/Composting toilets provided they meet the requirements of 310 CMR 15.000: The State Environmental Code, Title 5: Standard Requirements for the Siting, Construction, Inspection, Upgrade and Expansion of On-site Sewage Treatment and Disposal Systems and for the Transport and Disposal of Septage.
  ⟨.statement, "", .yes, .no, "(A) Flush toilets. (B) Humus/Composting toilets provided they meet the requirements of 310 CMR 15.000: The State Environmental Code, Title 5: Standard Requirements for the Siting, Construction, Inspection, Upgrade and Expansion of On-site Sewage Treatment and Disposal Systems and for the Transport and Disposal of Septage.", [], (.fact "(A) Flush toilets. (B) Humus/Composting toilets provided they meet the requirements of 310 CMR 15.000: The State Environmental Code, Title 5: Standard Requirements for the Siting, Construction, Inspection, Upgrade and Expansion of On-site Sewage Treatment and Disposal Systems and for the Transport and Disposal of Septage."), .nonoperative, 50590⟩,
  -- (C) Incinerating toilets provided they meet the requirements of 248 CMR 10.00: Uniform State Plumbing Code.
  ⟨.statement, "", .yes, .no, "(C) Incinerating toilets provided they meet the requirements of 248 CMR 10.00: Uniform State Plumbing Code.", [], (.fact "(C) Incinerating toilets provided they meet the requirements of 248 CMR 10.00: Uniform State Plumbing Code."), .nonoperative, 50591⟩,
  -- (D) A privy, as defined in 310 CMR 15.000: The State Environmental Code, Title 5: Standard Requirements for the Siting, Construction, Inspection, Upgrade and Expansion of On-site Sewage Treatment and Disposal Systems and for the Transport and Disposal of Septage and for the Transport and Disposal of Septage, or chemical toilet, provided it is approved in writing by the board of health.
  ⟨.definition, "A privy", .yes, .no, "310 CMR 15.000: The State Environmental Code, Title 5: Standard Requirements for the Siting, Construction, Inspection, Upgrade and Expansion of On-site Sewage Treatment and Disposal Systems and for the Transport and Disposal of Septage and for the Transport and Disposal of Septage, or chemical toilet, provided it is approved in writing by the board of health", [], (.fact "310 CMR 15.000: The State Environmental Code, Title 5: Standard Requirements for the Siting, Construction, Inspection, Upgrade and Expansion of On-site Sewage Treatment and Disposal Systems and for the Transport and Disposal of Septage and for the Transport and Disposal of Septage, or chemical toilet, provided it is approved in writing by the board of health"), .review, 50592⟩,
  -- The board of health shall not approve a privy or chemical toilet that:
  ⟨.ban, "The board of health", .yes, .no, "approve a privy or chemical toilet that", [], (.fact "approve a privy or chemical toilet that"), .review, 50593⟩,
  -- (1) Endangers the health of any person;
  ⟨.statement, "", .yes, .no, "(1) Endangers the health of any person;", [], (.fact "(1) Endangers the health of any person;"), .nonoperative, 50594⟩,
  -- or (2) Causes objectionable odors or other undue annoyance.
  ⟨.statement, "", .yes, .no, "or (2) Causes objectionable odors or other undue annoyance.", [], (.fact "or (2) Causes objectionable odors or other undue annoyance."), .nonoperative, 50595⟩,
  -- In no event may a privy be located within 30 feet of any building used for sleeping or eating, or of any lot line or street.
  ⟨.permission, "In no event", .yes, .no, "a privy be located within 30 feet of any building used for sleeping or eating, or of any lot line or street", [], (.fact "a privy be located within 30 feet of any building used for sleeping or eating, or of any lot line or street"), .review, 50596⟩
]
def art3657 : Article := ⟨3657,"105 CMR 410.120",art3657p0⟩

-- 105 CMR 410.130 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3658p0 : Array Rule := #[
  -- (A) The owner shall provide a supply of potable water sufficient in quantity and pressure to meet the ordinary needs of every occupant.
  ⟨.duty, "The owner", .yes, .no, "provide a supply of potable water sufficient in quantity and pressure to meet the ordinary needs of every occupant", [], (.fact "provide a supply of potable water sufficient in quantity and pressure to meet the ordinary needs of every occupant"), .review, 50597⟩,
  -- (B) For each residence, the owner shall provide and maintain in a sanitary condition a sanitary drainage system consisting of:
  ⟨.duty, "For each residence, the owner", .yes, .no, "provide and maintain in a sanitary condition a sanitary drainage system consisting of", [], (.fact "provide and maintain in a sanitary condition a sanitary drainage system consisting of"), .review, 50598⟩,
  -- (1) A lawful connection to the public sewerage system;
  ⟨.statement, "", .yes, .no, "(1) A lawful connection to the public sewerage system;", [], (.fact "(1) A lawful connection to the public sewerage system;"), .nonoperative, 50599⟩,
  -- (2) A means of on-site sewage disposal in compliance with 310 CMR 15.000: The State Environmental Code, Title 5: Standard Requirements for the Siting, Construction, Inspection, Upgrade and Expansion of On-site Sewage Treatment and Disposal Systems and for the Transport and Disposal of Septage;
  ⟨.definition, "A", .yes, .no, "of on-site sewage disposal in compliance with 310 CMR 15.000: The State Environmental Code, Title 5: Standard Requirements for the Siting, Construction, Inspection, Upgrade and Expansion of On-site Sewage Treatment and Disposal Systems and for the Transport and Disposal of Septage", [], (.fact "of on-site sewage disposal in compliance with 310 CMR 15.000: The State Environmental Code, Title 5: Standard Requirements for the Siting, Construction, Inspection, Upgrade and Expansion of On-site Sewage Treatment and Disposal Systems and for the Transport and Disposal of Septage"), .review, 50600⟩,
  -- or (3) A lawful connection to a privately owned wastewater treatment facility permitted in accordance with 314 CMR 3.00: Surface Water Discharge Permit Program or 314 CMR 5.00: Ground Water Discharge Permit Program.
  ⟨.statement, "", .yes, .no, "or (3) A lawful connection to a privately owned wastewater treatment facility permitted in accordance with 314 CMR 3.00: Surface Water Discharge Permit Program or 314 CMR 5.00: Ground Water Discharge Permit Program.", [], (.fact "or (3) A lawful connection to a privately owned wastewater treatment facility permitted in accordance with 314 CMR 3.00: Surface Water Discharge Permit Program or 314 CMR 5.00: Ground Water Discharge Permit Program."), .nonoperative, 50601⟩,
  -- (C) If the owner intends to separately bill the occupant for water or sewer costs, then the owner must be in compliance with all requirements of M.G.L. c. 186, § 22 including, but not limited to:
  ⟨.duty, "then the owner", (.fact "If the owner intends to separately bill the occupant for water or sewer costs"), .no, "be in compliance with all requirements of M.G.L. c. 186, § 22 including, but not limited to", [], (.fact "be in compliance with all requirements of M.G.L. c. 186, § 22 including, but not limited to"), .review, 50602⟩,
  -- (1) Installing and maintaining, when necessary, a water submetering device that measures only the water supplied for the exclusive use of the particular dwelling unit and only to an area within the exclusive possession and control of the occupant of such dwelling unit;
  ⟨.statement, "", .yes, .no, "(1) Installing and maintaining, when necessary, a water submetering device that measures only the water supplied for the exclusive use of the particular dwelling unit and only to an area within the exclusive possession and control of the occupant of such dwelling unit;", [], (.fact "(1) Installing and maintaining, when necessary, a water submetering device that measures only the water supplied for the exclusive use of the particular dwelling unit and only to an area within the exclusive possession and control of the occupant of such dwelling unit;"), .nonoperative, 50603⟩,
  -- (2) Installing, or causing to be installed, ultra-low-flush toilets and water conservation devices on all showers and faucets in the dwelling unit;
  ⟨.statement, "", .yes, .no, "(2) Installing, or causing to be installed, ultra-low-flush toilets and water conservation devices on all showers and faucets in the dwelling unit;", [], (.fact "(2) Installing, or causing to be installed, ultra-low-flush toilets and water conservation devices on all showers and faucets in the dwelling unit;"), .nonoperative, 50604⟩,
  -- (3) Having a written rental agreement on the commencement of a new tenancy that describes the details of the water submetering and water billing arrangements;
  ⟨.purpose, "Having a written rental agreement on the commencement of a new tenancy", (.fact "that"), .no, "the details of the water submetering and water billing arrangements", [], (.fact "the details of the water submetering and water billing arrangements"), .review, 50605⟩,
  -- and (4) Filing a certificate, on a form provided by the Department, with the board of health or other appropriate municipal agency charged with enforcing the State Sanitary Code, and signed by the owner under the pains and penalties of perjury, that the dwelling unit is in compliance with M.G.L. c. 186, § 22.
  ⟨.statement, "", .yes, .no, "and (4) Filing a certificate, on a form provided by the Department, with the board of health or other appropriate municipal agency charged with enforcing the State Sanitary Code, and signed by the owner under the pains and penalties of perjury, that the dwelling unit is in compliance with M.G.L. c. 186, § 22.", [], (.fact "and (4) Filing a certificate, on a form provided by the Department, with the board of health or other appropriate municipal agency charged with enforcing the State Sanitary Code, and signed by the owner under the pains and penalties of perjury, that the dwelling unit is in compliance with M.G.L. c. 186, § 22."), .nonoperative, 50606⟩,
  -- The owner shall have a licensed plumber sign the certificate certifying that the water submetering devices and ultra-low-flush toilets have been installed in accordance with accepted plumbing standards and the requirements of M.G.L. c. 186, § 22, and shall attach appropriate documentation to verify the services provided by the licensed plumber.
  ⟨.duty, "The owner", .yes, .no, "have a licensed plumber sign the certificate certifying that the water submetering devices and ultra-low-flush toilets have been installed in accordance with accepted plumbing standards and the requirements of M.G.L. c. 186, § 22, and shall attach appropriate documentation to verify the services provided by the licensed plumber", [], (.both (.fact "have a licensed plumber sign the certificate certifying that the water submetering devices and ultra-low-flush toilets have been installed in accordance with accepted plumbing standards and the requirements of M.G.L. c. 186, § 22,") (.fact "attach appropriate documentation to verify the services provided by the licensed plumber")), .review, 50607⟩,
  -- The owner shall also provide a copy of the certificate to the occupants of each dwelling unit with the written rental agreement that describes the details of the water submetering and water billing arrangements.
  ⟨.duty, "The owner", .yes, .no, "also provide a copy of the certificate to the occupants of each dwelling unit with the written rental agreement that describes the details of the water submetering and water billing arrangements", [], (.fact "also provide a copy of the certificate to the occupants of each dwelling unit with the written rental agreement that describes the details of the water submetering and water billing arrangements"), .review, 50608⟩,
  -- (D) If an owner is submetering water under M.G.L. c. 186, § 22, the owner may not shut off or refuse water service to an occupant on the basis that the occupant has not paid a separately assessed water/sewer usage charge.
  ⟨.ban, "§ 22, the owner", (.fact "If an owner is submetering water under M.G.L. c. 186"), .no, "shut off or refuse water service to an occupant on the basis that the occupant has not paid a separately assessed water/sewer usage charge", [], (.fact "shut off or refuse water service to an occupant on the basis that the occupant has not paid a separately assessed water/sewer usage charge"), .review, 50609⟩,
  -- (E) The owner shall allow occupants to have access to any water submeters that affect their dwelling unit in order to ensure that such submeters are functioning properly.
  ⟨.duty, "The owner", .yes, .no, "allow occupants to have access to any water submeters that affect their dwelling unit in order to ensure that such submeters are functioning properly", [], (.fact "allow occupants to have access to any water submeters that affect their dwelling unit in order to ensure that such submeters are functioning properly"), .draft, 50610⟩
]
def art3658 : Article := ⟨3658,"105 CMR 410.130",art3658p0⟩

-- 105 CMR 410.140 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3659p0 : Array Rule := #[
  -- (A) Every required kitchen sink, bathroom sink, and shower or bathtub shall be connected to the hot and cold water lines of the water distribution system and to a sanitary drainage system in compliance with accepted standards as defined in 105 CMR 410.010.
  ⟨.duty, "Every required kitchen sink, bathroom sink, and shower or bathtub", .yes, .no, "be connected to the hot and cold water lines of the water distribution system and to a sanitary drainage system in compliance with accepted standards as defined in 105 CMR 410.010", [], (.fact "be connected to the hot and cold water lines of the water distribution system and to a sanitary drainage system in compliance with accepted standards as defined in 105 CMR 410.010"), .review, 50611⟩,
  -- (B) Every flush toilet shall be connected to the water distribution system and to a sanitary drainage system in compliance with accepted standards as defined in 105 CMR 410.010.
  ⟨.duty, "Every flush toilet", .yes, .no, "be connected to the water distribution system and to a sanitary drainage system in compliance with accepted standards as defined in 105 CMR 410.010", [], (.fact "be connected to the water distribution system and to a sanitary drainage system in compliance with accepted standards as defined in 105 CMR 410.010"), .review, 50612⟩
]
def art3659 : Article := ⟨3659,"105 CMR 410.140",art3659p0⟩

-- 105 CMR 410.150 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3660p0 : Array Rule := #[
  -- The owner shall provide and maintain in good operating condition facilities capable of heating and delivering hot water:
  ⟨.duty, "The owner", .yes, .no, "provide and maintain in good operating condition facilities capable of heating and delivering hot water", [], (.fact "provide and maintain in good operating condition facilities capable of heating and delivering hot water"), .review, 50613⟩,
  -- (A) In a quantity and pressure sufficient to satisfy the ordinary use of all plumbing fixtures which normally need hot water for their proper use and function.
  ⟨.statement, "", .yes, .no, "(A) In a quantity and pressure sufficient to satisfy the ordinary use of all plumbing fixtures which normally need hot water for their proper use and function.", [], (.fact "(A) In a quantity and pressure sufficient to satisfy the ordinary use of all plumbing fixtures which normally need hot water for their proper use and function."), .nonoperative, 50614⟩,
  -- (B) In a temperature range of not less than 110F (43C) and not greater than 130F (54C) for fixtures other than a bathtub or shower.
  ⟨.statement, "", .yes, .no, "(B) In a temperature range of not less than 110F (43C) and not greater than 130F (54C) for fixtures other than a bathtub or shower.", [], (.fact "(B) In a temperature range of not less than 110F (43C) and not greater than 130F (54C) for fixtures other than a bathtub or shower."), .nonoperative, 50615⟩,
  -- (C) In a temperature range of not less than 110F (43C) and not greater than 120F (48C) for a bathtub or shower.
  ⟨.statement, "", .yes, .no, "(C) In a temperature range of not less than 110F (43C) and not greater than 120F (48C) for a bathtub or shower.", [], (.fact "(C) In a temperature range of not less than 110F (43C) and not greater than 120F (48C) for a bathtub or shower."), .nonoperative, 50616⟩,
  -- (D) Inspection of the hot water system shall include an examination of the hot water system and its actual performance.
  ⟨.inclusion, "Inspection of the hot water system", .yes, .no, "an examination of the hot water system and its actual performance", [], (.fact "an examination of the hot water system and its actual performance"), .review, 50617⟩,
  -- If possible, such examination shall occur at the times and under such conditions as the occupant has identified the system to be insufficient.
  ⟨.duty, "such examination", (.fact "If possible"), .no, "occur at the times and under such conditions as the occupant has identified the system to be insufficient", [], (.fact "occur at the times and under such conditions as the occupant has identified the system to be insufficient"), .review, 50618⟩
]
def art3660 : Article := ⟨3660,"105 CMR 410.150",art3660p0⟩

-- 105 CMR 410.160 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3661p0 : Array Rule := #[
  -- (A) The owner shall provide and maintain in good operating condition a heating system that includes a distribution system capable of heating every habitable room and every room containing a toilet, shower, or bathtub to such temperature required by 105 CMR 410.180.
  ⟨.duty, "The owner", .yes, .no, "provide and maintain in good operating condition a heating system that includes a distribution system capable of heating every habitable room and every room containing a toilet, shower, or bathtub to such temperature required by 105 CMR 410.180", [], (.fact "provide and maintain in good operating condition a heating system that includes a distribution system capable of heating every habitable room and every room containing a toilet, shower, or bathtub to such temperature required by 105 CMR 410.180"), .review, 50619⟩,
  -- (B) The following shall not meet the requirements of a heating system:
  ⟨.ban, "The following", .yes, .no, "meet the requirements of a heating system", [], (.fact "meet the requirements of a heating system"), .review, 50620⟩,
  -- (1) Fireplace; (2) Wood or pellet stove;
  ⟨.statement, "", .yes, .no, "(1) Fireplace; (2) Wood or pellet stove;", [], (.fact "(1) Fireplace; (2) Wood or pellet stove;"), .nonoperative, 50621⟩,
  -- or (3) Portable electric space heater.
  ⟨.statement, "", .yes, .no, "or (3) Portable electric space heater.", [], (.fact "or (3) Portable electric space heater."), .nonoperative, 50622⟩,
  -- (C) The following are prohibited from use in any residence:
  ⟨.ban, "The following", .yes, .no, "use in any residence", [], (.fact "use in any residence"), .review, 50623⟩,
  -- (1) Any portable space heater that has a barometric fed fuel control and a fuel supply tank located less than 42 inches from the center of the burner including, but not limited to, parlor heaters, cabinet heaters, or room heaters;
  ⟨.statement, "", .yes, .no, "(1) Any portable space heater that has a barometric fed fuel control and a fuel supply tank located less than 42 inches from the center of the burner including, but not limited to, parlor heaters, cabinet heaters, or room heaters;", [⟨"less than 42 inches",.lt,42,1,"inch"⟩], (.fact "(1) Any portable space heater that has a barometric fed fuel control and a fuel supply tank located less than 42 inches from the center of the burner including, but not limited to, parlor heaters, cabinet heaters, or room heaters;"), .nonoperative, 50624⟩,
  -- (2) Heating appliances adapted for burning propane, kerosene, range oil or number one fuel oil;
  ⟨.statement, "", .yes, .no, "(2) Heating appliances adapted for burning propane, kerosene, range oil or number one fuel oil;", [], (.fact "(2) Heating appliances adapted for burning propane, kerosene, range oil or number one fuel oil;"), .nonoperative, 50625⟩,
  -- (3) Portable wick type space heaters;
  ⟨.statement, "", .yes, .no, "(3) Portable wick type space heaters;", [], (.fact "(3) Portable wick type space heaters;"), .nonoperative, 50626⟩,
  -- and (4) Unvented propane or natural gas-fired space heaters not approved in accordance with 527 CMR 1.00: Massachusetts Comprehensive Fire Safety Code.
  ⟨.statement, "", .yes, .no, "and (4) Unvented propane or natural gas-fired space heaters not approved in accordance with 527 CMR 1.00: Massachusetts Comprehensive Fire Safety Code.", [], (.fact "and (4) Unvented propane or natural gas-fired space heaters not approved in accordance with 527 CMR 1.00: Massachusetts Comprehensive Fire Safety Code."), .nonoperative, 50627⟩
]
def art3661 : Article := ⟨3661,"105 CMR 410.160",art3661p0⟩

-- 105 CMR 410.170 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3662p0 : Array Rule := #[
  -- (A) All devices that combust fuel including, but not limited to, furnaces, boilers, wood stoves, pellet stoves, water heaters and space heaters permitted under 105 CMR 410.160, shall be properly vented to the outdoors in compliance with accepted standards as defined in 105 CMR 410.010 except unvented propane or natural gas-fired space heaters approved in accordance with 527 CMR 1.00: Massachusetts Comprehensive Fire Safety Code.
  ⟨.duty, "All devices", (.fact "that combust fuel including, but not limited to, furnaces, boilers, wood stoves, pellet stoves, water heaters and space heaters permitted under 105 CMR 410.160"), (.fact "except unvented propane or natural gas-fired space heaters approved in accordance with 527 CMR 1.00: Massachusetts Comprehensive Fire Safety Code"), "be properly vented to the outdoors in compliance with accepted standards as defined in 105 CMR 410.010", [], (.fact "be properly vented to the outdoors in compliance with accepted standards as defined in 105 CMR 410.010"), .review, 50628⟩,
  -- (B) All electric and gas clothes drying equipment shall be vented to the outdoors except electric dryers listed and labeled as ventless by the manufacturer.
  ⟨.duty, "All electric and gas clothes drying equipment", .yes, (.fact "except electric dryers listed and labeled as ventless by the manufacturer"), "be vented to the outdoors", [], (.fact "be vented to the outdoors"), .review, 50629⟩,
  -- (C) All electric hoods for ranges shall be vented to the outdoors, except electric hoods listed and labeled as ductless or recirculating by the manufacturer.
  ⟨.duty, "All electric hoods for ranges", .yes, (.fact "except electric hoods listed and labeled as ductless or recirculating by the manufacturer"), "be vented to the outdoors", [], (.fact "be vented to the outdoors"), .review, 50630⟩
]
def art3662 : Article := ⟨3662,"105 CMR 410.170",art3662p0⟩

-- 105 CMR 410.180 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3663p0 : Array Rule := #[
  -- (A) The owner shall provide heat in every habitable room and every room containing a toilet, shower, or bathtub from September 15th through May 31st so that it shall be:
  ⟨.duty, "The owner", .yes, .no, "provide heat in every habitable room and every room containing a toilet, shower, or bathtub from September 15th through May 31st so that it shall be", [], (.fact "provide heat in every habitable room and every room containing a toilet, shower, or bathtub from September 15th through May 31st so that it shall be"), .review, 50631⟩,
  -- (1) At least 68F (20C) between 7:00 A.M. and 11:00 P.M.;
  ⟨.statement, "", .yes, .no, "(1) At least 68F (20C) between 7:00 A.M. and 11:00 P.M.;", [], (.fact "(1) At least 68F (20C) between 7:00 A.M. and 11:00 P.M.;"), .nonoperative, 50632⟩,
  -- and (2) At least 64F (17C) between 11:01 P.M. and 6:59 A.M.
  ⟨.statement, "", .yes, .no, "and (2) At least 64F (17C) between 11:01 P.M. and 6:59 A.M.", [], (.fact "and (2) At least 64F (17C) between 11:01 P.M. and 6:59 A.M."), .nonoperative, 50633⟩,
  -- (B) At no time shall the heating system, required by 105 CMR 410.160(A), used during the heating season cause the temperature to exceed 78F (25C) in any room.
  ⟨.duty, "At no time", .yes, .no, "the heating system, required by 105 CMR 410.160(A), used during the heating season cause the temperature to exceed 78F (25C) in any room", [], (.fact "the heating system, required by 105 CMR 410.160(A), used during the heating season cause the temperature to exceed 78F (25C) in any room"), .review, 50634⟩,
  -- (C) The temperature shall be measured at a height of five feet above floor level on a wall any point more than five feet from the exterior wall.
  ⟨.duty, "The temperature", .yes, .no, "be measured at a height of five feet above floor level on a wall any point more than five feet from the exterior wall", [⟨"more than five feet",.gt,5,1,"feet"⟩], (.fact "be measured at a height of five feet above floor level on a wall any point more than five feet from the exterior wall"), .review, 50635⟩,
  -- (D) A board of health may alter the heating season, as defined in 105 CMR 410.180(A), by ending it no earlier than May 15th or delaying the start date no later than September 30th in a particular year for all residences within its jurisdiction, by posting notice of such alteration on the municipality's website.
  ⟨.permission, "A board of health", .yes, .no, "alter the heating season, as defined in 105 CMR 410.180(A), by ending it no earlier than May 15th or delaying the start date no later than September 30th in a particular year for all residences within its jurisdiction, by posting notice of such alteration on the municipality's website", [], (.fact "alter the heating season, as defined in 105 CMR 410.180(A), by ending it no earlier than May 15th or delaying the start date no later than September 30th in a particular year for all residences within its jurisdiction, by posting notice of such alteration on the municipality's website"), .review, 50636⟩,
  -- The board of health's decision to alter the heating season shall not be required to conform to the provisions for the granting of a variance required by 105 CMR 410.700.
  ⟨.ban, "The board of health's decision to alter the heating season", .yes, .no, "be required to conform to the provisions for the granting of a variance required by 105 CMR 410.700", [], (.fact "be required to conform to the provisions for the granting of a variance required by 105 CMR 410.700"), .review, 50637⟩
]
def art3663 : Article := ⟨3663,"105 CMR 410.180",art3663p0⟩

-- 105 CMR 410.200 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3664p0 : Array Rule := #[
  -- (A) The owner shall provide the electricity or gas used in each dwelling unit unless:
  ⟨.duty, "The owner", .yes, (.fact "unless"), "provide the electricity or gas used in each dwelling unit", [], (.fact "provide the electricity or gas used in each dwelling unit"), .review, 50638⟩,
  -- (1) Such electricity or gas is metered through a meter which serves only the dwelling unit or other area under the exclusive use of an occupant of that dwelling unit, except as allowed by 105 CMR 410.300(F);
  ⟨.statement, "", .yes, .no, "(1) Such electricity or gas is metered through a meter which serves only the dwelling unit or other area under the exclusive use of an occupant of that dwelling unit, except as allowed by 105 CMR 410.300(F);", [], (.fact "(1) Such electricity or gas is metered through a meter which serves only the dwelling unit or other area under the exclusive use of an occupant of that dwelling unit, except as allowed by 105 CMR 410.300(F);"), .nonoperative, 50639⟩,
  -- and (2) A written rental agreement provides for payment by the occupant.
  ⟨.purpose, "and (2) A written rental agreement", .yes, .no, "payment by the occupant", [], (.fact "payment by the occupant"), .review, 50640⟩,
  -- (B) If the owner is required by 105 CMR 410.000 or by a written rental agreement consistent with 105 CMR 410.000 to pay for the electricity or gas used in a dwelling unit or other area under the exclusive use of an occupant of that residence, then such electricity or gas may be metered through meters which serve more than one dwelling unit.
  ⟨.permission, "then such electricity or gas", (.fact "If the owner is required by 105 CMR 410.000 or by a written rental agreement consistent with 105 CMR 410.000 to pay for the electricity or gas used in a dwelling unit or other area under the exclusive use of an occupant of that residence"), .no, "be metered through meters which serve more than one dwelling unit", [], (.fact "be metered through meters which serve more than one dwelling unit"), .review, 50641⟩,
  -- (C) Owners shall allow occupants access to their dwelling unit's electrical distribution panel at all times, except when the owner provides electricity and provides access to the electrical distribution panel bycontinuous building management supervision, pursuant to 527 CMR 12.00: Massachusetts Electrical Code.
  ⟨.duty, "Owners", .yes, (.fact "except when the owner provides electricity and provides access to the electrical distribution panel bycontinuous building management supervision, pursuant to 527 CMR 12.00: Massachusetts Electrical Code"), "allow occupants access to their dwelling unit's electrical distribution panel at all times", [], (.fact "allow occupants access to their dwelling unit's electrical distribution panel at all times"), .review, 50642⟩,
  -- (D) If it is determined upon inspection that electricity or gas may not meet the requirements of 105 CMR 410.200(A), the board of health shall immediately notify the local plumbing or electrical inspector of any possible violations observed.
  ⟨.ban, "", (.fact "If it is determined upon inspection that electricity or gas"), .no, "meet the requirements of 105 CMR 410.200(A), the board of health shall immediately notify the local plumbing or electrical inspector of any possible violations observed", [], (.fact "meet the requirements of 105 CMR 410.200(A), the board of health shall immediately notify the local plumbing or electrical inspector of any possible violations observed"), .review, 50643⟩
]
def art3664 : Article := ⟨3664,"105 CMR 410.200",art3664p0⟩

-- 105 CMR 410.210 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3665p0 : Array Rule := #[
  -- The owner shall provide for the oil used for heating and/or hot water in each dwelling unit unless:
  ⟨.duty, "The owner", .yes, (.fact "unless"), "provide for the oil used for heating and/or hot water in each dwelling unit", [], (.fact "provide for the oil used for heating and/or hot water in each dwelling unit"), .review, 50644⟩,
  -- (A) Oil is provided through a separate oil tank which serves only that dwelling unit;
  ⟨.statement, "", .yes, .no, "(A) Oil is provided through a separate oil tank which serves only that dwelling unit;", [], (.fact "(A) Oil is provided through a separate oil tank which serves only that dwelling unit;"), .nonoperative, 50645⟩,
  -- and (B) The occupant is required to provide the oil under a written rental agreement.
  ⟨.duty, "and (B) The occupant", .yes, .no, "provide the oil under a written rental agreement", [], (.fact "provide the oil under a written rental agreement"), .review, 50646⟩
]
def art3665 : Article := ⟨3665,"105 CMR 410.210",art3665p0⟩

-- 105 CMR 410.220 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3666p0 : Array Rule := #[
  -- (A) Habitable rooms, and rooms with a toilet, bathtub or shower shall have:
  ⟨.duty, "Habitable rooms, and rooms with a toilet, bathtub or shower", .yes, .no, "have", [], (.fact "have"), .review, 50647⟩,
  -- (1) Windows, skylights, or doors through the exterior walls or roofs that can be easily opened with a combined opening of at least 4% of the floor area of that habitable room or room containing a toilet, bathtub or shower;
  ⟨.statement, "", .yes, .no, "(1) Windows, skylights, or doors through the exterior walls or roofs that can be easily opened with a combined opening of at least 4% of the floor area of that habitable room or room containing a toilet, bathtub or shower;", [], (.fact "(1) Windows, skylights, or doors through the exterior walls or roofs that can be easily opened with a combined opening of at least 4% of the floor area of that habitable room or room containing a toilet, bathtub or shower;"), .nonoperative, 50648⟩,
  -- or (2) Mechanical ventilation capable of exhausting air to the outdoors.
  ⟨.statement, "", .yes, .no, "or (2) Mechanical ventilation capable of exhausting air to the outdoors.", [], (.fact "or (2) Mechanical ventilation capable of exhausting air to the outdoors."), .nonoperative, 50649⟩,
  -- (B) When the board of health has determined that natural ventilation is insufficient to remove excess moisture, mechanical ventilation is required.
  ⟨.statement, "", .yes, .no, "(B) When the board of health has determined that natural ventilation is insufficient to remove excess moisture, mechanical ventilation is required.", [], (.fact "(B) When the board of health has determined that natural ventilation is insufficient to remove excess moisture, mechanical ventilation is required."), .nonoperative, 50650⟩,
  -- (C) Mechanical ventilation shall be installed and maintained in accordance with 780 CMR: Massachusetts State Building Code.
  ⟨.duty, "Mechanical ventilation", .yes, .no, "be installed and maintained in accordance with 780 CMR: Massachusetts State Building Code", [], (.fact "be installed and maintained in accordance with 780 CMR: Massachusetts State Building Code"), .review, 50651⟩,
  -- (D) Each mechanical ventilation system shall be equipped with a readily accessible means for shut-off, unless such system is designed to run constantly or is barometrically controlled.
  ⟨.duty, "Each mechanical ventilation system", .yes, (.fact "unless such system is designed to run constantly or is barometrically controlled"), "be equipped with a readily accessible means for shut-off", [], (.fact "be equipped with a readily accessible means for shut-off"), .review, 50652⟩
]
def art3666 : Article := ⟨3666,"105 CMR 410.220",art3666p0⟩

-- 105 CMR 410.230 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3667p0 : Array Rule := #[
  -- If an owner of a residence, including a rooming house and homeless shelter, provides bed linens, towels, pillows or mattresses to occupants:
  ⟨.statement, "", .yes, .no, "If an owner of a residence, including a rooming house and homeless shelter, provides bed linens, towels, pillows or mattresses to occupants:", [], (.fact "If an owner of a residence, including a rooming house and homeless shelter, provides bed linens, towels, pillows or mattresses to occupants:"), .nonoperative, 50653⟩,
  -- (A) Bed linens and towels shall be laundered between use by different individuals.
  ⟨.duty, "Bed linens and towels", .yes, .no, "be laundered between use by different individuals", [], (.fact "be laundered between use by different individuals"), .review, 50654⟩,
  -- If continuously used by one individual, linens shall be cleaned at least weekly.
  ⟨.duty, "linens", (.fact "If continuously used by one individual"), .no, "be cleaned at least weekly", [], (.fact "be cleaned at least weekly"), .review, 50655⟩,
  -- Shared towels are prohibited. (B) Blankets shall be replaced when worn.
  ⟨.duty, "Shared towels are prohibited. (B) Blankets", (.fact "when worn"), .no, "be replaced", [], (.fact "be replaced"), .review, 50656⟩,
  -- Each blanket shall be laundered between use by different individuals.
  ⟨.duty, "Each blanket", .yes, .no, "be laundered between use by different individuals", [], (.fact "be laundered between use by different individuals"), .review, 50657⟩,
  -- If used continuously by one individual, each blanket shall be cleaned at least every three months, and more often if needed.
  ⟨.duty, "each blanket", (.both (.fact "If used continuously by one individual") (.fact "if needed")), .no, "be cleaned at least every three months, and more often", [], (.fact "be cleaned at least every three months, and more often"), .review, 50658⟩,
  -- (C) Pillow covers and mattress covers shall be cleaned when soiled and at least every three months.
  ⟨.duty, "Pillow covers and mattress covers", (.fact "when soiled and at least every three months"), .no, "be cleaned", [], (.fact "be cleaned"), .review, 50659⟩,
  -- (D) Mattresses shall be clean and in good condition.
  ⟨.duty, "Mattresses", .yes, .no, "be clean and in good condition", [], (.fact "be clean and in good condition"), .review, 50660⟩,
  -- Each mattress shall be cleaned or replaced when soiled or when not in good condition.
  ⟨.duty, "Each mattress", (.either (.fact "when soiled") (.fact "when not in good condition")), .no, "be cleaned or replaced", [], (.fact "be cleaned or replaced"), .review, 50661⟩
]
def art3667 : Article := ⟨3667,"105 CMR 410.230",art3667p0⟩

-- 105 CMR 410.235 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3668p0 : Array Rule := #[
  -- The owner shall ensure proper installation, in compliance with accepted standards, and shall maintain in operable condition free from leaks, obstructions or other defects, all facilities and equipment which the owner is required to provide, and all owner installed equipment:
  ⟨.duty, "The owner", .yes, .no, "ensure proper installation, in compliance with accepted standards, and shall maintain in operable condition free from leaks, obstructions or other defects, all facilities and equipment which the owner is required to provide, and all owner installed equipment", [], (.both (.fact "ensure proper installation, in compliance with accepted standards,") (.fact "maintain in operable condition free from leaks, obstructions or other defects, all facilities and equipment which the owner is required to provide, and all owner installed equipment")), .review, 50662⟩,
  -- (A) The facilities and equipment the owner is required to provide include, but are not limited to:
  ⟨.duty, "The facilities and equipment the owner", .yes, .no, "provide include, but are not limited to", [], (.fact "provide include, but are not limited to"), .review, 50663⟩,
  -- (1) Sinks; (2) Bathtubs and/or showers;
  ⟨.statement, "", .yes, .no, "(1) Sinks; (2) Bathtubs and/or showers;", [], (.fact "(1) Sinks; (2) Bathtubs and/or showers;"), .nonoperative, 50664⟩,
  -- (3) Toilets; (4) Waterheating facilities;
  ⟨.statement, "", .yes, .no, "(3) Toilets; (4) Waterheating facilities;", [], (.fact "(3) Toilets; (4) Waterheating facilities;"), .nonoperative, 50665⟩,
  -- (5) Gas pipes; (6) Heating system;
  ⟨.statement, "", .yes, .no, "(5) Gas pipes; (6) Heating system;", [], (.fact "(5) Gas pipes; (6) Heating system;"), .nonoperative, 50666⟩,
  -- (7) Water pipes; (8) Conventional cooktop and oven, as required by 105 CMR 410.100 except and to the extent the occupant is required to provide these items under a written rental agreement;
  ⟨.duty, "Water pipes; (8) Conventional cooktop and oven, as required by 105 CMR 410.100", .yes, (.fact "except and to the extent the occupant"), "provide these items under a written rental agreement", [], (.fact "provide these items under a written rental agreement"), .review, 50667⟩,
  -- (9) Catch basins, drains, vents and other similar supplied fixtures;
  ⟨.statement, "", .yes, .no, "(9) Catch basins, drains, vents and other similar supplied fixtures;", [], (.fact "(9) Catch basins, drains, vents and other similar supplied fixtures;"), .nonoperative, 50668⟩,
  -- (10) Connections to water, sewer and gas lines;
  ⟨.statement, "", .yes, .no, "(10) Connections to water, sewer and gas lines;", [], (.fact "(10) Connections to water, sewer and gas lines;"), .nonoperative, 50669⟩,
  -- (11) Subsurface sewage disposal system, if any;
  ⟨.statement, "", .yes, .no, "(11) Subsurface sewage disposal system, if any;", [], (.fact "(11) Subsurface sewage disposal system, if any;"), .nonoperative, 50670⟩,
  -- (12) Electrical light fixtures, switches, outlets and wiring;
  ⟨.statement, "", .yes, .no, "(12) Electrical light fixtures, switches, outlets and wiring;", [], (.fact "(12) Electrical light fixtures, switches, outlets and wiring;"), .nonoperative, 50671⟩,
  -- (13) Smoke detectors and carbon monoxide alarms as required by780 CMR: Massachusetts State Building Code and 527 CMR 1.00: Massachusetts Comprehensive Fire Safety Code;
  ⟨.statement, "", .yes, .no, "(13) Smoke detectors and carbon monoxide alarms as required by780 CMR: Massachusetts State Building Code and 527 CMR 1.00: Massachusetts Comprehensive Fire Safety Code;", [], (.fact "(13) Smoke detectors and carbon monoxide alarms as required by780 CMR: Massachusetts State Building Code and 527 CMR 1.00: Massachusetts Comprehensive Fire Safety Code;"), .nonoperative, 50672⟩,
  -- (14) All heating and ventilating equipment;
  ⟨.statement, "", .yes, .no, "(14) All heating and ventilating equipment;", [], (.fact "(14) All heating and ventilating equipment;"), .nonoperative, 50673⟩,
  -- and (15) Refrigerator with freezer, as required by 105 CMR 410.100, except and to the extent the occupant is required to provide these items under a written rental agreement.
  ⟨.duty, "and (15) Refrigerator with freezer, as required by 105 CMR 410.100", .yes, (.fact "except and to the extent the occupant"), "provide these items under a written rental agreement", [], (.fact "provide these items under a written rental agreement"), .review, 50674⟩,
  -- (B) All owner-installed optional equipment including, but not limited to:
  ⟨.statement, "", .yes, .no, "(B) All owner-installed optional equipment including, but not limited to:", [], (.fact "(B) All owner-installed optional equipment including, but not limited to:"), .nonoperative, 50675⟩,
  -- (1) Dishwashers; (2) Clothes washing machines and dryers;
  ⟨.statement, "", .yes, .no, "(1) Dishwashers; (2) Clothes washing machines and dryers;", [], (.fact "(1) Dishwashers; (2) Clothes washing machines and dryers;"), .nonoperative, 50676⟩,
  -- (3) Garbage grinders; (4) Sub-metering devices designed to measure the usage of water;
  ⟨.purpose, "Garbage grinders; (4) Sub-metering devices", .yes, .no, "measure the usage of water", [], (.fact "measure the usage of water"), .review, 50677⟩,
  -- (5) Air conditioners; (6) Microwave ovens;
  ⟨.statement, "", .yes, .no, "(5) Air conditioners; (6) Microwave ovens;", [], (.fact "(5) Air conditioners; (6) Microwave ovens;"), .nonoperative, 50678⟩,
  -- and (7) Range ventilation hoods. (C) Following any maintenance or repair, the owner shall ensure that:
  ⟨.duty, "and (7) Range ventilation hoods. (C) Following any maintenance or repair, the owner", .yes, .no, "ensure that", [], (.fact "ensure that"), .review, 50679⟩,
  -- (1) All debris has been properly disposed;
  ⟨.statement, "", .yes, .no, "(1) All debris has been properly disposed;", [], (.fact "(1) All debris has been properly disposed;"), .nonoperative, 50680⟩,
  -- (2) The area is clean; and (3) All surfaces exposed to moisture have been dried.
  ⟨.statement, "", .yes, .no, "(2) The area is clean; and (3) All surfaces exposed to moisture have been dried.", [], (.fact "(2) The area is clean; and (3) All surfaces exposed to moisture have been dried."), .nonoperative, 50681⟩
]
def art3668 : Article := ⟨3668,"105 CMR 410.235",art3668p0⟩

-- 105 CMR 410.240 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3669p0 : Array Rule := #[
  -- (A) The occupant shall ensure proper installation in compliance with accepted standards and shall maintain free from leaks, obstructions and other defects, all occupant owned and installed equipment including, but not limited to:
  ⟨.duty, "The occupant", .yes, .no, "ensure proper installation in compliance with accepted standards and shall maintain free from leaks, obstructions and other defects, all occupant owned and installed equipment including, but not limited to", [], (.both (.fact "ensure proper installation in compliance with accepted standards") (.fact "maintain free from leaks, obstructions and other defects, all occupant owned and installed equipment including, but not limited to")), .review, 50682⟩,
  -- (1) Dishwashers; (2) Clothes washing machines and dryers;
  ⟨.statement, "", .yes, .no, "(1) Dishwashers; (2) Clothes washing machines and dryers;", [], (.fact "(1) Dishwashers; (2) Clothes washing machines and dryers;"), .nonoperative, 50683⟩,
  -- (3) Garbage grinders; (4) Air conditioners;
  ⟨.statement, "", .yes, .no, "(3) Garbage grinders; (4) Air conditioners;", [], (.fact "(3) Garbage grinders; (4) Air conditioners;"), .nonoperative, 50684⟩,
  -- (5) Microwave ovens; (6) Range ventilation hoods;
  ⟨.statement, "", .yes, .no, "(5) Microwave ovens; (6) Range ventilation hoods;", [], (.fact "(5) Microwave ovens; (6) Range ventilation hoods;"), .nonoperative, 50685⟩,
  -- (7) Electrical light fixtures; (8) Conventional cooktop and oven, if required to provide under written rental agreement;
  ⟨.statement, "", .yes, .no, "(7) Electrical light fixtures; (8) Conventional cooktop and oven, if required to provide under written rental agreement;", [], (.fact "(7) Electrical light fixtures; (8) Conventional cooktop and oven, if required to provide under written rental agreement;"), .nonoperative, 50686⟩,
  -- and (9) Refrigerator with freezer, if required to provide under written rental agreement.
  ⟨.statement, "", .yes, .no, "and (9) Refrigerator with freezer, if required to provide under written rental agreement.", [], (.fact "and (9) Refrigerator with freezer, if required to provide under written rental agreement."), .nonoperative, 50687⟩,
  -- (B) Every occupant of a dwelling or rooming unit shall keep all facilities and appliances for which they have exclusive access in a sanitary condition and exercise reasonable care in their proper use and operation.
  ⟨.duty, "Every occupant of a dwelling or rooming unit", .yes, .no, "keep all facilities and appliances for which they have exclusive access in a sanitary condition and exercise reasonable care in their proper use and operation", [], (.fact "keep all facilities and appliances for which they have exclusive access in a sanitary condition and exercise reasonable care in their proper use and operation"), .review, 50688⟩,
  -- Facilities and appliances include, but are not limited to:
  ⟨.inclusion, "Facilities and appliances", .yes, .no, "but are not limited to", [], (.fact "but are not limited to"), .review, 50689⟩,
  -- (1) Sinks; (2) Bathtubs and/or showers;
  ⟨.statement, "", .yes, .no, "(1) Sinks; (2) Bathtubs and/or showers;", [], (.fact "(1) Sinks; (2) Bathtubs and/or showers;"), .nonoperative, 50690⟩,
  -- (3) Toilets; (4) Conventional cooktop and oven;
  ⟨.statement, "", .yes, .no, "(3) Toilets; (4) Conventional cooktop and oven;", [], (.fact "(3) Toilets; (4) Conventional cooktop and oven;"), .nonoperative, 50691⟩,
  -- (5) Smoke detectors and carbon monoxide alarms;
  ⟨.statement, "", .yes, .no, "(5) Smoke detectors and carbon monoxide alarms;", [], (.fact "(5) Smoke detectors and carbon monoxide alarms;"), .nonoperative, 50692⟩,
  -- (6) Refrigerator with freezer; (7) Dishwashers;
  ⟨.statement, "", .yes, .no, "(6) Refrigerator with freezer; (7) Dishwashers;", [], (.fact "(6) Refrigerator with freezer; (7) Dishwashers;"), .nonoperative, 50693⟩,
  -- (8) Microwave Ovens; (9) Range ventilation hoods;
  ⟨.statement, "", .yes, .no, "(8) Microwave Ovens; (9) Range ventilation hoods;", [], (.fact "(8) Microwave Ovens; (9) Range ventilation hoods;"), .nonoperative, 50694⟩,
  -- (10) Garbage grinders; and (11) Air conditioners.
  ⟨.statement, "", .yes, .no, "(10) Garbage grinders; and (11) Air conditioners.", [], (.fact "(10) Garbage grinders; and (11) Air conditioners."), .nonoperative, 50695⟩
]
def art3669 : Article := ⟨3669,"105 CMR 410.240",art3669p0⟩

-- 105 CMR 410.250 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3670p0 : Array Rule := #[
  -- Everyowner shall maintain all asbestos-containing material in good repair, and free from any defects including, but not limited to, holes, cracks, tears, or any looseness which may allow the release of asbestos dust, or any powdered, crumbled, or pulverized asbestos-containing material.
  ⟨.duty, "Everyowner", .yes, .no, "maintain all asbestos-containing material in good repair, and free from any defects including, but not limited to, holes, cracks, tears, or any looseness which may allow the release of asbestos dust, or any powdered, crumbled, or pulverized asbestos-containing material", [], (.fact "maintain all asbestos-containing material in good repair, and free from any defects including, but not limited to, holes, cracks, tears, or any looseness which may allow the release of asbestos dust, or any powdered, crumbled, or pulverized asbestos-containing material"), .review, 50696⟩,
  -- Every owner shall correct any violation of 105 CMR 410.250 in compliance with accepted standards as defined in 105 CMR 410.010.
  ⟨.duty, "Every owner", .yes, .no, "correct any violation of 105 CMR 410.250 in compliance with accepted standards as defined in 105 CMR 410.010", [], (.fact "correct any violation of 105 CMR 410.250 in compliance with accepted standards as defined in 105 CMR 410.010"), .review, 50697⟩
]
def art3670 : Article := ⟨3670,"105 CMR 410.250",art3670p0⟩

-- 105 CMR 410.260 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3671p0 : Array Rule := #[
  -- (A) Every dwelling unit, and rooming unit shall have as many means of exit as will allow for the safe passage of all people in accordance with 780 CMR: Massachusetts State Building Code.
  ⟨.duty, "Every dwelling unit, and rooming unit", .yes, .no, "have as many means of exit as will allow for the safe passage of all people in accordance with 780 CMR: Massachusetts State Building Code", [], (.fact "have as many means of exit as will allow for the safe passage of all people in accordance with 780 CMR: Massachusetts State Building Code"), .review, 50698⟩,
  -- (B) No person shall cause obstruction of any means of egress or passageway.
  ⟨.ban, "person", .yes, .no, "cause obstruction of any means of egress or passageway", [], (.fact "cause obstruction of any means of egress or passageway"), .review, 50699⟩,
  -- (C) In a single unit residence, the occupant shall maintain free from obstruction all means of egress.
  ⟨.duty, "In a single unit residence, the occupant", .yes, .no, "maintain free from obstruction all means of egress", [], (.fact "maintain free from obstruction all means of egress"), .review, 50700⟩,
  -- (D) In a multi-unit residence: (1) The owner shall maintain free from obstruction every means of egress in common areas used or intended for use by occupants of more than one dwelling unit, except as provided for in 105 CMR 410.570(C)(2);
  ⟨.duty, "In a multi-unit residence: (1) The owner", .yes, (.fact "except as provided for in 105 CMR 410.570(C)(2)"), "maintain free from obstruction every means of egress in common areas used or intended for use by occupants of more than one dwelling unit", [], (.fact "maintain free from obstruction every means of egress in common areas used or intended for use by occupants of more than one dwelling unit"), .review, 50701⟩,
  -- (2) The owner shall ensure every means of egress is maintained at all times in a safe, operable condition.
  ⟨.duty, "The owner", .yes, .no, "ensure every means of egress is maintained at all times in a safe, operable condition", [], (.fact "ensure every means of egress is maintained at all times in a safe, operable condition"), .review, 50702⟩,
  -- For all exterior stairways, fire escapes, egress balconies and bridges, the owner shall ensure:
  ⟨.duty, "For all exterior stairways, fire escapes, egress balconies and bridges, the owner", .yes, .no, "ensure", [], (.fact "ensure"), .review, 50703⟩,
  -- (a) They are maintained free of snow and ice;
  ⟨.statement, "", .yes, .no, "(a) They are maintained free of snow and ice;", [], (.fact "(a) They are maintained free of snow and ice;"), .nonoperative, 50704⟩,
  -- (b) All corrodible structural parts thereof are painted or otherwise protected against rust and corrosion;
  ⟨.statement, "", .yes, .no, "(b) All corrodible structural parts thereof are painted or otherwise protected against rust and corrosion;", [], (.fact "(b) All corrodible structural parts thereof are painted or otherwise protected against rust and corrosion;"), .nonoperative, 50705⟩,
  -- (c) All wood structural members are treated to prevent rotting and decay;
  ⟨.statement, "", .yes, .no, "(c) All wood structural members are treated to prevent rotting and decay;", [], (.fact "(c) All wood structural members are treated to prevent rotting and decay;"), .nonoperative, 50706⟩,
  -- and (d) All joints where these structural elements tie directly into the building's structural system are sealed to prevent water from damaging or corroding the structural elements.
  ⟨.statement, "", .yes, .no, "and (d) All joints where these structural elements tie directly into the building's structural system are sealed to prevent water from damaging or corroding the structural elements.", [], (.fact "and (d) All joints where these structural elements tie directly into the building's structural system are sealed to prevent water from damaging or corroding the structural elements."), .nonoperative, 50707⟩,
  -- (3) The occupant shall maintain free from obstruction all means of egress within their dwelling unit or rooming unit.
  ⟨.duty, "The occupant", .yes, .no, "maintain free from obstruction all means of egress within their dwelling unit or rooming unit", [], (.fact "maintain free from obstruction all means of egress within their dwelling unit or rooming unit"), .review, 50708⟩,
  -- (4) The occupant is responsible for maintaining free of snow and ice, the means of egress under their exclusive use and control, provided there is a written rental agreement that clearly identifies the occupant's responsibility.
  ⟨.definition, "The occupant is responsible for maintaining free of snow and ice, the", .yes, .no, "of egress under their exclusive use and control, provided there is a written rental agreement that clearly identifies the occupant's responsibility", [], (.fact "of egress under their exclusive use and control, provided there is a written rental agreement that clearly identifies the occupant's responsibility"), .review, 50709⟩
]
def art3671 : Article := ⟨3671,"105 CMR 410.260",art3671p0⟩

-- 105 CMR 410.270 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3672p0 : Array Rule := #[
  -- (A) The owner shall provide, install and maintain locks in the following manner and shall comply with the requirements of 780 CMR: Massachusetts State Building Code and 521 CMR: Architectural Access Board Regulations, and M.G.L. c. 143 § 3R so that:
  ⟨.duty, "The owner", .yes, .no, "provide, install and maintain locks in the following manner and shall comply with the requirements of 780 CMR: Massachusetts State Building Code and 521 CMR: Architectural Access Board Regulations, and M.G.L. c. 143 § 3R so that", [], (.both (.fact "provide, install and maintain locks in the following manner") (.fact "comply with the requirements of 780 CMR: Massachusetts State Building Code and 521 CMR: Architectural Access Board Regulations, and M.G.L. c. 143 § 3R so that")), .review, 50710⟩,
  -- (1) Every residence shall be capable of being secured against unlawful entry.
  ⟨.duty, "Every residence", .yes, .no, "be capable of being secured against unlawful entry", [], (.fact "be capable of being secured against unlawful entry"), .review, 50711⟩,
  -- (2) Every entry door of a dwelling unit shall be capable of being secured against unlawful entry.
  ⟨.duty, "Every entry door of a dwelling unit", .yes, .no, "be capable of being secured against unlawful entry", [], (.fact "be capable of being secured against unlawful entry"), .review, 50712⟩,
  -- (3) The main entry door of a residence containing more than three dwelling units shall be so designed or equipped so as to close and lock automatically with a lock, including a lock with an electrically-operated striker mechanism, a self-closing door, and associated equipment.
  ⟨.duty, "The main entry door of a residence containing more than three dwelling units", .yes, .no, "be so designed or equipped so as to close and lock automatically with a lock, including a lock with an electrically-operated striker mechanism, a self-closing door, and associated equipment", [], (.fact "be so designed or equipped so as to close and lock automatically with a lock, including a lock with an electrically-operated striker mechanism, a self-closing door, and associated equipment"), .review, 50713⟩,
  -- If two doors enclose an entryway between the common areas of the residence and the exterior of the residence, only one door must meet this requirement.
  ⟨.duty, "only one door", (.fact "If two doors enclose an entryway between the common areas of the residence and the exterior of the residence"), .no, "meet this requirement", [], (.fact "meet this requirement"), .review, 50714⟩,
  -- This requirement shall not apply to:
  ⟨.exceptionRule, "This requirement", .yes, .no, "to", [], (.fact "to"), .review, 50715⟩,
  -- (a) Lodging houses, as defined in M.G.L. c. 140, § 22;
  ⟨.definition, "Lodging houses", .yes, .no, "M.G.L. c. 140, § 22", [], (.fact "M.G.L. c. 140, § 22"), .review, 50716⟩,
  -- (b) Dormitories of charitable, educational or philanthropic institutions;
  ⟨.statement, "", .yes, .no, "(b) Dormitories of charitable, educational or philanthropic institutions;", [], (.fact "(b) Dormitories of charitable, educational or philanthropic institutions;"), .nonoperative, 50717⟩,
  -- (c) Housing Authorities, as defined in M.G.L. c. 121B;
  ⟨.definition, "Housing Authorities", .yes, .no, "M.G.L. c. 121B", [], (.fact "M.G.L. c. 121B"), .review, 50718⟩,
  -- or (d) Homeless shelters. (4) Every exterior door of the residence, except the main entry door listed in 105 CMR 410.270(A)(3), shall be equipped with an operating lock.
  ⟨.duty, "or (d) Homeless shelters. (4) Every exterior door of the residence", .yes, (.fact "except the main entry door listed in 105 CMR 410.270(A)(3)"), "be equipped with an operating lock", [], (.fact "be equipped with an operating lock"), .review, 50719⟩,
  -- (5) All egress doors shall be capable of being opened from the side in which egress is to be made without use of any key, keypad, or other specialized knowledge in order to avoid entrapment in the building.
  ⟨.duty, "All egress doors", .yes, .no, "be capable of being opened from the side in which egress is to be made without use of any key, keypad, or other specialized knowledge in order to avoid entrapment in the building", [], (.fact "be capable of being opened from the side in which egress is to be made without use of any key, keypad, or other specialized knowledge in order to avoid entrapment in the building"), .review, 50720⟩,
  -- (6) Every openable exterior window shall be capable of being secured.
  ⟨.duty, "Every openable exterior window", .yes, .no, "be capable of being secured", [], (.fact "be capable of being secured"), .review, 50721⟩,
  -- (B) The owner of a residence, except in a homeless shelter, shall provide a key to the occupant for:
  ⟨.duty, "The owner of a residence", .yes, (.fact "except in a homeless shelter"), "provide a key to the occupant for", [], (.fact "provide a key to the occupant for"), .review, 50722⟩,
  -- (1) The main entry door to the residence;
  ⟨.statement, "", .yes, .no, "(1) The main entry door to the residence;", [], (.fact "(1) The main entry door to the residence;"), .nonoperative, 50723⟩,
  -- (2) The occupant's dwelling unit or rooming unit;
  ⟨.statement, "", .yes, .no, "(2) The occupant's dwelling unit or rooming unit;", [], (.fact "(2) The occupant's dwelling unit or rooming unit;"), .nonoperative, 50724⟩,
  -- and (3) Areas common to their unit.
  ⟨.statement, "", .yes, .no, "and (3) Areas common to their unit.", [], (.fact "and (3) Areas common to their unit."), .nonoperative, 50725⟩
]
def art3672 : Article := ⟨3672,"105 CMR 410.270",art3672p0⟩

-- 105 CMR 410.300 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3673p0 : Array Rule := #[
  -- The owner of a residence shall provide the following for electrical supply and illumination:
  ⟨.duty, "The owner of a residence", .yes, .no, "provide the following for electrical supply and illumination", [], (.fact "provide the following for electrical supply and illumination"), .review, 50726⟩,
  -- (A) Habitable rooms other than a kitchen:
  ⟨.statement, "", .yes, .no, "(A) Habitable rooms other than a kitchen:", [], (.fact "(A) Habitable rooms other than a kitchen:"), .nonoperative, 50727⟩,
  -- (1) Two separate wall-type receptacle outlets in accessible locations, on different walls, and at least ten feet apart where practical;
  ⟨.statement, "", .yes, .no, "(1) Two separate wall-type receptacle outlets in accessible locations, on different walls, and at least ten feet apart where practical;", [⟨"at least ten feet",.ge,10,1,"feet"⟩], (.fact "(1) Two separate wall-type receptacle outlets in accessible locations, on different walls, and at least ten feet apart where practical;"), .nonoperative, 50728⟩,
  -- or (2) One outlet and one electric light fixture.
  ⟨.statement, "", .yes, .no, "or (2) One outlet and one electric light fixture.", [], (.fact "or (2) One outlet and one electric light fixture."), .nonoperative, 50729⟩,
  -- (B) Kitchen: (1) One electric light fixture;
  ⟨.statement, "", .yes, .no, "(B) Kitchen: (1) One electric light fixture;", [], (.fact "(B) Kitchen: (1) One electric light fixture;"), .nonoperative, 50730⟩,
  -- and (2) Two wall-type receptacle outlets, installed in accessible locations in addition to the refrigerator with freezer and conventional cooktop and oven outlets.
  ⟨.statement, "", .yes, .no, "and (2) Two wall-type receptacle outlets, installed in accessible locations in addition to the refrigerator with freezer and conventional cooktop and oven outlets.", [], (.fact "and (2) Two wall-type receptacle outlets, installed in accessible locations in addition to the refrigerator with freezer and conventional cooktop and oven outlets."), .nonoperative, 50731⟩,
  -- (C) Room containing a toilet, bathtub, or shower: One electric light fixture.
  ⟨.statement, "", .yes, .no, "(C) Room containing a toilet, bathtub, or shower: One electric light fixture.", [], (.fact "(C) Room containing a toilet, bathtub, or shower: One electric light fixture."), .nonoperative, 50732⟩,
  -- (D) Spaces other than habitable rooms, kitchens, or rooms containing a toilet, bathtub, or shower:
  ⟨.statement, "", .yes, .no, "(D) Spaces other than habitable rooms, kitchens, or rooms containing a toilet, bathtub, or shower:", [], (.fact "(D) Spaces other than habitable rooms, kitchens, or rooms containing a toilet, bathtub, or shower:"), .nonoperative, 50733⟩,
  -- (1) Electric light switches or sensors, and light fixtures in good working order if light from an adjacent area does not provide sufficient illumination for the safe and reasonable use of the following spaces:
  ⟨.statement, "", .yes, .no, "(1) Electric light switches or sensors, and light fixtures in good working order if light from an adjacent area does not provide sufficient illumination for the safe and reasonable use of the following spaces:", [], (.fact "(1) Electric light switches or sensors, and light fixtures in good working order if light from an adjacent area does not provide sufficient illumination for the safe and reasonable use of the following spaces:"), .nonoperative, 50734⟩,
  -- (a) Laundry; (b) Pantry; (c) Foyer;
  ⟨.statement, "", .yes, .no, "(a) Laundry; (b) Pantry; (c) Foyer;", [], (.fact "(a) Laundry; (b) Pantry; (c) Foyer;"), .nonoperative, 50735⟩,
  -- (d) Hallway; (e) Stairway; (f) Closet;
  ⟨.statement, "", .yes, .no, "(d) Hallway; (e) Stairway; (f) Closet;", [], (.fact "(d) Hallway; (e) Stairway; (f) Closet;"), .nonoperative, 50736⟩,
  -- (g) Storage place; and (h) Cellar;
  ⟨.statement, "", .yes, .no, "(g) Storage place; and (h) Cellar;", [], (.fact "(g) Storage place; and (h) Cellar;"), .nonoperative, 50737⟩,
  -- (2) Electric light switches or sensors, and light fixtures in good working order shall be installed in the following spaces:
  ⟨.duty, "Electric light switches or sensors, and light fixtures in good working order", .yes, .no, "be installed in the following spaces", [], (.fact "be installed in the following spaces"), .review, 50738⟩,
  -- (a) Porch; (b) Deck; (c) Passageway;
  ⟨.statement, "", .yes, .no, "(a) Porch; (b) Deck; (c) Passageway;", [], (.fact "(a) Porch; (b) Deck; (c) Passageway;"), .nonoperative, 50739⟩,
  -- (d) Exterior stairway; and (e) Fire escape.
  ⟨.statement, "", .yes, .no, "(d) Exterior stairway; and (e) Fire escape.", [], (.fact "(d) Exterior stairway; and (e) Fire escape."), .nonoperative, 50740⟩,
  -- (3) In residences containing more than one dwelling unit or rooming unit, light fixtures in good working order that are motion-sensor operated, on timers, or always on to ensure sufficient illumination for the safe and reasonable use of every shared:
  ⟨.statement, "", .yes, .no, "(3) In residences containing more than one dwelling unit or rooming unit, light fixtures in good working order that are motion-sensor operated, on timers, or always on to ensure sufficient illumination for the safe and reasonable use of every shared:", [], (.fact "(3) In residences containing more than one dwelling unit or rooming unit, light fixtures in good working order that are motion-sensor operated, on timers, or always on to ensure sufficient illumination for the safe and reasonable use of every shared:"), .nonoperative, 50741⟩,
  -- (a) Foyer; (b) Hallway; (c) Stairway;
  ⟨.statement, "", .yes, .no, "(a) Foyer; (b) Hallway; (c) Stairway;", [], (.fact "(a) Foyer; (b) Hallway; (c) Stairway;"), .nonoperative, 50742⟩,
  -- (d) Porch; (e) Deck; (f) Passageway;
  ⟨.statement, "", .yes, .no, "(d) Porch; (e) Deck; (f) Passageway;", [], (.fact "(d) Porch; (e) Deck; (f) Passageway;"), .nonoperative, 50743⟩,
  -- (g) Exterior stairway; and (h) Fire escape.
  ⟨.statement, "", .yes, .no, "(g) Exterior stairway; and (h) Fire escape.", [], (.fact "(g) Exterior stairway; and (h) Fire escape."), .nonoperative, 50744⟩,
  -- (E) Lightbulbs in all required light fixtures in common areas.
  ⟨.statement, "", .yes, .no, "(E) Lightbulbs in all required light fixtures in common areas.", [], (.fact "(E) Lightbulbs in all required light fixtures in common areas."), .nonoperative, 50745⟩,
  -- (F) Payment of Electrical Service in Residences Containing Two or Three Dwelling Units.
  ⟨.statement, "", .yes, .no, "(F) Payment of Electrical Service in Residences Containing Two or Three Dwelling Units.", [], (.fact "(F) Payment of Electrical Service in Residences Containing Two or Three Dwelling Units."), .nonoperative, 50746⟩,
  -- Light fixtures used to illuminate a common hallway, passageway, foyer and/or stairway may be wired to the electric service serving an adjacent dwelling unit, provided that if the occupant of such dwelling unit is responsible for paying for the electric service to such dwelling unit:
  ⟨.permission, "Light fixtures used to illuminate a common hallway, passageway, foyer and/or stairway", (.fact "provided that if the occupant of such dwelling unit is responsible for paying for the electric service to such dwelling unit"), .no, "be wired to the electric service serving an adjacent dwelling unit", [], (.fact "be wired to the electric service serving an adjacent dwelling unit"), .review, 50747⟩,
  -- (1) A written rental agreement shall state the occupant is responsible for paying for light in the common hallway, passageway, foyer, and/or stairway;
  ⟨.duty, "A written rental agreement", .yes, .no, "state the occupant is responsible for paying for light in the common hallway, passageway, foyer, and/or stairway", [], (.fact "state the occupant is responsible for paying for light in the common hallway, passageway, foyer, and/or stairway"), .review, 50748⟩,
  -- and (2) Any requirement for an occupant to pay for lights in common areas shall begin only upon commencement of a new tenancy.
  ⟨.duty, "and (2) Any requirement for an occupant to pay for lights in common areas", (.fact "upon commencement of a new tenancy"), .no, "begin only", [], (.fact "begin only"), .review, 50749⟩
]
def art3673 : Article := ⟨3673,"105 CMR 410.300",art3673p0⟩

-- 105 CMR 410.310 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3674p0 : Array Rule := #[
  -- The owner of every residence of ten or more units shall provide and maintain in good working order the auxiliaryemergencylighting systems and exit signs required byM.G.L. c. 143, § 21D.
  ⟨.duty, "The owner of every residence of ten or more units", .yes, .no, "provide and maintain in good working order the auxiliaryemergencylighting systems and exit signs required byM.G.L. c. 143, § 21D", [], (.fact "provide and maintain in good working order the auxiliaryemergencylighting systems and exit signs required byM.G.L. c. 143, § 21D"), .review, 50750⟩
]
def art3674 : Article := ⟨3674,"105 CMR 410.310",art3674p0⟩

-- 105 CMR 410.320 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3675p0 : Array Rule := #[
  -- (A) Temporary Wiring. (1) No temporary wiring shall be used or made available for use by any owner or occupant.
  ⟨.duty, "Temporary Wiring. (1) No temporary wiring", .yes, .no, "be used or made available for use by any owner or occupant", [], (.fact "be used or made available for use by any owner or occupant"), .review, 50751⟩,
  -- (2) No owner or occupant shall place wiring under a rug or other floor covering.
  ⟨.ban, "owner or occupant", .yes, .no, "place wiring under a rug or other floor covering", [], (.fact "place wiring under a rug or other floor covering"), .review, 50752⟩,
  -- (3) No wiring shall extend through a doorway or other opening in a structural element.
  ⟨.ban, "wiring", .yes, .no, "extend through a doorway or other opening in a structural element", [], (.fact "extend through a doorway or other opening in a structural element"), .review, 50753⟩,
  -- (4) Extension cords which connect portable electric appliances or fixtures to outlets and which have an appropriate size rating for the electrical load shall not be considered temporary wiring.
  ⟨.construction, "Extension cords", (.fact "which connect portable electric appliances or fixtures to outlets and which have an appropriate size rating for the electrical load"), .no, "be considered temporary wiring", [], (.fact "be considered temporary wiring"), .review, 50754⟩,
  -- (B) Amperage. The electrical service supplying each residence shall be of sufficient amperage to meet the reasonable needs of the occupants.
  ⟨.duty, "Amperage. The electrical service supplying each residence", .yes, .no, "be of sufficient amperage to meet the reasonable needs of the occupants", [], (.fact "be of sufficient amperage to meet the reasonable needs of the occupants"), .review, 50755⟩,
  -- (C) Exemption for Residences More than 600 Feet from Electrical Service.
  ⟨.statement, "", .yes, .no, "(C) Exemption for Residences More than 600 Feet from Electrical Service.", [⟨"More than 600 Feet",.gt,600,1,"feet"⟩], (.fact "(C) Exemption for Residences More than 600 Feet from Electrical Service."), .nonoperative, 50756⟩,
  -- The provisions of 105 CMR 410.300, 105 CMR 410.310, and 105 CMR 410.320 regarding the furnishing of electrical facilities shall apply only if a source of electricity is available from power lines within 600 feet of the residence.
  ⟨.construction, "The provisions of 105 CMR 410.300, 105 CMR 410.310, and 105 CMR 410.320 regarding the furnishing of electrical facilities", (.fact "only if a source of electricity is available from power lines within 600 feet of the residence"), .no, "apply", [], (.fact "apply"), .review, 50757⟩
]
def art3675 : Article := ⟨3675,"105 CMR 410.320",art3675p0⟩

-- 105 CMR 410.330 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3676p0 : Array Rule := #[
  -- (A) The owner shall provide, install, and maintain in operable condition smoke detectors and carbon monoxide alarms in every residence that is required to be equipped with smoke detectors and carbon monoxide alarms in accordance with M.G.L. c. 148, §§ 26 C-F½ and 780 CMR: Massachusetts State Building Code, 527 CMR 1.00: Massachusetts Comprehensive Fire Safety Code, and 248 CMR 10.00: Uniform State Plumbing Code and in compliance with accepted standards.
  ⟨.duty, "The owner", .yes, .no, "provide, install, and maintain in operable condition smoke detectors and carbon monoxide alarms in every residence that is required to be equipped with smoke detectors and carbon monoxide alarms in accordance with M.G.L. c. 148, §§ 26 C-F½ and 780 CMR: Massachusetts State Building Code, 527 CMR 1.00: Massachusetts Comprehensive Fire Safety Code, and 248 CMR 10.00: Uniform State Plumbing Code and in compliance with accepted standards", [], (.fact "provide, install, and maintain in operable condition smoke detectors and carbon monoxide alarms in every residence that is required to be equipped with smoke detectors and carbon monoxide alarms in accordance with M.G.L. c. 148, §§ 26 C-F½ and 780 CMR: Massachusetts State Building Code, 527 CMR 1.00: Massachusetts Comprehensive Fire Safety Code, and 248 CMR 10.00: Uniform State Plumbing Code and in compliance with accepted standards"), .review, 50758⟩,
  -- (B) The board of health shall immediately notify the chief of the local fire department of any violation of 105 CMR 410.330 which is observed during an inspection of any residence.
  ⟨.duty, "The board of health", .yes, .no, "immediately notify the chief of the local fire department of any violation of 105 CMR 410.330 which is observed during an inspection of any residence", [], (.fact "immediately notify the chief of the local fire department of any violation of 105 CMR 410.330 which is observed during an inspection of any residence"), .review, 50759⟩,
  -- (C) If any residence is found by the local fire department to be adequately equipped with smoke detectors and carbon monoxide alarms, the board of health shall not be authorized by 105 CMR 410.330 to impose any additional or differing smoke detector or carbon monoxide alarm requirement beyond that which has been found sufficient by the local fire department.
  ⟨.ban, "the board of health", (.fact "If any residence is found by the local fire department to be adequately equipped with smoke detectors and carbon monoxide alarms"), .no, "be authorized by 105 CMR 410.330 to impose any additional or differing smoke detector or carbon monoxide alarm requirement beyond that which has been found sufficient by the local fire department", [], (.fact "be authorized by 105 CMR 410.330 to impose any additional or differing smoke detector or carbon monoxide alarm requirement beyond that which has been found sufficient by the local fire department"), .review, 50760⟩
]
def art3676 : Article := ⟨3676,"105 CMR 410.330",art3676p0⟩

-- 105 CMR 410.400 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3677p0 : Array Rule := #[
  -- (A) Every owner of a residence who does not reside therein shall post signage, which contains the owner's name, street address and telephone number, and, if applicable:
  ⟨.duty, "Every owner of a residence", (.both (.fact "if applicable") (.fact "who does not reside therein")), .no, "post signage, which contains the owner's name, street address and telephone number, and", [], (.fact "post signage, which contains the owner's name, street address and telephone number, and"), .review, 50761⟩,
  -- (1) The name, street address and telephone number of the president of the corporation;
  ⟨.statement, "", .yes, .no, "(1) The name, street address and telephone number of the president of the corporation;", [], (.fact "(1) The name, street address and telephone number of the president of the corporation;"), .nonoperative, 50762⟩,
  -- (2) The name, street address and a telephone number of the managing trustee or partner if the owner is a realty trust or partnership;
  ⟨.statement, "", .yes, .no, "(2) The name, street address and a telephone number of the managing trustee or partner if the owner is a realty trust or partnership;", [], (.fact "(2) The name, street address and a telephone number of the managing trustee or partner if the owner is a realty trust or partnership;"), .nonoperative, 50763⟩,
  -- or (3) The name, street address and telephone number of a property manager who does not reside in the building.
  ⟨.statement, "", .yes, .no, "or (3) The name, street address and telephone number of a property manager who does not reside in the building.", [], (.fact "or (3) The name, street address and telephone number of a property manager who does not reside in the building."), .nonoperative, 50764⟩,
  -- (B) The telephone number of the owner or property manager shall be regularly monitored, but no less than once every 12 hours, unless the owner has provided occupants with an alternative contact person and phone number for periods of temporary absence.
  ⟨.duty, "The telephone number of the owner or property manager", .yes, (.fact "unless the owner has provided occupants with an alternative contact person and phone number for periods of temporary absence"), "be regularly monitored, but no less than once every 12 hours", [], (.fact "be regularly monitored, but no less than once every 12 hours"), .review, 50765⟩,
  -- (C) Every owner of a residence shall provide to each occupant or post in a location specified in 105 CMR 410.400(D) a copy of the Notice of Occupants' Legal Rights and Responsibilities issued by the Department;
  ⟨.duty, "Every owner of a residence", .yes, .no, "provide to each occupant or post in a location specified in 105 CMR 410.400(D) a copy of the Notice of Occupants' Legal Rights and Responsibilities issued by the Department", [], (.fact "provide to each occupant or post in a location specified in 105 CMR 410.400(D) a copy of the Notice of Occupants' Legal Rights and Responsibilities issued by the Department"), .review, 50766⟩,
  -- (D) Postings required by 105 CMR 410.400 shall be on durable material not less than 20 square inches in size and placed at the residence adjacent to the mailboxes or within the interior of the residence in a location visible to the occupants.
  ⟨.duty, "Postings required by 105 CMR 410.400", .yes, .no, "be on durable material not less than 20 square inches in size and placed at the residence adjacent to the mailboxes or within the interior of the residence in a location visible to the occupants", [], (.fact "be on durable material not less than 20 square inches in size and placed at the residence adjacent to the mailboxes or within the interior of the residence in a location visible to the occupants"), .review, 50767⟩
]
def art3677 : Article := ⟨3677,"105 CMR 410.400",art3677p0⟩

-- 105 CMR 410.410 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3678p0 : Array Rule := #[
  -- The owner shall affix to everybuilding covered by 105 CMR 410.000, a number representing the address of such building.
  ⟨.duty, "The owner", .yes, .no, "affix to everybuilding covered by 105 CMR 410.000, a number representing the address of such building", [], (.fact "affix to everybuilding covered by 105 CMR 410.000, a number representing the address of such building"), .review, 50768⟩,
  -- The number shall be of a nature and size and shall be situated on the building so that, to the extent practicable, it is visible from the nearest street providing vehicular access to such building (see M.G.L. c. 148, § 59).
  ⟨.duty, "The number", .yes, .no, "be of a nature and size and shall be situated on the building so that, to the extent practicable, it is visible from the nearest street providing vehicular access to such building (see M.G.L. c. 148, § 59)", [], (.both (.fact "be of a nature and size") (.fact "be situated on the building so that, to the extent practicable, it is visible from the nearest street providing vehicular access to such building (see M.G.L. c. 148, § 59)")), .review, 50769⟩
]
def art3678 : Article := ⟨3678,"105 CMR 410.410",art3678p0⟩

-- 105 CMR 410.420 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3679p0 : Array Rule := #[
  -- (A) No room or area in a residence may be used for habitation if it is subject to excess moisture.
  ⟨.ban, "room or area in a residence", (.fact "if it is subject to excess moisture"), .no, "be used for habitation", [], (.fact "be used for habitation"), .review, 50770⟩,
  -- (B) No room shall be considered habitable if more than ¾ of its total floor area has a floor-to-ceiling height of less than seven feet.
  ⟨.construction, "room", (.fact "if more than ¾ of its total floor area has a floor-to-ceiling height of less than seven feet"), .no, "be considered habitable", [⟨"less than seven feet",.lt,7,1,"feet"⟩], (.fact "be considered habitable"), .review, 50771⟩,
  -- (C) No area of a room where the ceiling height is less than five feet shall be considered habitable space required by 105 CMR 410.420(D).
  ⟨.construction, "area of a room", (.fact "where the ceiling height is less than five feet"), .no, "be considered habitable space required by 105 CMR 410.420(D)", [⟨"less than five feet",.lt,5,1,"feet"⟩], (.fact "be considered habitable space required by 105 CMR 410.420(D)"), .review, 50772⟩,
  -- (D) Minimum Square Footage. (1) Every dwelling unit shall contain at least 150 square feet of habitable floor space for its first occupant, and at least 100 square feet of habitable floor space for each additional occupant.
  ⟨.duty, "Minimum Square Footage. (1) Every dwelling unit", .yes, .no, "contain at least 150 square feet of habitable floor space for its first occupant, and at least 100 square feet of habitable floor space for each additional occupant", [], (.fact "contain at least 150 square feet of habitable floor space for its first occupant, and at least 100 square feet of habitable floor space for each additional occupant"), .review, 50773⟩,
  -- (2) A rooming unit shall contain a minimum of 100 square feet of habitable floor space when:
  ⟨.duty, "A rooming unit", (.fact "when"), .no, "contain a minimum of 100 square feet of habitable floor space", [], (.fact "contain a minimum of 100 square feet of habitable floor space"), .review, 50774⟩,
  -- (a) The unit contains one single room for living and sleeping only;
  ⟨.statement, "", .yes, .no, "(a) The unit contains one single room for living and sleeping only;", [], (.fact "(a) The unit contains one single room for living and sleeping only;"), .nonoperative, 50775⟩,
  -- and (b) Is occupied by no more than one person.
  ⟨.statement, "", .yes, .no, "and (b) Is occupied by no more than one person.", [⟨"no more than one person",.le,1,1,"person"⟩], (.fact "and (b) Is occupied by no more than one person."), .nonoperative, 50776⟩,
  -- (3) In every residence, each room used for sleeping purposes by one occupant shall contain at least 70 square feet of floor space.
  ⟨.duty, "In every residence, each room used for sleeping purposes by one occupant", .yes, .no, "contain at least 70 square feet of floor space", [], (.fact "contain at least 70 square feet of floor space"), .draft, 50777⟩,
  -- (4) In every residence, each room used for sleeping by more than one occupant shall contain at least 50 square feet of floor space for each occupant.
  ⟨.duty, "In every residence, each room used for sleeping by more than one occupant", .yes, .no, "contain at least 50 square feet of floor space for each occupant", [], (.fact "contain at least 50 square feet of floor space for each occupant"), .draft, 50778⟩,
  -- (5) Homeless shelters are exempt from 105 CMR 410.420(D)(1) through (4) but must provide an alternating sleeping configuration to allow for six feet of separation head to head between bed occupants, wherever feasible.
  ⟨.exceptionRule, "Homeless shelters", .yes, .no, "105 CMR 410.420(D)(1) through (4) but must provide an alternating sleeping configuration to allow for six feet of separation head to head between bed occupants, wherever feasible", [], (.fact "105 CMR 410.420(D)(1) through (4) but must provide an alternating sleeping configuration to allow for six feet of separation head to head between bed occupants, wherever feasible"), .review, 50779⟩
]
def art3679 : Article := ⟨3679,"105 CMR 410.420",art3679p0⟩

-- 105 CMR 410.430 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3680p0 : Array Rule := #[
  -- (A) The owner shall provide transparent or translucent glass which admits unobstructed light from the outdoors equal in area to a minimum 8% of the entire floor area in:
  ⟨.duty, "The owner", .yes, .no, "provide transparent or translucent glass which admits unobstructed light from the outdoors equal in area to a minimum 8% of the entire floor area in", [], (.fact "provide transparent or translucent glass which admits unobstructed light from the outdoors equal in area to a minimum 8% of the entire floor area in"), .review, 50780⟩,
  -- (1) Habitable rooms other than a kitchen.
  ⟨.statement, "", .yes, .no, "(1) Habitable rooms other than a kitchen.", [], (.fact "(1) Habitable rooms other than a kitchen."), .nonoperative, 50781⟩,
  -- (2) Kitchens which have a floor area greater than 70 square feet.
  ⟨.statement, "", .yes, .no, "(2) Kitchens which have a floor area greater than 70 square feet.", [], (.fact "(2) Kitchens which have a floor area greater than 70 square feet."), .nonoperative, 50782⟩,
  -- (B) If any light obstructing structure is located less than three feet from the outside of and extends to a level above the lower level of the transparent or translucent glass, that portion so obstructed shall not be included as contributing to the required minimum total glass area.
  ⟨.ban, "that portion so obstructed", (.fact "If any light obstructing structure is located less than three feet from the outside of and extends to a level above the lower level of the transparent or translucent glass"), .no, "be included as contributing to the required minimum total glass area", [⟨"less than three feet",.lt,3,1,"feet"⟩], (.fact "be included as contributing to the required minimum total glass area"), .review, 50783⟩
]
def art3680 : Article := ⟨3680,"105 CMR 410.430",art3680p0⟩

-- 105 CMR 410.440 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3681p0 : Array Rule := #[
  -- (A) No person may allow temporary housing to be occupied without the written permission of the board of health.
  ⟨.ban, "person", .yes, .no, "allow temporary housing to be occupied without the written permission of the board of health", [], (.fact "allow temporary housing to be occupied without the written permission of the board of health"), .review, 50784⟩,
  -- (B) All temporary housing shall be subject to the requirements of 105 CMR 410.000, except as the board of health may otherwise provide in its written permission.
  ⟨.status, "All temporary housing", (.fact "subject to the requirements of 105 CMR 410.000, except as the board of health may otherwise provide in its written permission"), .no, "shall be", [], (.fact "shall be"), .review, 50785⟩
]
def art3681 : Article := ⟨3681,"105 CMR 410.440",art3681p0⟩

-- 105 CMR 410.460 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3682p0 : Array Rule := #[
  -- All homeless shelters shall comply with 105 CMR 410.000 with the following exceptions:
  ⟨.duty, "All homeless shelters", .yes, .no, "comply with 105 CMR 410.000 with the following exceptions", [], (.fact "comply with 105 CMR 410.000 with the following exceptions"), .review, 50786⟩,
  -- (A) Homeless shelters are not required to provide a bathroom door capable of being closed to afford privacy as required by 105 CMR 410.110(A), provided entry into the room is designed to block the view from an adjacent room or common area.
  ⟨.statement, "", .yes, .no, "(A) Homeless shelters are not required to provide a bathroom door capable of being closed to afford privacy as required by 105 CMR 410.110(A), provided entry into the room is designed to block the view from an adjacent room or common area.", [], (.fact "(A) Homeless shelters are not required to provide a bathroom door capable of being closed to afford privacy as required by 105 CMR 410.110(A), provided entry into the room is designed to block the view from an adjacent room or common area."), .nonoperative, 50787⟩,
  -- (B) Homeless shelters are not required to comply with the toilet and bathroom ratios established in 105 CMR 410.110(E).
  ⟨.statement, "", .yes, .no, "(B) Homeless shelters are not required to comply with the toilet and bathroom ratios established in 105 CMR 410.110(E).", [], (.fact "(B) Homeless shelters are not required to comply with the toilet and bathroom ratios established in 105 CMR 410.110(E)."), .nonoperative, 50788⟩,
  -- (C) Homeless shelters are not required to have a lock with a striker mechanism or provide keys to all occupants, as required by105 CMR 410.270(A)(3) and (B).
  ⟨.statement, "", .yes, .no, "(C) Homeless shelters are not required to have a lock with a striker mechanism or provide keys to all occupants, as required by105 CMR 410.270(A)(3) and (B).", [], (.fact "(C) Homeless shelters are not required to have a lock with a striker mechanism or provide keys to all occupants, as required by105 CMR 410.270(A)(3) and (B)."), .nonoperative, 50789⟩,
  -- (D) Homeless shelters are exempt from the minimum square footage requirements established in 105 CMR 410.420(D), provided the space should be configured to provide at least six feet head-to-head separation between bed occupants, wherever feasible.
  ⟨.exceptionRule, "Homeless shelters", .yes, .no, "the minimum square footage requirements established in 105 CMR 410.420(D), provided the space should be configured to provide at least six feet head-to-head separation between bed occupants, wherever feasible", [⟨"at least six feet",.ge,6,1,"feet"⟩], (.fact "the minimum square footage requirements established in 105 CMR 410.420(D), provided the space should be configured to provide at least six feet head-to-head separation between bed occupants, wherever feasible"), .review, 50790⟩,
  -- (E) Homeless shelters are not required to comply with the installation of screens on doorways required by 105 CMR 410.540(C).
  ⟨.statement, "", .yes, .no, "(E) Homeless shelters are not required to comply with the installation of screens on doorways required by 105 CMR 410.540(C).", [], (.fact "(E) Homeless shelters are not required to comply with the installation of screens on doorways required by 105 CMR 410.540(C)."), .nonoperative, 50791⟩,
  -- (F) Homeless shelters are not required to comply with the inspection requirement in 105 CMR 410.550(F), provided they establish pest management policies that include periodic inspection for pest infestation.
  ⟨.inclusion, "Homeless shelters are not required to comply with the inspection requirement in 105 CMR 410.550(F), provided they establish pest management policies", (.fact "that"), .no, "periodic inspection for pest infestation", [], (.fact "periodic inspection for pest infestation"), .review, 50792⟩
]
def art3682 : Article := ⟨3682,"105 CMR 410.460",art3682p0⟩

-- 105 CMR 410.470 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3683p0 : Array Rule := #[
  -- All residences must be in compliance with the requirements of 105 CMR 460.000: Lead Poisoning Prevention and Control.
  ⟨.duty, "All residences", .yes, .no, "be in compliance with the requirements of 105 CMR 460.000: Lead Poisoning Prevention and Control", [], (.fact "be in compliance with the requirements of 105 CMR 460.000: Lead Poisoning Prevention and Control"), .review, 50793⟩
]
def art3683 : Article := ⟨3683,"105 CMR 410.470",art3683p0⟩

-- 105 CMR 410.500 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3684p0 : Array Rule := #[
  -- (A) Every owner of a residence shall maintain all buildings and structural elements in compliance with accepted standards so they are in good repair and in every way fit for the intended use, including:
  ⟨.duty, "Every owner of a residence", .yes, .no, "maintain all buildings and structural elements in compliance with accepted standards so they are in good repair and in every way fit for the intended use, including", [], (.fact "maintain all buildings and structural elements in compliance with accepted standards so they are in good repair and in every way fit for the intended use, including"), .review, 50794⟩,
  -- (1) Protected from wind, rain and snow, and are watertight, free from excess moisture or the appearance of mold, and pest resistant;
  ⟨.statement, "", .yes, .no, "(1) Protected from wind, rain and snow, and are watertight, free from excess moisture or the appearance of mold, and pest resistant;", [], (.fact "(1) Protected from wind, rain and snow, and are watertight, free from excess moisture or the appearance of mold, and pest resistant;"), .nonoperative, 50795⟩,
  -- and (2) Free from holes, cracks, loose plaster, or defects that render the area difficult to keep clean, create an injury risk, or provide an entry or harborage for pests.
  ⟨.statement, "", .yes, .no, "and (2) Free from holes, cracks, loose plaster, or defects that render the area difficult to keep clean, create an injury risk, or provide an entry or harborage for pests.", [], (.fact "and (2) Free from holes, cracks, loose plaster, or defects that render the area difficult to keep clean, create an injury risk, or provide an entry or harborage for pests."), .nonoperative, 50796⟩,
  -- (B) In the event of leaks and flooding, the owner shall ensure all surfaces have been dried within 48 hours from the time they are notified or the end of the event, whichever is sooner.
  ⟨.duty, "In the event of leaks and flooding, the owner", .yes, .no, "ensure all surfaces have been dried within 48 hours from the time they are notified or the end of the event, whichever is sooner", [⟨"within 48 hours",.le,48,1,"hour"⟩], (.fact "ensure all surfaces have been dried within 48 hours from the time they are notified or the end of the event, whichever is sooner"), .review, 50797⟩
]
def art3684 : Article := ⟨3684,"105 CMR 410.500",art3684p0⟩

-- 105 CMR 410.510 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3685p0 : Array Rule := #[
  -- Every occupant of a residence shall exercise reasonable care in the use of all building and structural elements of the residence.
  ⟨.duty, "Every occupant of a residence", .yes, .no, "exercise reasonable care in the use of all building and structural elements of the residence", [], (.fact "exercise reasonable care in the use of all building and structural elements of the residence"), .review, 50798⟩
]
def art3685 : Article := ⟨3685,"105 CMR 410.510",art3685p0⟩

-- 105 CMR 410.520 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3686p0 : Array Rule := #[
  -- (A) Every owner of a residence shall provide:
  ⟨.duty, "Every owner of a residence", .yes, .no, "provide", [], (.fact "provide"), .review, 50799⟩,
  -- (1) A safe handrail on at least one side of a stairway as required by 780 CMR: Massachusetts State Building Code.
  ⟨.statement, "", .yes, .no, "(1) A safe handrail on at least one side of a stairway as required by 780 CMR: Massachusetts State Building Code.", [], (.fact "(1) A safe handrail on at least one side of a stairway as required by 780 CMR: Massachusetts State Building Code."), .nonoperative, 50800⟩,
  -- (2) A wall or guard no less than 30 inches in height on the open side of all stairways replaced or constructed before August 28, 1997.
  ⟨.statement, "", .yes, .no, "(2) A wall or guard no less than 30 inches in height on the open side of all stairways replaced or constructed before August 28, 1997.", [⟨"no less than 30 inches",.ge,30,1,"inch"⟩], (.fact "(2) A wall or guard no less than 30 inches in height on the open side of all stairways replaced or constructed before August 28, 1997."), .nonoperative, 50801⟩,
  -- Any such guard replaced or constructed after August 28, 1997 shall be not less than 34 inches in height.
  ⟨.duty, "Any such guard replaced or constructed after August 28, 1997", .yes, .no, "be not less than 34 inches in height", [⟨"not less than 34 inches",.ge,34,1,"inch"⟩], (.fact "be not less than 34 inches in height"), .review, 50802⟩,
  -- (3) A wall or guard no less than 36 inches in height, enclosing every porch, balcony, mezzanine, landing, roof deck or similar place, which is 30 inches or more above the ground.
  ⟨.statement, "", .yes, .no, "(3) A wall or guard no less than 36 inches in height, enclosing every porch, balcony, mezzanine, landing, roof deck or similar place, which is 30 inches or more above the ground.", [⟨"no less than 36 inches",.ge,36,1,"inch"⟩], (.fact "(3) A wall or guard no less than 36 inches in height, enclosing every porch, balcony, mezzanine, landing, roof deck or similar place, which is 30 inches or more above the ground."), .nonoperative, 50803⟩,
  -- Any such wall or guardrail along open sided floor areas, mezzanines and landings in Use Group R-3, replaced or constructed after August 28, 1997, shall not be less than 42 inches in height.
  ⟨.ban, "Any such wall or guardrail along open sided floor areas, mezzanines and landings in Use Group R-3, replaced or constructed after August 28, 1997", .yes, .no, "be less than 42 inches in height", [⟨"less than 42 inches",.lt,42,1,"inch"⟩], (.fact "be less than 42 inches in height"), .review, 50804⟩,
  -- (B) All guards and balusters must be placed at intervals of no more than four inches, or six inches if constructed before August 28, 1997.
  ⟨.duty, "All guards and balusters", (.fact "if constructed before August 28, 1997"), .no, "be placed at intervals of no more than four inches, or six inches", [⟨"no more than four inches",.le,4,1,"inch"⟩], (.fact "be placed at intervals of no more than four inches, or six inches"), .review, 50805⟩,
  -- Ornamental patterns between the guardrail or handrail and floor or stair may not allow for a sphere four inches in diameter to pass through the opening or six inches in diameter if constructed before August 28, 1997.
  ⟨.ban, "Ornamental patterns between the guardrail or handrail and floor or stair", (.fact "if constructed before August 28, 1997"), .no, "allow for a sphere four inches in diameter to pass through the opening or six inches in diameter", [], (.fact "allow for a sphere four inches in diameter to pass through the opening or six inches in diameter"), .review, 50806⟩,
  -- (C) Balusters or ornamental work constructed or replaced after August 28, 1997 may not be constructed so as to create a horizontal climbing risk (a "ladder effect") notwithstanding any other regulatory provision to the contrary.
  ⟨.ban, "Balusters or ornamental work constructed or replaced after August 28, 1997", (.fact "notwithstanding any other regulatory provision to the contrary"), .no, "be constructed so as to create a horizontal climbing risk (a \"ladder effect\")", [], (.fact "be constructed so as to create a horizontal climbing risk (a \"ladder effect\")"), .review, 50807⟩
]
def art3686 : Article := ⟨3686,"105 CMR 410.520",art3686p0⟩

-- 105 CMR 410.530 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3687p0 : Array Rule := #[
  -- (A) An exterior openable window shall be considered weathertight only when:
  ⟨.construction, "An exterior openable window", (.fact "when"), .no, "be considered weathertight only", [], (.fact "be considered weathertight only"), .review, 50808⟩,
  -- (1) All panes of glass are in place, unbroken and properly sealed;
  ⟨.statement, "", .yes, .no, "(1) All panes of glass are in place, unbroken and properly sealed;", [], (.fact "(1) All panes of glass are in place, unbroken and properly sealed;"), .nonoperative, 50809⟩,
  -- (2) The window sash opens and closes fully without excessive effort;
  ⟨.statement, "", .yes, .no, "(2) The window sash opens and closes fully without excessive effort;", [], (.fact "(2) The window sash opens and closes fully without excessive effort;"), .nonoperative, 50810⟩,
  -- and (3) One of the following conditions is met:
  ⟨.statement, "", .yes, .no, "and (3) One of the following conditions is met:", [], (.fact "and (3) One of the following conditions is met:"), .nonoperative, 50811⟩,
  -- (a) The window sash is sufficiently well-fitted such that it minimizes the infiltration of air or moisture and the space between the window sash and the prime window frame is no larger than c inch at any point on the perimeter of the sash in the case of double hung windows and 1/16 inch in the case of casement windows;
  ⟨.statement, "", .yes, .no, "(a) The window sash is sufficiently well-fitted such that it minimizes the infiltration of air or moisture and the space between the window sash and the prime window frame is no larger than c inch at any point on the perimeter of the sash in the case of double hung windows and 1/16 inch in the case of casement windows;", [], (.fact "(a) The window sash is sufficiently well-fitted such that it minimizes the infiltration of air or moisture and the space between the window sash and the prime window frame is no larger than c inch at any point on the perimeter of the sash in the case of double hung windows and 1/16 inch in the case of casement windows;"), .nonoperative, 50812⟩,
  -- or (b) A storm window is affixed to the prime window frame in such a way as to minimize the infiltration of air or moisture.
  ⟨.statement, "", .yes, .no, "or (b) A storm window is affixed to the prime window frame in such a way as to minimize the infiltration of air or moisture.", [], (.fact "or (b) A storm window is affixed to the prime window frame in such a way as to minimize the infiltration of air or moisture."), .nonoperative, 50813⟩,
  -- (B) A door leading from a residence or dwelling unit to the exterior shall be considered to be weathertight only if:
  ⟨.construction, "A door leading from a residence or dwelling unit to the exterior", (.fact "only if"), .no, "be considered to be weathertight", [], (.fact "be considered to be weathertight"), .review, 50814⟩,
  -- (1) All panes of glass are in place, unbroken and properly sealed;
  ⟨.statement, "", .yes, .no, "(1) All panes of glass are in place, unbroken and properly sealed;", [], (.fact "(1) All panes of glass are in place, unbroken and properly sealed;"), .nonoperative, 50815⟩,
  -- (2) The door opens and closes fully without excessive effort;
  ⟨.statement, "", .yes, .no, "(2) The door opens and closes fully without excessive effort;", [], (.fact "(2) The door opens and closes fully without excessive effort;"), .nonoperative, 50816⟩,
  -- and (3) One of the following conditions is met:
  ⟨.statement, "", .yes, .no, "and (3) One of the following conditions is met:", [], (.fact "and (3) One of the following conditions is met:"), .nonoperative, 50817⟩,
  -- (a) The door is sufficiently well-fitted so that it minimizes the infiltration of air or moisture and the space between the door and the prime door frame is no larger than c inch at any point on the sides of the door;
  ⟨.statement, "", .yes, .no, "(a) The door is sufficiently well-fitted so that it minimizes the infiltration of air or moisture and the space between the door and the prime door frame is no larger than c inch at any point on the sides of the door;", [], (.fact "(a) The door is sufficiently well-fitted so that it minimizes the infiltration of air or moisture and the space between the door and the prime door frame is no larger than c inch at any point on the sides of the door;"), .nonoperative, 50818⟩,
  -- or (b) storm door is affixed to the prime door frame in such a way as to minimize the infiltration of air or moisture.
  ⟨.statement, "", .yes, .no, "or (b) storm door is affixed to the prime door frame in such a way as to minimize the infiltration of air or moisture.", [], (.fact "or (b) storm door is affixed to the prime door frame in such a way as to minimize the infiltration of air or moisture."), .nonoperative, 50819⟩,
  -- (C) Building and structural elements shall be considered weather-tight when all cracks and spaces not part of heating, ventilating, or air conditioning systems are sealed to prevent infiltration of exterior air or moisture.
  ⟨.construction, "Building and structural elements", (.fact "when all cracks and spaces not part of heating, ventilating, or air conditioning systems are sealed to prevent infiltration of exterior air or moisture"), .no, "be considered weather-tight", [], (.fact "be considered weather-tight"), .review, 50820⟩
]
def art3687 : Article := ⟨3687,"105 CMR 410.530",art3687p0⟩

-- 105 CMR 410.540 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3688p0 : Array Rule := #[
  -- (A) The owner shall provide and install screens for exterior openable windows so that:
  ⟨.duty, "The owner", .yes, .no, "provide and install screens for exterior openable windows so that", [], (.fact "provide and install screens for exterior openable windows so that"), .review, 50821⟩,
  -- (1) They are in place during the period from April 1st through October 31st in each year;
  ⟨.statement, "", .yes, .no, "(1) They are in place during the period from April 1st through October 31st in each year;", [], (.fact "(1) They are in place during the period from April 1st through October 31st in each year;"), .nonoperative, 50822⟩,
  -- (2) They are no less than 16 mesh per square inch;
  ⟨.statement, "", .yes, .no, "(2) They are no less than 16 mesh per square inch;", [], (.fact "(2) They are no less than 16 mesh per square inch;"), .nonoperative, 50823⟩,
  -- (3) They cover that part of the window designed to be opened, except in double hung windows where half screens shall meet this requirement;
  ⟨.duty, "They cover", (.fact "that part of the window designed to be opened"), (.fact "except in double hung windows where half screens"), "meet this requirement", [], (.fact "meet this requirement"), .review, 50824⟩,
  -- and (4) They are tight fitting and prevent the entrance of pests.
  ⟨.statement, "", .yes, .no, "and (4) They are tight fitting and prevent the entrance of pests.", [], (.fact "and (4) They are tight fitting and prevent the entrance of pests."), .nonoperative, 50825⟩,
  -- (B) Expandable, temporary screens shall not satisfy the requirements of 105 CMR 410.540(A).
  ⟨.ban, "Expandable, temporary screens", .yes, .no, "satisfy the requirements of 105 CMR 410.540(A)", [], (.fact "satisfy the requirements of 105 CMR 410.540(A)"), .review, 50826⟩,
  -- (C) The owner shall provide and install screen doors for all doorways opening directly to the outside from any dwelling unit or rooming unit where the screen doors will be permitted to slide to the side or open in an outward direction so that:
  ⟨.duty, "The owner", (.fact "where the screen doors will be permitted to slide to the side or open in an outward direction so that"), .no, "provide and install screen doors for all doorways opening directly to the outside from any dwelling unit or rooming unit", [], (.fact "provide and install screen doors for all doorways opening directly to the outside from any dwelling unit or rooming unit"), .review, 50827⟩,
  -- (1) They are in place during the period from April 1st through October 31st in each year;
  ⟨.statement, "", .yes, .no, "(1) They are in place during the period from April 1st through October 31st in each year;", [], (.fact "(1) They are in place during the period from April 1st through October 31st in each year;"), .nonoperative, 50828⟩,
  -- (2) They are 16 mesh per square inch;
  ⟨.statement, "", .yes, .no, "(2) They are 16 mesh per square inch;", [], (.fact "(2) They are 16 mesh per square inch;"), .nonoperative, 50829⟩,
  -- (3) They are equipped with a self-closing device except where the screen is designed to open to the side;
  ⟨.purpose, "They are equipped with a self-closing device", .yes, (.fact "except where the screen is"), "open to the side", [], (.fact "open to the side"), .review, 50830⟩,
  -- and (4) They are tight fitting and prevent the entrance of pests.
  ⟨.statement, "", .yes, .no, "and (4) They are tight fitting and prevent the entrance of pests.", [], (.fact "and (4) They are tight fitting and prevent the entrance of pests."), .nonoperative, 50831⟩,
  -- (D) 105 CMR 410.540(C) shall not apply to homeless shelters.
  ⟨.exceptionRule, "105 CMR 410.540(C)", .yes, .no, "to homeless shelters", [], (.fact "to homeless shelters"), .review, 50832⟩
]
def art3688 : Article := ⟨3688,"105 CMR 410.540",art3688p0⟩

-- 105 CMR 410.550 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3689p0 : Array Rule := #[
  -- Owners and occupants are responsible for the control and elimination of pests as follows:
  ⟨.statement, "", .yes, .no, "Owners and occupants are responsible for the control and elimination of pests as follows:", [], (.fact "Owners and occupants are responsible for the control and elimination of pests as follows:"), .nonoperative, 50833⟩,
  -- (A) Residences containing one dwelling unit:
  ⟨.statement, "", .yes, .no, "(A) Residences containing one dwelling unit:", [], (.fact "(A) Residences containing one dwelling unit:"), .nonoperative, 50834⟩,
  -- (1) The occupant shall maintain the unit free from all pest infestation and shall be responsible for pest elimination.
  ⟨.duty, "The occupant", .yes, .no, "maintain the unit free from all pest infestation and shall be responsible for pest elimination", [], (.both (.fact "maintain the unit free from all pest infestation") (.fact "be responsible for pest elimination")), .review, 50835⟩,
  -- (2) The owner shall be responsible for pest elimination if they have not maintained structural or other building elements necessary to keep pests from entering.
  ⟨.duty, "The owner", (.fact "if they have not maintained structural or other building elements necessary to keep pests from entering"), .no, "be responsible for pest elimination", [], (.fact "be responsible for pest elimination"), .review, 50836⟩,
  -- (B) The owner of a residence containing two or more dwelling units, including a homeless shelter or a rooming house, shall maintain it and its premises free from infestation and shall be responsible for pest elimination.
  ⟨.duty, "The owner of a residence containing two or more dwelling units, including a homeless shelter or a rooming house", .yes, .no, "maintain it and its premises free from infestation and shall be responsible for pest elimination", [], (.both (.fact "maintain it and its premises free from infestation") (.fact "be responsible for pest elimination")), .review, 50837⟩,
  -- (C) Extermination shall be accomplished by:
  ⟨.duty, "Extermination", .yes, .no, "be accomplished by", [], (.fact "be accomplished by"), .review, 50838⟩,
  -- (1) Eliminating the harborage places of insects and rodents;
  ⟨.statement, "", .yes, .no, "(1) Eliminating the harborage places of insects and rodents;", [], (.fact "(1) Eliminating the harborage places of insects and rodents;"), .nonoperative, 50839⟩,
  -- (2) Removing or making inaccessible materials that may serve as food or breeding ground for pests;
  ⟨.permission, "Removing or making inaccessible materials", (.fact "that"), .no, "serve as food or breeding ground for pests", [], (.fact "serve as food or breeding ground for pests"), .review, 50840⟩,
  -- (3) Poisoning, spraying, fumigating, trapping pests;
  ⟨.statement, "", .yes, .no, "(3) Poisoning, spraying, fumigating, trapping pests;", [], (.fact "(3) Poisoning, spraying, fumigating, trapping pests;"), .nonoperative, 50841⟩,
  -- or (4) Any other recognized and legal pest elimination method.
  ⟨.statement, "", .yes, .no, "or (4) Any other recognized and legal pest elimination method.", [], (.fact "or (4) Any other recognized and legal pest elimination method."), .nonoperative, 50842⟩,
  -- (D) All use of pesticides within the interior of a residence shall be in accordance with applicable laws and regulations pursuant to the Massachusetts Department of Agricultural Resources Pesticide Program, including those appearing at 333 CMR 13.00: Standards for Application.
  ⟨.duty, "All use of pesticides within the interior of a residence", .yes, .no, "be in accordance with applicable laws and regulations pursuant to the Massachusetts Department of Agricultural Resources Pesticide Program, including those appearing at 333 CMR 13.00: Standards for Application", [], (.fact "be in accordance with applicable laws and regulations pursuant to the Massachusetts Department of Agricultural Resources Pesticide Program, including those appearing at 333 CMR 13.00: Standards for Application"), .review, 50843⟩,
  -- (1) Pesticide applicators or their employers must give at least 48 hours pre-notification to occupants of all residential units prior to any commercial application of pesticides for the control of indoor household or structural indoor pests.
  ⟨.duty, "Pesticide applicators or their employers", .yes, .no, "give at least 48 hours pre-notification to occupants of all residential units prior to any commercial application of pesticides for the control of indoor household or structural indoor pests", [⟨"at least 48 hours",.ge,48,1,"hour"⟩], (.fact "give at least 48 hours pre-notification to occupants of all residential units prior to any commercial application of pesticides for the control of indoor household or structural indoor pests"), .review, 50844⟩,
  -- (2) Pre-notification shall be made in writing and contain the following information:
  ⟨.duty, "Pre-notification", .yes, .no, "be made in writing and contain the following information", [], (.fact "be made in writing and contain the following information"), .review, 50845⟩,
  -- (a) Name and phone number of the company making the application;
  ⟨.statement, "", .yes, .no, "(a) Name and phone number of the company making the application;", [], (.fact "(a) Name and phone number of the company making the application;"), .nonoperative, 50846⟩,
  -- (b) Proposed date of application;
  ⟨.statement, "", .yes, .no, "(b) Proposed date of application;", [], (.fact "(b) Proposed date of application;"), .nonoperative, 50847⟩,
  -- (c) Locations to be treated; and (d) Names, EPA Registration Numbers, and active ingredients for the pesticide products that may be used.
  ⟨.permission, "Locations to be treated; and (d) Names, EPA Registration Numbers, and active ingredients for the pesticide products", (.fact "that"), .no, "be used", [], (.fact "be used"), .review, 50848⟩,
  -- (3) Owners and occupants shall: (a) Provide access to common areas, dwelling units, and rooming units, upon receipt of notice required by 105 CMR 410.550(D)(1) and (2);
  ⟨.duty, "Owners and occupants", (.fact "upon receipt of notice required by 105 CMR 410.550(D)(1) and (2)"), .no, "(a) Provide access to common areas, dwelling units, and rooming units", [], (.fact "(a) Provide access to common areas, dwelling units, and rooming units"), .review, 50849⟩,
  -- and (b) Adhere to all instructions provided by the pesticide applicator in preparing the common areas and units prior to the application of pesticides.
  ⟨.statement, "", .yes, .no, "and (b) Adhere to all instructions provided by the pesticide applicator in preparing the common areas and units prior to the application of pesticides.", [], (.fact "and (b) Adhere to all instructions provided by the pesticide applicator in preparing the common areas and units prior to the application of pesticides."), .nonoperative, 50850⟩,
  -- (E) The occupant of a residence shall maintain their dwelling unit or rooming unit in a sanitary manner so as to prevent the attraction of pests.
  ⟨.duty, "The occupant of a residence", .yes, .no, "maintain their dwelling unit or rooming unit in a sanitary manner so as to prevent the attraction of pests", [], (.fact "maintain their dwelling unit or rooming unit in a sanitary manner so as to prevent the attraction of pests"), .review, 50851⟩,
  -- (F) The owner of a residence, except for a homeless shelter, shall conduct an inspection of each unit prior to a new occupancy to identify the presence of pests.
  ⟨.duty, "The owner of a residence", .yes, (.fact "except for a homeless shelter"), "conduct an inspection of each unit prior to a new occupancy to identify the presence of pests", [], (.fact "conduct an inspection of each unit prior to a new occupancy to identify the presence of pests"), .review, 50852⟩,
  -- Homeless shelters shall establish pest management policies that include periodic inspection for pest infestation as outlined in 105 CMR 410.550(G).
  ⟨.duty, "Homeless shelters", .yes, .no, "establish pest management policies that include periodic inspection for pest infestation as outlined in 105 CMR 410.550(G)", [], (.fact "establish pest management policies that include periodic inspection for pest infestation as outlined in 105 CMR 410.550(G)"), .review, 50853⟩,
  -- (G) Owners shall make the documented inspection results and actions taken available upon request by the board of health.
  ⟨.duty, "Owners", (.fact "upon request by the board of health"), .no, "make the documented inspection results and actions taken available", [], (.fact "make the documented inspection results and actions taken available"), .review, 50854⟩,
  -- Documentation shall include: (1) Monitoring the presence of pests;
  ⟨.inclusion, "Documentation", .yes, .no, "(1) Monitoring the presence of pests", [], (.fact "(1) Monitoring the presence of pests"), .review, 50855⟩,
  -- (2) Eliminating entry points for pests;
  ⟨.statement, "", .yes, .no, "(2) Eliminating entry points for pests;", [], (.fact "(2) Eliminating entry points for pests;"), .nonoperative, 50856⟩
]
def art3689p1 : Array Rule := #[
  -- (3) Documenting results of the inspection;
  ⟨.statement, "", .yes, .no, "(3) Documenting results of the inspection;", [], (.fact "(3) Documenting results of the inspection;"), .nonoperative, 50857⟩,
  -- and (4) Documenting actions taken as a result of the inspection to include:
  ⟨.inclusion, "and (4) Documenting actions taken as a result of the inspection to", .yes, .no, "and (4) Documenting actions taken as a result of the inspection to include:", [], (.fact "and (4) Documenting actions taken as a result of the inspection to include:"), .review, 50858⟩,
  -- (a) Repairs made; (b) Location of pesticides applied and by whom;
  ⟨.statement, "", .yes, .no, "(a) Repairs made; (b) Location of pesticides applied and by whom;", [], (.fact "(a) Repairs made; (b) Location of pesticides applied and by whom;"), .nonoperative, 50859⟩,
  -- and (c) Date and results of a follow-up inspection.
  ⟨.statement, "", .yes, .no, "and (c) Date and results of a follow-up inspection.", [], (.fact "and (c) Date and results of a follow-up inspection."), .nonoperative, 50860⟩
]
def art3689 : Article := ⟨3689,"105 CMR 410.550",(art3689p0 ++ art3689p1)⟩

-- 105 CMR 410.560 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3690p0 : Array Rule := #[
  -- (A) Except as provided in 105 CMR 410.560(C) and 105 CMR 410.560(E)(4), the owner of any residence that contains two or more dwelling units, the owner of any rooming house, homeless shelter, manufactured housing community, and the occupant of any residence containing one dwelling unit shall be responsible for and pay for the final collection and ultimate disposal of refuse.
  ⟨.duty, "the owner of any residence", (.fact "that contains two or more dwelling units, the owner of any rooming house, homeless shelter, manufactured housing community, and the occupant of any residence containing one dwelling unit"), (.fact "Except as provided in 105 CMR 410.560(C) and 105 CMR 410.560(E)(4)"), "be responsible for and pay for the final collection and ultimate disposal of refuse", [], (.fact "be responsible for and pay for the final collection and ultimate disposal of refuse"), .review, 50861⟩,
  -- (B) Occupants of any residence shall follow the requirements established by their community for separation of recyclables, yard waste, food waste, and/or bulk item materials from refuse.
  ⟨.duty, "Occupants of any residence", .yes, .no, "follow the requirements established by their community for separation of recyclables, yard waste, food waste, and/or bulk item materials from refuse", [], (.fact "follow the requirements established by their community for separation of recyclables, yard waste, food waste, and/or bulk item materials from refuse"), .review, 50862⟩,
  -- (C) Occupants and owners shall be responsible for the disposal of their bulk items in accordance with requirements established by their municipality.
  ⟨.duty, "Occupants and owners", .yes, .no, "be responsible for the disposal of their bulk items in accordance with requirements established by their municipality", [], (.fact "be responsible for the disposal of their bulk items in accordance with requirements established by their municipality"), .review, 50863⟩,
  -- (D) Storage. (1) Garbage or mixed garbage and rubbish shall be stored in watertight receptacles with tight-fitting covers.
  ⟨.duty, "Storage. (1) Garbage or mixed garbage and rubbish", .yes, .no, "be stored in watertight receptacles with tight-fitting covers", [], (.fact "be stored in watertight receptacles with tight-fitting covers"), .review, 50864⟩,
  -- Receptacles and covers shall be durable, pest-resistant and deter access by wildlife.
  ⟨.duty, "Receptacles and covers", .yes, .no, "be durable, pest-resistant and deter access by wildlife", [], (.fact "be durable, pest-resistant and deter access by wildlife"), .review, 50865⟩,
  -- (2) Plastic bags or biodegradable liners shall be used as a liner to store garbage or mixed rubbish and garbage in the required receptacles.
  ⟨.duty, "Plastic bags or biodegradable liners", .yes, .no, "be used as a liner to store garbage or mixed rubbish and garbage in the required receptacles", [], (.fact "be used as a liner to store garbage or mixed rubbish and garbage in the required receptacles"), .review, 50866⟩,
  -- (3) If a dumpster or cart-based automated or semi-automated system is used for storage and collection of garbage or mixed rubbish and garbage, no liner shall be required.
  ⟨.ban, "liner", (.fact "If a dumpster or cart-based automated or semi-automated system is used for storage and collection of garbage or mixed rubbish and garbage"), .no, "be required", [], (.fact "be required"), .review, 50867⟩,
  -- (4) Recyclables and garbage or mixed garbage and rubbish shall be stored in a manner that does not obstruct an egress, cause disease or health risk to humans or pets, or cause damage to property or the environment and is in accordance with the municipality's requirements.
  ⟨.duty, "Recyclables and garbage or mixed garbage and rubbish", .yes, .no, "be stored in a manner that does not obstruct an egress, cause disease or health risk to humans or pets, or cause damage to property or the environment and is in accordance with the municipality's requirements", [], (.fact "be stored in a manner that does not obstruct an egress, cause disease or health risk to humans or pets, or cause damage to property or the environment and is in accordance with the municipality's requirements"), .review, 50868⟩,
  -- (E) Collection. (1) The owner of any residence shall provide a sufficient number of receptacles required by 105 CMR 410.560(D)(1) for the storage of refuse and recyclables before final collection or ultimate disposal.
  ⟨.duty, "Collection. (1) The owner of any residence", .yes, .no, "provide a sufficient number of receptacles required by 105 CMR 410.560(D)(1) for the storage of refuse and recyclables before final collection or ultimate disposal", [], (.fact "provide a sufficient number of receptacles required by 105 CMR 410.560(D)(1) for the storage of refuse and recyclables before final collection or ultimate disposal"), .review, 50869⟩,
  -- (2) An owner who provides a dumpster or other suitable container, shall locate them on the property so as to be convenient to the occupant, so that no objectionable odors enter any residence, and in accordance with 527 CMR 1.00: Massachusetts Comprehensive Fire Safety Code.
  ⟨.duty, "An owner", (.fact "who provides a dumpster or other suitable container"), .no, "locate them on the property so as to be convenient to the occupant, so that no objectionable odors enter any residence, and in accordance with 527 CMR 1.00: Massachusetts Comprehensive Fire Safety Code", [], (.fact "locate them on the property so as to be convenient to the occupant, so that no objectionable odors enter any residence, and in accordance with 527 CMR 1.00: Massachusetts Comprehensive Fire Safety Code"), .review, 50870⟩,
  -- Dumpsters shall be covered, protected from leakage, and placed on an impervious material.
  ⟨.duty, "Dumpsters", .yes, .no, "be covered, protected from leakage, and placed on an impervious material", [], (.fact "be covered, protected from leakage, and placed on an impervious material"), .review, 50871⟩,
  -- (3) The occupants of each residence shall be responsible for the proper placement of their refuse in the receptacles provided by the owner, in any dumpster or suitable container if provided by the owner, or according to the municipality's requirements.
  ⟨.duty, "The occupants of each residence", (.fact "if provided by the owner, or according to the municipality's requirements"), .no, "be responsible for the proper placement of their refuse in the receptacles provided by the owner, in any dumpster or suitable container", [], (.fact "be responsible for the proper placement of their refuse in the receptacles provided by the owner, in any dumpster or suitable container"), .review, 50872⟩,
  -- (4) In municipalities with a Pay as You Throw Program in which a fee per bag of waste to be collected is charged, the occupant shall follow all municipal requirements and shall be responsible for all fees.
  ⟨.duty, "In municipalities with a Pay as You Throw Program in", (.fact "which a fee per bag of waste to be collected is charged, the occupant"), .no, "follow all municipal requirements and shall be responsible for all fees", [], (.both (.fact "follow all municipal requirements") (.fact "be responsible for all fees")), .review, 50873⟩,
  -- (5) Refuse shall be put out for collection in accordance with local municipal requirements, but no earlier than the day before collection.
  ⟨.duty, "Refuse", .yes, .no, "be put out for collection in accordance with local municipal requirements, but no earlier than the day before collection", [], (.fact "be put out for collection in accordance with local municipal requirements, but no earlier than the day before collection"), .review, 50874⟩,
  -- Garbage put out the day before collection must be placed in containers meeting the requirements of 105 CMR 410.560(D)(1).
  ⟨.duty, "Garbage put out the day before collection", .yes, .no, "be placed in containers meeting the requirements of 105 CMR 410.560(D)(1)", [], (.fact "be placed in containers meeting the requirements of 105 CMR 410.560(D)(1)"), .review, 50875⟩,
  -- (6) Plastic bags may be put out the day of collection, except in those places where such practice is prohibited by local rule or ordinance or in those cases where the board of health determines that such practice constitutes a health problem.
  ⟨.permission, "Plastic bags", .yes, (.fact "except in those places where such practice is prohibited by local rule or ordinance or in those cases where the board of health determines that such practice constitutes a health problem"), "be put out the day of collection", [], (.fact "be put out the day of collection"), .review, 50876⟩,
  -- (F) Disposal may be by means of: (1) The regular municipal collection system;
  ⟨.permission, "Disposal", .yes, .no, "be by means of: (1) The regular municipal collection system", [], (.fact "be by means of: (1) The regular municipal collection system"), .review, 50877⟩,
  -- (2) Any other collection system approved by the board of health;
  ⟨.statement, "", .yes, .no, "(2) Any other collection system approved by the board of health;", [], (.fact "(2) Any other collection system approved by the board of health;"), .nonoperative, 50878⟩,
  -- (3) When otherwise lawful, a garbage grinder which grinds garbage into the kitchen sink drain finely enough to ensure its free passage, and which is otherwise maintained in a sanitary condition;
  ⟨.statement, "", .yes, .no, "(3) When otherwise lawful, a garbage grinder which grinds garbage into the kitchen sink drain finely enough to ensure its free passage, and which is otherwise maintained in a sanitary condition;", [], (.fact "(3) When otherwise lawful, a garbage grinder which grinds garbage into the kitchen sink drain finely enough to ensure its free passage, and which is otherwise maintained in a sanitary condition;"), .nonoperative, 50879⟩,
  -- (4) When otherwise lawful, by backyard composting of compostable material, provided that the composting operation does not attract pests and does not create a nuisance, and provided further that in the case of composting by an occupant, the occupant obtains the prior written permission of the owner;
  ⟨.exclusion, "by backyard composting of compostable material", (.both (.fact "When otherwise lawful") (.fact "provided that the composting operation does not attract pests and")), .no, "a nuisance, and provided further that in the case of composting by an occupant, the occupant obtains the prior written permission of the owner", [], (.fact "a nuisance, and provided further that in the case of composting by an occupant, the occupant obtains the prior written permission of the owner"), .review, 50880⟩,
  -- or (5) Any other method of disposal which does not endanger any person and which is approved in writing by the board of health.
  ⟨.statement, "", .yes, .no, "or (5) Any other method of disposal which does not endanger any person and which is approved in writing by the board of health.", [], (.fact "or (5) Any other method of disposal which does not endanger any person and which is approved in writing by the board of health."), .nonoperative, 50881⟩
]
def art3690 : Article := ⟨3690,"105 CMR 410.560",art3690p0⟩

-- 105 CMR 410.570 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3691p0 : Array Rule := #[
  -- (A) Land. The owner of any parcel of land, vacant or otherwise, shall be responsible for maintaining such parcel of land in a clean, safe, and sanitary condition and free from:
  ⟨.duty, "Land. The owner of any parcel of land, vacant or otherwise", .yes, .no, "be responsible for maintaining such parcel of land in a clean, safe, and sanitary condition and free from", [], (.fact "be responsible for maintaining such parcel of land in a clean, safe, and sanitary condition and free from"), .review, 50882⟩,
  -- (1) Refuse; (2) Pests; (3) Potential injury hazards;
  ⟨.statement, "", .yes, .no, "(1) Refuse; (2) Pests; (3) Potential injury hazards;", [], (.fact "(1) Refuse; (2) Pests; (3) Potential injury hazards;"), .nonoperative, 50883⟩,
  -- (4) Conditions contributing to the accumulation of standing water;
  ⟨.statement, "", .yes, .no, "(4) Conditions contributing to the accumulation of standing water;", [], (.fact "(4) Conditions contributing to the accumulation of standing water;"), .nonoperative, 50884⟩,
  -- or (5) Any other condition which affects the health, safety, or well-being of the occupants of any residence or of the general public.
  ⟨.statement, "", .yes, .no, "or (5) Any other condition which affects the health, safety, or well-being of the occupants of any residence or of the general public.", [], (.fact "or (5) Any other condition which affects the health, safety, or well-being of the occupants of any residence or of the general public."), .nonoperative, 50885⟩,
  -- (B) Residences. The occupants of any residence shall be responsible for maintaining, in a sanitary condition and free of refuse or other filth or causes of sickness, that part of the residence which they exclusively occupy or control.
  ⟨.duty, "Residences. The occupants of any residence", .yes, .no, "be responsible for maintaining, in a sanitary condition and free of refuse or other filth or causes of sickness, that part of the residence which they exclusively occupy or control", [], (.fact "be responsible for maintaining, in a sanitary condition and free of refuse or other filth or causes of sickness, that part of the residence which they exclusively occupy or control"), .review, 50886⟩,
  -- (C) Common Areas. (1) In any residence, the owner shall be responsible for maintaining in a clean, sanitary, and safe condition free of refuse or other filth or causes of sickness, that part of the residence which is used in common by all the occupants of a residence and which is not occupied or controlled by one occupant exclusively.
  ⟨.duty, "Common Areas. (1) In any residence, the owner", .yes, .no, "be responsible for maintaining in a clean, sanitary, and safe condition free of refuse or other filth or causes of sickness, that part of the residence which is used in common by all the occupants of a residence and which is not occupied or controlled by one occupant exclusively", [], (.fact "be responsible for maintaining in a clean, sanitary, and safe condition free of refuse or other filth or causes of sickness, that part of the residence which is used in common by all the occupants of a residence and which is not occupied or controlled by one occupant exclusively"), .review, 50887⟩,
  -- (2) For common stairways, the occupants shall be responsible for maintaining the landing, porch, or deck adjacent to their dwelling unit in a sanitary condition, free of obstructions, refuse, filth, causes of sickness, or potential injury hazard.
  ⟨.duty, "For common stairways, the occupants", .yes, .no, "be responsible for maintaining the landing, porch, or deck adjacent to their dwelling unit in a sanitary condition, free of obstructions, refuse, filth, causes of sickness, or potential injury hazard", [], (.fact "be responsible for maintaining the landing, porch, or deck adjacent to their dwelling unit in a sanitary condition, free of obstructions, refuse, filth, causes of sickness, or potential injury hazard"), .review, 50888⟩,
  -- (D) Private Passage or Right of Way.
  ⟨.statement, "", .yes, .no, "(D) Private Passage or Right of Way.", [], (.fact "(D) Private Passage or Right of Way."), .nonoperative, 50889⟩,
  -- The owner of any residence abutting a private passageway or right-of-way owned or used in common with other residence(s) which the owner or the occupants have the right to use, or are in fact using, shall be responsible for maintaining the portion of the property they are using in a sanitary condition free of refuse, other filth or causes of sickness.
  ⟨.duty, "The owner of any residence abutting a private passageway or right-of-way owned or used in common with other residence(s)", (.fact "which the owner or the occupants have the right to use, or are in fact using"), .no, "be responsible for maintaining the portion of the property they are using in a sanitary condition free of refuse, other filth or causes of sickness", [], (.fact "be responsible for maintaining the portion of the property they are using in a sanitary condition free of refuse, other filth or causes of sickness"), .review, 50890⟩
]
def art3691 : Article := ⟨3691,"105 CMR 410.570",art3691p0⟩

-- 105 CMR 410.600 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3692p0 : Array Rule := #[
  -- (A) The board of health shall inspect a dwelling unit or rooming unit and common areas upon receipt of a written, oral, telephonic, or electronic request for inspection from an occupant of that dwelling or rooming unit.
  ⟨.duty, "The board of health", (.fact "upon receipt of a written, oral, telephonic, or electronic request for inspection from an occupant of that dwelling or rooming unit"), .no, "inspect a dwelling unit or rooming unit and common areas", [], (.fact "inspect a dwelling unit or rooming unit and common areas"), .review, 50891⟩,
  -- The board of health shall conduct this inspection regardless of whether:
  ⟨.duty, "The board of health", .yes, .no, "conduct this inspection regardless of whether", [], (.fact "conduct this inspection regardless of whether"), .review, 50892⟩,
  -- (1) The occupant requesting the inspection has previously notified the owner of the alleged condition;
  ⟨.statement, "", .yes, .no, "(1) The occupant requesting the inspection has previously notified the owner of the alleged condition;", [], (.fact "(1) The occupant requesting the inspection has previously notified the owner of the alleged condition;"), .nonoperative, 50893⟩,
  -- (2) There is an eviction, litigation, or other dispute pending between the owner and the occupant;
  ⟨.statement, "", .yes, .no, "(2) There is an eviction, litigation, or other dispute pending between the owner and the occupant;", [], (.fact "(2) There is an eviction, litigation, or other dispute pending between the owner and the occupant;"), .nonoperative, 50894⟩,
  -- or (3) The occupant requesting the inspection is anonymous or requests the board of health keep their name confidential.
  ⟨.statement, "", .yes, .no, "or (3) The occupant requesting the inspection is anonymous or requests the board of health keep their name confidential.", [], (.fact "or (3) The occupant requesting the inspection is anonymous or requests the board of health keep their name confidential."), .nonoperative, 50895⟩,
  -- (B) The board of health shall investigate complaints or requests for inspection concerning a residence received from a person who is not an occupant of that residence to determine if there is sufficient cause for an inspection.
  ⟨.duty, "The board of health", (.fact "if there is sufficient cause for an inspection"), .no, "investigate complaints or requests for inspection concerning a residence received from a person who is not an occupant of that residence to determine", [], (.fact "investigate complaints or requests for inspection concerning a residence received from a person who is not an occupant of that residence to determine"), .review, 50896⟩,
  -- The investigation may consist of a visual assessment from a public way, record review, or contact with the occupants, owners, managers and/or maintenance staff by telephone or in person.
  ⟨.permission, "The investigation", .yes, .no, "consist of a visual assessment from a public way, record review, or contact with the occupants, owners, managers and/or maintenance staff by telephone or in person", [], (.fact "consist of a visual assessment from a public way, record review, or contact with the occupants, owners, managers and/or maintenance staff by telephone or in person"), .review, 50897⟩,
  -- Upon completion of the investigation, the board of health shall either conduct an inspection or, if it determines there is no justification for an inspection, record the decision as required by 105 CMR 410.600(D).
  ⟨.duty, "the board of health", (.both (.fact "Upon completion of the investigation") (.fact "if it determines there is no justification for an inspection, record the decision as required by 105 CMR 410.600(D)")), .no, "either conduct an inspection or", [], (.fact "either conduct an inspection or"), .review, 50898⟩,
  -- (C) The board of health shall use its best efforts to schedule and complete an inspection at a time mutually satisfactory to the occupant and the board of health.
  ⟨.duty, "The board of health", .yes, .no, "use its best efforts to schedule and complete an inspection at a time mutually satisfactory to the occupant and the board of health", [], (.fact "use its best efforts to schedule and complete an inspection at a time mutually satisfactory to the occupant and the board of health"), .review, 50899⟩,
  -- (1) The inspection shall be conducted within one business day after the receipt of a request if alleged conditions include violations enumerated in 105 CMR 410.630(A).
  ⟨.duty, "The inspection", (.fact "if alleged conditions include violations enumerated in 105 CMR 410.630(A)"), .no, "be conducted within one business day after the receipt of a request", [⟨"within one business day",.le,1,1,"business day"⟩], (.both (.fact "be conducted") (.quantity "elapsed | within one business day after the receipt of a request" ⟨"within one business day",.le,1,1,"business day"⟩)), .review, 50900⟩,
  -- (2) The inspection shall be conducted within five business days after receipt of a request if alleged conditions do not include any of the violations enumerated in 105 CMR 410.630(A).
  ⟨.duty, "The inspection", (.fact "if alleged conditions do not include any of the violations enumerated in 105 CMR 410.630(A)"), .no, "be conducted within five business days after receipt of a request", [⟨"within five business days",.le,5,1,"business day"⟩], (.both (.fact "be conducted") (.quantity "elapsed | within five business days after receipt of a request" ⟨"within five business days",.le,5,1,"business day"⟩)), .review, 50901⟩,
  -- (D) The board of health shall keep a record of all requests for inspections, which shall include, but need not be limited to, the following:
  ⟨.duty, "The board of health", .yes, .no, "keep a record of all requests for inspections, which shall include, but need not be limited to, the following", [], (.fact "keep a record of all requests for inspections, which shall include, but need not be limited to, the following"), .review, 50902⟩,
  -- (1) Name of the person requesting the inspection if provided, which may be kept confidential by the board of health;
  ⟨.permission, "Name of the person requesting the inspection", (.both (.fact "if provided") (.fact "which")), .no, "be kept confidential by the board of health", [], (.fact "be kept confidential by the board of health"), .review, 50903⟩,
  -- (2) Time and date of each request;
  ⟨.statement, "", .yes, .no, "(2) Time and date of each request;", [], (.fact "(2) Time and date of each request;"), .nonoperative, 50904⟩,
  -- (3) Location of the residence; (4) The nature of the alleged violation(s);
  ⟨.statement, "", .yes, .no, "(3) Location of the residence; (4) The nature of the alleged violation(s);", [], (.fact "(3) Location of the residence; (4) The nature of the alleged violation(s);"), .nonoperative, 50905⟩,
  -- (5) Date the inspection is conducted;
  ⟨.statement, "", .yes, .no, "(5) Date the inspection is conducted;", [], (.fact "(5) Date the inspection is conducted;"), .nonoperative, 50906⟩,
  -- and (6) Any decision not to conduct an inspection requested by a person who is not an occupant.
  ⟨.statement, "", .yes, .no, "and (6) Any decision not to conduct an inspection requested by a person who is not an occupant.", [], (.fact "and (6) Any decision not to conduct an inspection requested by a person who is not an occupant."), .nonoperative, 50907⟩
]
def art3692 : Article := ⟨3692,"105 CMR 410.600",art3692p0⟩

-- 105 CMR 410.610 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3693p0 : Array Rule := #[
  -- Each board of health shall adopt and use an inspection report form available from the Department, or any other inspection report form provided it includes, at a minimum, the following:
  ⟨.duty, "Each board of health", .yes, .no, "adopt and use an inspection report form available from the Department, or any other inspection report form provided it includes, at a minimum, the following", [], (.fact "adopt and use an inspection report form available from the Department, or any other inspection report form provided it includes, at a minimum, the following"), .review, 50908⟩,
  -- (A) Specifically labeled spaces for:
  ⟨.statement, "", .yes, .no, "(A) Specifically labeled spaces for:", [], (.fact "(A) Specifically labeled spaces for:"), .nonoperative, 50909⟩,
  -- (1) The name of the inspector; (2) The date and time of the inspection or investigation;
  ⟨.statement, "", .yes, .no, "(1) The name of the inspector; (2) The date and time of the inspection or investigation;", [], (.fact "(1) The name of the inspector; (2) The date and time of the inspection or investigation;"), .nonoperative, 50910⟩,
  -- (3) The location of the residence inspected;
  ⟨.statement, "", .yes, .no, "(3) The location of the residence inspected;", [], (.fact "(3) The location of the residence inspected;"), .nonoperative, 50911⟩,
  -- (4) The need for an additional inspection by a specialized inspector pursuant to 105 CMR 410.620(A) and the reason that such inspection is necessary;
  ⟨.statement, "", .yes, .no, "(4) The need for an additional inspection by a specialized inspector pursuant to 105 CMR 410.620(A) and the reason that such inspection is necessary;", [], (.fact "(4) The need for an additional inspection by a specialized inspector pursuant to 105 CMR 410.620(A) and the reason that such inspection is necessary;"), .nonoperative, 50912⟩,
  -- (5) A description of the conditions constituting violations;
  ⟨.statement, "", .yes, .no, "(5) A description of the conditions constituting violations;", [], (.fact "(5) A description of the conditions constituting violations;"), .nonoperative, 50913⟩,
  -- (6) A listing of the specific provisions of 105 CMR 410.000 or other applicable laws, ordinances, by-laws, rules or regulations that appear to be violated;
  ⟨.statement, "", .yes, .no, "(6) A listing of the specific provisions of 105 CMR 410.000 or other applicable laws, ordinances, by-laws, rules or regulations that appear to be violated;", [], (.fact "(6) A listing of the specific provisions of 105 CMR 410.000 or other applicable laws, ordinances, by-laws, rules or regulations that appear to be violated;"), .nonoperative, 50914⟩,
  -- (7) A determination by the official inspecting the premises whether the violations noted are listed in 105 CMR 410.630(A), and whether the effect of any violation(s) or conditions not listed in 105 CMR 410.630(A) may endanger or materially impair the health, safety, or well-being of any person(s) occupying the premises;
  ⟨.permission, "A determination by the official inspecting the premises whether the violations noted are listed in 105 CMR 410.630(A), and whether the effect of any violation(s) or conditions not listed in 105 CMR 410.630(A)", .yes, .no, "endanger or materially impair the health, safety, or well-being of any person(s) occupying the premises", [], (.fact "endanger or materially impair the health, safety, or well-being of any person(s) occupying the premises"), .review, 50915⟩,
  -- and (8) The signature of the inspector preceded by the following statement: "This inspection report is signed and certified under the pains and penalties of perjury";
  ⟨.statement, "", .yes, .no, "and (8) The signature of the inspector preceded by the following statement: \"This inspection report is signed and certified under the pains and penalties of perjury\";", [], (.fact "and (8) The signature of the inspector preceded by the following statement: \"This inspection report is signed and certified under the pains and penalties of perjury\";"), .nonoperative, 50916⟩,
  -- and (B) A copy of Occupants' Legal Rights and Responsibilities issued by the Department.
  ⟨.statement, "", .yes, .no, "and (B) A copy of Occupants' Legal Rights and Responsibilities issued by the Department.", [], (.fact "and (B) A copy of Occupants' Legal Rights and Responsibilities issued by the Department."), .nonoperative, 50917⟩
]
def art3693 : Article := ⟨3693,"105 CMR 410.610",art3693p0⟩

-- 105 CMR 410.620 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3694p0 : Array Rule := #[
  -- (A) At the time of the inspection, the inspector shall record violations of 105 CMR 410.000.
  ⟨.duty, "At the time of the inspection, the inspector", .yes, .no, "record violations of 105 CMR 410.000", [], (.fact "record violations of 105 CMR 410.000"), .review, 50918⟩,
  -- (1) If assistance of a specialized inspector, who is not immediately available, is necessary to fully complete the inspection report, such report shall be completed to the fullest extent feasible at the time of the inspection, noting thereon the possible violations for which a separate inspection by a specialized inspector appears to be necessary.
  ⟨.duty, "who is not immediately available, is necessary to fully complete the inspection report, such report", (.fact "If assistance of a specialized inspector"), .no, "be completed to the fullest extent feasible at the time of the inspection, noting thereon the possible violations for which a separate inspection by a specialized inspector appears to be necessary", [], (.fact "be completed to the fullest extent feasible at the time of the inspection, noting thereon the possible violations for which a separate inspection by a specialized inspector appears to be necessary"), .review, 50919⟩,
  -- (2) The need for such separate inspection shall in no way delay the normal processing or issuing of orders pursuant to 105 CMR 410.640 through 105 CMR 410.680.
  ⟨.duty, "The need for such separate inspection", .yes, .no, "in no way delay the normal processing or issuing of orders pursuant to 105 CMR 410.640 through 105 CMR 410.680", [], (.fact "in no way delay the normal processing or issuing of orders pursuant to 105 CMR 410.640 through 105 CMR 410.680"), .review, 50920⟩,
  -- The board of health shall use its best efforts to schedule the separate inspection promptly, at a mutually satisfactory time for all individuals involved.
  ⟨.duty, "The board of health", .yes, .no, "use its best efforts to schedule the separate inspection promptly, at a mutually satisfactory time for all individuals involved", [], (.fact "use its best efforts to schedule the separate inspection promptly, at a mutually satisfactory time for all individuals involved"), .draft, 50921⟩,
  -- (3) A copy of 105 CMR 410.000 shall be made available upon request, free of charge or at a cost which is no greater than the board's own cost for each copy.
  ⟨.duty, "A copy of 105 CMR 410.000", (.fact "upon request, free of charge or at a cost which is no greater than the board's own cost for each copy"), .no, "be made available", [], (.fact "be made available"), .review, 50922⟩,
  -- A copy shall be made available for review at no cost.
  ⟨.duty, "A copy", .yes, .no, "be made available for review at no cost", [], (.fact "be made available for review at no cost"), .review, 50923⟩,
  -- (B) At the beginning of an inspection, an occupant shall be informed of their right to a comprehensive inspection, and a comprehensive inspection shall be conducted if the occupant so requests.
  ⟨.duty, "At the beginning of an inspection, an occupant", (.fact "if the occupant so requests"), .no, "be informed of their right to a comprehensive inspection, and a comprehensive inspection shall be conducted", [], (.fact "be informed of their right to a comprehensive inspection, and a comprehensive inspection shall be conducted"), .review, 50924⟩,
  -- (1) Each inspection of a residence shall include at a minimum the condition alleged to be in violation and those standards listed in 105 CMR 410.630(A).
  ⟨.inclusion, "Each inspection of a residence", .yes, .no, "at a minimum the condition alleged to be in violation and those standards listed in 105 CMR 410.630(A)", [], (.fact "at a minimum the condition alleged to be in violation and those standards listed in 105 CMR 410.630(A)"), .review, 50925⟩,
  -- (2) A violation found in a common area shall be considered a violation which exists in each dwelling or rooming unit in which occupants have access to that area.
  ⟨.construction, "A violation found in a common area", .yes, .no, "be considered a violation which exists in each dwelling or rooming unit in which occupants have access to that area", [], (.fact "be considered a violation which exists in each dwelling or rooming unit in which occupants have access to that area"), .review, 50926⟩,
  -- (3) From September 15th through May 31st , if the complaint relates solely to the lack of heat pursuant to 105 CMR 410.160 or 105 CMR 410.180 and a comprehensive inspection is requested, the comprehensive inspection will not be required during the lack of heat investigation but shall be conducted:
  ⟨.duty, "From September 15th through May 31st , the comprehensive inspection will not be required during the lack of heat investigation but", (.fact "if the complaint relates solely to the lack of heat pursuant to 105 CMR 410.160 or 105 CMR 410.180 and a comprehensive inspection is requested"), .no, "be conducted", [], (.fact "be conducted"), .review, 50927⟩,
  -- (a) Within one business day when violations observed or alleged are violations listed in 105 CMR 410.630(A);
  ⟨.statement, "", .yes, .no, "(a) Within one business day when violations observed or alleged are violations listed in 105 CMR 410.630(A);", [], (.fact "(a) Within one business day when violations observed or alleged are violations listed in 105 CMR 410.630(A);"), .nonoperative, 50928⟩,
  -- or (b) Within five business days for all other violations listed in 105 CMR 410.000.
  ⟨.statement, "", .yes, .no, "or (b) Within five business days for all other violations listed in 105 CMR 410.000.", [], (.fact "or (b) Within five business days for all other violations listed in 105 CMR 410.000."), .nonoperative, 50929⟩,
  -- (4) Where an inspection reveals a condition or conditions which present such an imminent threat to the life, health or safety of the occupants that immediate steps must be taken by the inspector to order compliance, an inspection required by 105 CMR 410.620(B) may be delayed until after such steps are taken, but such inspection shall be completed in a timely manner.
  ⟨.duty, "health or safety of the occupants", (.both (.fact "Where an inspection reveals a condition or conditions which present such an imminent threat to the life") (.fact "that immediate steps")), .no, "be taken by the inspector to order compliance, an inspection required by 105 CMR 410.620(B) may be delayed until after such steps are taken, but such inspection shall be completed in a timely manner", [], (.fact "be taken by the inspector to order compliance, an inspection required by 105 CMR 410.620(B) may be delayed until after such steps are taken, but such inspection shall be completed in a timely manner"), .review, 50930⟩,
  -- (C) A verbal summary of the conditions noted during the inspection shall be given to the occupant or the occupant's representative at the conclusion of the inspection.
  ⟨.duty, "A verbal summary of the conditions noted during the inspection", .yes, .no, "be given to the occupant or the occupant's representative at the conclusion of the inspection", [], (.fact "be given to the occupant or the occupant's representative at the conclusion of the inspection"), .review, 50931⟩,
  -- A written summary shall be provided at the time of the inspection if requested by the occupant or the occupant's representative.
  ⟨.duty, "A written summary", (.fact "if requested by the occupant or the occupant's representative"), .no, "be provided at the time of the inspection", [], (.fact "be provided at the time of the inspection"), .review, 50932⟩,
  -- (D) Pest Inspections. The board of health shall conduct a pest inspection in accordance with the provisions of 105 CMR 410.620 and include, at a minimum, examination of the areas relevant to the type of pest:
  ⟨.duty, "Pest Inspections. The board of health", .yes, .no, "conduct a pest inspection in accordance with the provisions of 105 CMR 410.620 and include, at a minimum, examination of the areas relevant to the type of pest", [], (.fact "conduct a pest inspection in accordance with the provisions of 105 CMR 410.620 and include, at a minimum, examination of the areas relevant to the type of pest"), .review, 50933⟩,
  -- (1) Insects and Arachnids: (a) Interior of dwelling or rooming unit;
  ⟨.statement, "", .yes, .no, "(1) Insects and Arachnids: (a) Interior of dwelling or rooming unit;", [], (.fact "(1) Insects and Arachnids: (a) Interior of dwelling or rooming unit;"), .nonoperative, 50934⟩,
  -- (b) Common areas adjacent to the dwelling or rooming unit;
  ⟨.statement, "", .yes, .no, "(b) Common areas adjacent to the dwelling or rooming unit;", [], (.fact "(b) Common areas adjacent to the dwelling or rooming unit;"), .nonoperative, 50935⟩,
  -- (c) All units adjacent to the dwelling or rooming unit where the presence of bed bugs have been confirmed;
  ⟨.statement, "", .yes, .no, "(c) All units adjacent to the dwelling or rooming unit where the presence of bed bugs have been confirmed;", [], (.fact "(c) All units adjacent to the dwelling or rooming unit where the presence of bed bugs have been confirmed;"), .nonoperative, 50936⟩,
  -- and (d) Exterior perimeter of the residence.
  ⟨.statement, "", .yes, .no, "and (d) Exterior perimeter of the residence.", [], (.fact "and (d) Exterior perimeter of the residence."), .nonoperative, 50937⟩,
  -- (2) Rodents and Other Unwanted Animal Life:
  ⟨.statement, "", .yes, .no, "(2) Rodents and Other Unwanted Animal Life:", [], (.fact "(2) Rodents and Other Unwanted Animal Life:"), .nonoperative, 50938⟩,
  -- (a) Interior of dwelling or rooming unit;
  ⟨.statement, "", .yes, .no, "(a) Interior of dwelling or rooming unit;", [], (.fact "(a) Interior of dwelling or rooming unit;"), .nonoperative, 50939⟩,
  -- (b) Common areas adjacent to the dwelling or rooming unit;
  ⟨.statement, "", .yes, .no, "(b) Common areas adjacent to the dwelling or rooming unit;", [], (.fact "(b) Common areas adjacent to the dwelling or rooming unit;"), .nonoperative, 50940⟩,
  -- (c) Accessible attics, basements and crawl spaces;
  ⟨.statement, "", .yes, .no, "(c) Accessible attics, basements and crawl spaces;", [], (.fact "(c) Accessible attics, basements and crawl spaces;"), .nonoperative, 50941⟩
]
def art3694p1 : Array Rule := #[
  -- and (d) Exterior perimeter of the residence.
  ⟨.statement, "", .yes, .no, "and (d) Exterior perimeter of the residence.", [], (.fact "and (d) Exterior perimeter of the residence."), .nonoperative, 50942⟩,
  -- (E) Excess Moisture Inspections. (1) An inspector who discovers the existence of excess moisture or appearance of mold during an inspection shall investigate the potential sources.
  ⟨.duty, "Excess Moisture Inspections. (1) An inspector", (.fact "who discovers the existence of excess moisture or appearance of mold during an inspection"), .no, "investigate the potential sources", [], (.fact "investigate the potential sources"), .review, 50943⟩,
  -- Potential sources of excess moisture or causes of mold which should be investigated include but are not limited to:
  ⟨.procedure, "Potential sources of excess moisture or causes of mold", (.fact "which"), .no, "be investigated include but are not limited to", [], (.fact "be investigated include but are not limited to"), .review, 50944⟩,
  -- (a) Plumbing leaks; (b) Structural defects which allow moisture to enter;
  ⟨.statement, "", .yes, .no, "(a) Plumbing leaks; (b) Structural defects which allow moisture to enter;", [], (.fact "(a) Plumbing leaks; (b) Structural defects which allow moisture to enter;"), .nonoperative, 50945⟩,
  -- (c) Improperly maintained mechanical or natural ventilation;
  ⟨.statement, "", .yes, .no, "(c) Improperly maintained mechanical or natural ventilation;", [], (.fact "(c) Improperly maintained mechanical or natural ventilation;"), .nonoperative, 50946⟩,
  -- and (d) Improperly maintained heating, air conditioning or ventilation ductwork.
  ⟨.statement, "", .yes, .no, "and (d) Improperly maintained heating, air conditioning or ventilation ductwork.", [], (.fact "and (d) Improperly maintained heating, air conditioning or ventilation ductwork."), .nonoperative, 50947⟩,
  -- (2) Environmental testing shall not be required to determine the existence of excess moisture or appearance of mold.
  ⟨.ban, "Environmental testing", .yes, .no, "be required to determine the existence of excess moisture or appearance of mold", [], (.fact "be required to determine the existence of excess moisture or appearance of mold"), .review, 50948⟩,
  -- If such testing is conducted, those results shall not be used as the sole determinant of the existence of excess moisture or appearance of mold.
  ⟨.ban, "those results", (.fact "If such testing is conducted"), .no, "be used as the sole determinant of the existence of excess moisture or appearance of mold", [], (.fact "be used as the sole determinant of the existence of excess moisture or appearance of mold"), .review, 50949⟩
]
def art3694 : Article := ⟨3694,"105 CMR 410.620",(art3694p0 ++ art3694p1)⟩

-- 105 CMR 410.630 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3695p0 : Array Rule := #[
  -- (A) The following conditions, when found to exist in a residence, shall always be deemed conditions which may endanger or materially impair the health, or safety and well-being of a person or persons occupying the premises:
  ⟨.duty, "The following conditions", (.fact "when found to exist in a residence"), .no, "always be deemed conditions which may endanger or materially impair the health, or safety and well-being of a person or persons occupying the premises", [], (.fact "always be deemed conditions which may endanger or materially impair the health, or safety and well-being of a person or persons occupying the premises"), .review, 50950⟩,
  -- (1) Failure to provide and maintain a supply of water sufficient in quantity, pressure and temperature, both hot and cold, to meet the ordinary needs of the occupant, required by 105 CMR 410.130, 105 CMR 410.140 and 105 CMR 410.150, for a period of 24 hours or longer.
  ⟨.statement, "", .yes, .no, "(1) Failure to provide and maintain a supply of water sufficient in quantity, pressure and temperature, both hot and cold, to meet the ordinary needs of the occupant, required by 105 CMR 410.130, 105 CMR 410.140 and 105 CMR 410.150, for a period of 24 hours or longer.", [], (.fact "(1) Failure to provide and maintain a supply of water sufficient in quantity, pressure and temperature, both hot and cold, to meet the ordinary needs of the occupant, required by 105 CMR 410.130, 105 CMR 410.140 and 105 CMR 410.150, for a period of 24 hours or longer."), .nonoperative, 50951⟩,
  -- (2) Failure to provide heat as required by 105 CMR 410.180 or improper venting or use of a space heater or water heater prohibited by 105 CMR 410.160(C) and 105 CMR 410.170.
  ⟨.statement, "", .yes, .no, "(2) Failure to provide heat as required by 105 CMR 410.180 or improper venting or use of a space heater or water heater prohibited by 105 CMR 410.160(C) and 105 CMR 410.170.", [], (.fact "(2) Failure to provide heat as required by 105 CMR 410.180 or improper venting or use of a space heater or water heater prohibited by 105 CMR 410.160(C) and 105 CMR 410.170."), .nonoperative, 50952⟩,
  -- (3) Shutoff and/or failure to restore electricity, gas, or water.
  ⟨.statement, "", .yes, .no, "(3) Shutoff and/or failure to restore electricity, gas, or water.", [], (.fact "(3) Shutoff and/or failure to restore electricity, gas, or water."), .nonoperative, 50953⟩,
  -- (4) Failure to provide the electrical facilities required by 105 CMR 410.300(A) through (E).
  ⟨.statement, "", .yes, .no, "(4) Failure to provide the electrical facilities required by 105 CMR 410.300(A) through (E).", [], (.fact "(4) Failure to provide the electrical facilities required by 105 CMR 410.300(A) through (E)."), .nonoperative, 50954⟩,
  -- (5) Failure to provide a safe supply of water required by 105 CMR 410.130(A).
  ⟨.statement, "", .yes, .no, "(5) Failure to provide a safe supply of water required by 105 CMR 410.130(A).", [], (.fact "(5) Failure to provide a safe supply of water required by 105 CMR 410.130(A)."), .nonoperative, 50955⟩,
  -- (6) Failure to provide a toilet, sink, shower or bathtub and maintain a sewage disposal system in operable condition required by 105 CMR 410.110(A) and (B), and 105 CMR 410.130(B).
  ⟨.statement, "", .yes, .no, "(6) Failure to provide a toilet, sink, shower or bathtub and maintain a sewage disposal system in operable condition required by 105 CMR 410.110(A) and (B), and 105 CMR 410.130(B).", [], (.fact "(6) Failure to provide a toilet, sink, shower or bathtub and maintain a sewage disposal system in operable condition required by 105 CMR 410.110(A) and (B), and 105 CMR 410.130(B)."), .nonoperative, 50956⟩,
  -- (7) Failure to provide and maintain as required by 105 CMR 410.100(A):
  ⟨.statement, "", .yes, .no, "(7) Failure to provide and maintain as required by 105 CMR 410.100(A):", [], (.fact "(7) Failure to provide and maintain as required by 105 CMR 410.100(A):"), .nonoperative, 50957⟩,
  -- (a) A kitchen sink of sufficient size and capacity for washing dishes and kitchen utensils.
  ⟨.statement, "", .yes, .no, "(a) A kitchen sink of sufficient size and capacity for washing dishes and kitchen utensils.", [], (.fact "(a) A kitchen sink of sufficient size and capacity for washing dishes and kitchen utensils."), .nonoperative, 50958⟩,
  -- (b) If supplied by the owner, a conventional cooktop and oven, or a refrigerator with freezer.
  ⟨.statement, "", .yes, .no, "(b) If supplied by the owner, a conventional cooktop and oven, or a refrigerator with freezer.", [], (.fact "(b) If supplied by the owner, a conventional cooktop and oven, or a refrigerator with freezer."), .nonoperative, 50959⟩,
  -- (8) Failure to provide and maintain adequate exits, or the obstruction of any exit, passageway or common area caused by any object, including refuse, which prevents egress in case of an emergency required by 105 CMR 410.260.
  ⟨.statement, "", .yes, .no, "(8) Failure to provide and maintain adequate exits, or the obstruction of any exit, passageway or common area caused by any object, including refuse, which prevents egress in case of an emergency required by 105 CMR 410.260.", [], (.fact "(8) Failure to provide and maintain adequate exits, or the obstruction of any exit, passageway or common area caused by any object, including refuse, which prevents egress in case of an emergency required by 105 CMR 410.260."), .nonoperative, 50960⟩,
  -- (9) Failure to comply with the security requirements of 105 CMR 410.270(A).
  ⟨.statement, "", .yes, .no, "(9) Failure to comply with the security requirements of 105 CMR 410.270(A).", [], (.fact "(9) Failure to comply with the security requirements of 105 CMR 410.270(A)."), .nonoperative, 50961⟩,
  -- (10) Failure to comply with any provisions of 105 CMR 410.560 and 105 CMR 410.570, which results in any accumulation of refuse, filth or other causes of sickness which may provide a food source or harborage for rodents, insects or other pests or otherwise contribute to accidents or to the creation or spread of disease.
  ⟨.permission, "Failure to comply with any provisions of 105 CMR 410.560 and 105 CMR 410.570", (.fact "which results in any accumulation of refuse, filth or other causes of sickness which"), .no, "provide a food source or harborage for rodents, insects or other pests or otherwise contribute to accidents or to the creation or spread of disease", [], (.fact "provide a food source or harborage for rodents, insects or other pests or otherwise contribute to accidents or to the creation or spread of disease"), .review, 50962⟩,
  -- (11) The presence of lead based paint on a dwelling or dwelling unit in violation of 105 CMR 460.000: Lead Poisoning Prevention and Control.
  ⟨.statement, "", .yes, .no, "(11) The presence of lead based paint on a dwelling or dwelling unit in violation of 105 CMR 460.000: Lead Poisoning Prevention and Control.", [], (.fact "(11) The presence of lead based paint on a dwelling or dwelling unit in violation of 105 CMR 460.000: Lead Poisoning Prevention and Control."), .nonoperative, 50963⟩,
  -- (See M.G.L. c. 111, §§ 190 through 199.)
  ⟨.statement, "", .yes, .no, "(See M.G.L. c. 111, §§ 190 through 199.)", [], (.fact "(See M.G.L. c. 111, §§ 190 through 199.)"), .nonoperative, 50964⟩,
  -- (12) Roof, foundation, or other structural defects in violation of 105 CMR 410.500 that may expose the occupant or anyone else to fire, burns, shock, accident or other dangers or impairment to health or safety.
  ⟨.permission, "Roof, foundation, or other structural defects in violation of 105 CMR 410.500", (.fact "that"), .no, "expose the occupant or anyone else to fire, burns, shock, accident or other dangers or impairment to health or safety", [], (.fact "expose the occupant or anyone else to fire, burns, shock, accident or other dangers or impairment to health or safety"), .review, 50965⟩,
  -- (13) Failure to install or maintain electrical, plumbing, heating and gas-burning facilities in compliance with accepted standards as defined in 105 CMR 410.010 for plumbing, heating, gasfitting and electrical wiring or failure to maintain such facilities required by 105 CMR 410.235 and 105 CMR 410.240, so as to expose the occupant or anyone else to fire, burns, shock, accident or other danger or impairment to health or safety.
  ⟨.definition, "Failure to install or maintain electrical, plumbing, heating and gas-burning facilities in compliance with accepted standards", .yes, .no, "105 CMR 410.010 for plumbing, heating, gasfitting and electrical wiring or failure to maintain such facilities required by 105 CMR 410.235 and 105 CMR 410.240, so as to expose the occupant or anyone else to fire, burns, shock, accident or other danger or impairment to health or safety", [], (.fact "105 CMR 410.010 for plumbing, heating, gasfitting and electrical wiring or failure to maintain such facilities required by 105 CMR 410.235 and 105 CMR 410.240, so as to expose the occupant or anyone else to fire, burns, shock, accident or other danger or impairment to health or safety"), .review, 50966⟩,
  -- (14) Any defect in asbestos material used as insulation or covering on a pipe, boiler or furnace which may result in the release of asbestos dust or which may result in the release of powdered, crumbled or pulverized asbestos material in violation of 105 CMR 410.250.
  ⟨.permission, "Any defect in asbestos material used as insulation or covering on a pipe, boiler or furnace", (.fact "which"), .no, "result in the release of asbestos dust or which may result in the release of powdered, crumbled or pulverized asbestos material in violation of 105 CMR 410.250", [], (.fact "result in the release of asbestos dust or which may result in the release of powdered, crumbled or pulverized asbestos material in violation of 105 CMR 410.250"), .review, 50967⟩,
  -- (15) Failure to provide a smoke detector or carbon monoxide alarm required by 105 CMR 410.330.
  ⟨.statement, "", .yes, .no, "(15) Failure to provide a smoke detector or carbon monoxide alarm required by 105 CMR 410.330.", [], (.fact "(15) Failure to provide a smoke detector or carbon monoxide alarm required by 105 CMR 410.330."), .nonoperative, 50968⟩,
  -- (16) Failure to provide and maintain a railing or guard for every stairway, porch, balcony, roof or similar place with balusters spaced as required by 105 CMR 410.520.
  ⟨.statement, "", .yes, .no, "(16) Failure to provide and maintain a railing or guard for every stairway, porch, balcony, roof or similar place with balusters spaced as required by 105 CMR 410.520.", [], (.fact "(16) Failure to provide and maintain a railing or guard for every stairway, porch, balcony, roof or similar place with balusters spaced as required by 105 CMR 410.520."), .nonoperative, 50969⟩,
  -- (17) Failure to maintain the premises free from pests required by 105 CMR 410.550(A) and
  ⟨.statement, "", .yes, .no, "(17) Failure to maintain the premises free from pests required by 105 CMR 410.550(A) and", [], (.fact "(17) Failure to maintain the premises free from pests required by 105 CMR 410.550(A) and"), .nonoperative, 50970⟩,
  -- (B). (18) Any other violation of 105 CMR 410.000 not enumerated in 105 CMR 410.630(A) shall be deemed to be a condition which may endanger or materially impair the health or safety and well-being of an occupant upon the failure of the owner to remedy said condition within the time so ordered by the board of health.
  ⟨.construction, "(18) Any other violation of 105 CMR 410.000 not enumerated in 105 CMR 410.630(A)", (.fact "upon the failure of the owner to remedy said condition within the time so ordered by the board of health"), .no, "shall be deemed to be a condition which may endanger or materially impair the health or safety and well-being of an occupant", [], (.fact "shall be deemed to be a condition which may endanger or materially impair the health or safety and well-being of an occupant"), .review, 50971⟩,
  -- (B) The inspector may determine that any condition that violates 105 CMR 410.100 through 105 CMR 410.570 is a condition that may endanger or impair the health, safety, or well-being of a person or persons occupying the premises.
  ⟨.permission, "The inspector", .yes, .no, "determine that any condition that violates 105 CMR 410.100 through 105 CMR 410.570 is a condition that may endanger or impair the health, safety, or well-being of a person or persons occupying the premises", [], (.fact "determine that any condition that violates 105 CMR 410.100 through 105 CMR 410.570 is a condition that may endanger or impair the health, safety, or well-being of a person or persons occupying the premises"), .review, 50972⟩,
  -- Conditions identified by the inspector as conditions deemed to endanger or impair the health, safety or well-being of a person shall be noted as such on the correction order and the inspection report.
  ⟨.duty, "Conditions identified by the inspector as conditions deemed to endanger or impair the health, safety or well-being of a person", .yes, .no, "be noted as such on the correction order and the inspection report", [], (.fact "be noted as such on the correction order and the inspection report"), .review, 50973⟩
]
def art3695 : Article := ⟨3695,"105 CMR 410.630",art3695p0⟩

-- 105 CMR 410.640 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3696p0 : Array Rule := #[
  -- (A) If an inspection or examination as provided for in 105 CMR 400.100 and/or 105 CMR 410.600 reveals that a residence does not comply with the provisions of 105 CMR 410.000, the board of health or its designated agent shall:
  ⟨.duty, "the board of health or its designated agent", (.fact "If an inspection or examination as provided for in 105 CMR 400.100 and/or 105 CMR 410.600 reveals that a residence does not comply with the provisions of 105 CMR 410.000"), .no, "(A) If an inspection or examination as provided for in 105 CMR 400.100 and/or 105 CMR 410.600 reveals that a residence does not comply with the provisions of 105 CMR 410.000, the board of health or its designated agent shall:", [], (.fact "(A) If an inspection or examination as provided for in 105 CMR 400.100 and/or 105 CMR 410.600 reveals that a residence does not comply with the provisions of 105 CMR 410.000, the board of health or its designated agent shall:"), .review, 50974⟩,
  -- (1) Within 12 hours after the inspection, order the owner or occupant to make a good faith effort to correct within 24 hours of service any of the violations cited in 105 CMR 410.630(A).
  ⟨.statement, "", .yes, .no, "(1) Within 12 hours after the inspection, order the owner or occupant to make a good faith effort to correct within 24 hours of service any of the violations cited in 105 CMR 410.630(A).", [], (.fact "(1) Within 12 hours after the inspection, order the owner or occupant to make a good faith effort to correct within 24 hours of service any of the violations cited in 105 CMR 410.630(A)."), .nonoperative, 50975⟩,
  -- (2) Within seven calendar days after the inspection, order the owner or occupant to correct, within 30 calendar days of service, any violations not listed in 105 CMR 410.630(A).
  ⟨.statement, "", .yes, .no, "(2) Within seven calendar days after the inspection, order the owner or occupant to correct, within 30 calendar days of service, any violations not listed in 105 CMR 410.630(A).", [], (.fact "(2) Within seven calendar days after the inspection, order the owner or occupant to correct, within 30 calendar days of service, any violations not listed in 105 CMR 410.630(A)."), .nonoperative, 50976⟩,
  -- (B) No order shall exceed 30 calendar days for the correction of violations, nor shall the time frames listed in the original order be extended beyond the original date, unless a hearing, in accordance with 105 CMR 410.800 through 105 CMR 410.860, has been conducted.
  ⟨.ban, "order", .yes, (.fact "unless a hearing, in accordance with 105 CMR 410.800 through 105 CMR 410.860, has been conducted"), "exceed 30 calendar days for the correction of violations, nor shall the time frames listed in the original order be extended beyond the original date", [], (.fact "exceed 30 calendar days for the correction of violations, nor shall the time frames listed in the original order be extended beyond the original date"), .review, 50977⟩
]
def art3696 : Article := ⟨3696,"105 CMR 410.640",art3696p0⟩

-- 105 CMR 410.650 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3697p0 : Array Rule := #[
  -- (A) Finding That a Residence or Portion Thereof Is Unfit for Human Habitation.
  ⟨.statement, "", .yes, .no, "(A) Finding That a Residence or Portion Thereof Is Unfit for Human Habitation.", [], (.fact "(A) Finding That a Residence or Portion Thereof Is Unfit for Human Habitation."), .nonoperative, 50978⟩,
  -- If an inspection conducted pursuant to 105 CMR 400.100 or 105 CMR 410.600 reveals that an occupied residence or portion thereof is unfit for human habitation, the board of health shall, subject to 105 CMR 410.650(B), (C) or (D) issue a written finding that the residence or portion thereof is unfit for human habitation.
  ⟨.duty, "the board of health", (.both (.fact "If an inspection conducted pursuant to 105 CMR 400.100 or 105 CMR 410.600 reveals that an occupied residence or portion thereof is unfit for human habitation") (.fact "subject to 105 CMR 410.650(B)")), .no, "(C) or (D) issue a written finding that the residence or portion thereof is unfit for human habitation", [], (.fact "(C) or (D) issue a written finding that the residence or portion thereof is unfit for human habitation"), .review, 50979⟩,
  -- The finding shall include a statement of the material facts and conditions upon which the finding is based.
  ⟨.inclusion, "The finding", (.fact "upon which the finding is based"), .no, "a statement of the material facts and conditions", [], (.fact "a statement of the material facts and conditions"), .review, 50980⟩,
  -- (B) Prior Notification to Occupant(s) and Owner.
  ⟨.statement, "", .yes, .no, "(B) Prior Notification to Occupant(s) and Owner.", [], (.fact "(B) Prior Notification to Occupant(s) and Owner."), .nonoperative, 50981⟩,
  -- If the residence or portion thereof is occupied, the board of health shall, prior to issuing a finding under 105 CMR 410.650(A), provide written notice to the occupant(s) and owner which shall include:
  ⟨.duty, "the board of health", (.fact "If the residence or portion thereof is occupied"), .no, "prior to issuing a finding under 105 CMR 410.650(A), provide written notice to the occupant(s) and owner which shall include", [], (.fact "prior to issuing a finding under 105 CMR 410.650(A), provide written notice to the occupant(s) and owner which shall include"), .review, 50982⟩,
  -- (1) Identification of the residence (address and apartment number, if any);
  ⟨.statement, "", .yes, .no, "(1) Identification of the residence (address and apartment number, if any);", [], (.fact "(1) Identification of the residence (address and apartment number, if any);"), .nonoperative, 50983⟩,
  -- (2) A copy of the inspection report;
  ⟨.statement, "", .yes, .no, "(2) A copy of the inspection report;", [], (.fact "(2) A copy of the inspection report;"), .nonoperative, 50984⟩,
  -- (3) A statement that the board of health will consider issuing a finding that the residence or a specifically identified portion thereof is unfit for human habitation;
  ⟨.procedure, "A statement", (.fact "that the board of health"), .no, "consider issuing a finding that the residence or a specifically identified portion thereof is unfit for human habitation", [], (.fact "consider issuing a finding that the residence or a specifically identified portion thereof is unfit for human habitation"), .review, 50985⟩,
  -- (4) A statement that this finding may result in an order of condemnation requiring the owner to secure the residence or portion thereof and requiring the occupant(s) to vacate the residence or portion thereof;
  ⟨.permission, "A statement", (.fact "that this finding"), .no, "result in an order of condemnation requiring the owner to secure the residence or portion thereof and requiring the occupant(s) to vacate the residence or portion thereof", [], (.fact "result in an order of condemnation requiring the owner to secure the residence or portion thereof and requiring the occupant(s) to vacate the residence or portion thereof"), .review, 50986⟩,
  -- and (5) A statement of the time and place of a public hearing which the board of health will conduct in order to determine whether the residence or portion thereof is unfit for human habitation, and whether an order to secure and vacate should be issued.
  ⟨.procedure, "and (5) A statement of the time and place of a public hearing", (.fact "which the board of health"), .no, "conduct in order to determine whether the residence or portion thereof is unfit for human habitation, and whether an order to secure and vacate should be issued", [], (.fact "conduct in order to determine whether the residence or portion thereof is unfit for human habitation, and whether an order to secure and vacate should be issued"), .review, 50987⟩,
  -- (C) Service of Notice. The notice shall be served in accordance with 105 CMR 410.680.
  ⟨.duty, "Service of Notice. The notice", .yes, .no, "be served in accordance with 105 CMR 410.680", [], (.fact "be served in accordance with 105 CMR 410.680"), .review, 50988⟩,
  -- (D) Hearing If Residence or Portion Thereof Is Occupied.
  ⟨.statement, "", .yes, .no, "(D) Hearing If Residence or Portion Thereof Is Occupied.", [], (.fact "(D) Hearing If Residence or Portion Thereof Is Occupied."), .nonoperative, 50989⟩,
  -- If the residence or portion thereof is occupied, then the board shall, prior to issuing a finding under 105 CMR 410.650(A), and at least five calendar days after service of the notice required by 105 CMR 410.650(B), conduct a public hearing to determine whether the residence or portion thereof is unfit for human habitation and whether an order to secure and to vacate should be issued.
  ⟨.duty, "then the board", (.fact "If the residence or portion thereof is occupied"), .no, "prior to issuing a finding under 105 CMR 410.650(A), and at least five calendar days after service of the notice required by 105 CMR 410.650(B), conduct a public hearing to determine whether the residence or portion thereof is unfit for human habitation and whether an order to secure and to vacate should be issued", [], (.fact "prior to issuing a finding under 105 CMR 410.650(A), and at least five calendar days after service of the notice required by 105 CMR 410.650(B), conduct a public hearing to determine whether the residence or portion thereof is unfit for human habitation and whether an order to secure and to vacate should be issued"), .review, 50990⟩,
  -- At the hearing the occupant(s), owner, or any other affected person shall be given an opportunity to be heard, to present witnesses or documentary evidence and to show why the residence or portion thereof should or should not be found unfit for human habitation, and why an order to vacate and an order to secure should or should not be issued.
  ⟨.duty, "At the hearing the occupant(s), owner, or any other affected person", .yes, .no, "be given an opportunity to be heard, to present witnesses or documentary evidence and to show why the residence or portion thereof should or should not be found unfit for human habitation, and why an order to vacate and an order to secure should or should not be issued", [], (.fact "be given an opportunity to be heard, to present witnesses or documentary evidence and to show why the residence or portion thereof should or should not be found unfit for human habitation, and why an order to vacate and an order to secure should or should not be issued"), .review, 50991⟩,
  -- (E) Exception to Notification and Hearing Requirements.
  ⟨.statement, "", .yes, .no, "(E) Exception to Notification and Hearing Requirements.", [], (.fact "(E) Exception to Notification and Hearing Requirements."), .nonoperative, 50992⟩,
  -- If at any time the board of health determines in writing that the danger to the life or health of the occupant(s) is so immediate that no delay may be permitted, then the board of health may immediately issue a finding that an occupied residence or portion thereof is unfit for human habitation without providing the notification or hearing specified in 105 CMR 410.650(B) and (D).
  ⟨.permission, "", (.fact "If at any time the board of health determines in writing that the danger to the life or health of the occupant(s) is so immediate that no delay"), .no, "be permitted, then the board of health may immediately issue a finding that an occupied residence or portion thereof is unfit for human habitation without providing the notification or hearing specified in 105 CMR 410.650(B) and (D)", [], (.fact "be permitted, then the board of health may immediately issue a finding that an occupied residence or portion thereof is unfit for human habitation without providing the notification or hearing specified in 105 CMR 410.650(B) and (D)"), .review, 50993⟩,
  -- This emergencydetermination must include a written explanation of the conditions presenting an immediate danger.
  ⟨.duty, "This emergencydetermination", .yes, .no, "include a written explanation of the conditions presenting an immediate danger", [], (.fact "include a written explanation of the conditions presenting an immediate danger"), .draft, 50994⟩,
  -- The board of health shall send the owner and each affected person a copy of the finding of unfitness for human habitation and a copy of the determination of immediate danger, which shall include a statement advising of their right to a hearing in accordance with 105 CMR 410.800(A).
  ⟨.duty, "The board of health", .yes, .no, "send the owner and each affected person a copy of the finding of unfitness for human habitation and a copy of the determination of immediate danger, which shall include a statement advising of their right to a hearing in accordance with 105 CMR 410.800(A)", [], (.fact "send the owner and each affected person a copy of the finding of unfitness for human habitation and a copy of the determination of immediate danger, which shall include a statement advising of their right to a hearing in accordance with 105 CMR 410.800(A)"), .review, 50995⟩,
  -- (F) Condemnation, Order to Vacate, Order to Secure.
  ⟨.statement, "", .yes, .no, "(F) Condemnation, Order to Vacate, Order to Secure.", [], (.fact "(F) Condemnation, Order to Vacate, Order to Secure."), .nonoperative, 50996⟩,
  -- (1) At the same time, or at any time after the board of health issues a finding that a residence or portion thereof is unfit for human habitation, the board may issue an order condemning the residence or portion thereof and an order to vacate the residence or portion thereof, and an order requiring the owner to secure the residence or portion thereof.
  ⟨.permission, "At the same time, or at any time after the board of health issues a finding", (.fact "that a residence or portion thereof is unfit for human habitation, the board"), .no, "issue an order condemning the residence or portion thereof and an order to vacate the residence or portion thereof, and an order requiring the owner to secure the residence or portion thereof", [], (.fact "issue an order condemning the residence or portion thereof and an order to vacate the residence or portion thereof, and an order requiring the owner to secure the residence or portion thereof"), .review, 50997⟩,
  -- (2) If the residence or portion thereof which is ordered to be secured is unoccupied, and therefore no public hearing was conducted prior to the issuance of the order, then the owner or any other affected person shall have the right to request a hearing in accordance with 105 CMR 410.800 through 105 CMR 410.860.
  ⟨.duty, "and therefore no public hearing was conducted prior to the issuance of the order, then the owner or any other affected person", (.fact "If the residence or portion thereof which is ordered to be secured is unoccupied"), .no, "have the right to request a hearing in accordance with 105 CMR 410.800 through 105 CMR 410.860", [], (.fact "have the right to request a hearing in accordance with 105 CMR 410.800 through 105 CMR 410.860"), .review, 50998⟩,
  -- (3) No residence or portion thereof which is ordered to be secured shall be occupied without the prior written permission of the board of health based upon the board's written finding that the residence or portion thereof to be occupied is fit for human habitation.
  ⟨.ban, "residence or portion thereof", (.both (.fact "upon the board's written finding that the residence or portion thereof to be occupied is fit for human habitation") (.fact "which is ordered to be secured")), .no, "be occupied without the prior written permission of the board of health based", [], (.fact "be occupied without the prior written permission of the board of health based"), .review, 50999⟩,
  -- (G) Demolition. If, one year after the issuance of an order to secure, compliance with 105 CMR 410.000 has not been achieved, then the board of health may cause the residence or portion thereof to be demolished or removed provided the requirements of 105 CMR 410.800(A) have been met.
  ⟨.permission, "Demolition. one year after the issuance of an order to secure, compliance with 105 CMR 410.000 has not been achieved, then the board of health", (.fact "If"), .no, "cause the residence or portion thereof to be demolished or removed provided the requirements of 105 CMR 410.800(A) have been met", [], (.fact "cause the residence or portion thereof to be demolished or removed provided the requirements of 105 CMR 410.800(A) have been met"), .review, 51000⟩
]
def art3697 : Article := ⟨3697,"105 CMR 410.650",art3697p0⟩

-- 105 CMR 410.660 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3698p0 : Array Rule := #[
  -- (A) A reinspection to determine compliance with an existing order shall be conducted within:
  ⟨.duty, "A reinspection to determine compliance with an existing order", .yes, .no, "be conducted within", [], (.fact "be conducted within"), .review, 51001⟩,
  -- (1) 24 hours after the date for compliance of violations specified in 105 CMR 410.640(A);
  ⟨.statement, "", .yes, .no, "(1) 24 hours after the date for compliance of violations specified in 105 CMR 410.640(A);", [], (.fact "(1) 24 hours after the date for compliance of violations specified in 105 CMR 410.640(A);"), .nonoperative, 51002⟩,
  -- or (2) Seven calendar days after the date for compliance of violations specified in 105 CMR 410.640(B).
  ⟨.statement, "", .yes, .no, "or (2) Seven calendar days after the date for compliance of violations specified in 105 CMR 410.640(B).", [], (.fact "or (2) Seven calendar days after the date for compliance of violations specified in 105 CMR 410.640(B)."), .nonoperative, 51003⟩,
  -- (B) New violations identified during the conduct of the reinspection to determine compliance with an existing order shall be addressed in a new order to correct violations.
  ⟨.duty, "New violations identified during the conduct of the reinspection to determine compliance with an existing order", .yes, .no, "be addressed in a new order to correct violations", [], (.fact "be addressed in a new order to correct violations"), .review, 51004⟩,
  -- (C) The inspector shall identify, in writing, all violations corrected and those that remain uncorrected at the time of the reinspection.
  ⟨.duty, "The inspector", .yes, .no, "identify, in writing, all violations corrected and those that remain uncorrected at the time of the reinspection", [], (.fact "identify, in writing, all violations corrected and those that remain uncorrected at the time of the reinspection"), .review, 51005⟩,
  -- A verbal or written summary of the conditions noted during the reinspection shall be given to the occupant or the occupant's representative at the conclusion of the reinspection.
  ⟨.duty, "A verbal or written summary of the conditions noted during the reinspection", .yes, .no, "be given to the occupant or the occupant's representative at the conclusion of the reinspection", [], (.fact "be given to the occupant or the occupant's representative at the conclusion of the reinspection"), .review, 51006⟩,
  -- A written summary shall be provided at the time of the reinspection if requested by the occupant or the occupant's representative.
  ⟨.duty, "A written summary", (.fact "if requested by the occupant or the occupant's representative"), .no, "be provided at the time of the reinspection", [], (.fact "be provided at the time of the reinspection"), .review, 51007⟩
]
def art3698 : Article := ⟨3698,"105 CMR 410.660",art3698p0⟩

-- 105 CMR 410.670 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3699p0 : Array Rule := #[
  -- (A) Every order authorized by 105 CMR 410.000 shall:
  ⟨.duty, "Every order authorized by 105 CMR 410.000", .yes, .no, "(A) Every order authorized by 105 CMR 410.000 shall:", [], (.fact "(A) Every order authorized by 105 CMR 410.000 shall:"), .review, 51008⟩,
  -- (1) Be in writing; (2) Include a copy of the inspection report;
  ⟨.inclusion, "Be in writing; (2)", .yes, .no, "a copy of the inspection report", [], (.fact "a copy of the inspection report"), .review, 51009⟩,
  -- and (3) Include a copy of Occupants’ Legal Rights and Responsibilities issued by the Department.
  ⟨.inclusion, "and (3)", .yes, .no, "a copy of Occupants’ Legal Rights and Responsibilities issued by the Department", [], (.fact "a copy of Occupants’ Legal Rights and Responsibilities issued by the Department"), .review, 51010⟩,
  -- (B) Except as otherwise specified under the emergency provisions of 105 CMR 400.200(B), any order issued under the provisions of 105 CMR 410.000 shall:
  ⟨.duty, "any order issued under the provisions of 105 CMR 410.000", .yes, (.fact "Except as otherwise specified under the emergency provisions of 105 CMR 400.200(B)"), "(B) Except as otherwise specified under the emergency provisions of 105 CMR 400.200(B), any order issued under the provisions of 105 CMR 410.000 shall:", [], (.fact "(B) Except as otherwise specified under the emergency provisions of 105 CMR 400.200(B), any order issued under the provisions of 105 CMR 410.000 shall:"), .review, 51011⟩,
  -- (1) Include a statement of the violations, conditions, or defects identified in 105 CMR 410.630(A) and, in the case of occupied residences, a determination whether any violation(s) or conditions, or the cumulative effect of more than one violation or condition may endanger or materially impair the health, safety, or well-being of an occupant;
  ⟨.permission, "Include a statement of the violations, conditions, or defects identified in 105 CMR 410.630(A) and, in the case of occupied residences, a determination whether any violation(s) or conditions, or the cumulative effect of more than one violation or condition", .yes, .no, "endanger or materially impair the health, safety, or well-being of an occupant", [], (.fact "endanger or materially impair the health, safety, or well-being of an occupant"), .review, 51012⟩,
  -- (2) Contain notice of the right to a hearing;
  ⟨.statement, "", .yes, .no, "(2) Contain notice of the right to a hearing;", [], (.fact "(2) Contain notice of the right to a hearing;"), .nonoperative, 51013⟩,
  -- the deadline and proper procedure for requesting a hearing;
  ⟨.statement, "", .yes, .no, "the deadline and proper procedure for requesting a hearing;", [], (.fact "the deadline and proper procedure for requesting a hearing;"), .nonoperative, 51014⟩,
  -- the right to inspect and obtain copies of all relevant inspection or investigation reports, orders, notices, and other documentary information in the possession of the board of health;
  ⟨.statement, "", .yes, .no, "the right to inspect and obtain copies of all relevant inspection or investigation reports, orders, notices, and other documentary information in the possession of the board of health;", [], (.fact "the right to inspect and obtain copies of all relevant inspection or investigation reports, orders, notices, and other documentary information in the possession of the board of health;"), .nonoperative, 51015⟩,
  -- the right to be represented at the hearing;
  ⟨.statement, "", .yes, .no, "the right to be represented at the hearing;", [], (.fact "the right to be represented at the hearing;"), .nonoperative, 51016⟩,
  -- and that any affected person has a right to appear at said hearing;
  ⟨.statement, "", .yes, .no, "and that any affected person has a right to appear at said hearing;", [], (.fact "and that any affected person has a right to appear at said hearing;"), .nonoperative, 51017⟩,
  -- (3) Include the timeframe for compliance pursuant to 105 CMR 410.640;
  ⟨.inclusion, "", .yes, .no, "the timeframe for compliance pursuant to 105 CMR 410.640", [], (.fact "the timeframe for compliance pursuant to 105 CMR 410.640"), .review, 51018⟩,
  -- (4) Indicate the requirement for a reinspection(s) pursuant to 105 CMR 410.660(A) and (C);
  ⟨.statement, "", .yes, .no, "(4) Indicate the requirement for a reinspection(s) pursuant to 105 CMR 410.660(A) and (C);", [], (.fact "(4) Indicate the requirement for a reinspection(s) pursuant to 105 CMR 410.660(A) and (C);"), .nonoperative, 51019⟩,
  -- (5) Include the following statement translated into any non-English language that is spoken as a primary language by greater than 1% of the population of that community. "This is an important legal document.
  ⟨.inclusion, "", .yes, .no, "the following statement translated into any non-English language that is spoken as a primary language by greater than 1% of the population of that community. \"This is an important legal document", [], (.fact "the following statement translated into any non-English language that is spoken as a primary language by greater than 1% of the population of that community. \"This is an important legal document"), .review, 51020⟩,
  -- It may affect your rights. You should have it translated";
  ⟨.permission, "It", .yes, .no, "affect your rights. You should have it translated\"", [], (.fact "affect your rights. You should have it translated\""), .review, 51021⟩,
  -- and (6) In an order to an owner, advise the owner that the conditions which exist may permit the occupant of the residence to exercise one or more statutory remedies.
  ⟨.permission, "and (6) In an order to an owner, advise the owner", (.fact "that the conditions which exist"), .no, "permit the occupant of the residence to exercise one or more statutory remedies", [], (.fact "permit the occupant of the residence to exercise one or more statutory remedies"), .review, 51022⟩,
  -- (C) If an inspection for all the standards in 105 CMR 410.000 reveals no violation of 105 CMR 410.000, the inspector shall forward a copy of the inspection report and a letter so stating to the person responsible for correcting the violation and the affected person within seven calendar days of completion of the inspection.
  ⟨.duty, "the inspector", (.fact "If an inspection for all the standards in 105 CMR 410.000 reveals no violation of 105 CMR 410.000"), .no, "forward a copy of the inspection report and a letter so stating to the person responsible for correcting the violation and the affected person within seven calendar days of completion of the inspection", [⟨"within seven calendar days",.le,7,1,"calendar day"⟩], (.fact "forward a copy of the inspection report and a letter so stating to the person responsible for correcting the violation and the affected person within seven calendar days of completion of the inspection"), .review, 51023⟩
]
def art3699 : Article := ⟨3699,"105 CMR 410.670",art3699p0⟩

-- 105 CMR 410.680 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3700p0 : Array Rule := #[
  -- (A) All orders and notices issued under 105 CMR 410.000 shall be served on the persons responsible for correcting the violation.
  ⟨.duty, "All orders and notices issued under 105 CMR 410.000", .yes, .no, "be served on the persons responsible for correcting the violation", [], (.fact "be served on the persons responsible for correcting the violation"), .review, 51024⟩,
  -- (B) Service of all orders and/or notices on the person responsible for correcting the violation shall be served:
  ⟨.duty, "Service of all orders and/or notices on the person responsible for correcting the violation", .yes, .no, "be served", [], (.fact "be served"), .review, 51025⟩,
  -- (1) In person by a person authorized to serve civil process;
  ⟨.statement, "", .yes, .no, "(1) In person by a person authorized to serve civil process;", [], (.fact "(1) In person by a person authorized to serve civil process;"), .nonoperative, 51026⟩,
  -- (2) By a civil process server leaving a copy at the person's last and usual place of abode;
  ⟨.statement, "", .yes, .no, "(2) By a civil process server leaving a copy at the person's last and usual place of abode;", [], (.fact "(2) By a civil process server leaving a copy at the person's last and usual place of abode;"), .nonoperative, 51027⟩,
  -- (3) By sending a copy by registered or certified mail, return receipt requested;
  ⟨.statement, "", .yes, .no, "(3) By sending a copy by registered or certified mail, return receipt requested;", [], (.fact "(3) By sending a copy by registered or certified mail, return receipt requested;"), .nonoperative, 51028⟩,
  -- (4) If the person's last and usual place of abode is unknown, by posting a copy in a conspicuous place on or about the dwelling or portion thereby affected and by advertising it for at least three out of five consecutive days in one or more newspapers of general circulation within the municipality wherein the building or premises affected is situated;
  ⟨.statement, "", .yes, .no, "(4) If the person's last and usual place of abode is unknown, by posting a copy in a conspicuous place on or about the dwelling or portion thereby affected and by advertising it for at least three out of five consecutive days in one or more newspapers of general circulation within the municipality wherein the building or premises affected is situated;", [], (.fact "(4) If the person's last and usual place of abode is unknown, by posting a copy in a conspicuous place on or about the dwelling or portion thereby affected and by advertising it for at least three out of five consecutive days in one or more newspapers of general circulation within the municipality wherein the building or premises affected is situated;"), .nonoperative, 51029⟩,
  -- or (5) By a parcel delivery service that documents service with an electronic copy of a signature.
  ⟨.statement, "", .yes, .no, "or (5) By a parcel delivery service that documents service with an electronic copy of a signature.", [], (.fact "or (5) By a parcel delivery service that documents service with an electronic copy of a signature."), .nonoperative, 51030⟩,
  -- (C) A copy of every order or subsequent notice issued under the provisions of 105 CMR 410.640 or 105 CMR 410.650 to a person responsible for correcting the violation shall also be personally delivered or sent by first class mail to the affected persons, except that when a violation in a common area affects more than three dwelling units and the owner is the person responsible for correcting the violation, the notification required by 105 CMR 410.680(C) may be satisfied by posting a copy of every order or subsequent notice in a conspicuous place in or on the building.
  ⟨.duty, "A copy of every order or subsequent notice issued under the provisions of 105 CMR 410.640 or 105 CMR 410.650 to a person responsible for correcting the violation", .yes, (.fact "except that when a violation in a common area affects more than three dwelling units and the owner is the person responsible for correcting the violation, the notification required by 105 CMR 410.680(C) may be satisfied by posting a copy of every order or subsequent notice in a conspicuous place in or on the building"), "also be personally delivered or sent by first class mail to the affected persons", [], (.fact "also be personally delivered or sent by first class mail to the affected persons"), .review, 51031⟩,
  -- (D) A copy of every order or subsequent notice issued under the provisions of 105 CMR 410.650 that is served on an occupant of the affected premises shall also be personally delivered or sent by first class mail to the owner of the affected premises.
  ⟨.duty, "A copy of every order or subsequent notice issued under the provisions of 105 CMR 410.650", (.fact "that is served on an occupant of the affected premises"), .no, "also be personally delivered or sent by first class mail to the owner of the affected premises", [], (.fact "also be personally delivered or sent by first class mail to the owner of the affected premises"), .review, 51032⟩,
  -- (E) A copy of every order issued under the provisions of 105 CMR 410.650 shall also be served upon every mortgagee and lien holder of record by sending it registered or certified mail, return receipt requested, or by sending a copy using a delivery service that collects an electronic copy of a signature as proof of receipt.
  ⟨.duty, "A copy of every order issued under the provisions of 105 CMR 410.650", (.fact "upon every mortgagee and lien holder of record by sending it registered or certified mail, return receipt requested, or by sending a copy using a delivery service that collects an electronic copy of a signature as proof of receipt"), .no, "also be served", [], (.fact "also be served"), .review, 51033⟩
]
def art3700 : Article := ⟨3700,"105 CMR 410.680",art3700p0⟩

-- 105 CMR 410.700 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3701p0 : Array Rule := #[
  -- (A) The board of health shall not vary the following provisions of 105 CMR 410.000:
  ⟨.ban, "The board of health", .yes, .no, "vary the following provisions of 105 CMR 410.000", [], (.fact "vary the following provisions of 105 CMR 410.000"), .review, 51034⟩,
  -- (1) Conditions Deemed to Endanger or Materially Impair Health or Safety, required by 105 CMR 410.630(A), except as authorized in 105 CMR 410.710;
  ⟨.statement, "", .yes, .no, "(1) Conditions Deemed to Endanger or Materially Impair Health or Safety, required by 105 CMR 410.630(A), except as authorized in 105 CMR 410.710;", [], (.fact "(1) Conditions Deemed to Endanger or Materially Impair Health or Safety, required by 105 CMR 410.630(A), except as authorized in 105 CMR 410.710;"), .nonoperative, 51035⟩,
  -- (2) Alternative Housing requirements specified in 105 CMR 410.710;
  ⟨.statement, "", .yes, .no, "(2) Alternative Housing requirements specified in 105 CMR 410.710;", [], (.fact "(2) Alternative Housing requirements specified in 105 CMR 410.710;"), .nonoperative, 51036⟩,
  -- (3) Enforcement Procedures required by 105 CMR 410.600 through 105 CMR 410.930;
  ⟨.statement, "", .yes, .no, "(3) Enforcement Procedures required by 105 CMR 410.600 through 105 CMR 410.930;", [], (.fact "(3) Enforcement Procedures required by 105 CMR 410.600 through 105 CMR 410.930;"), .nonoperative, 51037⟩,
  -- (4) Submetering of Water and Sewer, required by 105 CMR 410.130(C), (D) and (E);
  ⟨.statement, "", .yes, .no, "(4) Submetering of Water and Sewer, required by 105 CMR 410.130(C), (D) and (E);", [], (.fact "(4) Submetering of Water and Sewer, required by 105 CMR 410.130(C), (D) and (E);"), .nonoperative, 51038⟩,
  -- (5) Any regulatory provision that is governed by the authority of another regulatory agency;
  ⟨.scope, "Any regulatory provision", (.fact "that"), .no, "the authority of another regulatory agency", [], (.fact "the authority of another regulatory agency"), .review, 51039⟩,
  -- or (6) Any regulatory provision that is required by law.
  ⟨.statement, "", .yes, .no, "or (6) Any regulatory provision that is required by law.", [], (.fact "or (6) Any regulatory provision that is required by law."), .nonoperative, 51040⟩,
  -- (B) The board of health may vary the application of any provision of 105 CMR 410.000, except those conditions listed in 105 CMR 410.700(A), when:
  ⟨.permission, "The board of health", .yes, (.fact "except those conditions listed in 105 CMR 410.700(A), when"), "vary the application of any provision of 105 CMR 410.000", [], (.fact "vary the application of any provision of 105 CMR 410.000"), .review, 51041⟩,
  -- (1) The enforcement thereof would do manifest injustice;
  ⟨.statement, "", .yes, .no, "(1) The enforcement thereof would do manifest injustice;", [], (.fact "(1) The enforcement thereof would do manifest injustice;"), .nonoperative, 51042⟩,
  -- (2) The applicant has proved the same degree of protection required under 105 CMR 410.000 can be achieved without strict application of the particular provision(s);
  ⟨.statement, "", .yes, .no, "(2) The applicant has proved the same degree of protection required under 105 CMR 410.000 can be achieved without strict application of the particular provision(s);", [], (.fact "(2) The applicant has proved the same degree of protection required under 105 CMR 410.000 can be achieved without strict application of the particular provision(s);"), .nonoperative, 51043⟩,
  -- (3) When insurance is utilized, the applicant has provided written confirmation from the insurance carrier confirming the continuation of full coverage(s) if the minimum health and safety provision(s) are varied;
  ⟨.statement, "", .yes, .no, "(3) When insurance is utilized, the applicant has provided written confirmation from the insurance carrier confirming the continuation of full coverage(s) if the minimum health and safety provision(s) are varied;", [], (.fact "(3) When insurance is utilized, the applicant has provided written confirmation from the insurance carrier confirming the continuation of full coverage(s) if the minimum health and safety provision(s) are varied;"), .nonoperative, 51044⟩,
  -- (4) The decision of the board of health does not conflict with the spirit of these minimum standards or any other applicable statute, code, or regulation;
  ⟨.statement, "", .yes, .no, "(4) The decision of the board of health does not conflict with the spirit of these minimum standards or any other applicable statute, code, or regulation;", [], (.fact "(4) The decision of the board of health does not conflict with the spirit of these minimum standards or any other applicable statute, code, or regulation;"), .nonoperative, 51045⟩,
  -- (5) All affected persons have been notified in writing of the date, time, and place of a hearing to consider the variance;
  ⟨.statement, "", .yes, .no, "(5) All affected persons have been notified in writing of the date, time, and place of a hearing to consider the variance;", [], (.fact "(5) All affected persons have been notified in writing of the date, time, and place of a hearing to consider the variance;"), .nonoperative, 51046⟩,
  -- (6) All affected persons have been given the opportunity to be heard to show why the variance should or should not be granted;
  ⟨.procedure, "All affected persons have been given the opportunity to be heard to show why the variance", .yes, .no, "or should not be granted", [], (.fact "or should not be granted"), .review, 51047⟩,
  -- and (7) The petitioner is notified within three calendar days of the board's decision to grant the variance.
  ⟨.statement, "", .yes, .no, "and (7) The petitioner is notified within three calendar days of the board's decision to grant the variance.", [], (.fact "and (7) The petitioner is notified within three calendar days of the board's decision to grant the variance."), .nonoperative, 51048⟩,
  -- (C) Any variance granted by the board of health shall be in writing and shall include:
  ⟨.duty, "Any variance granted by the board of health", .yes, .no, "be in writing and shall include", [], (.both (.fact "be in writing") (.fact "include")), .review, 51049⟩,
  -- (1) The factors determining that the enforcement of this provision in 105 CMR 410.000 would be a manifest injustice;
  ⟨.statement, "", .yes, .no, "(1) The factors determining that the enforcement of this provision in 105 CMR 410.000 would be a manifest injustice;", [], (.fact "(1) The factors determining that the enforcement of this provision in 105 CMR 410.000 would be a manifest injustice;"), .nonoperative, 51050⟩,
  -- (2) The measures the petitioner will incorporate to ensure equal or greater protection of the health and safety of the occupants as provided by 105 CMR 410.000;
  ⟨.procedure, "The measures the petitioner", .yes, .no, "incorporate to ensure equal or greater protection of the health and safety of the occupants as provided by 105 CMR 410.000", [], (.fact "incorporate to ensure equal or greater protection of the health and safety of the occupants as provided by 105 CMR 410.000"), .review, 51051⟩,
  -- and (3) The date of expiration of the variance.
  ⟨.statement, "", .yes, .no, "and (3) The date of expiration of the variance.", [], (.fact "and (3) The date of expiration of the variance."), .nonoperative, 51052⟩,
  -- (D) The variance shall be: (1) Made available to the Director of the Community Sanitation Program at the Department by request;
  ⟨.duty, "The variance", .yes, .no, "be: (1) Made available to the Director of the Community Sanitation Program at the Department by request", [], (.fact "be: (1) Made available to the Director of the Community Sanitation Program at the Department by request"), .review, 51053⟩,
  -- (2) Made available to the public at all reasonable hours in the office of the clerk of the city or town, or in the office of the board of health;
  ⟨.statement, "", .yes, .no, "(2) Made available to the public at all reasonable hours in the office of the clerk of the city or town, or in the office of the board of health;", [], (.fact "(2) Made available to the public at all reasonable hours in the office of the clerk of the city or town, or in the office of the board of health;"), .nonoperative, 51054⟩,
  -- (3) Provided to all affected persons by the owner and attached to the rental agreement for new tenancies created while the variance is in effect;
  ⟨.statement, "", .yes, .no, "(3) Provided to all affected persons by the owner and attached to the rental agreement for new tenancies created while the variance is in effect;", [], (.fact "(3) Provided to all affected persons by the owner and attached to the rental agreement for new tenancies created while the variance is in effect;"), .nonoperative, 51055⟩,
  -- and (4) Filed by the owner in the registry of deeds for the county or appropriate district thereof, in which the residence is located.
  ⟨.statement, "", .yes, .no, "and (4) Filed by the owner in the registry of deeds for the county or appropriate district thereof, in which the residence is located.", [], (.fact "and (4) Filed by the owner in the registry of deeds for the county or appropriate district thereof, in which the residence is located."), .nonoperative, 51056⟩,
  -- (E) Any variance or other modification authorized to be made by 105 CMR 410.000 may be subject to such qualification, revocation, suspension or expiration as the board of health expresses in its approval.
  ⟨.permission, "Any variance or other modification authorized to be made by 105 CMR 410.000", (.fact "subject to such qualification, revocation, suspension or expiration as the board of health expresses in its approval"), .no, "be", [], (.fact "be"), .review, 51057⟩
]
def art3701p1 : Array Rule := #[
  -- (F) A variance or other modification authorized to be made by 105 CMR 410.000 may otherwise be revoked, modified, or suspended in whole or in part, only after the owners and affected persons have been notified in writing and have been given an opportunity to be heard, in accordance with the requirements of 105 CMR 410.800 through 105 CMR 410.860.
  ⟨.permission, "A variance or other modification authorized to be made by 105 CMR 410.000", .yes, .no, "otherwise be revoked, modified, or suspended in whole or in part, only after the owners and affected persons have been notified in writing and have been given an opportunity to be heard, in accordance with the requirements of 105 CMR 410.800 through 105 CMR 410.860", [], (.fact "otherwise be revoked, modified, or suspended in whole or in part, only after the owners and affected persons have been notified in writing and have been given an opportunity to be heard, in accordance with the requirements of 105 CMR 410.800 through 105 CMR 410.860"), .review, 51058⟩,
  -- (G) A variance from 105 CMR 410.270 may be granted only in writing by the Massachusetts State Building Code Commissioner when in their opinion, other security measures are in force which adequately protect the occupants(s) of such residence.
  ⟨.permission, "A variance from 105 CMR 410.270", (.fact "when in their opinion, other security measures are in force which adequately protect the occupants(s) of such residence"), .no, "be granted only in writing by the Massachusetts State Building Code Commissioner", [], (.fact "be granted only in writing by the Massachusetts State Building Code Commissioner"), .review, 51059⟩,
  -- (M.G.L. c. 143, § 3R.) (H) A variance granted by the board of health shall be in effect only upon meeting the requirements established in 105 CMR 410.700(A) through (D).
  ⟨.duty, "(M.G.L. c. 143, § 3R.) (H) A variance granted by the board of health", (.fact "upon meeting the requirements established in 105 CMR 410.700(A) through (D)"), .no, "be in effect only", [], (.fact "be in effect only"), .review, 51060⟩,
  -- (I) An owner may request that the variance be renewed by submitting to the board of health, at least 30 calendar days prior to expiration, a written request that contains a statement of any relevant changes to the conditions of the residence since the original variance request or most recent renewal.
  ⟨.permission, "An owner", .yes, .no, "request that the variance be renewed by submitting to the board of health, at least 30 calendar days prior to expiration, a written request that contains a statement of any relevant changes to the conditions of the residence since the original variance request or most recent renewal", [], (.fact "request that the variance be renewed by submitting to the board of health, at least 30 calendar days prior to expiration, a written request that contains a statement of any relevant changes to the conditions of the residence since the original variance request or most recent renewal"), .review, 51061⟩,
  -- The board of health may conduct an inspection of the residence prior to issuing its decision.
  ⟨.permission, "The board of health", .yes, .no, "conduct an inspection of the residence prior to issuing its decision", [], (.fact "conduct an inspection of the residence prior to issuing its decision"), .draft, 51062⟩,
  -- If the board of health finds that the health and safety of the occupants and general public will not be compromised, it may renew the variance in writing.
  ⟨.permission, "it", (.fact "If the board of health finds that the health and safety of the occupants and general public will not be compromised"), .no, "renew the variance in writing", [], (.fact "renew the variance in writing"), .review, 51063⟩,
  -- The notification requirements of 105 CMR 410.700(D) shall be followed for each variance renewal.
  ⟨.duty, "The notification requirements of 105 CMR 410.700(D)", .yes, .no, "be followed for each variance renewal", [], (.fact "be followed for each variance renewal"), .review, 51064⟩
]
def art3701 : Article := ⟨3701,"105 CMR 410.700",(art3701p0 ++ art3701p1)⟩

-- 105 CMR 410.710 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3702p0 : Array Rule := #[
  -- (A) The board of health may approve alternative housing that does not meet one or more of the following requirements of 105 CMR 410.000 in single-family residences or owner-occupied dwelling units:
  ⟨.permission, "The board of health", .yes, .no, "approve alternative housing that does not meet one or more of the following requirements of 105 CMR 410.000 in single-family residences or owner-occupied dwelling units", [], (.fact "approve alternative housing that does not meet one or more of the following requirements of 105 CMR 410.000 in single-family residences or owner-occupied dwelling units"), .review, 51065⟩,
  -- (1) Electrical service required by 105 CMR 410.300 and 105 CMR 410.320;
  ⟨.statement, "", .yes, .no, "(1) Electrical service required by 105 CMR 410.300 and 105 CMR 410.320;", [], (.fact "(1) Electrical service required by 105 CMR 410.300 and 105 CMR 410.320;"), .nonoperative, 51066⟩,
  -- (2) Plumbed system for the delivery of hot and cold running water required by 105 CMR 410.130, 105 CMR 410.140, and 105 CMR 410.150;
  ⟨.statement, "", .yes, .no, "(2) Plumbed system for the delivery of hot and cold running water required by 105 CMR 410.130, 105 CMR 410.140, and 105 CMR 410.150;", [], (.fact "(2) Plumbed system for the delivery of hot and cold running water required by 105 CMR 410.130, 105 CMR 410.140, and 105 CMR 410.150;"), .nonoperative, 51067⟩,
  -- (3) Heating system required by 105 CMR 410.160 that is capable of meeting the requirements of 105 CMR 410.180;
  ⟨.statement, "", .yes, .no, "(3) Heating system required by 105 CMR 410.160 that is capable of meeting the requirements of 105 CMR 410.180;", [], (.fact "(3) Heating system required by 105 CMR 410.160 that is capable of meeting the requirements of 105 CMR 410.180;"), .nonoperative, 51068⟩,
  -- (4) Sanitary drainage system required by 105 CMR 410.130 provided the following approved systems are installed:
  ⟨.statement, "", .yes, .no, "(4) Sanitary drainage system required by 105 CMR 410.130 provided the following approved systems are installed:", [], (.fact "(4) Sanitary drainage system required by 105 CMR 410.130 provided the following approved systems are installed:"), .nonoperative, 51069⟩,
  -- (a) A toilet capable of incinerating or composting waste;
  ⟨.statement, "", .yes, .no, "(a) A toilet capable of incinerating or composting waste;", [], (.fact "(a) A toilet capable of incinerating or composting waste;"), .nonoperative, 51070⟩,
  -- and (b) A grey water system; or (5) Minimum square footage required by 105 CMR 410.420(D).
  ⟨.statement, "", .yes, .no, "and (b) A grey water system; or (5) Minimum square footage required by 105 CMR 410.420(D).", [], (.fact "and (b) A grey water system; or (5) Minimum square footage required by 105 CMR 410.420(D)."), .nonoperative, 51071⟩,
  -- (B) An owner shall apply to the board of health for a permit to occupy alternative housing.
  ⟨.construction, "An owner", .yes, .no, "apply to the board of health for a permit to occupy alternative housing", [], (.fact "apply to the board of health for a permit to occupy alternative housing"), .review, 51072⟩,
  -- An application for alternative housing must include the following:
  ⟨.duty, "An application for alternative housing", .yes, .no, "include the following", [], (.fact "include the following"), .review, 51073⟩,
  -- (1) A detailed plan of alternative energy and other provisions that will provide comparable measures to protect the health and safety of the occupants and that demonstrate that the same degree of protection required under 105 CMR 410.000 can be achieved without strict application of the particular provision;
  ⟨.procedure, "A detailed plan of alternative energy and other provisions", (.fact "that"), .no, "provide comparable measures to protect the health and safety of the occupants and that demonstrate that the same degree of protection required under 105 CMR 410.000 can be achieved without strict application of the particular provision", [], (.fact "provide comparable measures to protect the health and safety of the occupants and that demonstrate that the same degree of protection required under 105 CMR 410.000 can be achieved without strict application of the particular provision"), .review, 51074⟩,
  -- (2) A draft deed restriction that the owner will record with the Registry of Deeds upon approval of a permit for alternative housing that indicates that the property has an alternative housing permit pursuant to 105 CMR 410.710(D) and that upon transfer of ownership or occupancy the property must comply with all requirements in 105 CMR 410.000, unless a new permit is issued by the board of health;
  ⟨.duty, "A draft deed restriction", (.both (.fact "upon approval of a permit for alternative housing that indicates that the property has an alternative housing permit pursuant to 105 CMR 410.710(D) and that upon transfer of ownership or occupancy the property") (.fact "that the owner will record with the Registry of Deeds")), (.fact "unless a new permit is issued by the board of health"), "comply with all requirements in 105 CMR 410.000", [], (.fact "comply with all requirements in 105 CMR 410.000"), .review, 51075⟩,
  -- (3) A signed, written statement by the owner that the residence subject to the alternative housing permit will only be used as owner occupied property and that the owner understands that the permit will be nullified if the property changes occupancy or is offered or used as a rental;
  ⟨.procedure, "A signed, written statement by the owner", (.both (.fact "subject to the alternative housing permit") (.both (.fact "if the property changes occupancy or is offered or used as a rental") (.fact "that the residence"))), .no, "only be used as owner occupied property and that the owner understands that the permit will be nullified", [], (.fact "only be used as owner occupied property and that the owner understands that the permit will be nullified"), .review, 51076⟩,
  -- (4) Documentation that any necessary variances have been obtained from other regulatory agencies when an exemption would also violate another state regulatory code;
  ⟨.statement, "", .yes, .no, "(4) Documentation that any necessary variances have been obtained from other regulatory agencies when an exemption would also violate another state regulatory code;", [], (.fact "(4) Documentation that any necessary variances have been obtained from other regulatory agencies when an exemption would also violate another state regulatory code;"), .nonoperative, 51077⟩,
  -- and (5) Payment of any applicable fee set by the board of health.
  ⟨.statement, "", .yes, .no, "and (5) Payment of any applicable fee set by the board of health.", [], (.fact "and (5) Payment of any applicable fee set by the board of health."), .nonoperative, 51078⟩,
  -- (C) Upon receipt of an application for alternative housing, the board of health shall schedule a public hearing within 30 calendar days.
  ⟨.duty, "the board of health", (.fact "Upon receipt of an application for alternative housing"), .no, "schedule a public hearing within 30 calendar days", [⟨"within 30 calendar days",.le,30,1,"calendar day"⟩], (.both (.fact "schedule a public hearing") (.quantity "elapsed | within 30 calendar days" ⟨"within 30 calendar days",.le,30,1,"calendar day"⟩)), .review, 51079⟩,
  -- The applicant shall provide to the board of health verification of notice to all abutters, as defined in M.G.L. 40A, § 11, of the date, time, and location of said hearing.
  ⟨.duty, "The applicant", .yes, .no, "provide to the board of health verification of notice to all abutters, as defined in M.G.L. 40A, § 11, of the date, time, and location of said hearing", [], (.fact "provide to the board of health verification of notice to all abutters, as defined in M.G.L. 40A, § 11, of the date, time, and location of said hearing"), .review, 51080⟩,
  -- (D) Following the hearing, the board of health shall issue a written decision as to whether to grant or deny the alternative housing permit and a statement regarding the rationale for the decision.
  ⟨.duty, "Following the hearing, the board of health", .yes, .no, "issue a written decision as to whether to grant or deny the alternative housing permit and a statement regarding the rationale for the decision", [], (.fact "issue a written decision as to whether to grant or deny the alternative housing permit and a statement regarding the rationale for the decision"), .review, 51081⟩,
  -- A grant of approval shall be provisional pending a comprehensive inspection by the board of health, and may contain any conditions deemed necessary by the board of health to protect the health and safety of the occupants.
  ⟨.duty, "A grant of approval", .yes, .no, "be provisional pending a comprehensive inspection by the board of health, and may contain any conditions deemed necessary by the board of health to protect the health and safety of the occupants", [], (.fact "be provisional pending a comprehensive inspection by the board of health, and may contain any conditions deemed necessary by the board of health to protect the health and safety of the occupants"), .review, 51082⟩,
  -- (E) Upon final approval of an alternative housing permit:
  ⟨.statement, "", .yes, .no, "(E) Upon final approval of an alternative housing permit:", [], (.fact "(E) Upon final approval of an alternative housing permit:"), .nonoperative, 51083⟩,
  -- (1) The board of health shall submit a copy of the permit to the Director of the Community Sanitation Program within seven calendar days;
  ⟨.duty, "The board of health", .yes, .no, "submit a copy of the permit to the Director of the Community Sanitation Program within seven calendar days", [⟨"within seven calendar days",.le,7,1,"calendar day"⟩], (.both (.fact "submit a copy of the permit to the Director of the Community Sanitation Program") (.quantity "elapsed | within seven calendar days" ⟨"within seven calendar days",.le,7,1,"calendar day"⟩)), .review, 51084⟩,
  -- (2) The owner shall record at the Registry of Deeds for the city or town where the residence is located a deed restriction as approved by the board of health;
  ⟨.duty, "The owner", (.fact "where the residence is located a deed restriction as approved by the board of health"), .no, "record at the Registry of Deeds for the city or town", [], (.fact "record at the Registry of Deeds for the city or town"), .review, 51085⟩,
  -- (3) The owner shall submit a copy of the record of the deed restriction to the board of health once available;
  ⟨.duty, "The owner", .yes, .no, "submit a copy of the record of the deed restriction to the board of health once available", [], (.fact "submit a copy of the record of the deed restriction to the board of health once available"), .review, 51086⟩,
  -- and (4) Said permit shall not go into effect until the deed restriction has been recorded at the Registry of Deeds.
  ⟨.ban, "and (4) Said permit", .yes, .no, "go into effect until the deed restriction has been recorded at the Registry of Deeds", [], (.fact "go into effect until the deed restriction has been recorded at the Registry of Deeds"), .review, 51087⟩,
  -- (F) The alternative housing permit shall be valid until such time as modifications subject to the terms of the permit are made to the property or ownership of the property changes.
  ⟨.construction, "The alternative housing permit", (.fact "subject to the terms of the permit are made to the property or ownership of the property changes"), .no, "be valid until such time as modifications", [], (.fact "be valid until such time as modifications"), .review, 51088⟩
]
def art3702p1 : Array Rule := #[
  -- Modifications subject to the terms of the permit require resubmission of the permit request.
  ⟨.statement, "", .yes, .no, "Modifications subject to the terms of the permit require resubmission of the permit request.", [], (.fact "Modifications subject to the terms of the permit require resubmission of the permit request."), .nonoperative, 51089⟩,
  -- Failure to do so will result in the revocation of the permit.
  ⟨.procedure, "Failure to do so", .yes, .no, "result in the revocation of the permit", [], (.fact "result in the revocation of the permit"), .review, 51090⟩,
  -- Prior to permit modification, the board of health may conduct an inspection of the residence.
  ⟨.permission, "Prior to permit modification, the board of health", .yes, .no, "conduct an inspection of the residence", [], (.fact "conduct an inspection of the residence"), .draft, 51091⟩,
  -- (G) An alternative housing permit may be modified or revoked by the board of health for any alleged violation of the terms of the permit or any other reason necessary to protect the health and safety of the occupants only after notice to the owner and an opportunity to be heard in accordance with the requirements for an order and hearing as required by 105 CMR 410.800 through 105 CMR 410.860.
  ⟨.permission, "An alternative housing permit", .yes, .no, "be modified or revoked by the board of health for any alleged violation of the terms of the permit or any other reason necessary to protect the health and safety of the occupants only after notice to the owner and an opportunity to be heard in accordance with the requirements for an order and hearing as required by 105 CMR 410.800 through 105 CMR 410.860", [], (.fact "be modified or revoked by the board of health for any alleged violation of the terms of the permit or any other reason necessary to protect the health and safety of the occupants only after notice to the owner and an opportunity to be heard in accordance with the requirements for an order and hearing as required by 105 CMR 410.800 through 105 CMR 410.860"), .review, 51092⟩,
  -- The board of health shall submit a copy of the modification or revocation to the Director of the Community Sanitation Program within seven calendar days.
  ⟨.duty, "The board of health", .yes, .no, "submit a copy of the modification or revocation to the Director of the Community Sanitation Program within seven calendar days", [⟨"within seven calendar days",.le,7,1,"calendar day"⟩], (.fact "submit a copy of the modification or revocation to the Director of the Community Sanitation Program within seven calendar days"), .review, 51093⟩
]
def art3702 : Article := ⟨3702,"105 CMR 410.710",(art3702p0 ++ art3702p1)⟩

-- 105 CMR 410.800 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3703p0 : Array Rule := #[
  -- Unless otherwise specified in 105 CMR 410.000, the following persons may request a hearing before the board of health by filing a written petition:
  ⟨.permission, "the following persons", .yes, (.fact "Unless otherwise specified in 105 CMR 410.000"), "request a hearing before the board of health by filing a written petition", [], (.fact "request a hearing before the board of health by filing a written petition"), .review, 51094⟩,
  -- (A) Any person or persons upon whom any order or notice has been served and all affected persons, pursuant to 105 CMR 410.000 (except for an order issued after the requirements of 105 CMR 410.650 have been satisfied) provided, such petition must be filed within seven calendar days after the day the order was served;
  ⟨.duty, "Any person or persons pursuant to 105 CMR 410.000 ( such petition", (.fact "upon whom any order or notice has been served and all affected persons"), (.fact "except for an order issued after the requirements of 105 CMR 410.650 have been satisfied) provided"), "be filed within seven calendar days after the day the order was served", [⟨"within seven calendar days",.le,7,1,"calendar day"⟩], (.both (.fact "be filed") (.quantity "elapsed | within seven calendar days after the day the order was served" ⟨"within seven calendar days",.le,7,1,"calendar day"⟩)), .review, 51095⟩,
  -- (B) Any person aggrieved by the failure of any inspector(s) or other personnel of the board of health:
  ⟨.statement, "", .yes, .no, "(B) Any person aggrieved by the failure of any inspector(s) or other personnel of the board of health:", [], (.fact "(B) Any person aggrieved by the failure of any inspector(s) or other personnel of the board of health:"), .nonoperative, 51096⟩,
  -- (1) To inspect upon request any premises as required by 105 CMR 410.000;
  ⟨.statement, "", .yes, .no, "(1) To inspect upon request any premises as required by 105 CMR 410.000;", [], (.fact "(1) To inspect upon request any premises as required by 105 CMR 410.000;"), .nonoperative, 51097⟩,
  -- provided, such petition must be filed within 30 calendar days after such inspection was requested;
  ⟨.duty, "provided, such petition", .yes, .no, "be filed within 30 calendar days after such inspection was requested", [⟨"within 30 calendar days",.le,30,1,"calendar day"⟩], (.both (.fact "be filed") (.quantity "elapsed | within 30 calendar days after such inspection was requested" ⟨"within 30 calendar days",.le,30,1,"calendar day"⟩)), .review, 51098⟩,
  -- (2) To issue a report on an inspection as required by 105 CMR 410.000;
  ⟨.statement, "", .yes, .no, "(2) To issue a report on an inspection as required by 105 CMR 410.000;", [], (.fact "(2) To issue a report on an inspection as required by 105 CMR 410.000;"), .nonoperative, 51099⟩,
  -- provided, such petition must be filed within 30 calendar days after the inspection;
  ⟨.duty, "provided, such petition", .yes, .no, "be filed within 30 calendar days after the inspection", [⟨"within 30 calendar days",.le,30,1,"calendar day"⟩], (.both (.fact "be filed") (.quantity "elapsed | within 30 calendar days after the inspection" ⟨"within 30 calendar days",.le,30,1,"calendar day"⟩)), .review, 51100⟩,
  -- (3) To find after an inspection violations of 105 CMR 410.000 when such violations are claimed to exist or to certify that a violation or combination of violations may endanger or materially impair the health or safety, and well-being of the occupants of the premises;
  ⟨.permission, "To find after an inspection violations of 105 CMR 410.000", (.fact "when such violations are claimed to exist or to certify that a violation or combination of violations"), .no, "endanger or materially impair the health or safety, and well-being of the occupants of the premises", [], (.fact "endanger or materially impair the health or safety, and well-being of the occupants of the premises"), .review, 51101⟩,
  -- provided, such petition must be filed within 30 calendar days after receipt of the inspection report;
  ⟨.duty, "provided, such petition", .yes, .no, "be filed within 30 calendar days after receipt of the inspection report", [⟨"within 30 calendar days",.le,30,1,"calendar day"⟩], (.both (.fact "be filed") (.quantity "elapsed | within 30 calendar days after receipt of the inspection report" ⟨"within 30 calendar days",.le,30,1,"calendar day"⟩)), .review, 51102⟩,
  -- (4) To issue an order as required by 105 CMR 410.640;
  ⟨.statement, "", .yes, .no, "(4) To issue an order as required by 105 CMR 410.640;", [], (.fact "(4) To issue an order as required by 105 CMR 410.640;"), .nonoperative, 51103⟩,
  -- provided that such petition must be filed within 30 calendar days after receipt of the inspection report;
  ⟨.duty, "", (.fact "provided that such petition"), .no, "be filed within 30 calendar days after receipt of the inspection report", [⟨"within 30 calendar days",.le,30,1,"calendar day"⟩], (.fact "be filed within 30 calendar days after receipt of the inspection report"), .review, 51104⟩,
  -- (5) To enforce the provisions of 105 CMR 410.000 pursuant to M.G.L. c. 111, § 127A;
  ⟨.statement, "", .yes, .no, "(5) To enforce the provisions of 105 CMR 410.000 pursuant to M.G.L. c. 111, § 127A;", [], (.fact "(5) To enforce the provisions of 105 CMR 410.000 pursuant to M.G.L. c. 111, § 127A;"), .nonoperative, 51105⟩,
  -- provided such petition must be filed within 45 calendar days after receipt of the order;
  ⟨.duty, "provided such petition", .yes, .no, "be filed within 45 calendar days after receipt of the order", [⟨"within 45 calendar days",.le,45,1,"calendar day"⟩], (.both (.fact "be filed") (.quantity "elapsed | within 45 calendar days after receipt of the order" ⟨"within 45 calendar days",.le,45,1,"calendar day"⟩)), .review, 51106⟩,
  -- or (6) To follow the provisions of 105 CMR 410.700 in the approval of a variance;
  ⟨.statement, "", .yes, .no, "or (6) To follow the provisions of 105 CMR 410.700 in the approval of a variance;", [], (.fact "or (6) To follow the provisions of 105 CMR 410.700 in the approval of a variance;"), .nonoperative, 51107⟩,
  -- provided such petition must be filed within 30 calendar days of the board of health's grant of the variance.
  ⟨.duty, "provided such petition", .yes, .no, "be filed within 30 calendar days of the board of health's grant of the variance", [⟨"within 30 calendar days",.le,30,1,"calendar day"⟩], (.both (.fact "be filed") (.quantity "elapsed | within 30 calendar days of the board of health's grant of the variance" ⟨"within 30 calendar days",.le,30,1,"calendar day"⟩)), .review, 51108⟩
]
def art3703 : Article := ⟨3703,"105 CMR 410.800",art3703p0⟩

-- 105 CMR 410.810 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3704p0 : Array Rule := #[
  -- (A) Upon receipt of a petition, the board of health shall inform the petitioner and other affected persons in writing of the date, time and place of the hearing and of their right to inspect and copy the board of health's file concerning the matter to be heard.
  ⟨.duty, "the board of health", (.fact "Upon receipt of a petition"), .no, "inform the petitioner and other affected persons in writing of the date, time and place of the hearing and of their right to inspect and copy the board of health's file concerning the matter to be heard", [], (.fact "inform the petitioner and other affected persons in writing of the date, time and place of the hearing and of their right to inspect and copy the board of health's file concerning the matter to be heard"), .review, 51109⟩,
  -- (B) If a written petition for a hearing is not filed with the board of health within the appropriate time provided for in 105 CMR 410.800, the right to a hearing is waived.
  ⟨.exceptionRule, "the right to a hearing", (.fact "If a written petition for a hearing is not filed with the board of health within the appropriate time provided for in 105 CMR 410.800"), .no, "(B) If a written petition for a hearing is not filed with the board of health within the appropriate time provided for in 105 CMR 410.800, the right to a hearing is waived.", [], (.fact "(B) If a written petition for a hearing is not filed with the board of health within the appropriate time provided for in 105 CMR 410.800, the right to a hearing is waived."), .review, 51110⟩
]
def art3704 : Article := ⟨3704,"105 CMR 410.810",art3704p0⟩

-- 105 CMR 410.820 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3705p0 : Array Rule := #[
  -- The hearing shall be commenced no later than 14 calendar days from the date of receipt of the petition for a hearing.
  ⟨.duty, "The hearing", .yes, .no, "be commenced no later than 14 calendar days from the date of receipt of the petition for a hearing", [⟨"no later than 14 calendar days",.le,14,1,"calendar day"⟩], (.both (.fact "be commenced") (.quantity "elapsed | no later than 14 calendar days from the date of receipt of the petition for a hearing" ⟨"no later than 14 calendar days",.le,14,1,"calendar day"⟩)), .review, 51111⟩,
  -- Failure to hold a hearing within the time period specified in 105 CMR 410.820 shall not affect the validity of any order.
  ⟨.ban, "Failure to hold a hearing within the time period specified in 105 CMR 410.820", .yes, .no, "affect the validity of any order", [], (.fact "affect the validity of any order"), .review, 51112⟩
]
def art3705 : Article := ⟨3705,"105 CMR 410.820",art3705p0⟩

-- 105 CMR 410.830 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3706p0 : Array Rule := #[
  -- At the hearing the petitioner and other affected persons shall be given an opportunity to be heard, to present witnesses or documentary evidence, and to show why an order should be modified or withdrawn, or why a residence should not be condemned, vacated, or demolished or why an action or failure to act by an inspector or other personnel of the board of health should be reconsidered, rescinded, or ordered.
  ⟨.duty, "At the hearing the petitioner and other affected persons", .yes, .no, "be given an opportunity to be heard, to present witnesses or documentary evidence, and to show why an order should be modified or withdrawn, or why a residence should not be condemned, vacated, or demolished or why an action or failure to act by an inspector or other personnel of the board of health should be reconsidered, rescinded, or ordered", [], (.fact "be given an opportunity to be heard, to present witnesses or documentary evidence, and to show why an order should be modified or withdrawn, or why a residence should not be condemned, vacated, or demolished or why an action or failure to act by an inspector or other personnel of the board of health should be reconsidered, rescinded, or ordered"), .review, 51113⟩,
  -- 410. 840: Final Decision after Hearing;
  ⟨.statement, "", .yes, .no, "410. 840: Final Decision after Hearing;", [], (.fact "410. 840: Final Decision after Hearing;"), .nonoperative, 51114⟩,
  -- Failure to Comply with Final Order The board of health shall notify the petitioner and all affected persons in writing of its decision to sustain, modify, or withdraw the order within five calendar days after the conclusion of the hearing.
  ⟨.duty, "Failure to Comply with Final Order The board of health", .yes, .no, "notify the petitioner and all affected persons in writing of its decision to sustain, modify, or withdraw the order within five calendar days after the conclusion of the hearing", [⟨"within five calendar days",.le,5,1,"calendar day"⟩], (.fact "notify the petitioner and all affected persons in writing of its decision to sustain, modify, or withdraw the order within five calendar days after the conclusion of the hearing"), .review, 51115⟩,
  -- (A) If the board of health sustains or modifies the order, it shall be carried out within the time period allotted in the original order or in the modification.
  ⟨.duty, "it", (.fact "If the board of health sustains or modifies the order"), .no, "be carried out within the time period allotted in the original order or in the modification", [], (.fact "be carried out within the time period allotted in the original order or in the modification"), .review, 51116⟩,
  -- (B) If after a hearing the order has been sustained in whole or part, each day's failure to comply with the order as issued or modified shall constitute an additional offense.
  ⟨.construction, "each day's failure to comply with the order as issued or modified", (.fact "If after a hearing the order has been sustained in whole or part"), .no, "constitute an additional offense", [], (.fact "constitute an additional offense"), .review, 51117⟩
]
def art3706 : Article := ⟨3706,"105 CMR 410.830",art3706p0⟩

-- 105 CMR 410.840 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3707p0 : Array Rule := #[
  -- 410.850: Official Hearing Record 410.860: Appeal of Final Decisions 410.900: Condemnation, Placarding and Vacating Residences 410.910: Penalties for Interference with Inspections 410.920: Penalty for Failure to Comply with Order 410.930: Penalty for Other Offenses 410.940: Correction of Violations by Board of Health;
  ⟨.statement, "", .yes, .no, "410.850: Official Hearing Record 410.860: Appeal of Final Decisions 410.900: Condemnation, Placarding and Vacating Residences 410.910: Penalties for Interference with Inspections 410.920: Penalty for Failure to Comply with Order 410.930: Penalty for Other Offenses 410.940: Correction of Violations by Board of Health;", [], (.fact "410.850: Official Hearing Record 410.860: Appeal of Final Decisions 410.900: Condemnation, Placarding and Vacating Residences 410.910: Penalties for Interference with Inspections 410.920: Penalty for Failure to Comply with Order 410.930: Penalty for Other Offenses 410.940: Correction of Violations by Board of Health;"), .nonoperative, 51118⟩,
  -- Expenses 410.950: Severability
  ⟨.statement, "", .yes, .no, "Expenses 410.950: Severability", [], (.fact "Expenses 410.950: Severability"), .nonoperative, 51119⟩
]
def art3707 : Article := ⟨3707,"105 CMR 410.840",art3707p0⟩

-- 105 CMR 410.850 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3708p0 : Array Rule := #[
  -- Every notice, order, or other record prepared by the board of health in connection with the hearing shall be entered as a matter of public record in the office of the clerk of the city or town, or in the office of the board of health.
  ⟨.duty, "Every notice, order, or other record prepared by the board of health in connection with the hearing", .yes, .no, "be entered as a matter of public record in the office of the clerk of the city or town, or in the office of the board of health", [], (.fact "be entered as a matter of public record in the office of the clerk of the city or town, or in the office of the board of health"), .review, 51120⟩
]
def art3708 : Article := ⟨3708,"105 CMR 410.850",art3708p0⟩

-- 105 CMR 410.860 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3709p0 : Array Rule := #[
  -- Any person aggrieved by the final decision of the board of health with respect to any order issued under the provisions of 105 CMR 410.000 may seek relief there from in any court of competent jurisdiction, as provided by the laws of this Commonwealth.
  ⟨.permission, "Any person aggrieved by the final decision of the board of health with respect to any order issued under the provisions of 105 CMR 410.000", .yes, .no, "seek relief there from in any court of competent jurisdiction, as provided by the laws of this Commonwealth", [], (.fact "seek relief there from in any court of competent jurisdiction, as provided by the laws of this Commonwealth"), .review, 51121⟩
]
def art3709 : Article := ⟨3709,"105 CMR 410.860",art3709p0⟩

-- 105 CMR 410.900 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3710p0 : Array Rule := #[
  -- (A) A residence or portion thereof shall be placarded as unfit for human habitation by the board of health when:
  ⟨.duty, "A residence or portion thereof", (.fact "when"), .no, "be placarded as unfit for human habitation by the board of health", [], (.fact "be placarded as unfit for human habitation by the board of health"), .review, 51122⟩,
  -- (1) A written petition for a hearing is not filed in the office of the board of health within seven calendar days after an order of condemnation of any residence or portion thereof has been issued;
  ⟨.statement, "", .yes, .no, "(1) A written petition for a hearing is not filed in the office of the board of health within seven calendar days after an order of condemnation of any residence or portion thereof has been issued;", [], (.fact "(1) A written petition for a hearing is not filed in the office of the board of health within seven calendar days after an order of condemnation of any residence or portion thereof has been issued;"), .nonoperative, 51123⟩,
  -- or (2) After a hearing, the order of condemnation of a residence or portion thereof is issued.
  ⟨.statement, "", .yes, .no, "or (2) After a hearing, the order of condemnation of a residence or portion thereof is issued.", [], (.fact "or (2) After a hearing, the order of condemnation of a residence or portion thereof is issued."), .nonoperative, 51124⟩,
  -- (B) No residence or portion thereof which has been condemned and placarded as unfit for human habitation shall again be used for human habitation until written approval is secured from, and such placard is removed by, the board of health.
  ⟨.ban, "residence or portion thereof", (.fact "which has been condemned and placarded as unfit for human habitation"), .no, "again be used for human habitation until written approval is secured from, and such placard is removed by, the board of health", [], (.fact "again be used for human habitation until written approval is secured from, and such placard is removed by, the board of health"), .review, 51125⟩,
  -- (C) No person shall deface or remove the placard, except that the board of health shall remove it whenever the defect or defects upon which the condemnation and placarding action was based have been corrected.
  ⟨.ban, "person", .yes, (.fact "except that the board of health shall remove it whenever the defect or defects upon which the condemnation and placarding action was based have been corrected"), "deface or remove the placard", [], (.fact "deface or remove the placard"), .review, 51126⟩,
  -- (D) If any person refuses to leave a residence or portion thereof which has been ordered condemned and vacated and has been placarded in accordance with M.G.L. 111, § 127B and 105 CMR 410.640 through 105 CMR 410.930, such person may be forcibly removed by the board of health or by state or local police authorities upon request of the board of health.
  ⟨.permission, "§ 127B and 105 CMR 410.640 through 105 CMR 410.930, such person", (.both (.fact "If any person refuses to leave a residence or portion thereof which has been ordered condemned and vacated and has been placarded in accordance with M.G.L. 111") (.fact "upon request of the board of health")), .no, "be forcibly removed by the board of health or by state or local police authorities", [], (.fact "be forcibly removed by the board of health or by state or local police authorities"), .review, 51127⟩,
  -- (E) When a residence or portion thereof has been condemned and placarded as unfit for human habitation and the occupant of a condemned dwelling unit or rooming unit is not the owner of the residence, the owner shall provide comparable, suitable housing for the occupant for the following time period, or whichever is shortest:
  ⟨.duty, "the owner", (.fact "When a residence or portion thereof has been condemned and placarded as unfit for human habitation and the occupant of a condemned dwelling unit or rooming unit is not the owner of the residence"), .no, "provide comparable, suitable housing for the occupant for the following time period, or whichever is shortest", [], (.fact "provide comparable, suitable housing for the occupant for the following time period, or whichever is shortest"), .review, 51128⟩,
  -- (1) The remaining term of the lease or rental period;
  ⟨.statement, "", .yes, .no, "(1) The remaining term of the lease or rental period;", [], (.fact "(1) The remaining term of the lease or rental period;"), .nonoperative, 51129⟩,
  -- (2) Such time as the residence is deemed suitable for habitation by the board of health;
  ⟨.construction, "Such time as the residence", .yes, .no, "suitable for habitation by the board of health", [], (.fact "suitable for habitation by the board of health"), .review, 51130⟩,
  -- (3) Such time as the occupant finds alternative, permanent housing and voluntarily terminates tenancy.
  ⟨.statement, "", .yes, .no, "(3) Such time as the occupant finds alternative, permanent housing and voluntarily terminates tenancy.", [], (.fact "(3) Such time as the occupant finds alternative, permanent housing and voluntarily terminates tenancy."), .nonoperative, 51131⟩,
  -- (F) The board of health may undertake to demolish any residence after an order for its destruction has been properly served on the owner and every mortgagee of record in accordance with the requirements of notice and hearing in 105 CMR 410.650 and 105 CMR 410.800 through 105 CMR 410.860, and M.G.L. c. 111, § 127B.
  ⟨.permission, "The board of health", .yes, .no, "undertake to demolish any residence after an order for its destruction has been properly served on the owner and every mortgagee of record in accordance with the requirements of notice and hearing in 105 CMR 410.650 and 105 CMR 410.800 through 105 CMR 410.860, and M.G.L. c. 111, § 127B", [], (.fact "undertake to demolish any residence after an order for its destruction has been properly served on the owner and every mortgagee of record in accordance with the requirements of notice and hearing in 105 CMR 410.650 and 105 CMR 410.800 through 105 CMR 410.860, and M.G.L. c. 111, § 127B"), .review, 51132⟩,
  -- (G) A claim for the expense incurred by said board in demolishing a residence or any portion thereof shall constitute a debt due the city or town in accordance with M.G.L. c. 111, §§ 127B.
  ⟨.construction, "A claim for the expense incurred by said board in demolishing a residence or any portion thereof", .yes, .no, "constitute a debt due the city or town in accordance with M.G.L. c. 111, §§ 127B", [], (.fact "constitute a debt due the city or town in accordance with M.G.L. c. 111, §§ 127B"), .review, 51133⟩
]
def art3710 : Article := ⟨3710,"105 CMR 410.900",art3710p0⟩

-- 105 CMR 410.910 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3711p0 : Array Rule := #[
  -- Any owner, occupant, or other person who refuses, impedes, inhibits, interferes with, restricts, or obstructs entry and free access to every part of the structure, operation, or premises where an inspection authorized by this code is sought after a search warrant has been obtained and presented in accordance with 105 CMR 400.100(C): Interference, shall be fined upon conviction not less than $10.00 nor more than $500.00.
  ⟨.duty, "Any owner, occupant, or other person", (.both (.fact "where an inspection authorized by this code is sought after a search warrant has been obtained and presented in accordance with 105 CMR 400.100(C): Interference") (.both (.fact "upon conviction not less than $10.00 nor more than $500.00") (.fact "who refuses, impedes, inhibits, interferes with, restricts, or obstructs entry and free access to every part of the structure, operation, or premises"))), .no, "be fined", [], (.fact "be fined"), .review, 51134⟩
]
def art3711 : Article := ⟨3711,"105 CMR 410.910",art3711p0⟩

-- 105 CMR 410.920 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3712p0 : Array Rule := #[
  -- Any person who shall fail to comply with any order issued pursuant to the provisions of 105 CMR 410.000 shall upon conviction be fined not less than $10.00 nor more than $500.00.
  ⟨.duty, "Any person", (.both (.fact "upon conviction be fined not less than $10.00 nor more than $500.00") (.fact "who")), .no, "fail to comply with any order issued pursuant to the provisions of 105 CMR 410.000 shall", [], (.fact "fail to comply with any order issued pursuant to the provisions of 105 CMR 410.000 shall"), .review, 51135⟩,
  -- Each day's failure to comply with an order shall constitute a separate violation.
  ⟨.construction, "Each day's failure to comply with an order", .yes, .no, "constitute a separate violation", [], (.fact "constitute a separate violation"), .review, 51136⟩
]
def art3712 : Article := ⟨3712,"105 CMR 410.920",art3712p0⟩

-- 105 CMR 410.930 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3713p0 : Array Rule := #[
  -- Any person who shall violate any provision of 105 CMR 410.000 for which penalty is not otherwise provided in any of the Massachusetts General Laws or in any other provision of 105 CMR 410.000 shall upon conviction be fined not less than $10.00 nor more than $500.00.
  ⟨.duty, "Any person", (.both (.fact "upon conviction be fined not less than $10.00 nor more than $500.00") (.fact "who")), .no, "violate any provision of 105 CMR 410.000 for which penalty is not otherwise provided in any of the Massachusetts General Laws or in any other provision of 105 CMR 410.000 shall", [], (.fact "violate any provision of 105 CMR 410.000 for which penalty is not otherwise provided in any of the Massachusetts General Laws or in any other provision of 105 CMR 410.000 shall"), .review, 51137⟩
]
def art3713 : Article := ⟨3713,"105 CMR 410.930",art3713p0⟩

-- 105 CMR 410.940 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3714p0 : Array Rule := #[
  -- (A) If a failure to comply with an order requiring that any residence or its premises be properly cleaned or repaired results in a condition which endangers or materially impairs the health or well-being of the occupant or the public, the board of health may cause such proper cleaning or repair and charge the responsible person or persons as hereinbefore provided with any and all expenses incurred.
  ⟨.permission, "the board of health", (.fact "If a failure to comply with an order requiring that any residence or its premises be properly cleaned or repaired results in a condition which endangers or materially impairs the health or well-being of the occupant or the public"), .no, "cause such proper cleaning or repair and charge the responsible person or persons as hereinbefore provided with any and all expenses incurred", [], (.fact "cause such proper cleaning or repair and charge the responsible person or persons as hereinbefore provided with any and all expenses incurred"), .review, 51138⟩,
  -- Any such charges by the board of health shall not absolve the responsible person or persons from any penalty warranted by the failure to comply with the order.
  ⟨.ban, "Any such charges by the board of health", .yes, .no, "absolve the responsible person or persons from any penalty warranted by the failure to comply with the order", [], (.fact "absolve the responsible person or persons from any penalty warranted by the failure to comply with the order"), .review, 51139⟩,
  -- (B) The board of health may also act in an emergency under the provisions of 105 CMR 400.200(B) to clean or repair any residence which so fails to comply with the provisions of 105 CMR 410.000 as to endanger or materially impair the health or safety, and well-being of the occupant or the public, and to charge the responsible person or persons with any and all expenses incurred.
  ⟨.permission, "The board of health", .yes, .no, "also act in an emergency under the provisions of 105 CMR 400.200(B) to clean or repair any residence which so fails to comply with the provisions of 105 CMR 410.000 as to endanger or materially impair the health or safety, and well-being of the occupant or the public, and to charge the responsible person or persons with any and all expenses incurred", [], (.fact "also act in an emergency under the provisions of 105 CMR 400.200(B) to clean or repair any residence which so fails to comply with the provisions of 105 CMR 410.000 as to endanger or materially impair the health or safety, and well-being of the occupant or the public, and to charge the responsible person or persons with any and all expenses incurred"), .review, 51140⟩
]
def art3714 : Article := ⟨3714,"105 CMR 410.940",art3714p0⟩

-- 105 CMR 410.950 https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
def art3715p0 : Array Rule := #[
  -- If any provision of 105 CMR 410.000 shall be declared invalid for any reason whatsoever, that decision shall not affect any other portion of 105 CMR 410.000, which shall remain in full force and effect, and to this end the provisions of 105 CMR 410.000 are hereby declared severable.
  ⟨.duty, "", (.fact "If any provision of 105 CMR 410.000"), .no, "be declared invalid for any reason whatsoever, that decision shall not affect any other portion of 105 CMR 410.000, which shall remain in full force and effect, and to this end the provisions of 105 CMR 410.000 are hereby declared severable", [], (.fact "be declared invalid for any reason whatsoever, that decision shall not affect any other portion of 105 CMR 410.000, which shall remain in full force and effect, and to this end the provisions of 105 CMR 410.000 are hereby declared severable"), .review, 51141⟩,
  -- REGULATORY AUTHORITY 105 CMR 410.000: M.G.L. c. 111, §§ 3 and 127A.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 105 CMR 410.000: M.G.L. c. 111, §§ 3 and 127A.", [], (.fact "REGULATORY AUTHORITY 105 CMR 410.000: M.G.L. c. 111, §§ 3 and 127A."), .nonoperative, 51142⟩
]
def art3715 : Article := ⟨3715,"105 CMR 410.950",art3715p0⟩

-- 105 CMR 420.001 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3716p0 : Array Rule := #[
  -- 105 CMR 420.000 is intended to protect the health, safety and well-being of occupants of farm labor camps and to promote the general welfare.
  ⟨.statement, "", .yes, .no, "105 CMR 420.000 is intended to protect the health, safety and well-being of occupants of farm labor camps and to promote the general welfare.", [], (.fact "105 CMR 420.000 is intended to protect the health, safety and well-being of occupants of farm labor camps and to promote the general welfare."), .nonoperative, 51143⟩
]
def art3716 : Article := ⟨3716,"105 CMR 420.001",art3716p0⟩

-- 105 CMR 420.002 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3717p0 : Array Rule := #[
  -- 105 CMR 420.000 is adopted under authority of M.G.L. c. 111, § 3 and 127A.
  ⟨.statement, "", .yes, .no, "105 CMR 420.000 is adopted under authority of M.G.L. c. 111, § 3 and 127A.", [], (.fact "105 CMR 420.000 is adopted under authority of M.G.L. c. 111, § 3 and 127A."), .nonoperative, 51144⟩
]
def art3717 : Article := ⟨3717,"105 CMR 420.002",art3717p0⟩

-- 105 CMR 420.003 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3718p0 : Array Rule := #[
  -- 105 CMR 420.000 shall be known and may be cited as, 105 CMR 420.000: Housing and Sanitation Standards for Farm Labor Camps (State Sanitary Code, Chapter III).
  ⟨.construction, "105 CMR 420.000", .yes, .no, "be known and may be cited as, 105 CMR 420.000: Housing and Sanitation Standards for Farm Labor Camps (State Sanitary Code, Chapter III)", [], (.fact "be known and may be cited as, 105 CMR 420.000: Housing and Sanitation Standards for Farm Labor Camps (State Sanitary Code, Chapter III)"), .review, 51145⟩
]
def art3718 : Article := ⟨3718,"105 CMR 420.003",art3718p0⟩

-- 105 CMR 420.010 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3719p0 : Array Rule := #[
  -- (A) A farm labor camp shall not be located or operated unless such camp complies with the standards contained in 105 CMR 420.000.
  ⟨.ban, "A farm labor camp", .yes, (.fact "unless such camp complies with the standards contained in 105 CMR 420.000"), "be located or operated", [], (.fact "be located or operated"), .review, 51146⟩,
  -- (B) The minimum standards of fitness for human habitation established by 105 CMR 410.000: Minimum Standards of Fitness for Humam Habitation (State Sanitary Code, Chapter II), shall not apply to any structure which is required to conform to the standards contained in 105 CMR 420.000.
  ⟨.exceptionRule, "The minimum standards of fitness for human habitation established by 105 CMR 410.000: Minimum Standards of Fitness for Humam Habitation (State Sanitary Code, Chapter II)", .yes, .no, "to any structure which is required to conform to the standards contained in 105 CMR 420.000", [], (.fact "to any structure which is required to conform to the standards contained in 105 CMR 420.000"), .review, 51147⟩
]
def art3719 : Article := ⟨3719,"105 CMR 420.010",art3719p0⟩

-- 105 CMR 420.020 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3720p0 : Array Rule := #[
  -- For purposes of 105 CMR 420.000 words, terms or phrases set forth in 105 CMR 420.020 shall be interpreted in the manner printed.
  ⟨.duty, "For purposes of 105 CMR 420.000 words, terms or phrases set forth in 105 CMR 420.020", .yes, .no, "be interpreted in the manner printed", [], (.fact "be interpreted in the manner printed"), .review, 51148⟩,
  -- Board ofhealth means the appropriate and legally designated health authority of the city, town, or other legally constituted governmentalunit withinthe Commonwealth having the usual powers and duties of the board of health of a city or town or his or its authorized agent or representative.
  ⟨.definition, "Board ofhealth", .yes, .no, "the appropriate and legally designated health authority of the city, town, or other legally constituted governmentalunit withinthe Commonwealth having the usual powers and duties of the board of health of a city or town or his or its authorized agent or representative", [], (.fact "the appropriate and legally designated health authority of the city, town, or other legally constituted governmentalunit withinthe Commonwealth having the usual powers and duties of the board of health of a city or town or his or its authorized agent or representative"), .review, 51149⟩,
  -- Drinking water means water provided or used for human consumption or for culinary purposes.
  ⟨.definition, "Drinking water", .yes, .no, "water provided or used for human consumption or for culinary purposes", [], (.fact "water provided or used for human consumption or for culinary purposes"), .review, 51150⟩,
  -- Farm Labor Camp means any tract of land, including allbuildings, vehicles, and otherstructures located thereon, any part of which contains sleeping facilities made available inconnectionwiththe employment of laborers in farm activities and living apart from the operator's household and which are occupied or intended for occupancy by two or more such laborers or members of their families.
  ⟨.definition, "Farm Labor Camp", .yes, .no, "any tract of land, including allbuildings, vehicles, and otherstructures located thereon, any part of which contains sleeping facilities made available inconnectionwiththe employment of laborers in farm activities and living apart from the operator's household and which are occupied or intended for occupancy by two or more such laborers or members of their families", [], (.fact "any tract of land, including allbuildings, vehicles, and otherstructures located thereon, any part of which contains sleeping facilities made available inconnectionwiththe employment of laborers in farm activities and living apart from the operator's household and which are occupied or intended for occupancy by two or more such laborers or members of their families"), .review, 51151⟩,
  -- Farm Activities means those activities carried on in connection with, including but not limited to, the care and training of farm and sporting animals, the production or processing of agricultural or horticultural products such as fitting, planting, cultivating, harvesting, vining, sorting, grading;
  ⟨.definition, "Farm Activities", .yes, .no, "those activities carried on in connection with, including but not limited to, the care and training of farm and sporting animals, the production or processing of agricultural or horticultural products such as fitting, planting, cultivating, harvesting, vining, sorting, grading", [], (.fact "those activities carried on in connection with, including but not limited to, the care and training of farm and sporting animals, the production or processing of agricultural or horticultural products such as fitting, planting, cultivating, harvesting, vining, sorting, grading"), .review, 51152⟩,
  -- packing, storing, canning, freezing, dehydrating, bottling and preserving or treating by any method.
  ⟨.statement, "", .yes, .no, "packing, storing, canning, freezing, dehydrating, bottling and preserving or treating by any method.", [], (.fact "packing, storing, canning, freezing, dehydrating, bottling and preserving or treating by any method."), .nonoperative, 51153⟩,
  -- Garbage means the animal, vegetable, or other organic waste resulting from the handling, preparing, cooking, or consumption of food.
  ⟨.definition, "Garbage", .yes, .no, "the animal, vegetable, or other organic waste resulting from the handling, preparing, cooking, or consumption of food", [], (.fact "the animal, vegetable, or other organic waste resulting from the handling, preparing, cooking, or consumption of food"), .review, 51154⟩,
  -- Habitation means that portion inside a building or other structure which is used for living, sleeping, cooking, or eating purposes.
  ⟨.definition, "Habitation", .yes, .no, "that portion inside a building or other structure which is used for living, sleeping, cooking, or eating purposes", [], (.fact "that portion inside a building or other structure which is used for living, sleeping, cooking, or eating purposes"), .review, 51155⟩,
  -- Operator means any personwho alone or jointlyor severally with others owns a farm labor camp, or has care, charge, or control of a farm labor camp as agent or lessee of the owner or as an independent contractor.
  ⟨.definition, "Operator", .yes, .no, "any personwho alone or jointlyor severally with others owns a farm labor camp, or has care, charge, or control of a farm labor camp as agent or lessee of the owner or as an independent contractor", [], (.fact "any personwho alone or jointlyor severally with others owns a farm labor camp, or has care, charge, or control of a farm labor camp as agent or lessee of the owner or as an independent contractor"), .review, 51156⟩,
  -- Person means every individual, partnership, corporation, firm, association, or group, including a city, town, county, or other governmental unit owning property or carrying on an activity regulated by 105 CMR 420.000.
  ⟨.definition, "Person", .yes, .no, "every individual, partnership, corporation, firm, association, or group, including a city, town, county, or other governmental unit owning property or carrying on an activity regulated by 105 CMR 420.000", [], (.fact "every individual, partnership, corporation, firm, association, or group, including a city, town, county, or other governmental unit owning property or carrying on an activity regulated by 105 CMR 420.000"), .review, 51157⟩,
  -- Provide means to supply and pay for.
  ⟨.definition, "Provide", .yes, .no, "to supply and pay for", [], (.fact "to supply and pay for"), .review, 51158⟩,
  -- Rubbish means combustible and noncombustible waste material, except garbage, and includes but is not limited to such material as paper, rags, cartons, boxes, wood, excelsior, rubber, leather, tree branches, yard trimmings, grass clippings, tin cans, metals, mineral matter, glass, crockery, dust, and the residue from the burning of wood, coal, coke, and other combustible material.
  ⟨.definition, "Rubbish", .yes, (.fact "except garbage, and includes but is not limited to such material as paper, rags, cartons, boxes, wood, excelsior, rubber, leather, tree branches, yard trimmings, grass clippings, tin cans, metals, mineral matter, glass, crockery, dust, and the residue from the burning of wood, coal, coke, and other combustible material"), "combustible and noncombustible waste material", [], (.fact "combustible and noncombustible waste material"), .review, 51159⟩
]
def art3720 : Article := ⟨3720,"105 CMR 420.020",art3720p0⟩

-- 105 CMR 420.100 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3721p0 : Array Rule := #[
  -- The operator shall locate housing facilities only
  ⟨.duty, "The operator", .yes, .no, "locate housing facilities only", [], (.fact "locate housing facilities only"), .review, 51160⟩,
  -- (A) Where an approved water supply is available;
  ⟨.statement, "", .yes, .no, "(A) Where an approved water supply is available;", [], (.fact "(A) Where an approved water supply is available;"), .nonoperative, 51161⟩,
  -- (B) Where approved sewage disposal facilities are provided;
  ⟨.statement, "", .yes, .no, "(B) Where approved sewage disposal facilities are provided;", [], (.fact "(B) Where approved sewage disposal facilities are provided;"), .nonoperative, 51162⟩,
  -- (C) Where drainage conditions will not create a health or safety hazard;
  ⟨.exclusion, "", (.fact "Where drainage conditions"), .no, "a health or safety hazard", [], (.fact "a health or safety hazard"), .review, 51163⟩,
  -- (D) Where traffic conditions will not create a safety hazard;
  ⟨.exclusion, "", (.fact "Where traffic conditions"), .no, "a safety hazard", [], (.fact "a safety hazard"), .review, 51164⟩,
  -- (E) In buildings other than those used to house livestock or poultry;
  ⟨.statement, "", .yes, .no, "(E) In buildings other than those used to house livestock or poultry;", [], (.fact "(E) In buildings other than those used to house livestock or poultry;"), .nonoperative, 51165⟩,
  -- and (F) Where farm or other activities do not create excessive noise which would endanger health.
  ⟨.exclusion, "and (F)", (.fact "Where farm or other activities"), .no, "excessive noise which would endanger health", [], (.fact "excessive noise which would endanger health"), .review, 51166⟩
]
def art3721 : Article := ⟨3721,"105 CMR 420.100",art3721p0⟩

-- 105 CMR 420.101 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3722p0 : Array Rule := #[
  -- Ground within the housing site should be free from debris, hazards, noxious plants suchas poison ivy and poison sumac and uncontrolled weeds or brush.
  ⟨.procedure, "Ground within the housing site", .yes, .no, "be free from debris, hazards, noxious plants suchas poison ivy and poison sumac and uncontrolled weeds or brush", [], (.fact "be free from debris, hazards, noxious plants suchas poison ivy and poison sumac and uncontrolled weeds or brush"), .review, 51167⟩
]
def art3722 : Article := ⟨3722,"105 CMR 420.101",art3722p0⟩

-- 105 CMR 420.130 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3723p0 : Array Rule := #[
  -- The operator shall not use or permit the use of any building or shelter in a farm labor camp as a place of human habitation unless it is structurally safe, adequate in size for its use, easy to keep clean, and has a roof and sides which are watertight.
  ⟨.ban, "The operator", .yes, (.fact "unless it is structurally safe, adequate in size for its use, easy to keep clean, and has a roof and sides which are watertight"), "use or permit the use of any building or shelter in a farm labor camp as a place of human habitation", [], (.fact "use or permit the use of any building or shelter in a farm labor camp as a place of human habitation"), .review, 51168⟩
]
def art3723 : Article := ⟨3723,"105 CMR 420.130",art3723p0⟩

-- 105 CMR 420.131 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3724p0 : Array Rule := #[
  -- The operator shall maintain the floors in allbuildings used for habitation tight, smooth, and free from chronic dampness.
  ⟨.duty, "The operator", .yes, .no, "maintain the floors in allbuildings used for habitation tight, smooth, and free from chronic dampness", [], (.fact "maintain the floors in allbuildings used for habitation tight, smooth, and free from chronic dampness"), .review, 51169⟩,
  -- Except ifa cellar exists, wooden floors in buildings used for human habitationshall be elevated no less than 12 inches above ground level.
  ⟨.statement, "", .yes, .no, "Except ifa cellar exists, wooden floors in buildings used for human habitationshall be elevated no less than 12 inches above ground level.", [⟨"no less than 12 inches",.ge,12,1,"inch"⟩], (.fact "Except ifa cellar exists, wooden floors in buildings used for human habitationshall be elevated no less than 12 inches above ground level."), .nonoperative, 51170⟩,
  -- The operator shall keep the space beneath the floor clean and free from every obstruction.
  ⟨.duty, "The operator", .yes, .no, "keep the space beneath the floor clean and free from every obstruction", [], (.fact "keep the space beneath the floor clean and free from every obstruction"), .review, 51171⟩
]
def art3724 : Article := ⟨3724,"105 CMR 420.131",art3724p0⟩

-- 105 CMR 420.132 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3725p0 : Array Rule := #[
  -- Every room for human habitation shall have a minimum floor-to-ceiling height of seven feet for at least ¼ of its floor area.
  ⟨.duty, "Every room for human habitation", .yes, .no, "have a minimum floor-to-ceiling height of seven feet for at least ¼ of its floor area", [], (.fact "have a minimum floor-to-ceiling height of seven feet for at least ¼ of its floor area"), .draft, 51172⟩
]
def art3725 : Article := ⟨3725,"105 CMR 420.132",art3725p0⟩

-- 105 CMR 420.133 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3726p0 : Array Rule := #[
  -- Mobile homes or trailers may be used where permitted by local zoning or other regulations;
  ⟨.permission, "Mobile homes or trailers", (.fact "where permitted by local zoning or other regulations"), .no, "be used", [], (.fact "be used"), .review, 51173⟩,
  -- provided, that the mobile homes or trailers also comply with the regulations in 105 CMR 420.000.
  ⟨.statement, "", .yes, .no, "provided, that the mobile homes or trailers also comply with the regulations in 105 CMR 420.000.", [], (.fact "provided, that the mobile homes or trailers also comply with the regulations in 105 CMR 420.000."), .nonoperative, 51174⟩
]
def art3726 : Article := ⟨3726,"105 CMR 420.133",art3726p0⟩

-- 105 CMR 420.150 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3727p0 : Array Rule := #[
  -- The operator shall provide for each room used for human habitation
  ⟨.duty, "The operator", .yes, .no, "provide for each room used for human habitation", [], (.fact "provide for each room used for human habitation"), .draft, 51175⟩,
  -- (A) transparent or translucent glass or other equivalent materialwhichadmits light fromthe outdoors and which is equal in area to no less than 8% of the floor area of that room, and
  ⟨.statement, "", .yes, .no, "(A) transparent or translucent glass or other equivalent materialwhichadmits light fromthe outdoors and which is equal in area to no less than 8% of the floor area of that room, and", [], (.fact "(A) transparent or translucent glass or other equivalent materialwhichadmits light fromthe outdoors and which is equal in area to no less than 8% of the floor area of that room, and"), .nonoperative, 51176⟩,
  -- (B) windows, doors, skylights, or transoms in the exterior walls or roofs that can be easily opened to a minimum of 4% of the floor area of that room;
  ⟨.statement, "", .yes, .no, "(B) windows, doors, skylights, or transoms in the exterior walls or roofs that can be easily opened to a minimum of 4% of the floor area of that room;", [], (.fact "(B) windows, doors, skylights, or transoms in the exterior walls or roofs that can be easily opened to a minimum of 4% of the floor area of that room;"), .nonoperative, 51177⟩,
  -- provided, that a skylight which, if open exposes the interior of the dwelling to direct rainfall shall not qualify.
  ⟨.ban, "provided", (.both (.fact "if open exposes the interior of the dwelling to direct rainfall") (.fact "that a skylight which")), .no, "qualify", [], (.fact "qualify"), .review, 51178⟩
]
def art3727 : Article := ⟨3727,"105 CMR 420.150",art3727p0⟩

-- 105 CMR 420.151 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3728p0 : Array Rule := #[
  -- The operator shallprovide the electric service and shall provide at least one electric light fixture in each room used for sleeping, in each kitchen, dining room, mess hall, and toilet room and in addition, at least one wall-type electrical convenience outlet in each of those places, except the toilet and shower rooms.
  ⟨.duty, "The operator shallprovide the electric service and", .yes, (.fact "except the toilet and shower rooms"), "provide at least one electric light fixture in each room used for sleeping, in each kitchen, dining room, mess hall, and toilet room and in addition, at least one wall-type electrical convenience outlet in each of those places", [], (.fact "provide at least one electric light fixture in each room used for sleeping, in each kitchen, dining room, mess hall, and toilet room and in addition, at least one wall-type electrical convenience outlet in each of those places"), .review, 51179⟩,
  -- Adequate lighting shallalso be provided for the safe and reasonable use of the yard area and pathways to common use facilities.
  ⟨.statement, "", .yes, .no, "Adequate lighting shallalso be provided for the safe and reasonable use of the yard area and pathways to common use facilities.", [], (.fact "Adequate lighting shallalso be provided for the safe and reasonable use of the yard area and pathways to common use facilities."), .nonoperative, 51180⟩,
  -- The operator shall also provide the bulbsnecessary for illumination.
  ⟨.duty, "The operator", .yes, .no, "also provide the bulbsnecessary for illumination", [], (.fact "also provide the bulbsnecessary for illumination"), .draft, 51181⟩,
  -- No less than one 60-watt bulb per 100 square feet of the floor area in rooms used for sleeping, and in kitchens, dining rooms, mess halls, and toilet rooms, will satisfy the requirements of this chapter;
  ⟨.procedure, "No less than one 60-watt bulb per 100 square feet of the floor area in rooms used for sleeping, and in kitchens, dining rooms, mess halls, and toilet rooms", .yes, .no, "satisfy the requirements of this chapter", [], (.fact "satisfy the requirements of this chapter"), .review, 51182⟩,
  -- provided, that if a source of electricity is not available from power lines within1000 feet, the operator shall provide safety lanterns in such numbers as the Massachusetts Department of Public Health determines will meet the reasonable safety needs of the farm labor camps.
  ⟨.duty, "provided", (.both (.fact "if a source of electricity is not available from power lines within1000 feet") (.fact "that the operator")), .no, "provide safety lanterns in such numbers as the Massachusetts Department of Public Health determines will meet the reasonable safety needs of the farm labor camps", [], (.fact "provide safety lanterns in such numbers as the Massachusetts Department of Public Health determines will meet the reasonable safety needs of the farm labor camps"), .review, 51183⟩,
  -- All wiring and lighting fixtures shall be installed in accordance with applicable State and localcodes and maintained ina safe condition.
  ⟨.duty, "All wiring and lighting fixtures", .yes, .no, "be installed in accordance with applicable State and localcodes and maintained ina safe condition", [], (.fact "be installed in accordance with applicable State and localcodes and maintained ina safe condition"), .review, 51184⟩
]
def art3728 : Article := ⟨3728,"105 CMR 420.151",art3728p0⟩

-- 105 CMR 420.200 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3729p0 : Array Rule := #[
  -- The operator shall furnish a separate bed for each person;
  ⟨.duty, "The operator", .yes, .no, "furnish a separate bed for each person", [], (.fact "furnish a separate bed for each person"), .review, 51185⟩,
  -- provided, that a double bed shall satisfy this requirement with respect to any married couple.
  ⟨.duty, "provided", (.fact "that a double bed"), .no, "satisfy this requirement with respect to any married couple", [], (.fact "satisfy this requirement with respect to any married couple"), .review, 51186⟩,
  -- Beds shall be set no less than three feet apart if single-decked, and 4½ feet apart if double-decked.
  ⟨.duty, "Beds", (.fact "if single-decked, and 4½ feet apart if double-decked"), .no, "be set no less than three feet apart", [⟨"no less than three feet",.ge,3,1,"feet"⟩], (.fact "be set no less than three feet apart"), .review, 51187⟩,
  -- Triple-decked beds are not allowed.
  ⟨.ban, "Triple-decked beds", .yes, .no, "Triple-decked beds are not allowed.", [], (.fact "Triple-decked beds are not allowed."), .review, 51188⟩
]
def art3729 : Article := ⟨3729,"105 CMR 420.200",art3729p0⟩

-- 105 CMR 420.201 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3730p0 : Array Rule := #[
  -- The operator shall so arrange sleeping facilities that no less than 50 square feet of floor space is provided for each person over the age of two years sleeping in a room.
  ⟨.duty, "The operator", .yes, .no, "so arrange sleeping facilities that no less than 50 square feet of floor space is provided for each person over the age of two years sleeping in a room", [], (.fact "so arrange sleeping facilities that no less than 50 square feet of floor space is provided for each person over the age of two years sleeping in a room"), .draft, 51189⟩,
  -- There shall be a clear space of at least 27 inches above the sleeping surface of a bed, bunk, or cot.
  ⟨.construction, "There", .yes, .no, "be a clear space of at least 27 inches above the sleeping surface of a bed, bunk, or cot", [⟨"at least 27 inches",.ge,27,1,"inch"⟩], (.fact "be a clear space of at least 27 inches above the sleeping surface of a bed, bunk, or cot"), .review, 51190⟩
]
def art3730 : Article := ⟨3730,"105 CMR 420.201",art3730p0⟩

-- 105 CMR 420.202 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3731p0 : Array Rule := #[
  -- The operator shall house males and females in separate buildings or in areas of the same building so partitioned as to require separate entrances;
  ⟨.duty, "The operator", .yes, .no, "house males and females in separate buildings or in areas of the same building so partitioned as to require separate entrances", [], (.fact "house males and females in separate buildings or in areas of the same building so partitioned as to require separate entrances"), .review, 51191⟩,
  -- provided, that families may be housed in the same building if they are furnished sleeping quarters which are separated by a partition of sound construction from the sleeping quarters of other males, females, and other families.
  ⟨.permission, "provided", (.both (.fact "if they are furnished sleeping quarters which are separated by a partition of sound construction from the sleeping quarters of other males, females, and other families") (.fact "that families")), .no, "be housed in the same building", [], (.fact "be housed in the same building"), .review, 51192⟩
]
def art3731 : Article := ⟨3731,"105 CMR 420.202",art3731p0⟩

-- 105 CMR 420.203 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3732p0 : Array Rule := #[
  -- The operator shall provide separate lockers or storage space suitable for storing the reasonably expected amount of personal effects of each person accommodated at the farm labor camp.
  ⟨.duty, "The operator", .yes, .no, "provide separate lockers or storage space suitable for storing the reasonably expected amount of personal effects of each person accommodated at the farm labor camp", [], (.fact "provide separate lockers or storage space suitable for storing the reasonably expected amount of personal effects of each person accommodated at the farm labor camp"), .review, 51193⟩,
  -- Such equipment shall be provided with adequate locking devices.
  ⟨.duty, "Such equipment", .yes, .no, "be provided with adequate locking devices", [], (.fact "be provided with adequate locking devices"), .review, 51194⟩
]
def art3732 : Article := ⟨3732,"105 CMR 420.203",art3732p0⟩

-- 105 CMR 420.230 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3733p0 : Array Rule := #[
  -- The operatorshallprovide foreach person accommodated at a farm labor camp comfortable beds, cots or bunks and at least one clean mattress, pillow, pillow case, blanket, towel, and two sheets.
  ⟨.statement, "", .yes, .no, "The operatorshallprovide foreach person accommodated at a farm labor camp comfortable beds, cots or bunks and at least one clean mattress, pillow, pillow case, blanket, towel, and two sheets.", [], (.fact "The operatorshallprovide foreach person accommodated at a farm labor camp comfortable beds, cots or bunks and at least one clean mattress, pillow, pillow case, blanket, towel, and two sheets."), .nonoperative, 51195⟩
]
def art3733 : Article := ⟨3733,"105 CMR 420.230",art3733p0⟩

-- 105 CMR 420.231 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3734p0 : Array Rule := #[
  -- The operator shall maintain in good condition every bed cot, bunk, and bed spring.
  ⟨.duty, "The operator", .yes, .no, "maintain in good condition every bed cot, bunk, and bed spring", [], (.fact "maintain in good condition every bed cot, bunk, and bed spring"), .review, 51196⟩,
  -- He shall also maintain in a clean and sanitary condition every sheet, pillowcase, blanket or other bed cover, and mattress bag which he provides.
  ⟨.duty, "He", .yes, .no, "also maintain in a clean and sanitary condition every sheet, pillowcase, blanket or other bed cover, and mattress bag which he provides", [], (.fact "also maintain in a clean and sanitary condition every sheet, pillowcase, blanket or other bed cover, and mattress bag which he provides"), .review, 51197⟩,
  -- Sheets, towels, and pillowcases shall be laundered at least once a week.
  ⟨.duty, "Sheets, towels, and pillowcases", .yes, .no, "be laundered at least once a week", [], (.fact "be laundered at least once a week"), .review, 51198⟩,
  -- Blankets or other bed covering shall be washed or otherwise cleaned at least every three months.
  ⟨.duty, "Blankets or other bed covering", .yes, .no, "be washed or otherwise cleaned at least every three months", [], (.fact "be washed or otherwise cleaned at least every three months"), .review, 51199⟩,
  -- Mattress bags shall be washed and filling changed at least every six months.
  ⟨.duty, "Mattress bags", .yes, .no, "be washed and filling changed at least every six months", [], (.fact "be washed and filling changed at least every six months"), .review, 51200⟩
]
def art3734 : Article := ⟨3734,"105 CMR 420.231",art3734p0⟩

-- 105 CMR 420.232 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3735p0 : Array Rule := #[
  -- Notwithstanding any other provisions of 105 CMR 420.000, the operator shall not make any item referred to in 105 CMR 420.231 available to any person without first having caused it to be washed or otherwise cleaned.
  ⟨.ban, "the operator", (.fact "Notwithstanding any other provisions of 105 CMR 420.000"), .no, "make any item referred to in 105 CMR 420.231 available to any person without first having caused it to be washed or otherwise cleaned", [], (.fact "make any item referred to in 105 CMR 420.231 available to any person without first having caused it to be washed or otherwise cleaned"), .review, 51201⟩
]
def art3735 : Article := ⟨3735,"105 CMR 420.232",art3735p0⟩

-- 105 CMR 420.250 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3736p0 : Array Rule := #[
  -- The operator shall provide in each building used for human habitation at least two acceptable exits from each floor on which there exist sleeping or eating quarters.
  ⟨.duty, "The operator", .yes, .no, "provide in each building used for human habitation at least two acceptable exits from each floor on which there exist sleeping or eating quarters", [], (.fact "provide in each building used for human habitation at least two acceptable exits from each floor on which there exist sleeping or eating quarters"), .review, 51202⟩
]
def art3736 : Article := ⟨3736,"105 CMR 420.250",art3736p0⟩

-- 105 CMR 420.251 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3737p0 : Array Rule := #[
  -- An easilyopenablewindow may be used as one of the two exits as required in 105 CMR 420.250.
  ⟨.permission, "An easilyopenablewindow", .yes, .no, "be used as one of the two exits as required in 105 CMR 420.250", [], (.fact "be used as one of the two exits as required in 105 CMR 420.250"), .review, 51203⟩,
  -- Such window shall have an openable portion not less than 28 inches in width and 32 inches in height nor shall the lower edge of the opening be more than three feet above the interior floor level.
  ⟨.duty, "Such window", .yes, .no, "have an openable portion not less than 28 inches in width and 32 inches in height nor shall the lower edge of the opening be more than three feet above the interior floor level", [⟨"not less than 28 inches",.ge,28,1,"inch"⟩, ⟨"more than three feet",.gt,3,1,"feet"⟩], (.fact "have an openable portion not less than 28 inches in width and 32 inches in height nor shall the lower edge of the opening be more than three feet above the interior floor level"), .review, 51204⟩,
  -- Equivalent-sized opening in the exterior walls may also qualify.
  ⟨.permission, "Equivalent-sized opening in the exterior walls", .yes, .no, "also qualify", [], (.fact "also qualify"), .draft, 51205⟩
]
def art3737 : Article := ⟨3737,"105 CMR 420.251",art3737p0⟩

-- 105 CMR 420.252 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3738p0 : Array Rule := #[
  -- Where sleeping quarters are provided for ten or more individuals in a room above the first floor, both egresses required under 105 CMR 420.250 shall lead directly to the outside.
  ⟨.duty, "both egresses required under 105 CMR 420.250", (.fact "Where sleeping quarters are provided for ten or more individuals in a room above the first floor"), .no, "lead directly to the outside", [], (.fact "lead directly to the outside"), .review, 51206⟩
]
def art3738 : Article := ⟨3738,"105 CMR 420.252",art3738p0⟩

-- 105 CMR 420.253 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3739p0 : Array Rule := #[
  -- Where a window or other opening is used as the second means of egress and lower the edge of the opening is more than six feet above the outside ground level, such egress shall be equipped with a ladder or stairway securely attached to the exterior of the building.
  ⟨.definition, "", (.fact "Where a window or other opening is used as the second"), .no, "of egress and lower the edge of the opening is more than six feet above the outside ground level, such egress shall be equipped with a ladder or stairway securely attached to the exterior of the building", [⟨"more than six feet",.gt,6,1,"feet"⟩], (.fact "of egress and lower the edge of the opening is more than six feet above the outside ground level, such egress shall be equipped with a ladder or stairway securely attached to the exterior of the building"), .review, 51207⟩
]
def art3739 : Article := ⟨3739,"105 CMR 420.253",art3739p0⟩

-- 105 CMR 420.254 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3740p0 : Array Rule := #[
  -- All egresses shall be kept unobstructed at all times.
  ⟨.duty, "All egresses", .yes, .no, "be kept unobstructed at all times", [], (.fact "be kept unobstructed at all times"), .review, 51208⟩,
  -- Screens on exit windows shall be easily openable at all times.
  ⟨.duty, "Screens on exit windows", .yes, .no, "be easily openable at all times", [], (.fact "be easily openable at all times"), .review, 51209⟩
]
def art3740 : Article := ⟨3740,"105 CMR 420.254",art3740p0⟩

-- 105 CMR 420.300 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3741p0 : Array Rule := #[
  -- When workers or their families are permitted or required to cook in their individual unit, or cook and eat in a common facility or when central mess facilities are provided, the operator shall provide space, equipment, and facilities in accordance with the requirements of 105 CMR 420.000.
  ⟨.duty, "or cook and eat in a common facility or the operator", (.both (.fact "When workers or their families are permitted or required to cook in their individual unit") (.fact "when central mess facilities are provided")), .no, "provide space, equipment, and facilities in accordance with the requirements of 105 CMR 420.000", [], (.fact "provide space, equipment, and facilities in accordance with the requirements of 105 CMR 420.000"), .review, 51210⟩
]
def art3741 : Article := ⟨3741,"105 CMR 420.300",art3741p0⟩

-- 105 CMR 420.301 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3742p0 : Array Rule := #[
  -- Walls, floors, and ceilings of cooking and eating areas shall be constructed of easily cleanable materials.
  ⟨.duty, "Walls, floors, and ceilings of cooking and eating areas", .yes, .no, "be constructed of easily cleanable materials", [], (.fact "be constructed of easily cleanable materials"), .review, 51211⟩,
  -- The operator shall keep them clean and maintain them in good repair.
  ⟨.duty, "The operator", .yes, .no, "keep them clean and maintain them in good repair", [], (.both (.fact "keep them clean") (.fact "maintain them in good repair")), .draft, 51212⟩,
  -- He shall paint or paper the walls and ceiling of such areas in a light color.
  ⟨.duty, "He", .yes, .no, "paint or paper the walls and ceiling of such areas in a light color", [], (.fact "paint or paper the walls and ceiling of such areas in a light color"), .review, 51213⟩,
  -- The wall surface adjacent to cooking areas shall be of fire resistant material.
  ⟨.duty, "The wall surface adjacent to cooking areas", .yes, .no, "be of fire resistant material", [], (.fact "be of fire resistant material"), .review, 51214⟩
]
def art3742 : Article := ⟨3742,"105 CMR 420.301",art3742p0⟩

-- 105 CMR 420.302 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3743p0 : Array Rule := #[
  -- The operator shall provide equipment for mechanical refrigeration of food at a temperature of 45°F or below.
  ⟨.duty, "The operator", .yes, .no, "provide equipment for mechanical refrigeration of food at a temperature of 45°F or below", [], (.fact "provide equipment for mechanical refrigeration of food at a temperature of 45°F or below"), .review, 51215⟩
]
def art3743 : Article := ⟨3743,"105 CMR 420.302",art3743p0⟩

-- 105 CMR 420.303 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3744p0 : Array Rule := #[
  -- The operator shall provide adequate food storage shelves and a counter for food preparation.
  ⟨.duty, "The operator", .yes, .no, "provide adequate food storage shelves and a counter for food preparation", [], (.fact "provide adequate food storage shelves and a counter for food preparation"), .review, 51216⟩,
  -- Food shall not be stored less than 18 inches above the floor.
  ⟨.ban, "Food", .yes, .no, "be stored less than 18 inches above the floor", [⟨"less than 18 inches",.lt,18,1,"inch"⟩], (.fact "be stored less than 18 inches above the floor"), .review, 51217⟩,
  -- Such shelves and counters shall be constructed of easily cleanable material.
  ⟨.duty, "Such shelves and counters", .yes, .no, "be constructed of easily cleanable material", [], (.fact "be constructed of easily cleanable material"), .review, 51218⟩
]
def art3744 : Article := ⟨3744,"105 CMR 420.303",art3744p0⟩

-- 105 CMR 420.304 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3745p0 : Array Rule := #[
  -- The operator shall provide adequate lighting and ventilation for every cooking and eating area.
  ⟨.duty, "The operator", .yes, .no, "provide adequate lighting and ventilation for every cooking and eating area", [], (.fact "provide adequate lighting and ventilation for every cooking and eating area"), .review, 51219⟩
]
def art3745 : Article := ⟨3745,"105 CMR 420.304",art3745p0⟩

-- 105 CMR 420.305 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3746p0 : Array Rule := #[
  -- Every dish, glass, or other utensil used in the handling, preparing, cooking, or consumption of food or drink shall be of durable easily cleaned material, and maintained in good condition.
  ⟨.duty, "Every dish, glass, or other utensil used in the handling, preparing, cooking, or consumption of food or drink", .yes, .no, "be of durable easily cleaned material, and maintained in good condition", [], (.fact "be of durable easily cleaned material, and maintained in good condition"), .review, 51220⟩,
  -- Cracked or chipped dishes, glassware or other utensils are not considered to be in good condition.
  ⟨.statement, "", .yes, .no, "Cracked or chipped dishes, glassware or other utensils are not considered to be in good condition.", [], (.fact "Cracked or chipped dishes, glassware or other utensils are not considered to be in good condition."), .nonoperative, 51221⟩
]
def art3746 : Article := ⟨3746,"105 CMR 420.305",art3746p0⟩

-- 105 CMR 420.306 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3747p0 : Array Rule := #[
  -- The operator shall provide a place for the storage of cooking and eating utensils which will afford protection from flies, vermin and dust.
  ⟨.duty, "The operator", .yes, .no, "provide a place for the storage of cooking and eating utensils which will afford protection from flies, vermin and dust", [], (.fact "provide a place for the storage of cooking and eating utensils which will afford protection from flies, vermin and dust"), .review, 51222⟩
]
def art3747 : Article := ⟨3747,"105 CMR 420.306",art3747p0⟩

-- 105 CMR 420.307 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3748p0 : Array Rule := #[
  -- The operator shall provide as many stoves and worktablesas are necessary to meet the reasonably anticipated need of the persons accommodated.
  ⟨.duty, "The operator", .yes, .no, "provide as many stoves and worktablesas are necessary to meet the reasonably anticipated need of the persons accommodated", [], (.fact "provide as many stoves and worktablesas are necessary to meet the reasonably anticipated need of the persons accommodated"), .review, 51223⟩,
  -- The recommended ratio is one two-burner stove for each ten people or two families.
  ⟨.statement, "", .yes, .no, "The recommended ratio is one two-burner stove for each ten people or two families.", [], (.fact "The recommended ratio is one two-burner stove for each ten people or two families."), .nonoperative, 51224⟩,
  -- All stoves shall be installed in accordance with applicable local and state codes.
  ⟨.duty, "All stoves", .yes, .no, "be installed in accordance with applicable local and state codes", [], (.fact "be installed in accordance with applicable local and state codes"), .review, 51225⟩
]
def art3748 : Article := ⟨3748,"105 CMR 420.307",art3748p0⟩

-- 105 CMR 420.308 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3749p0 : Array Rule := #[
  -- The operator shall provide tables and chairs or equivalent seating and eating arrangements, all commensurate with the capacity of the eating or dining area.
  ⟨.duty, "The operator", .yes, .no, "provide tables and chairs or equivalent seating and eating arrangements, all commensurate with the capacity of the eating or dining area", [], (.fact "provide tables and chairs or equivalent seating and eating arrangements, all commensurate with the capacity of the eating or dining area"), .review, 51226⟩,
  -- The top of each table shall be of solid, non-absorbent material which can be easily cleaned.
  ⟨.duty, "The top of each table", .yes, .no, "be of solid, non-absorbent material which can be easily cleaned", [], (.fact "be of solid, non-absorbent material which can be easily cleaned"), .review, 51227⟩
]
def art3749 : Article := ⟨3749,"105 CMR 420.308",art3749p0⟩

-- 105 CMR 420.309 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3750p0 : Array Rule := #[
  -- The operator shall provide an area of at least 15 square feet per person for use as a cooking and eating space.
  ⟨.duty, "The operator", .yes, .no, "provide an area of at least 15 square feet per person for use as a cooking and eating space", [], (.fact "provide an area of at least 15 square feet per person for use as a cooking and eating space"), .review, 51228⟩,
  -- Such space shall be separated from sleeping quarters and not lead directly into a toilet room.
  ⟨.duty, "Such space", .yes, .no, "be separated from sleeping quarters and not lead directly into a toilet room", [], (.fact "be separated from sleeping quarters and not lead directly into a toilet room"), .review, 51229⟩
]
def art3750 : Article := ⟨3750,"105 CMR 420.309",art3750p0⟩

-- 105 CMR 420.310 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3751p0 : Array Rule := #[
  -- The operator shall provide adequate sinks with hot and cold water sufficient in quantity and pressure for washing and disinfecting dishes.
  ⟨.duty, "The operator", .yes, .no, "provide adequate sinks with hot and cold water sufficient in quantity and pressure for washing and disinfecting dishes", [], (.fact "provide adequate sinks with hot and cold water sufficient in quantity and pressure for washing and disinfecting dishes"), .review, 51230⟩,
  -- When the dishwashing facility is to be used by other than a single family group, it is recommended that the operator provide a two-compartment sink.
  ⟨.statement, "", .yes, .no, "When the dishwashing facility is to be used by other than a single family group, it is recommended that the operator provide a two-compartment sink.", [], (.fact "When the dishwashing facility is to be used by other than a single family group, it is recommended that the operator provide a two-compartment sink."), .nonoperative, 51231⟩,
  -- Every glass, cup, knife, fork, spoon and dish shall be washed thoroughly after each use with a suitable detergent and hot water and should be sanitized by one of the following methods:
  ⟨.duty, "Every glass, cup, knife, fork, spoon and dish", .yes, .no, "be washed thoroughly after each use with a suitable detergent and hot water and should be sanitized by one of the following methods", [], (.fact "be washed thoroughly after each use with a suitable detergent and hot water and should be sanitized by one of the following methods"), .review, 51232⟩,
  -- (A) immersion for at least 30 seconds in clean hot water at a temperature of at least 170°F, or
  ⟨.statement, "", .yes, .no, "(A) immersion for at least 30 seconds in clean hot water at a temperature of at least 170°F, or", [], (.fact "(A) immersion for at least 30 seconds in clean hot water at a temperature of at least 170°F, or"), .nonoperative, 51233⟩,
  -- (B) immersion for a period of at least one minute in a sanitizing solution containing
  ⟨.statement, "", .yes, .no, "(B) immersion for a period of at least one minute in a sanitizing solution containing", [⟨"at least one minute",.ge,1,1,"minute"⟩], (.fact "(B) immersion for a period of at least one minute in a sanitizing solution containing"), .nonoperative, 51234⟩,
  -- (1) not less than 50 parts per million of available chlorine at a temperature not less than75°F, or
  ⟨.statement, "", .yes, .no, "(1) not less than 50 parts per million of available chlorine at a temperature not less than75°F, or", [], (.fact "(1) not less than 50 parts per million of available chlorine at a temperature not less than75°F, or"), .nonoperative, 51235⟩,
  -- (2) any other chemical sanitizing agent which is effective and nontoxic under use conditions and for whicha suitable field test is available.
  ⟨.commencement, "any other chemical sanitizing agent", (.fact "which"), .no, "and nontoxic under use conditions and for whicha suitable field test is available", [], (.fact "and nontoxic under use conditions and for whicha suitable field test is available"), .review, 51236⟩,
  -- Such sanitizing agents, inuse solutions, shallprovide the equivalent bactericidal effect of a solution containing not less than 50 parts per millionofavailable chlorine at a temperature not less than 75°F.
  ⟨.statement, "", .yes, .no, "Such sanitizing agents, inuse solutions, shallprovide the equivalent bactericidal effect of a solution containing not less than 50 parts per millionofavailable chlorine at a temperature not less than 75°F.", [], (.fact "Such sanitizing agents, inuse solutions, shallprovide the equivalent bactericidal effect of a solution containing not less than 50 parts per millionofavailable chlorine at a temperature not less than 75°F."), .nonoperative, 51237⟩,
  -- Every other utensil used in the handling, preparing, or consumption of food and drink should be cleaned immediately after use.
  ⟨.procedure, "Every other utensil used in the handling, preparing, or consumption of food and drink", .yes, .no, "be cleaned immediately after use", [], (.fact "be cleaned immediately after use"), .review, 51238⟩
]
def art3751 : Article := ⟨3751,"105 CMR 420.310",art3751p0⟩

-- 105 CMR 420.311 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3752p0 : Array Rule := #[
  -- Sleeping shall not be permitted in areas used for the preparation, storage or service of food.
  ⟨.ban, "Sleeping", .yes, .no, "be permitted in areas used for the preparation, storage or service of food", [], (.fact "be permitted in areas used for the preparation, storage or service of food"), .review, 51239⟩
]
def art3752 : Article := ⟨3752,"105 CMR 420.311",art3752p0⟩

-- 105 CMR 420.312 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3753p0 : Array Rule := #[
  -- All equipment used in the preparation, storage or service of food shall be kept in good working order.
  ⟨.duty, "All equipment used in the preparation, storage or service of food", .yes, .no, "be kept in good working order", [], (.fact "be kept in good working order"), .review, 51240⟩
]
def art3753 : Article := ⟨3753,"105 CMR 420.312",art3753p0⟩

-- 105 CMR 420.313 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3754p0 : Array Rule := #[
  -- Animals shall not be allowed in areas used for the preparation storage or service of food.
  ⟨.ban, "Animals", .yes, .no, "be allowed in areas used for the preparation storage or service of food", [], (.fact "be allowed in areas used for the preparation storage or service of food"), .review, 51241⟩
]
def art3754 : Article := ⟨3754,"105 CMR 420.313",art3754p0⟩

-- 105 CMR 420.350 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3755p0 : Array Rule := #[
  -- Whenever milk, cream, food, or meals are furnished or offered for sale in a farm labor camp, the operator shall make adequate provision for the sanitary storing, handling, and protection of food and milk supplies until served or used.
  ⟨.duty, "cream, food, or meals are furnished or offered for sale in a farm labor camp, the operator", (.fact "Whenever milk"), .no, "make adequate provision for the sanitary storing, handling, and protection of food and milk supplies until served or used", [], (.fact "make adequate provision for the sanitary storing, handling, and protection of food and milk supplies until served or used"), .review, 51242⟩
]
def art3755 : Article := ⟨3755,"105 CMR 420.350",art3755p0⟩

-- 105 CMR 420.351 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3756p0 : Array Rule := #[
  -- All food shall be wholesome and suitable for human consumption.
  ⟨.duty, "All food", .yes, .no, "be wholesome and suitable for human consumption", [], (.fact "be wholesome and suitable for human consumption"), .review, 51243⟩
]
def art3756 : Article := ⟨3756,"105 CMR 420.351",art3756p0⟩

-- 105 CMR 420.352 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3757p0 : Array Rule := #[
  -- The operator should inform every person who handles food or drink to wash his hands with soap and water immediately after each use of the toilet or urinal.
  ⟨.procedure, "The operator", .yes, .no, "inform every person who handles food or drink to wash his hands with soap and water immediately after each use of the toilet or urinal", [], (.fact "inform every person who handles food or drink to wash his hands with soap and water immediately after each use of the toilet or urinal"), .review, 51244⟩,
  -- Every cook and every other person who aids in the preparation of any meal at a mess hall or other community feeding facility at a farm labor camp shall wash his hands thoroughly with soap and water before beginning to prepare each meal.
  ⟨.duty, "Every cook and every other person", (.fact "who aids in the preparation of any meal at a mess hall or other community feeding facility at a farm labor camp"), .no, "wash his hands thoroughly with soap and water before beginning to prepare each meal", [], (.fact "wash his hands thoroughly with soap and water before beginning to prepare each meal"), .review, 51245⟩
]
def art3757 : Article := ⟨3757,"105 CMR 420.352",art3757p0⟩

-- 105 CMR 420.400 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3758p0 : Array Rule := #[
  -- The operator shall not hire any person known to possess an active communicable disease, nor should he allow any person to handle food who is not in apparent good health and free from open sores and lesions.
  ⟨.ban, "The operator", .yes, .no, "hire any person known to possess an active communicable disease, nor should he allow any person to handle food who is not in apparent good health and free from open sores and lesions", [], (.fact "hire any person known to possess an active communicable disease, nor should he allow any person to handle food who is not in apparent good health and free from open sores and lesions"), .review, 51246⟩,
  -- He should refer all persons known or suspected of possessing a communicable disease to a physician, the board of health or the Massachusetts Department of Public Health.
  ⟨.procedure, "He", .yes, .no, "refer all persons known or suspected of possessing a communicable disease to a physician, the board of health or the Massachusetts Department of Public Health", [], (.fact "refer all persons known or suspected of possessing a communicable disease to a physician, the board of health or the Massachusetts Department of Public Health"), .review, 51247⟩
]
def art3758 : Article := ⟨3758,"105 CMR 420.400",art3758p0⟩

-- 105 CMR 420.401 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3759p0 : Array Rule := #[
  -- Whenever there shall occur in any farm labor camp a case of suspected food poisoning or an unusual prevalence of any other illness in which fever, diarrhea, sore throat, vomiting, or jaundice is a prominent symptom the operator shall report the outbreak immediately to the board of health or Massachusetts Department of Public Health in person or by telegraph or telephone.
  ⟨.duty, "", (.fact "Whenever there"), .no, "occur in any farm labor camp a case of suspected food poisoning or an unusual prevalence of any other illness in which fever, diarrhea, sore throat, vomiting, or jaundice is a prominent symptom the operator shall report the outbreak immediately to the board of health or Massachusetts Department of Public Health in person or by telegraph or telephone", [], (.fact "occur in any farm labor camp a case of suspected food poisoning or an unusual prevalence of any other illness in which fever, diarrhea, sore throat, vomiting, or jaundice is a prominent symptom the operator shall report the outbreak immediately to the board of health or Massachusetts Department of Public Health in person or by telegraph or telephone"), .review, 51248⟩
]
def art3759 : Article := ⟨3759,"105 CMR 420.401",art3759p0⟩

-- 105 CMR 420.430 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3760p0 : Array Rule := #[
  -- The operator shall take effective measures to prevent the breeding and to protectthepremisesfrom the entrance of rodents, flies, roaches and other vermin.
  ⟨.construction, "The operator", .yes, .no, "take effective measures to prevent the breeding and to protectthepremisesfrom the entrance of rodents, flies, roaches and other vermin", [], (.fact "take effective measures to prevent the breeding and to protectthepremisesfrom the entrance of rodents, flies, roaches and other vermin"), .review, 51249⟩
]
def art3760 : Article := ⟨3760,"105 CMR 420.430",art3760p0⟩

-- 105 CMR 420.431 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3761p0 : Array Rule := #[
  -- The operator shall provide the exterior openings ineverybuildingof the farm labor camp used for human habitation with screens containing not less than 16 meshes per inch.
  ⟨.duty, "The operator", .yes, .no, "provide the exterior openings ineverybuildingof the farm labor camp used for human habitation with screens containing not less than 16 meshes per inch", [], (.fact "provide the exterior openings ineverybuildingof the farm labor camp used for human habitation with screens containing not less than 16 meshes per inch"), .draft, 51250⟩,
  -- All screen doors shallbe tight fitting, in good repair and equipped with self-closing devices.
  ⟨.statement, "", .yes, .no, "All screen doors shallbe tight fitting, in good repair and equipped with self-closing devices.", [], (.fact "All screen doors shallbe tight fitting, in good repair and equipped with self-closing devices."), .nonoperative, 51251⟩
]
def art3761 : Article := ⟨3761,"105 CMR 420.431",art3761p0⟩

-- 105 CMR 420.432 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3762p0 : Array Rule := #[
  -- 420.431: Screening 420.450: Quantity and Quality of Water 420.451: Installation and Maintenance of Plumbing and Fixtures 420.452: Water from Unapproved Sources Allowed Only for Toilet Flushing 420.453: Cross Connections Prohibited 420.454: Drinking Water Samples 420.455: Drinking Fountains and Utensils 420.456: Water for Shed and Field Workers 420.457: Filling Water Barrels Section: continued 420.500: Operator Required to Establish and Maintain Handwashing, Bathing and Laundry Facilities 420.501: Handwashing Facilities 420.502: Bathing Facilities 420.503: Shower and Bathroom Ventilation 420.504: Common Towels Prohibited 420.505: Laundry Facilities 420.530: Minimum Facilities 420.531: Chemical Toilet and Privy 420.532: Toilet Location 420.533: Separate Toilet Facilities 420.534: Field Sanitation Facilities 420.535: Ventilation and Screening of Toilet Facilities 420.536: Maintenance of Toilet Facilities 420.550: Sewage Disposal 420.600: Number of Receptacles and Location 420.601: Refuse Storage 420.602: Refuse Disposal 420.603: Cleaning of Garbage Cans 420.630: Heating Facilities;
  ⟨.statement, "", .yes, .no, "420.431: Screening 420.450: Quantity and Quality of Water 420.451: Installation and Maintenance of Plumbing and Fixtures 420.452: Water from Unapproved Sources Allowed Only for Toilet Flushing 420.453: Cross Connections Prohibited 420.454: Drinking Water Samples 420.455: Drinking Fountains and Utensils 420.456: Water for Shed and Field Workers 420.457: Filling Water Barrels Section: continued 420.500: Operator Required to Establish and Maintain Handwashing, Bathing and Laundry Facilities 420.501: Handwashing Facilities 420.502: Bathing Facilities 420.503: Shower and Bathroom Ventilation 420.504: Common Towels Prohibited 420.505: Laundry Facilities 420.530: Minimum Facilities 420.531: Chemical Toilet and Privy 420.532: Toilet Location 420.533: Separate Toilet Facilities 420.534: Field Sanitation Facilities 420.535: Ventilation and Screening of Toilet Facilities 420.536: Maintenance of Toilet Facilities 420.550: Sewage Disposal 420.600: Number of Receptacles and Location 420.601: Refuse Storage 420.602: Refuse Disposal 420.603: Cleaning of Garbage Cans 420.630: Heating Facilities;", [], (.fact "420.431: Screening 420.450: Quantity and Quality of Water 420.451: Installation and Maintenance of Plumbing and Fixtures 420.452: Water from Unapproved Sources Allowed Only for Toilet Flushing 420.453: Cross Connections Prohibited 420.454: Drinking Water Samples 420.455: Drinking Fountains and Utensils 420.456: Water for Shed and Field Workers 420.457: Filling Water Barrels Section: continued 420.500: Operator Required to Establish and Maintain Handwashing, Bathing and Laundry Facilities 420.501: Handwashing Facilities 420.502: Bathing Facilities 420.503: Shower and Bathroom Ventilation 420.504: Common Towels Prohibited 420.505: Laundry Facilities 420.530: Minimum Facilities 420.531: Chemical Toilet and Privy 420.532: Toilet Location 420.533: Separate Toilet Facilities 420.534: Field Sanitation Facilities 420.535: Ventilation and Screening of Toilet Facilities 420.536: Maintenance of Toilet Facilities 420.550: Sewage Disposal 420.600: Number of Receptacles and Location 420.601: Refuse Storage 420.602: Refuse Disposal 420.603: Cleaning of Garbage Cans 420.630: Heating Facilities;"), .nonoperative, 51252⟩,
  -- Maintenance of Adequate Temperatures 420.631: Kerosene Heaters Prohibited 420.632: Venting of Permitted Heaters 420.633: Installation and Maintenance 420.650: Applicable Fire and Safety Laws 420.651: Fire Prevention and Fire Fighting 420.652: Safeguards Applicable to Agricultural Pesticides and Toxic Chemicals 420.653: Safe Storage of Flammable Materials 420.654: First-Aid Equipment Required 420.655: Availability of First-Aid Equipment for Ready Use 420.700: Curtailment 420.800: General Administration 420.810: Certificate of Occupancy Required 420.811: Procedure for Obtaining Certificate of Occupancy 420.812: Revocation of Certificate of Occupancy 420.813: Expiration of Certificate 420.820: Inspection of Farm Labor Camps 420.821: Complaints of Violations 420.830: Correction Orders 420.831: Revocation Orders 420.832: Content of Orders 420.833: Service of Orders 420.840: Variances 420.850: Requesting and Holding Hearing 420.851: Hearing of Petitioner 420.852: Procedure by the Department after Hearing 420.853: Official Hearing Record 420.854: Hearing Petition Not Submitted or Sustaining of Order 420.860: Appeals of Final Decision 420.870: Severability
  ⟨.scope, "Maintenance of Adequate Temperatures 420.631: Kerosene Heaters Prohibited 420.632: Venting of Permitted Heaters 420.633: Installation and Maintenance 420.650: Applicable Fire and Safety Laws 420.651: Fire Prevention and Fire Fighting 420.652: Safeguards", .yes, .no, "Agricultural Pesticides and Toxic Chemicals 420.653: Safe Storage of Flammable Materials 420.654: First-Aid Equipment Required 420.655: Availability of First-Aid Equipment for Ready Use 420.700: Curtailment 420.800: General Administration 420.810: Certificate of Occupancy Required 420.811: Procedure for Obtaining Certificate of Occupancy 420.812: Revocation of Certificate of Occupancy 420.813: Expiration of Certificate 420.820: Inspection of Farm Labor Camps 420.821: Complaints of Violations 420.830: Correction Orders 420.831: Revocation Orders 420.832: Content of Orders 420.833: Service of Orders 420.840: Variances 420.850: Requesting and Holding Hearing 420.851: Hearing of Petitioner 420.852: Procedure by the Department after Hearing 420.853: Official Hearing Record 420.854: Hearing Petition Not Submitted or Sustaining of Order 420.860: Appeals of Final Decision 420.870: Severability", [], (.fact "Agricultural Pesticides and Toxic Chemicals 420.653: Safe Storage of Flammable Materials 420.654: First-Aid Equipment Required 420.655: Availability of First-Aid Equipment for Ready Use 420.700: Curtailment 420.800: General Administration 420.810: Certificate of Occupancy Required 420.811: Procedure for Obtaining Certificate of Occupancy 420.812: Revocation of Certificate of Occupancy 420.813: Expiration of Certificate 420.820: Inspection of Farm Labor Camps 420.821: Complaints of Violations 420.830: Correction Orders 420.831: Revocation Orders 420.832: Content of Orders 420.833: Service of Orders 420.840: Variances 420.850: Requesting and Holding Hearing 420.851: Hearing of Petitioner 420.852: Procedure by the Department after Hearing 420.853: Official Hearing Record 420.854: Hearing Petition Not Submitted or Sustaining of Order 420.860: Appeals of Final Decision 420.870: Severability"), .review, 51253⟩
]
def art3762 : Article := ⟨3762,"105 CMR 420.432",art3762p0⟩

-- 105 CMR 420.450 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3763p0 : Array Rule := #[
  -- The operator shall supply a safe potable water supply sufficient in quantity and pressure to meet the needs of the occupants.
  ⟨.duty, "The operator", .yes, .no, "supply a safe potable water supply sufficient in quantity and pressure to meet the needs of the occupants", [], (.fact "supply a safe potable water supply sufficient in quantity and pressure to meet the needs of the occupants"), .review, 51254⟩,
  -- The water supply shall be obtained only from a public water supply, if available, or some other source approved by the Massachusetts Department of Public Health.
  ⟨.duty, "The water supply", (.fact "if available, or some other source approved by the Massachusetts Department of Public Health"), .no, "be obtained only from a public water supply", [], (.fact "be obtained only from a public water supply"), .review, 51255⟩
]
def art3763 : Article := ⟨3763,"105 CMR 420.450",art3763p0⟩

-- 105 CMR 420.451 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3764p0 : Array Rule := #[
  -- All pipes, pumps, and appurtenances deliveringdrinking water shall be installed in accordance with all applicable State or local codes and the operator shall maintain them in good working order.
  ⟨.duty, "All pipes, pumps, and appurtenances deliveringdrinking water", .yes, .no, "be installed in accordance with all applicable State or local codes and the operator shall maintain them in good working order", [], (.fact "be installed in accordance with all applicable State or local codes and the operator shall maintain them in good working order"), .review, 51256⟩,
  -- The area surrounding a pump or other fixtures used for water supply shall be properly drained and maintained in a sanitary condition.
  ⟨.duty, "The area surrounding a pump or other fixtures used for water supply", .yes, .no, "be properly drained and maintained in a sanitary condition", [], (.fact "be properly drained and maintained in a sanitary condition"), .review, 51257⟩
]
def art3764 : Article := ⟨3764,"105 CMR 420.451",art3764p0⟩

-- 105 CMR 420.452 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3765p0 : Array Rule := #[
  -- The operator shall not permit the use of water from any source not approved in accordance with 105 CMR 420.450, except for toilet flushing.
  ⟨.ban, "The operator", .yes, (.fact "except for toilet flushing"), "permit the use of water from any source not approved in accordance with 105 CMR 420.450", [], (.fact "permit the use of water from any source not approved in accordance with 105 CMR 420.450"), .review, 51258⟩,
  -- No taps shall be provided on such sources.
  ⟨.ban, "taps", .yes, .no, "be provided on such sources", [], (.fact "be provided on such sources"), .review, 51259⟩
]
def art3765 : Article := ⟨3765,"105 CMR 420.452",art3765p0⟩

-- 105 CMR 420.453 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3766p0 : Array Rule := #[
  -- The operator shall not permit anycross connectionto exist between any pipe carrying water from a source approved in accordance with 105 CMR 420.450 and any pipe carrying water from any other source.
  ⟨.ban, "The operator", .yes, .no, "permit anycross connectionto exist between any pipe carrying water from a source approved in accordance with 105 CMR 420.450 and any pipe carrying water from any other source", [], (.fact "permit anycross connectionto exist between any pipe carrying water from a source approved in accordance with 105 CMR 420.450 and any pipe carrying water from any other source"), .review, 51260⟩
]
def art3766 : Article := ⟨3766,"105 CMR 420.453",art3766p0⟩

-- 105 CMR 420.454 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3767p0 : Array Rule := #[
  -- The Massachusetts Department of Public Health shall require sampling and sanitary analysis of drinking water from private sources.
  ⟨.duty, "The Massachusetts Department of Public Health", .yes, .no, "require sampling and sanitary analysis of drinking water from private sources", [], (.fact "require sampling and sanitary analysis of drinking water from private sources"), .review, 51261⟩,
  -- Such samples and analyses should be made at least once prior to seasonal occupancy or at such other times and as frequently as the Massachusetts Department of Public Health considers appropriate.
  ⟨.procedure, "Such samples and analyses", .yes, .no, "be made at least once prior to seasonal occupancy or at such other times and as frequently as the Massachusetts Department of Public Health considers appropriate", [], (.fact "be made at least once prior to seasonal occupancy or at such other times and as frequently as the Massachusetts Department of Public Health considers appropriate"), .review, 51262⟩
]
def art3767 : Article := ⟨3767,"105 CMR 420.454",art3767p0⟩

-- 105 CMR 420.455 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3768p0 : Array Rule := #[
  -- The operator shall not make available or permit the use of any common drinking utensil.
  ⟨.ban, "The operator", .yes, .no, "make available or permit the use of any common drinking utensil", [], (.fact "make available or permit the use of any common drinking utensil"), .review, 51263⟩,
  -- Every drinking fountain he supplies shall be of sanitary design and construction.
  ⟨.duty, "Every drinking fountain he supplies", .yes, .no, "be of sanitary design and construction", [], (.fact "be of sanitary design and construction"), .review, 51264⟩
]
def art3768 : Article := ⟨3768,"105 CMR 420.455",art3768p0⟩

-- 105 CMR 420.456 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3769p0 : Array Rule := #[
  -- Where running water from an approved source is not available, the operator shall make drinking water in covered containers readily available to both shed and field workers.
  ⟨.duty, "the operator", (.fact "Where running water from an approved source is not available"), .no, "make drinking water in covered containers readily available to both shed and field workers", [], (.fact "make drinking water in covered containers readily available to both shed and field workers"), .review, 51265⟩,
  -- Water containers shall be disinfected at the start of each season and whenever else necessary, and shall be maintained in a clean and sanitary condition.
  ⟨.duty, "Water containers", (.fact "whenever else necessary, and shall be maintained in a clean and sanitary condition"), .no, "be disinfected at the start of each season and", [], (.fact "be disinfected at the start of each season and"), .review, 51266⟩,
  -- The filling hole plug shall be kept securely in place except during filling time.
  ⟨.duty, "The filling hole plug", .yes, (.fact "except during filling time"), "be kept securely in place", [], (.fact "be kept securely in place"), .review, 51267⟩
]
def art3769 : Article := ⟨3769,"105 CMR 420.456",art3769p0⟩

-- 105 CMR 420.457 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3770p0 : Array Rule := #[
  -- Only overhead hoses shall be used to fill water barrels.
  ⟨.duty, "Only overhead hoses", .yes, .no, "be used to fill water barrels", [], (.fact "be used to fill water barrels"), .review, 51268⟩,
  -- No overhead hose used to fill a water barrel shall be long enough to come in contact with the ground surface.
  ⟨.ban, "overhead hose used to fill a water barrel", .yes, .no, "be long enough to come in contact with the ground surface", [], (.fact "be long enough to come in contact with the ground surface"), .review, 51269⟩,
  -- The hose shall be provided with controls preventing its entering more than four inches into the water barrel.
  ⟨.duty, "The hose", .yes, .no, "be provided with controls preventing its entering more than four inches into the water barrel", [⟨"more than four inches",.gt,4,1,"inch"⟩], (.fact "be provided with controls preventing its entering more than four inches into the water barrel"), .review, 51270⟩
]
def art3770 : Article := ⟨3770,"105 CMR 420.457",art3770p0⟩

-- 105 CMR 420.500 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3771p0 : Array Rule := #[
  -- The operator shall provide handwashing, bathing, and laundry facilities, supplied with hot and cold water sufficient in quantity and pressure, for the use of all occupants.
  ⟨.duty, "The operator", .yes, .no, "provide handwashing, bathing, and laundry facilities, supplied with hot and cold water sufficient in quantity and pressure, for the use of all occupants", [], (.fact "provide handwashing, bathing, and laundry facilities, supplied with hot and cold water sufficient in quantity and pressure, for the use of all occupants"), .review, 51271⟩,
  -- These facilities shall be keptclean and in good repair.
  ⟨.duty, "These facilities", .yes, .no, "be keptclean and in good repair", [], (.fact "be keptclean and in good repair"), .review, 51272⟩
]
def art3771 : Article := ⟨3771,"105 CMR 420.500",art3771p0⟩

-- 105 CMR 420.501 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3772p0 : Array Rule := #[
  -- The operator shall provide wash basins or equivalent units in a ratio of one per 12 persons.
  ⟨.duty, "The operator", .yes, .no, "provide wash basins or equivalent units in a ratio of one per 12 persons", [], (.fact "provide wash basins or equivalent units in a ratio of one per 12 persons"), .review, 51273⟩,
  -- He shall provide soap at each wash basin or equivalent unit.
  ⟨.duty, "He", .yes, .no, "provide soap at each wash basin or equivalent unit", [], (.fact "provide soap at each wash basin or equivalent unit"), .review, 51274⟩,
  -- It is recommended that the operator so locate the washbasins to facilitate compliance with the handwashing requirements of 105 CMR 420.352 as well as to encourage good general hygienic practice.
  ⟨.statement, "", .yes, .no, "It is recommended that the operator so locate the washbasins to facilitate compliance with the handwashing requirements of 105 CMR 420.352 as well as to encourage good general hygienic practice.", [], (.fact "It is recommended that the operator so locate the washbasins to facilitate compliance with the handwashing requirements of 105 CMR 420.352 as well as to encourage good general hygienic practice."), .nonoperative, 51275⟩
]
def art3772 : Article := ⟨3772,"105 CMR 420.501",art3772p0⟩

-- 105 CMR 420.502 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3773p0 : Array Rule := #[
  -- (A) The operator shall provide showers or bathtubs in a ratio of one showerhead or bathtub for the first 12 persons, and an additional showerhead or bathtub for each 15 additional persons.
  ⟨.duty, "The operator", .yes, .no, "provide showers or bathtubs in a ratio of one showerhead or bathtub for the first 12 persons, and an additional showerhead or bathtub for each 15 additional persons", [], (.fact "provide showers or bathtubs in a ratio of one showerhead or bathtub for the first 12 persons, and an additional showerhead or bathtub for each 15 additional persons"), .review, 51276⟩,
  -- (B) Showerheads should be spaced at least three feet apart, with a minimum of nine square feet of floor space per unit.
  ⟨.procedure, "Showerheads", .yes, .no, "be spaced at least three feet apart, with a minimum of nine square feet of floor space per unit", [⟨"at least three feet",.ge,3,1,"feet"⟩], (.fact "be spaced at least three feet apart, with a minimum of nine square feet of floor space per unit"), .review, 51277⟩,
  -- (C) The operator shall provide separate bathing facilities for each sex, except in individual family units.
  ⟨.duty, "The operator", .yes, (.fact "except in individual family units"), "provide separate bathing facilities for each sex", [], (.fact "provide separate bathing facilities for each sex"), .draft, 51278⟩,
  -- (D) Shower floors shall be constructed of nonabsorbent, nonskid materials and sloped toward properly installed floor drains.
  ⟨.duty, "Shower floors", .yes, .no, "be constructed of nonabsorbent, nonskid materials and sloped toward properly installed floor drains", [], (.fact "be constructed of nonabsorbent, nonskid materials and sloped toward properly installed floor drains"), .review, 51279⟩,
  -- (E) The operator shall cause every shower room floor to be washed daily with a suitable detergent and hot water.
  ⟨.duty, "The operator", .yes, .no, "cause every shower room floor to be washed daily with a suitable detergent and hot water", [], (.fact "cause every shower room floor to be washed daily with a suitable detergent and hot water"), .review, 51280⟩,
  -- Use of a 5% solution of available chlorine is recommended as a disinfectant.
  ⟨.statement, "", .yes, .no, "Use of a 5% solution of available chlorine is recommended as a disinfectant.", [], (.fact "Use of a 5% solution of available chlorine is recommended as a disinfectant."), .nonoperative, 51281⟩,
  -- (F) The operator shall not permit the use of duckboards in a shower room.
  ⟨.ban, "The operator", .yes, .no, "permit the use of duckboards in a shower room", [], (.fact "permit the use of duckboards in a shower room"), .draft, 51282⟩
]
def art3773 : Article := ⟨3773,"105 CMR 420.502",art3773p0⟩

-- 105 CMR 420.503 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3774p0 : Array Rule := #[
  -- The operator shallprovide for the ventilation of each shower room and bathroom to the outdoors and shall screen each window orotherexterioropeningwith screens containing not less than 16 meshes per inch.
  ⟨.duty, "The operator shallprovide for the ventilation of each shower room and bathroom to the outdoors and", .yes, .no, "screen each window orotherexterioropeningwith screens containing not less than 16 meshes per inch", [], (.fact "screen each window orotherexterioropeningwith screens containing not less than 16 meshes per inch"), .draft, 51283⟩
]
def art3774 : Article := ⟨3774,"105 CMR 420.503",art3774p0⟩

-- 105 CMR 420.504 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3775p0 : Array Rule := #[
  -- The use of common towels shall not be permitted.
  ⟨.ban, "The use of common towels", .yes, .no, "be permitted", [], (.fact "be permitted"), .review, 51284⟩
]
def art3775 : Article := ⟨3775,"105 CMR 420.504",art3775p0⟩

-- 105 CMR 420.505 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3776p0 : Array Rule := #[
  -- (A) Tubs and Washers. The operator shall provide laundry tubs or mechanical washers in the ratio of one for each 20 persons.
  ⟨.duty, "Tubs and Washers. The operator", .yes, .no, "provide laundry tubs or mechanical washers in the ratio of one for each 20 persons", [], (.fact "provide laundry tubs or mechanical washers in the ratio of one for each 20 persons"), .review, 51285⟩,
  -- (B) Clothes Drying. The operator shall provide adequate clothes drying facilities.
  ⟨.duty, "Clothes Drying. The operator", .yes, .no, "provide adequate clothes drying facilities", [], (.fact "provide adequate clothes drying facilities"), .review, 51286⟩
]
def art3776 : Article := ⟨3776,"105 CMR 420.505",art3776p0⟩

-- 105 CMR 420.530 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3777p0 : Array Rule := #[
  -- (A) The operator shall provide at least the following toilet facilities:
  ⟨.duty, "The operator", .yes, .no, "provide at least the following toilet facilities", [], (.fact "provide at least the following toilet facilities"), .review, 51287⟩,
  -- (1) one water closet (or seat) for each ten women,
  ⟨.statement, "", .yes, .no, "(1) one water closet (or seat) for each ten women,", [], (.fact "(1) one water closet (or seat) for each ten women,"), .nonoperative, 51288⟩,
  -- (2) one water closet (or seat) for each ten men.
  ⟨.statement, "", .yes, .no, "(2) one water closet (or seat) for each ten men.", [], (.fact "(2) one water closet (or seat) for each ten men."), .nonoperative, 51289⟩,
  -- One urinal or 30 lineal feet of urinal trough may be substituted ona one for one basis, for up to one-third of the number ofwater closets (or seats) required:
  ⟨.permission, "One urinal or 30 lineal feet of urinal trough", .yes, .no, "be substituted ona one for one basis, for up to one-third of the number ofwater closets (or seats) required", [], (.fact "be substituted ona one for one basis, for up to one-third of the number ofwater closets (or seats) required"), .review, 51290⟩,
  -- (B) Provided, that in determining the number of facilities required, those family groups havingseparate toilet facilities shall not be counted.
  ⟨.ban, "Provided", (.fact "that in determining the number of facilities required, those family groups havingseparate toilet facilities"), .no, "be counted", [], (.fact "be counted"), .review, 51291⟩
]
def art3777 : Article := ⟨3777,"105 CMR 420.530",art3777p0⟩

-- 105 CMR 420.531 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3778p0 : Array Rule := #[
  -- (A) No chemical toilet or privy shall be permitted without the written permission of the local board of health.
  ⟨.ban, "chemical toilet or privy", .yes, .no, "be permitted without the written permission of the local board of health", [], (.fact "be permitted without the written permission of the local board of health"), .review, 51292⟩,
  -- (B) Any chemical toilet or privy permitted shall be so located and constructed that it
  ⟨.duty, "Any chemical toilet or privy permitted", .yes, .no, "be so located and constructed that it", [], (.fact "be so located and constructed that it"), .review, 51293⟩,
  -- (1) will not by leakage or seepage be a source of pollution of a water supply, surface water, or the adjacent ground surface;
  ⟨.ban, "", .yes, .no, "by leakage or seepage be a source of pollution of a water supply, surface water, or the adjacent ground surface", [], (.fact "by leakage or seepage be a source of pollution of a water supply, surface water, or the adjacent ground surface"), .review, 51294⟩,
  -- (2) will not permit access of flies to the privy vault;
  ⟨.ban, "", .yes, .no, "permit access of flies to the privy vault", [], (.fact "permit access of flies to the privy vault"), .review, 51295⟩,
  -- (3) will not be difficult to clean;
  ⟨.ban, "", .yes, .no, "be difficult to clean", [], (.fact "be difficult to clean"), .review, 51296⟩,
  -- (4) will not create unduly offensive odors;
  ⟨.exclusion, "", .yes, .no, "unduly offensive odors", [], (.fact "unduly offensive odors"), .review, 51297⟩,
  -- and (5) will not be within 100 feet of any sleeping room, dining room, mess hall, or kitchen.
  ⟨.ban, "and (5)", .yes, .no, "be within 100 feet of any sleeping room, dining room, mess hall, or kitchen", [], (.fact "be within 100 feet of any sleeping room, dining room, mess hall, or kitchen"), .review, 51298⟩
]
def art3778 : Article := ⟨3778,"105 CMR 420.531",art3778p0⟩

-- 105 CMR 420.532 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3779p0 : Array Rule := #[
  -- The operator shall locate the toilets so that they are no more than 200 feet from the door of the sleeping room of those people who are expected to use them.
  ⟨.duty, "The operator", .yes, .no, "locate the toilets so that they are no more than 200 feet from the door of the sleeping room of those people who are expected to use them", [⟨"no more than 200 feet",.le,200,1,"feet"⟩], (.fact "locate the toilets so that they are no more than 200 feet from the door of the sleeping room of those people who are expected to use them"), .draft, 51299⟩,
  -- Toilet facilities shallbe located so that they are accessible to every person without having to pass through any sleeping room other than the one or ones occupied by the person or his family.
  ⟨.statement, "", .yes, .no, "Toilet facilities shallbe located so that they are accessible to every person without having to pass through any sleeping room other than the one or ones occupied by the person or his family.", [], (.fact "Toilet facilities shallbe located so that they are accessible to every person without having to pass through any sleeping room other than the one or ones occupied by the person or his family."), .nonoperative, 51300⟩
]
def art3779 : Article := ⟨3779,"105 CMR 420.532",art3779p0⟩

-- 105 CMR 420.533 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3780p0 : Array Rule := #[
  -- The operator shall provide separate toilet facilities for each sex, except those to be used by not more thantwo family groups.
  ⟨.duty, "The operator", .yes, (.fact "except those to be used by not more thantwo family groups"), "provide separate toilet facilities for each sex", [], (.fact "provide separate toilet facilities for each sex"), .draft, 51301⟩,
  -- Each facility shall be clearly marked for the intended sexinEnglishand in the native language of the persons expected to use the facilities.
  ⟨.duty, "Each facility", .yes, .no, "be clearly marked for the intended sexinEnglishand in the native language of the persons expected to use the facilities", [], (.fact "be clearly marked for the intended sexinEnglishand in the native language of the persons expected to use the facilities"), .review, 51302⟩
]
def art3780 : Article := ⟨3780,"105 CMR 420.533",art3780p0⟩

-- 105 CMR 420.534 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3781p0 : Array Rule := #[
  -- The operator shall provide additional toilet facilities when farm activities require the workers to be more than 750 feet from the main toilet facilities ofthe camp unless transportation is readily available.
  ⟨.duty, "The operator", (.fact "when farm activities require the workers to be more than 750 feet from the main toilet facilities ofthe camp unless transportation is readily available"), .no, "provide additional toilet facilities", [⟨"more than 750 feet",.gt,750,1,"feet"⟩], (.fact "provide additional toilet facilities"), .review, 51303⟩,
  -- At least one water closet, privy, or chemical toilet shall be provided for each 100 workers.
  ⟨.duty, "privy, or chemical toilet", (.fact "At least one water closet"), .no, "be provided for each 100 workers", [], (.fact "be provided for each 100 workers"), .review, 51304⟩,
  -- These facilities shall be separate for each sex and shall be located not more than 750 feet from the work area.
  ⟨.duty, "These facilities", .yes, .no, "be separate for each sex and shall be located not more than 750 feet from the work area", [⟨"not more than 750 feet",.le,750,1,"feet"⟩], (.both (.fact "be separate for each sex") (.fact "be located not more than 750 feet from the work area")), .review, 51305⟩
]
def art3781 : Article := ⟨3781,"105 CMR 420.534",art3781p0⟩

-- 105 CMR 420.535 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3782p0 : Array Rule := #[
  -- The operator shall provide for the ventilation ofeach toilet room to the outdoors and shall screen eachwindowor other exterior opening of each toilet room, privyor chemicaltoilet roomwithscreens containing no less than 16 meshes per inch.
  ⟨.duty, "The operator", .yes, .no, "provide for the ventilation ofeach toilet room to the outdoors and shall screen eachwindowor other exterior opening of each toilet room, privyor chemicaltoilet roomwithscreens containing no less than 16 meshes per inch", [], (.both (.fact "provide for the ventilation ofeach toilet room to the outdoors") (.fact "screen eachwindowor other exterior opening of each toilet room, privyor chemicaltoilet roomwithscreens containing no less than 16 meshes per inch")), .review, 51306⟩
]
def art3782 : Article := ⟨3782,"105 CMR 420.535",art3782p0⟩

-- 105 CMR 420.536 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3783p0 : Array Rule := #[
  -- The operator shall maintain all toilet facilities in a clean and sanitary condition, and he shall keep them in good repair.
  ⟨.duty, "The operator", .yes, .no, "maintain all toilet facilities in a clean and sanitary condition, and he shall keep them in good repair", [], (.fact "maintain all toilet facilities in a clean and sanitary condition, and he shall keep them in good repair"), .review, 51307⟩,
  -- Toilets shall be supplied with a sufficient amount of toilet tissue.
  ⟨.duty, "Toilets", .yes, .no, "be supplied with a sufficient amount of toilet tissue", [], (.fact "be supplied with a sufficient amount of toilet tissue"), .review, 51308⟩
]
def art3783 : Article := ⟨3783,"105 CMR 420.536",art3783p0⟩

-- 105 CMR 420.550 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3784p0 : Array Rule := #[
  -- The operator shall provide a sanitary drainage system connected to the public sewerage system;
  ⟨.duty, "The operator", .yes, .no, "provide a sanitary drainage system connected to the public sewerage system", [], (.fact "provide a sanitary drainage system connected to the public sewerage system"), .review, 51309⟩,
  -- provided, that if because of distance or ground conditions connection to a public sewerage system is not practicable, the operator may provide a subsurface sewage disposalsystem which in in compliance with 310 CMR 15.00.
  ⟨.permission, "provided", (.both (.fact "if because of distance or ground conditions connection to a public sewerage system is not practicable") (.fact "that the operator")), .no, "provide a subsurface sewage disposalsystem which in in compliance with 310 CMR 15.00", [], (.fact "provide a subsurface sewage disposalsystem which in in compliance with 310 CMR 15.00"), .review, 51310⟩
]
def art3784 : Article := ⟨3784,"105 CMR 420.550",art3784p0⟩

-- 105 CMR 420.600 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3785p0 : Array Rule := #[
  -- The operator shall provide as many receptacles for the storage of garbage and rubbish as are sufficient to contain the accumulation before final collection or ultimate disposal, and shall so locate them that no objectionable odors enter any dwelling place.
  ⟨.duty, "The operator", .yes, .no, "provide as many receptacles for the storage of garbage and rubbish as are sufficient to contain the accumulation before final collection or ultimate disposal, and shall so locate them that no objectionable odors enter any dwelling place", [], (.both (.fact "provide as many receptacles for the storage of garbage and rubbish as are sufficient to contain the accumulation before final collection or ultimate disposal,") (.fact "so locate them that no objectionable odors enter any dwelling place")), .review, 51311⟩
]
def art3785 : Article := ⟨3785,"105 CMR 420.600",art3785p0⟩

-- 105 CMR 420.601 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3786p0 : Array Rule := #[
  -- Garbage shall be stored in fly-tight, covered, and watertight receptacles ofmetalor other durable material.
  ⟨.duty, "Garbage", .yes, .no, "be stored in fly-tight, covered, and watertight receptacles ofmetalor other durable material", [], (.fact "be stored in fly-tight, covered, and watertight receptacles ofmetalor other durable material"), .review, 51312⟩,
  -- Rubbish shall be stored in receptacles of metal or other durable material.
  ⟨.duty, "Rubbish", .yes, .no, "be stored in receptacles of metal or other durable material", [], (.fact "be stored in receptacles of metal or other durable material"), .review, 51313⟩
]
def art3786 : Article := ⟨3786,"105 CMR 420.601",art3786p0⟩

-- 105 CMR 420.602 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3787p0 : Array Rule := #[
  -- The operator shall provide for the ultimate disposal of garbage and rubbish no less often than twice a week.
  ⟨.duty, "The operator", .yes, .no, "provide for the ultimate disposal of garbage and rubbish no less often than twice a week", [], (.fact "provide for the ultimate disposal of garbage and rubbish no less often than twice a week"), .review, 51314⟩,
  -- Disposal shall be by disposal in a solid waste facility approved by the Massachusetts Department of Environmental Protection.
  ⟨.duty, "Disposal", .yes, .no, "be by disposal in a solid waste facility approved by the Massachusetts Department of Environmental Protection", [], (.fact "be by disposal in a solid waste facility approved by the Massachusetts Department of Environmental Protection"), .review, 51315⟩
]
def art3787 : Article := ⟨3787,"105 CMR 420.602",art3787p0⟩

-- 105 CMR 420.603 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3788p0 : Array Rule := #[
  -- The operator shall cause each garbage can to be thoroughly cleaned each time it is emptied.
  ⟨.duty, "The operator", .yes, .no, "cause each garbage can to be thoroughly cleaned each time it is emptied", [], (.fact "cause each garbage can to be thoroughly cleaned each time it is emptied"), .draft, 51316⟩
]
def art3788 : Article := ⟨3788,"105 CMR 420.603",art3788p0⟩

-- 105 CMR 420.630 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3789p0 : Array Rule := #[
  -- The operator of every farm labor camp shall provide heatingfacilities and shallalso supply heat in every room used for human habitation and in every bathroom of at least 68°F;
  ⟨.duty, "The operator of every farm labor camp", .yes, .no, "provide heatingfacilities and shallalso supply heat in every room used for human habitation and in every bathroom of at least 68°F", [], (.fact "provide heatingfacilities and shallalso supply heat in every room used for human habitation and in every bathroom of at least 68°F"), .review, 51317⟩,
  -- provided, that the requirement for heating facilities and heat shall apply only during the period from September 15 to May 15, both inclusive.
  ⟨.construction, "provided", (.fact "that the requirement for heating facilities and heat"), .no, "apply only during the period from September 15 to May 15, both inclusive", [], (.fact "apply only during the period from September 15 to May 15, both inclusive"), .review, 51318⟩
]
def art3789 : Article := ⟨3789,"105 CMR 420.630",art3789p0⟩

-- 105 CMR 420.631 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3790p0 : Array Rule := #[
  -- Kerosene space heaters are prohibited.
  ⟨.ban, "Kerosene space heaters", .yes, .no, "Kerosene space heaters are prohibited.", [], (.fact "Kerosene space heaters are prohibited."), .review, 51319⟩
]
def art3790 : Article := ⟨3790,"105 CMR 420.631",art3790p0⟩

-- 105 CMR 420.632 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3791p0 : Array Rule := #[
  -- Space heaters and water heaters, except electricalones, shall be properly vented to a chimney or duct leading to the outdoors in accordance with applicable local and state codes.
  ⟨.duty, "Space heaters and water heaters", .yes, (.fact "except electricalones"), "be properly vented to a chimney or duct leading to the outdoors in accordance with applicable local and state codes", [], (.fact "be properly vented to a chimney or duct leading to the outdoors in accordance with applicable local and state codes"), .review, 51320⟩
]
def art3791 : Article := ⟨3791,"105 CMR 420.632",art3791p0⟩

-- 105 CMR 420.633 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3792p0 : Array Rule := #[
  -- All heating facilities shall be installed in accordance with applicable state or local codes and shall be maintained in such a manner as to avoid a fire hazard and to prevent a dangerous concentration of fumes.
  ⟨.duty, "All heating facilities", .yes, .no, "be installed in accordance with applicable state or local codes and shall be maintained in such a manner as to avoid a fire hazard and to prevent a dangerous concentration of fumes", [], (.both (.fact "be installed in accordance with applicable state or local codes") (.fact "be maintained in such a manner as to avoid a fire hazard and to prevent a dangerous concentration of fumes")), .review, 51321⟩
]
def art3792 : Article := ⟨3792,"105 CMR 420.633",art3792p0⟩

-- 105 CMR 420.650 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3793p0 : Array Rule := #[
  -- All buildings in which farm workers sleep, bathe, toilet or eat shall be maintained and constructed and maintained in accordance with 780 CMR, 527 CMR 12.00 and 248 CMR.
  ⟨.duty, "All buildings in", (.fact "which farm workers sleep, bathe, toilet or eat"), .no, "be maintained and constructed and maintained in accordance with 780 CMR, 527 CMR 12.00 and 248 CMR", [], (.fact "be maintained and constructed and maintained in accordance with 780 CMR, 527 CMR 12.00 and 248 CMR"), .review, 51322⟩
]
def art3793 : Article := ⟨3793,"105 CMR 420.650",art3793p0⟩

-- 105 CMR 420.651 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3794p0 : Array Rule := #[
  -- The operator shall provide such facilities, equipment, and fire breaks for fire prevention and fire fighting as may be required by the local fire department.
  ⟨.duty, "The operator", .yes, .no, "provide such facilities, equipment, and fire breaks for fire prevention and fire fighting as may be required by the local fire department", [], (.fact "provide such facilities, equipment, and fire breaks for fire prevention and fire fighting as may be required by the local fire department"), .review, 51323⟩,
  -- He shall instruct the occupants of the camp of the measures to take in case of fire.
  ⟨.duty, "He", .yes, .no, "instruct the occupants of the camp of the measures to take in case of fire", [], (.fact "instruct the occupants of the camp of the measures to take in case of fire"), .review, 51324⟩,
  -- These instructions, both in English and in the native language of the workers, shall be posted in a conspicuous place.
  ⟨.duty, "These instructions, both in English and in the native language of the workers", .yes, .no, "be posted in a conspicuous place", [], (.fact "be posted in a conspicuous place"), .review, 51325⟩
]
def art3794 : Article := ⟨3794,"105 CMR 420.651",art3794p0⟩

-- 105 CMR 420.652 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3795p0 : Array Rule := #[
  -- (A) Agricultural pesticides and toxic chemicals shall not be stored in the housing area.
  ⟨.ban, "Agricultural pesticides and toxic chemicals", .yes, .no, "be stored in the housing area", [], (.fact "be stored in the housing area"), .review, 51326⟩,
  -- (B) The operator shall not permit workers to handle agricultural pesticides or toxic chemicals unless the workers are instructed as to their proper usage, handling, and necessary safety precautions.
  ⟨.ban, "The operator", .yes, (.fact "unless the workers are instructed as to their proper usage, handling, and necessary safety precautions"), "permit workers to handle agricultural pesticides or toxic chemicals", [], (.fact "permit workers to handle agricultural pesticides or toxic chemicals"), .review, 51327⟩
]
def art3795 : Article := ⟨3795,"105 CMR 420.652",art3795p0⟩

-- 105 CMR 420.653 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3796p0 : Array Rule := #[
  -- Flammable or volatile liquids or materials, except for those needed for current household use, shall not be stored in or adjacent to rooms used for living purposes.
  ⟨.ban, "Flammable or volatile liquids or materials", .yes, (.fact "except for those needed for current household use"), "be stored in or adjacent to rooms used for living purposes", [], (.fact "be stored in or adjacent to rooms used for living purposes"), .review, 51328⟩
]
def art3796 : Article := ⟨3796,"105 CMR 420.653",art3796p0⟩

-- 105 CMR 420.654 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3797p0 : Array Rule := #[
  -- The operator shall provide a standard 24-unit first-aid kit or its equivalent which he shall keep stocked and available for the emergency treatment of any person in the farm labor camp.
  ⟨.duty, "The operator", .yes, .no, "provide a standard 24-unit first-aid kit or its equivalent which he shall keep stocked and available for the emergency treatment of any person in the farm labor camp", [], (.fact "provide a standard 24-unit first-aid kit or its equivalent which he shall keep stocked and available for the emergency treatment of any person in the farm labor camp"), .review, 51329⟩
]
def art3797 : Article := ⟨3797,"105 CMR 420.654",art3797p0⟩

-- 105 CMR 420.655 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3798p0 : Array Rule := #[
  -- The operator should care for or place the first-aid equipment in the care and charge of a responsible person and should make provision for the ready use of that equipment at all times.
  ⟨.procedure, "The operator", .yes, .no, "care for or place the first-aid equipment in the care and charge of a responsible person and should make provision for the ready use of that equipment at all times", [], (.fact "care for or place the first-aid equipment in the care and charge of a responsible person and should make provision for the ready use of that equipment at all times"), .review, 51330⟩
]
def art3798 : Article := ⟨3798,"105 CMR 420.655",art3798p0⟩

-- 105 CMR 420.700 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3799p0 : Array Rule := #[
  -- No person shall cause the water, electricity, or other utility, service, facility, or equipment which is required to be made available under these minimum standards to be shut off or removed from any occupied structure except for such temporary period as may be necessary during actual repairs or alterations or during temporary emergencies when curtailment of service is approved by the Massachusetts Department of Public Health.
  ⟨.ban, "person", .yes, (.fact "except for such temporary period as may be necessary during actual repairs or alterations or during temporary emergencies when curtailment of service is approved by the Massachusetts Department of Public Health"), "cause the water, electricity, or other utility, service, facility, or equipment which is required to be made available under these minimum standards to be shut off or removed from any occupied structure", [], (.fact "cause the water, electricity, or other utility, service, facility, or equipment which is required to be made available under these minimum standards to be shut off or removed from any occupied structure"), .review, 51331⟩
]
def art3799 : Article := ⟨3799,"105 CMR 420.700",art3799p0⟩

-- 105 CMR 420.800 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3800p0 : Array Rule := #[
  -- (A) Applicability of 105 CMR400.000: State Sanitary Code, Chapter I: General Administrative Procedures.
  ⟨.statement, "", .yes, .no, "(A) Applicability of 105 CMR400.000: State Sanitary Code, Chapter I: General Administrative Procedures.", [], (.fact "(A) Applicability of 105 CMR400.000: State Sanitary Code, Chapter I: General Administrative Procedures."), .nonoperative, 51332⟩,
  -- The provisions of 105 CMR 400.000: State Sanitary Code, Chapter I: General Administrative Procedures, with respect to administration and enforcement of these minimum standards shall apply, unless otherwise specified, to 105 CMR 420.000.
  ⟨.construction, "The provisions of 105 CMR 400.000: State Sanitary Code, Chapter I: General Administrative Procedures, with respect to administration and enforcement of these minimum standards", .yes, (.fact "unless otherwise specified, to 105 CMR 420.000"), "apply", [], (.fact "apply"), .review, 51333⟩,
  -- (B) No Restriction Implied Upon Authority of Local Boards of Health.
  ⟨.statement, "", .yes, .no, "(B) No Restriction Implied Upon Authority of Local Boards of Health.", [], (.fact "(B) No Restriction Implied Upon Authority of Local Boards of Health."), .nonoperative, 51334⟩,
  -- The provisions of 105 CMR 420.000 shall not be construed to limit or restrict the powers or duties of local boards of health.
  ⟨.construction, "The provisions of 105 CMR 420.000", .yes, .no, "shall not be construed to limit or restrict the powers or duties of local boards of health", [], (.fact "shall not be construed to limit or restrict the powers or duties of local boards of health"), .review, 51335⟩
]
def art3800 : Article := ⟨3800,"105 CMR 420.800",art3800p0⟩

-- 105 CMR 420.810 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3801p0 : Array Rule := #[
  -- A farm labor camp shall not be operated by any person or occupied by workers until a current certificate of occupancy has been issued and posted in the headquartersor main building of such camp.
  ⟨.ban, "A farm labor camp", .yes, .no, "be operated by any person or occupied by workers until a current certificate of occupancy has been issued and posted in the headquartersor main building of such camp", [], (.fact "be operated by any person or occupied by workers until a current certificate of occupancy has been issued and posted in the headquartersor main building of such camp"), .review, 51336⟩
]
def art3801 : Article := ⟨3801,"105 CMR 420.810",art3801p0⟩

-- 105 CMR 420.811 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3802p0 : Array Rule := #[
  -- A certificate of occupancy shallnot be issued until an application containing information as required by the Massachusetts Department of Public Health has been submitted to and approved by said Department.
  ⟨.statement, "", .yes, .no, "A certificate of occupancy shallnot be issued until an application containing information as required by the Massachusetts Department of Public Health has been submitted to and approved by said Department.", [], (.fact "A certificate of occupancy shallnot be issued until an application containing information as required by the Massachusetts Department of Public Health has been submitted to and approved by said Department."), .nonoperative, 51337⟩,
  -- Such application shall be obtained from the Massachusetts Department of Public Health, completed by the operator and returned to said Department at least 21 days prior to the expected opening date of the farm labor camp;
  ⟨.duty, "Such application", .yes, .no, "be obtained from the Massachusetts Department of Public Health, completed by the operator and returned to said Department at least 21 days prior to the expected opening date of the farm labor camp", [⟨"at least 21 days",.ge,21,1,"day"⟩], (.fact "be obtained from the Massachusetts Department of Public Health, completed by the operator and returned to said Department at least 21 days prior to the expected opening date of the farm labor camp"), .review, 51338⟩,
  -- provided, that in the case of an emergency where a farmer is threatened by loss of crop he may apply in writing to the said Department asking for a waiver of the 21 day notice and requesting an immediate inspection of the quarters to be occupied.
  ⟨.permission, "provided", (.both (.fact "where a farmer is threatened by loss of crop he") (.fact "that in the case of an emergency")), .no, "apply in writing to the said Department asking for a waiver of the 21 day notice and requesting an immediate inspection of the quarters to be occupied", [], (.fact "apply in writing to the said Department asking for a waiver of the 21 day notice and requesting an immediate inspection of the quarters to be occupied"), .review, 51339⟩
]
def art3802 : Article := ⟨3802,"105 CMR 420.811",art3802p0⟩

-- 105 CMR 420.812 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3803p0 : Array Rule := #[
  -- A certificate of occupancy issued inaccordance with the provisions of 105 CMR 420.000 may be revoked forany violation of this code which the MassachusettsDepartmentofPublic Healthdetermines exists.
  ⟨.permission, "A certificate of occupancy issued inaccordance with the provisions of 105 CMR 420.000", .yes, .no, "be revoked forany violation of this code which the MassachusettsDepartmentofPublic Healthdetermines exists", [], (.fact "be revoked forany violation of this code which the MassachusettsDepartmentofPublic Healthdetermines exists"), .review, 51340⟩
]
def art3803 : Article := ⟨3803,"105 CMR 420.812",art3803p0⟩

-- 105 CMR 420.813 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3804p0 : Array Rule := #[
  -- The certificate of occupancy shall expire on December 31 following the date of issue and maybe revoked for cause at any time by the Massachusetts Department of Public Health.
  ⟨.duty, "The certificate of occupancy", .yes, .no, "expire on December 31 following the date of issue and maybe revoked for cause at any time by the Massachusetts Department of Public Health", [], (.fact "expire on December 31 following the date of issue and maybe revoked for cause at any time by the Massachusetts Department of Public Health"), .review, 51341⟩
]
def art3804 : Article := ⟨3804,"105 CMR 420.813",art3804p0⟩

-- 105 CMR 420.820 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3805p0 : Array Rule := #[
  -- (A) All farm labor camps shall be inspected annually by the Massachusetts Department of Public Health.
  ⟨.duty, "All farm labor camps", .yes, .no, "be inspected annually by the Massachusetts Department of Public Health", [], (.fact "be inspected annually by the Massachusetts Department of Public Health"), .review, 51342⟩,
  -- Inlieu thereof, said Department may delegate any such annual inspection to the board of health of the city or town where said camp is located.
  ⟨.permission, "Inlieu thereof, said Department", (.fact "where said camp is located"), .no, "delegate any such annual inspection to the board of health of the city or town", [], (.fact "delegate any such annual inspection to the board of health of the city or town"), .review, 51343⟩,
  -- (B) If inspection of a farm labor camp is delegated to the board of health as provided in M.G.L. c. 111, § 128G, said board shall make its inspection and file its report to the Massachusetts Department of Public Health on a form prescribed by the Massachusetts Department of Public Health within 30 days of notice of such delegation.
  ⟨.duty, "§ 128G, said board", (.fact "If inspection of a farm labor camp is delegated to the board of health as provided in M.G.L. c. 111"), .no, "make its inspection and file its report to the Massachusetts Department of Public Health on a form prescribed by the Massachusetts Department of Public Health within 30 days of notice of such delegation", [⟨"within 30 days",.le,30,1,"day"⟩], (.both (.fact "make its inspection") (.fact "file its report to the Massachusetts Department of Public Health on a form prescribed by the Massachusetts Department of Public Health within 30 days of notice of such delegation")), .review, 51344⟩
]
def art3805 : Article := ⟨3805,"105 CMR 420.820",art3805p0⟩

-- 105 CMR 420.821 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3806p0 : Array Rule := #[
  -- The Massachusetts Department of Public Health shall investigate within 30 days all signed written complaints of violations of 105 CMR 420.000.
  ⟨.duty, "The Massachusetts Department of Public Health", .yes, .no, "investigate within 30 days all signed written complaints of violations of 105 CMR 420.000", [⟨"within 30 days",.le,30,1,"day"⟩], (.both (.fact "investigate") (.quantity "elapsed | within 30 days all signed written complaints of violations of 105 CMR 420.000" ⟨"within 30 days",.le,30,1,"day"⟩)), .review, 51345⟩,
  -- The board of health shall forward forthwith to the Massachusetts Department of Public Health any such written complaint which may be directed to said board.
  ⟨.duty, "The board of health", .yes, .no, "forward forthwith to the Massachusetts Department of Public Health any such written complaint which may be directed to said board", [], (.fact "forward forthwith to the Massachusetts Department of Public Health any such written complaint which may be directed to said board"), .review, 51346⟩
]
def art3806 : Article := ⟨3806,"105 CMR 420.821",art3806p0⟩

-- 105 CMR 420.830 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3807p0 : Array Rule := #[
  -- If an inspection as provided in 105 CMR 400.000 or in 105 CMR 420.000 reveals that a farm laborcamp does not comply with the provisions of 105 CMR420.000,the MassachusettsDepartment of Public Health may order the person responsible to comply with the violated provisions within a specified time as determined by the Massachusetts Department of Public Health.
  ⟨.permission, "the MassachusettsDepartment of Public Health", (.fact "If an inspection as provided in 105 CMR 400.000 or in 105 CMR 420.000 reveals that a farm laborcamp does not comply with the provisions of 105 CMR420.000"), .no, "order the person responsible to comply with the violated provisions within a specified time as determined by the Massachusetts Department of Public Health", [], (.fact "order the person responsible to comply with the violated provisions within a specified time as determined by the Massachusetts Department of Public Health"), .review, 51347⟩
]
def art3807 : Article := ⟨3807,"105 CMR 420.830",art3807p0⟩

-- 105 CMR 420.831 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3808p0 : Array Rule := #[
  -- If an inspection as provided for in 105 CMR 400.000: State Sanitary Code Chapter I: General Administrative Procedures or 105 CMR 420.000 reveals that a building used for human habitation so fails to comply with the provisions of 105 CMR 420.000 as to endanger or materially impair the healthorwell-beingofthe occupants of the public, the Massachusetts Department of Public Healthmay revoke the certificate of occupancy.
  ⟨.statement, "", .yes, .no, "If an inspection as provided for in 105 CMR 400.000: State Sanitary Code Chapter I: General Administrative Procedures or 105 CMR 420.000 reveals that a building used for human habitation so fails to comply with the provisions of 105 CMR 420.000 as to endanger or materially impair the healthorwell-beingofthe occupants of the public, the Massachusetts Department of Public Healthmay revoke the certificate of occupancy.", [], (.fact "If an inspection as provided for in 105 CMR 400.000: State Sanitary Code Chapter I: General Administrative Procedures or 105 CMR 420.000 reveals that a building used for human habitation so fails to comply with the provisions of 105 CMR 420.000 as to endanger or materially impair the healthorwell-beingofthe occupants of the public, the Massachusetts Department of Public Healthmay revoke the certificate of occupancy."), .nonoperative, 51348⟩
]
def art3808 : Article := ⟨3808,"105 CMR 420.831",art3808p0⟩

-- 105 CMR 420.832 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3809p0 : Array Rule := #[
  -- (A) Every order authorized by 105 CMR 420.000 shall be in writing.
  ⟨.duty, "Every order authorized by 105 CMR 420.000", .yes, .no, "be in writing", [], (.fact "be in writing"), .review, 51349⟩,
  -- (B) Subject to the emergency provisions of this code any order issued shall:
  ⟨.duty, "", (.fact "Subject to the emergency provisions of this code any order issued"), .no, "(B) Subject to the emergency provisions of this code any order issued shall:", [], (.fact "(B) Subject to the emergency provisions of this code any order issued shall:"), .review, 51350⟩,
  -- (1) include a statement of the violation or defect, and may suggest action, which if taken, will effect compliance with 105 CMR 420.000;
  ⟨.permission, "include a statement of the violation or defect, and", (.fact "if taken, will effect compliance with 105 CMR 420.000"), .no, "suggest action, which", [], (.fact "suggest action, which"), .review, 51351⟩,
  -- (2) allot a reasonable time for any action it requires;
  ⟨.statement, "", .yes, .no, "(2) allot a reasonable time for any action it requires;", [], (.fact "(2) allot a reasonable time for any action it requires;"), .nonoperative, 51352⟩,
  -- and (3) inform the person to whom it is directed of his right to a hearing, and of his responsibility to request the hearing, and to whom the request shall be made.
  ⟨.duty, "and (3) inform the person to whom it is directed of his right to a hearing, and of his responsibility to request the hearing, and to whom the request", .yes, .no, "be made", [], (.fact "be made"), .review, 51353⟩
]
def art3809 : Article := ⟨3809,"105 CMR 420.832",art3809p0⟩

-- 105 CMR 420.833 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3810p0 : Array Rule := #[
  -- Service of Orders issued under the provisions of105 CMR 420.000 shall be served in accordance with 105 CMR 420.400.
  ⟨.duty, "Service of Orders issued under the provisions of105 CMR 420.000", .yes, .no, "be served in accordance with 105 CMR 420.400", [], (.fact "be served in accordance with 105 CMR 420.400"), .review, 51354⟩
]
def art3810 : Article := ⟨3810,"105 CMR 420.833",art3810p0⟩

-- 105 CMR 420.840 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3811p0 : Array Rule := #[
  -- (A) The designee of the Commissioner of the Massachusetts Department of Public Health may vary the application of any provision of 105 CMR 420.000 with respect to any particular case when, in his/her opinion, the enforcement thereof would do manifest injustice;
  ⟨.permission, "The designee of the Commissioner of the Massachusetts Department of Public Health", (.fact "when, in his/her opinion, the enforcement thereof would do manifest injustice"), .no, "vary the application of any provision of 105 CMR 420.000 with respect to any particular case", [], (.fact "vary the application of any provision of 105 CMR 420.000 with respect to any particular case"), .review, 51355⟩,
  -- provided, that the decision of the Massachusetts Department of Public Health shall not conflict with the spirit of 105 CMR 420.000.
  ⟨.ban, "provided", (.fact "that the decision of the Massachusetts Department of Public Health"), .no, "conflict with the spirit of 105 CMR 420.000", [], (.fact "conflict with the spirit of 105 CMR 420.000"), .review, 51356⟩,
  -- (B) A copy of any such variance shall, while it is ineffect, be available to the public at all reasonable hours in the office of the Commissioner of Public Health of the Commonwealth.
  ⟨.duty, "A copy of any such variance", .yes, .no, "while it is ineffect, be available to the public at all reasonable hours in the office of the Commissioner of Public Health of the Commonwealth", [], (.fact "while it is ineffect, be available to the public at all reasonable hours in the office of the Commissioner of Public Health of the Commonwealth"), .draft, 51357⟩
]
def art3811 : Article := ⟨3811,"105 CMR 420.840",art3811p0⟩

-- 105 CMR 420.850 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3812p0 : Array Rule := #[
  -- The person to whom any order has been served pursuant to any regulation of 105 CMR 420.000 may request a hearing before the Commissioner of Public Health by filing within seven days after the day the order was served in the office of the Commissioner of Public Health a written petition requesting a hearing on the matter.
  ⟨.permission, "The person to whom any order has been served pursuant to any regulation of 105 CMR 420.000", .yes, .no, "request a hearing before the Commissioner of Public Health by filing within seven days after the day the order was served in the office of the Commissioner of Public Health a written petition requesting a hearing on the matter", [⟨"within seven days",.le,7,1,"day"⟩], (.fact "request a hearing before the Commissioner of Public Health by filing within seven days after the day the order was served in the office of the Commissioner of Public Health a written petition requesting a hearing on the matter"), .review, 51358⟩,
  -- Upon receipt of such petition the Commissioner or his/her designee shall set a time and place for such hearing and shall inform the petitioner thereof in writing.
  ⟨.duty, "", (.fact "Upon receipt of such petition the Commissioner or his/her designee"), .no, "set a time and place for such hearing and shall inform the petitioner thereof in writing", [], (.both (.fact "set a time and place for such hearing") (.fact "inform the petitioner thereof in writing")), .review, 51359⟩,
  -- The hearing shall be commenced not later than ten days after the day on which the petition was filed;
  ⟨.duty, "The hearing", .yes, .no, "be commenced not later than ten days after the day on which the petition was filed", [⟨"not later than ten days",.le,10,1,"day"⟩], (.both (.fact "be commenced") (.quantity "elapsed | not later than ten days after the day on which the petition was filed" ⟨"not later than ten days",.le,10,1,"day"⟩)), .review, 51360⟩,
  -- provided, that upon application of the petitioner the Commissioner may postpone the date of the hearing for a reasonable time beyond such ten-day period if in his judgment the petitioner has submitted a good and sufficient reason for such postponement.
  ⟨.permission, "provided", (.both (.fact "upon application of the petitioner the Commissioner") (.both (.fact "if in his judgment the petitioner has submitted a good and sufficient reason for such postponement") (.fact "that"))), .no, "postpone the date of the hearing for a reasonable time beyond such ten-day period", [], (.fact "postpone the date of the hearing for a reasonable time beyond such ten-day period"), .review, 51361⟩
]
def art3812 : Article := ⟨3812,"105 CMR 420.850",art3812p0⟩

-- 105 CMR 420.851 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3813p0 : Array Rule := #[
  -- At the hearingthe petitioner shall be given an opportunity to be heard and to show why the order should be modified or withdrawn.
  ⟨.duty, "At the hearingthe petitioner", .yes, .no, "be given an opportunity to be heard and to show why the order should be modified or withdrawn", [], (.fact "be given an opportunity to be heard and to show why the order should be modified or withdrawn"), .review, 51362⟩
]
def art3813 : Article := ⟨3813,"105 CMR 420.851",art3813p0⟩

-- 105 CMR 420.852 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3814p0 : Array Rule := #[
  -- After the hearingthe MassachusettsDepartment of Public Health shall sustain, modify, or withdraw the order and shall inform the petitioner in writing of its decision.
  ⟨.duty, "After the hearingthe MassachusettsDepartment of Public Health", .yes, .no, "sustain, modify, or withdraw the order and shall inform the petitioner in writing of its decision", [], (.both (.fact "sustain, modify, or withdraw the order") (.fact "inform the petitioner in writing of its decision")), .review, 51363⟩,
  -- Ifthe Massachusetts Department of Public Health sustains or modifies the order, it shall be carried out within the time period allotted in the original or in the modification.
  ⟨.duty, "Ifthe Massachusetts Department of Public Health sustains or modifies the order, it", .yes, .no, "be carried out within the time period allotted in the original or in the modification", [], (.fact "be carried out within the time period allotted in the original or in the modification"), .review, 51364⟩
]
def art3814 : Article := ⟨3814,"105 CMR 420.852",art3814p0⟩

-- 105 CMR 420.853 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3815p0 : Array Rule := #[
  -- Every notice, order, or other record prepared by the Massachusetts Department of Public Health in connection with the hearing shall be entered as a matter of public record in the office of the Commissioner of Public Health of the Commonwealth.
  ⟨.duty, "Every notice, order, or other record prepared by the Massachusetts Department of Public Health in connection with the hearing", .yes, .no, "be entered as a matter of public record in the office of the Commissioner of Public Health of the Commonwealth", [], (.fact "be entered as a matter of public record in the office of the Commissioner of Public Health of the Commonwealth"), .review, 51365⟩
]
def art3815 : Article := ⟨3815,"105 CMR 420.853",art3815p0⟩

-- 105 CMR 420.854 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3816p0 : Array Rule := #[
  -- If a written petition for a hearing is not filed in the office of the Commissioner of Public Health of the Commonwealth within seven days after the day an order has been issued, or if after a hearing the order has been sustained in any part, each day's failure to comply with the order as issued or modified shall constitute an additional offense.
  ⟨.construction, "or each day's failure to comply with the order as issued or modified", (.both (.fact "If a written petition for a hearing is not filed in the office of the Commissioner of Public Health of the Commonwealth within seven days after the day an order has been issued") (.fact "if after a hearing the order has been sustained in any part")), .no, "constitute an additional offense", [⟨"within seven days",.le,7,1,"day"⟩], (.fact "constitute an additional offense"), .review, 51366⟩
]
def art3816 : Article := ⟨3816,"105 CMR 420.854",art3816p0⟩

-- 105 CMR 420.860 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3817p0 : Array Rule := #[
  -- Any person aggrieved by the final decision of the Massachusetts Department of Public Health with respect to the denial of plan approval, the denial or revocation, or failure to renew a certificate, or with respect to any order issued under the provisions of 105 CMR 420.000 may seek relief therefrom in any court of competent jurisdiction, as provided by the laws of this Commonwealth.
  ⟨.permission, "Any person aggrieved by the final decision of the Massachusetts Department of Public Health with respect to the denial of plan approval, the denial or revocation, or failure to renew a certificate, or with respect to any order issued under the provisions of 105 CMR 420.000", .yes, .no, "seek relief therefrom in any court of competent jurisdiction, as provided by the laws of this Commonwealth", [], (.fact "seek relief therefrom in any court of competent jurisdiction, as provided by the laws of this Commonwealth"), .review, 51367⟩
]
def art3817 : Article := ⟨3817,"105 CMR 420.860",art3817p0⟩

-- 105 CMR 420.870 https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
def art3818p0 : Array Rule := #[
  -- Each provision of 105 CMR 420.000 shall be construed as separate to the end that if any regulation, sentence, clause or phrase thereof shall be held invalid for any reason, the remainder of 105 CMR 420.000 and all other regulations shall continue in full force.
  ⟨.construction, "Each provision of 105 CMR 420.000", (.fact "if any regulation, sentence, clause or phrase thereof shall be held invalid for any reason, the remainder of 105 CMR 420.000 and all other regulations shall continue in full force"), .no, "shall be construed as separate to the end that", [], (.fact "shall be construed as separate to the end that"), .review, 51368⟩,
  -- REGULATORY AUTHORITY 105 CMR 420.000: M.G.L. c. 111, §§ 3 and 127A.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 105 CMR 420.000: M.G.L. c. 111, §§ 3 and 127A.", [], (.fact "REGULATORY AUTHORITY 105 CMR 420.000: M.G.L. c. 111, §§ 3 and 127A."), .nonoperative, 51369⟩
]
def art3818 : Article := ⟨3818,"105 CMR 420.870",art3818p0⟩

-- 105 CMR 425.001 https://www.mass.gov/regulations/105-CMR-42500-rights-of-visitation-for-migrant-workers
def art3819p0 : Array Rule := #[
  -- The purpose of 105 CMR 425.000 is to protect the civil rights of Migrant Farm Workers in the Commonwealth of Massachusetts.
  ⟨.purpose, "The", .yes, .no, "105 CMR 425.000 is to protect the civil rights of Migrant Farm Workers in the Commonwealth of Massachusetts", [], (.fact "105 CMR 425.000 is to protect the civil rights of Migrant Farm Workers in the Commonwealth of Massachusetts"), .review, 51370⟩
]
def art3819 : Article := ⟨3819,"105 CMR 425.001",art3819p0⟩

-- 105 CMR 425.002 https://www.mass.gov/regulations/105-CMR-42500-rights-of-visitation-for-migrant-workers
def art3820p0 : Array Rule := #[
  -- 105 CMR 425.000 is adopted under authority of M.G.L. c. 111, §§ 3 and 128H.
  ⟨.statement, "", .yes, .no, "105 CMR 425.000 is adopted under authority of M.G.L. c. 111, §§ 3 and 128H.", [], (.fact "105 CMR 425.000 is adopted under authority of M.G.L. c. 111, §§ 3 and 128H."), .nonoperative, 51371⟩
]
def art3820 : Article := ⟨3820,"105 CMR 425.002",art3820p0⟩

-- 105 CMR 425.003 https://www.mass.gov/regulations/105-CMR-42500-rights-of-visitation-for-migrant-workers
def art3821p0 : Array Rule := #[
  -- 105 CMR 425.000 may be known, and may be cited as 105 CMR 425.000: Rights of Visitation for Migrant Farm Workers.
  ⟨.permission, "105 CMR 425.000", .yes, .no, "be known, and may be cited as 105 CMR 425.000: Rights of Visitation for Migrant Farm Workers", [], (.fact "be known, and may be cited as 105 CMR 425.000: Rights of Visitation for Migrant Farm Workers"), .review, 51372⟩
]
def art3821 : Article := ⟨3821,"105 CMR 425.003",art3821p0⟩

-- 105 CMR 425.020 https://www.mass.gov/regulations/105-CMR-42500-rights-of-visitation-for-migrant-workers
def art3822p0 : Array Rule := #[
  -- The Department shall mean the Department of Public Health of the Commonwealth of Massachusetts.
  ⟨.definition, "The Department", .yes, .no, "the Department of Public Health of the Commonwealth of Massachusetts", [], (.fact "the Department of Public Health of the Commonwealth of Massachusetts"), .draft, 51373⟩,
  -- Farm Labor Camp shall be defined as defined in 105 CMR 420.000: Housing and Sanitation Standards for Farm Labor Camps (State Sanitary Code, Chapter III).
  ⟨.duty, "Farm Labor Camp", .yes, .no, "be defined as defined in 105 CMR 420.000: Housing and Sanitation Standards for Farm Labor Camps (State Sanitary Code, Chapter III)", [], (.fact "be defined as defined in 105 CMR 420.000: Housing and Sanitation Standards for Farm Labor Camps (State Sanitary Code, Chapter III)"), .review, 51374⟩,
  -- Habitation shall be defined as defined in The Sanitary Code of the Department of Public Health.
  ⟨.duty, "Habitation", .yes, .no, "be defined as defined in The Sanitary Code of the Department of Public Health", [], (.fact "be defined as defined in The Sanitary Code of the Department of Public Health"), .review, 51375⟩,
  -- Operator shall be defined as defined in 105 CMR 420.000 of The Sanitary Code of the Department of Public Health.
  ⟨.duty, "Operator", .yes, .no, "be defined as defined in 105 CMR 420.000 of The Sanitary Code of the Department of Public Health", [], (.fact "be defined as defined in 105 CMR 420.000 of The Sanitary Code of the Department of Public Health"), .review, 51376⟩,
  -- Visitor shall mean any individual or group of individuals seeking to enter a farm labor camp for the purpose of contacting or communicating with one or more workers.
  ⟨.definition, "Visitor", .yes, .no, "any individual or group of individuals seeking to enter a farm labor camp for the purpose of contacting or communicating with one or more workers", [], (.fact "any individual or group of individuals seeking to enter a farm labor camp for the purpose of contacting or communicating with one or more workers"), .review, 51377⟩
]
def art3822 : Article := ⟨3822,"105 CMR 425.020",art3822p0⟩

-- 105 CMR 425.100 https://www.mass.gov/regulations/105-CMR-42500-rights-of-visitation-for-migrant-workers
def art3823p0 : Array Rule := #[
  -- (A) Workers living in quarters apart from the living quarters of the operator shall be entitled to receive visitors outside of regular workinghours.
  ⟨.right, "Workers living in quarters apart from the living quarters of the operator", .yes, .no, "receive visitors outside of regular workinghours", [], (.fact "receive visitors outside of regular workinghours"), .draft, 51378⟩,
  -- Visiting hours on working days will begin after working hours or at 6:00 P.M., whichever is the earliest, and end no earlier than four hours after the end of the working day or at 10:30 P.M., whichever is the latest.
  ⟨.procedure, "Visiting hours on working days", .yes, .no, "begin after working hours or at 6:00 P.M., whichever is the earliest, and end no earlier than four hours after the end of the working day or at 10:30 P.M., whichever is the latest", [], (.fact "begin after working hours or at 6:00 P.M., whichever is the earliest, and end no earlier than four hours after the end of the working day or at 10:30 P.M., whichever is the latest"), .review, 51379⟩,
  -- On non-working days, visiting hours will be in effect from at least 10:00 A.M. to 10:30 P.M.
  ⟨.procedure, "On non-working days, visiting hours", .yes, .no, "be in effect from at least 10:00 A.M. to 10:30 P.M", [], (.fact "be in effect from at least 10:00 A.M. to 10:30 P.M"), .review, 51380⟩,
  -- These hours shall be deemedto be minimum standards.
  ⟨.construction, "These hours", .yes, .no, "be deemedto be minimum standards", [], (.fact "be deemedto be minimum standards"), .review, 51381⟩,
  -- An operator may allow longer visiting hours if a majority of workers approve such extension.
  ⟨.permission, "An operator", (.fact "if a majority of workers approve such extension"), .no, "allow longer visiting hours", [], (.fact "allow longer visiting hours"), .draft, 51382⟩,
  -- (B) The limitation on hours in 105 CMR 425.100(A) shall not apply to the organizations, their agents, employees or representatives listed herein:
  ⟨.exceptionRule, "The limitation on hours in 105 CMR 425.100(A)", .yes, .no, "to the organizations, their agents, employees or representatives listed herein", [], (.fact "to the organizations, their agents, employees or representatives listed herein"), .review, 51383⟩,
  -- (1) Federal, State, local or other governmental agencies, departments or boards;
  ⟨.statement, "", .yes, .no, "(1) Federal, State, local or other governmental agencies, departments or boards;", [], (.fact "(1) Federal, State, local or other governmental agencies, departments or boards;"), .nonoperative, 51384⟩,
  -- (2) Physicians, dentists, and other medical or para-medical personnel;
  ⟨.statement, "", .yes, .no, "(2) Physicians, dentists, and other medical or para-medical personnel;", [], (.fact "(2) Physicians, dentists, and other medical or para-medical personnel;"), .nonoperative, 51385⟩,
  -- (3) Priests, ministers, rabbis; (4) Agencies or organizations which are funded in whole or part by governmental funds;
  ⟨.statement, "", .yes, .no, "(3) Priests, ministers, rabbis; (4) Agencies or organizations which are funded in whole or part by governmental funds;", [], (.fact "(3) Priests, ministers, rabbis; (4) Agencies or organizations which are funded in whole or part by governmental funds;"), .nonoperative, 51386⟩,
  -- (5) Recognized charitable and social agencies;
  ⟨.statement, "", .yes, .no, "(5) Recognized charitable and social agencies;", [], (.fact "(5) Recognized charitable and social agencies;"), .nonoperative, 51387⟩,
  -- (6) Members of the press.
  ⟨.statement, "", .yes, .no, "(6) Members of the press.", [], (.fact "(6) Members of the press."), .nonoperative, 51388⟩
]
def art3823 : Article := ⟨3823,"105 CMR 425.100",art3823p0⟩

-- 105 CMR 425.200 https://www.mass.gov/regulations/105-CMR-42500-rights-of-visitation-for-migrant-workers
def art3824p0 : Array Rule := #[
  -- A worker may terminate a visitation with regard to himself only.
  ⟨.permission, "A worker", .yes, .no, "terminate a visitation with regard to himself only", [], (.fact "terminate a visitation with regard to himself only"), .review, 51389⟩,
  -- Such termination must be orally communicated to the visitor by the worker himself, and no operator may deny a visitor access to a worker prior to such communication.
  ⟨.duty, "Such termination", .yes, .no, "be orally communicated to the visitor by the worker himself, and no operator may deny a visitor access to a worker prior to such communication", [], (.fact "be orally communicated to the visitor by the worker himself, and no operator may deny a visitor access to a worker prior to such communication"), .review, 51390⟩,
  -- Such termination shall not apply to the Department.
  ⟨.exceptionRule, "Such termination", .yes, .no, "to the Department", [], (.fact "to the Department"), .draft, 51391⟩
]
def art3824 : Article := ⟨3824,"105 CMR 425.200",art3824p0⟩

-- 105 CMR 425.300 https://www.mass.gov/regulations/105-CMR-42500-rights-of-visitation-for-migrant-workers
def art3825p0 : Array Rule := #[
  -- A worker shall have the rightto receive visitors without the operator, his agents or employees being present.
  ⟨.duty, "A worker", .yes, .no, "have the rightto receive visitors without the operator, his agents or employees being present", [], (.fact "have the rightto receive visitors without the operator, his agents or employees being present"), .review, 51392⟩
]
def art3825 : Article := ⟨3825,"105 CMR 425.300",art3825p0⟩

-- 105 CMR 425.400 https://www.mass.gov/regulations/105-CMR-42500-rights-of-visitation-for-migrant-workers
def art3826p0 : Array Rule := #[
  -- Visitation shall generally take place in the habitation quarters ofthe farmlabor camp, but this shall not prohibit the incidental use of areas immediately adjoining such quarters.
  ⟨.duty, "Visitation", .yes, .no, "generally take place in the habitation quarters ofthe farmlabor camp, but this shall not prohibit the incidental use of areas immediately adjoining such quarters", [], (.fact "generally take place in the habitation quarters ofthe farmlabor camp, but this shall not prohibit the incidental use of areas immediately adjoining such quarters"), .review, 51393⟩
]
def art3826 : Article := ⟨3826,"105 CMR 425.400",art3826p0⟩

-- 105 CMR 425.500 https://www.mass.gov/regulations/105-CMR-42500-rights-of-visitation-for-migrant-workers
def art3827p0 : Array Rule := #[
  -- (A) In order for an individual or group of individuals to be regarded as a visitor, it is not required:
  ⟨.statement, "", .yes, .no, "(A) In order for an individual or group of individuals to be regarded as a visitor, it is not required:", [], (.fact "(A) In order for an individual or group of individuals to be regarded as a visitor, it is not required:"), .nonoperative, 51394⟩,
  -- (1) That the worker or workers initiate the request for a visit.
  ⟨.statement, "", .yes, .no, "(1) That the worker or workers initiate the request for a visit.", [], (.fact "(1) That the worker or workers initiate the request for a visit."), .nonoperative, 51395⟩,
  -- (2) That the visitor secure approval of the farm labor camp operator.
  ⟨.statement, "", .yes, .no, "(2) That the visitor secure approval of the farm labor camp operator.", [], (.fact "(2) That the visitor secure approval of the farm labor camp operator."), .nonoperative, 51396⟩,
  -- (B) An operator may ask a visitor for reasonable identification but shall not deny access on this basis.
  ⟨.permission, "An operator", .yes, .no, "ask a visitor for reasonable identification but shall not deny access on this basis", [], (.fact "ask a visitor for reasonable identification but shall not deny access on this basis"), .review, 51397⟩,
  -- (C) No visitor shall be denied access solely on the basis of age, sex, race, national origin, color or religion.
  ⟨.ban, "visitor", .yes, .no, "be denied access solely on the basis of age, sex, race, national origin, color or religion", [], (.fact "be denied access solely on the basis of age, sex, race, national origin, color or religion"), .review, 51398⟩
]
def art3827 : Article := ⟨3827,"105 CMR 425.500",art3827p0⟩

-- 105 CMR 425.600 https://www.mass.gov/regulations/105-CMR-42500-rights-of-visitation-for-migrant-workers
def art3828p0 : Array Rule := #[
  -- No worker may waive his right of visitation by any form of contact provision either oral or written.
  ⟨.ban, "worker", .yes, .no, "waive his right of visitation by any form of contact provision either oral or written", [], (.fact "waive his right of visitation by any form of contact provision either oral or written"), .review, 51399⟩
]
def art3828 : Article := ⟨3828,"105 CMR 425.600",art3828p0⟩

-- 105 CMR 425.700 https://www.mass.gov/regulations/105-CMR-42500-rights-of-visitation-for-migrant-workers
def art3829p0 : Array Rule := #[
  -- The Department shall have access to the farm labor camp without restriction as to hours or otherwise for the purpose of ensuring the adequate protection of the workers' rights ofvisitation.
  ⟨.duty, "The Department", .yes, .no, "have access to the farm labor camp without restriction as to hours or otherwise for the purpose of ensuring the adequate protection of the workers' rights ofvisitation", [], (.fact "have access to the farm labor camp without restriction as to hours or otherwise for the purpose of ensuring the adequate protection of the workers' rights ofvisitation"), .review, 51400⟩,
  -- No person shall hinder, impede or otherwise deny access to the department, its agents, employees, or authorized personnel.
  ⟨.ban, "person", .yes, .no, "hinder, impede or otherwise deny access to the department, its agents, employees, or authorized personnel", [], (.fact "hinder, impede or otherwise deny access to the department, its agents, employees, or authorized personnel"), .review, 51401⟩
]
def art3829 : Article := ⟨3829,"105 CMR 425.700",art3829p0⟩

-- 105 CMR 425.800 https://www.mass.gov/regulations/105-CMR-42500-rights-of-visitation-for-migrant-workers
def art3830p0 : Array Rule := #[
  -- An operator may deny salesmen access to a farm labor camp, provided that:
  ⟨.permission, "An operator", (.fact "provided that"), .no, "deny salesmen access to a farm labor camp", [], (.fact "deny salesmen access to a farm labor camp"), .review, 51402⟩,
  -- (A) he gains no commercial advantage, directly or indirectly, thereby;
  ⟨.statement, "", .yes, .no, "(A) he gains no commercial advantage, directly or indirectly, thereby;", [], (.fact "(A) he gains no commercial advantage, directly or indirectly, thereby;"), .nonoperative, 51403⟩,
  -- or (B) the salesman in question is not the only source of the product or service offered reasonably available to workers.
  ⟨.statement, "", .yes, .no, "or (B) the salesman in question is not the only source of the product or service offered reasonably available to workers.", [], (.fact "or (B) the salesman in question is not the only source of the product or service offered reasonably available to workers."), .nonoperative, 51404⟩
]
def art3830 : Article := ⟨3830,"105 CMR 425.800",art3830p0⟩

-- 105 CMR 425.900 https://www.mass.gov/regulations/105-CMR-42500-rights-of-visitation-for-migrant-workers
def art3831p0 : Array Rule := #[
  -- A copy of 105 CMR 425.000 printed in both Spanish and English, shall be posted in a conspicuous location in the farm labor camp.
  ⟨.duty, "A copy of 105 CMR 425.000 printed in both Spanish and English", .yes, .no, "be posted in a conspicuous location in the farm labor camp", [], (.fact "be posted in a conspicuous location in the farm labor camp"), .review, 51405⟩,
  -- REGULATORY AUTHORITY 105 CMR 425.000: M.G.L. c. 111, §§ 3 and 128H.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 105 CMR 425.000: M.G.L. c. 111, §§ 3 and 128H.", [], (.fact "REGULATORY AUTHORITY 105 CMR 425.000: M.G.L. c. 111, §§ 3 and 128H."), .nonoperative, 51406⟩
]
def art3831 : Article := ⟨3831,"105 CMR 425.900",art3831p0⟩

-- 105 CMR 430.001 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3832p0 : Array Rule := #[
  -- The purpose of 105 CMR 430.000 is to provide minimum standards for housing, health, safety and sanitary conditions for minors attending recreational camps for children in the Commonwealth.
  ⟨.purpose, "The", .yes, .no, "105 CMR 430.000 is to provide minimum standards for housing, health, safety and sanitary conditions for minors attending recreational camps for children in the Commonwealth", [], (.fact "105 CMR 430.000 is to provide minimum standards for housing, health, safety and sanitary conditions for minors attending recreational camps for children in the Commonwealth"), .review, 51407⟩
]
def art3832 : Article := ⟨3832,"105 CMR 430.001",art3832p0⟩

-- 105 CMR 430.010 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3833p0 : Array Rule := #[
  -- (A) No person, corporation, trust, authority, government agency, political subdivision or any other entity shall operate a recreational camp for children in the Commonwealth which does not comply with the requirements of 105 CMR 430.000.
  ⟨.ban, "person, corporation, trust, authority, government agency, political subdivision or any other entity", .yes, .no, "operate a recreational camp for children in the Commonwealth which does not comply with the requirements of 105 CMR 430.000", [], (.fact "operate a recreational camp for children in the Commonwealth which does not comply with the requirements of 105 CMR 430.000"), .review, 51408⟩,
  -- (B) Child care programs licensed by the Department of Early Education and Care (EEC) in accordance with M.G.L. c. 15D operating in their EEC licensed space as a summer camp shall not be required to comply with 105 CMR 430.000, provided no specialized high risk activities are offered unless approved in writing by the Department and conducted in accordance with the requirements in 105 CMR 430.000 related to such activity.
  ⟨.ban, "Child care programs licensed by the Department of Early Education and Care (EEC) in accordance with M.G.L. c. 15D operating in their EEC licensed space as a summer camp", .yes, (.fact "unless approved in writing by the Department and conducted in accordance with the requirements in 105 CMR 430.000 related to such activity"), "be required to comply with 105 CMR 430.000, provided no specialized high risk activities are offered", [], (.fact "be required to comply with 105 CMR 430.000, provided no specialized high risk activities are offered"), .review, 51409⟩,
  -- (C) Provided it is not promoted or advertised as a camp, none of the following shall be required to comply with 105 CMR 430.000:
  ⟨.duty, "Provided it is not promoted or advertised as a camp, none of the following", .yes, .no, "be required to comply with 105 CMR 430.000", [], (.fact "be required to comply with 105 CMR 430.000"), .review, 51410⟩,
  -- (1) single purpose classes, workshops, clinics or programs sponsored by municipal recreation departments, or neighborhood playgrounds designed to serve primary play interests and needs of children, as well as affording limited recreation opportunities for all people of a residential neighborhood, whether supervised or unsupervised, located on municipal on non-municipal property, whether registration is required or participation is on a drop-in basis as provided in M.G.L. c. 111, § 127A;
  ⟨.purpose, "single purpose classes, workshops, clinics or programs sponsored by municipal recreation departments, or neighborhood playgrounds", .yes, .no, "serve primary play interests and needs of children, as well as affording limited recreation opportunities for all people of a residential neighborhood, whether supervised or unsupervised, located on municipal on non-municipal property, whether registration is required or participation is on a drop-in basis as provided in M.G.L. c. 111, § 127A", [], (.fact "serve primary play interests and needs of children, as well as affording limited recreation opportunities for all people of a residential neighborhood, whether supervised or unsupervised, located on municipal on non-municipal property, whether registration is required or participation is on a drop-in basis as provided in M.G.L. c. 111, § 127A"), .review, 51411⟩,
  -- (2) a program operated solely on a drop-in basis;
  ⟨.statement, "", .yes, .no, "(2) a program operated solely on a drop-in basis;", [], (.fact "(2) a program operated solely on a drop-in basis;"), .nonoperative, 51412⟩,
  -- (3) a classroom-based instructional program provided no specialized high risk activities (see 105 CMR 430.103) are conducted as part of the program;
  ⟨.statement, "", .yes, .no, "(3) a classroom-based instructional program provided no specialized high risk activities (see 105 CMR 430.103) are conducted as part of the program;", [], (.fact "(3) a classroom-based instructional program provided no specialized high risk activities (see 105 CMR 430.103) are conducted as part of the program;"), .nonoperative, 51413⟩,
  -- and (4) a summer school program accredited by a recognized educational accreditation agency, where the accreditation includes standards for specialized high risk activities, if the program involves such activities (see 105 CMR 430.103), and the summer program meets those accreditation standards.
  ⟨.inclusion, "and (4) a summer school program accredited by a recognized educational accreditation agency", (.both (.fact "where the accreditation") (.fact "if the program involves such activities (see 105 CMR 430.103), and the summer program meets those accreditation standards")), .no, "standards for specialized high risk activities", [], (.fact "standards for specialized high risk activities"), .review, 51414⟩
]
def art3833 : Article := ⟨3833,"105 CMR 430.010",art3833p0⟩

-- 105 CMR 430.020 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3834p0 : Array Rule := #[
  -- Age means the age of a person on the day a camp session begins.
  ⟨.definition, "Age", .yes, .no, "the age of a person on the day a camp session begins", [], (.fact "the age of a person on the day a camp session begins"), .draft, 51415⟩,
  -- Aquatic Activity means any recreational activity occurring in water at a bathing beach, swimming pool, lake, pond, river, ocean, or other natural bodies of water including, but not limited to, swimming, diving, water-skiing, wakeboarding, windsurfing, sailing, and the use of paddle sport watercrafts or motor-powered boats.
  ⟨.definition, "Aquatic Activity", .yes, .no, "any recreational activity occurring in water at a bathing beach, swimming pool, lake, pond, river, ocean, or other natural bodies of water including, but not limited to, swimming, diving, water-skiing, wakeboarding, windsurfing, sailing, and the use of paddle sport watercrafts or motor-powered boats", [], (.fact "any recreational activity occurring in water at a bathing beach, swimming pool, lake, pond, river, ocean, or other natural bodies of water including, but not limited to, swimming, diving, water-skiing, wakeboarding, windsurfing, sailing, and the use of paddle sport watercrafts or motor-powered boats"), .review, 51416⟩,
  -- Aquatics Director means a trained water safety professional with current certifications as a lifeguard who has responsibility for supervising aquatic activities.
  ⟨.definition, "Aquatics Director", .yes, .no, "a trained water safety professional with current certifications as a lifeguard who has responsibility for supervising aquatic activities", [], (.fact "a trained water safety professional with current certifications as a lifeguard who has responsibility for supervising aquatic activities"), .draft, 51417⟩,
  -- The aquatics director shall be at least 21 years old and have experience in a management or supervisory position at a similar aquatics area of at least six weeks duration.
  ⟨.duty, "The aquatics director", .yes, .no, "be at least 21 years old and have experience in a management or supervisory position at a similar aquatics area of at least six weeks duration", [⟨"at least 21 years",.ge,21,1,"year"⟩, ⟨"at least six weeks",.ge,6,1,"week"⟩], (.fact "be at least 21 years old and have experience in a management or supervisory position at a similar aquatics area of at least six weeks duration"), .review, 51418⟩,
  -- Bathing Beach means the land where access to the bathing water is provided pursuant to 105 CMR 445.000: Minimum Standards for Bathing Beaches (State Sanitary Code, Chapter VII).
  ⟨.definition, "Bathing Beach", (.fact "where access to the bathing water is provided pursuant to 105 CMR 445.000: Minimum Standards for Bathing Beaches (State Sanitary Code, Chapter VII)"), .no, "the land", [], (.fact "the land"), .review, 51419⟩,
  -- For the purposes of 105 CMR 430.000, Bathing Beaches shall not include swimming pools, wading pools and other artificial bodies of water.
  ⟨.ban, "For the purposes of 105 CMR 430.000, Bathing Beaches", .yes, .no, "include swimming pools, wading pools and other artificial bodies of water", [], (.fact "include swimming pools, wading pools and other artificial bodies of water"), .review, 51420⟩,
  -- Board of Health means a municipal board of health, a municipal health department, a regional health district, or any other legally constituted city, town, or county governmental unit within the Commonwealth serving as a public health agency, as established under M.G.L c. 41, § 1, or M.G.L. c. 111, §§ 26, 26A, 27A, or 27B, or its authorized agent or representative under M.G.L. c. 111, § 30.
  ⟨.definition, "Board of Health", .yes, .no, "a municipal board of health, a municipal health department, a regional health district, or any other legally constituted city, town, or county governmental unit within the Commonwealth serving as a public health agency, as established under M.G.L c. 41, § 1, or M.G.L. c. 111, §§ 26, 26A, 27A, or 27B, or its authorized agent or representative under M.G.L. c. 111, § 30", [], (.fact "a municipal board of health, a municipal health department, a regional health district, or any other legally constituted city, town, or county governmental unit within the Commonwealth serving as a public health agency, as established under M.G.L c. 41, § 1, or M.G.L. c. 111, §§ 26, 26A, 27A, or 27B, or its authorized agent or representative under M.G.L. c. 111, § 30"), .review, 51421⟩,
  -- Board of Health shall also mean an inspectional services department in a city or town where the inspectional services department is responsible for the enforcement of 105 CMR 430.000.
  ⟨.duty, "Board of Health", (.fact "where the inspectional services department is responsible for the enforcement of 105 CMR 430.000"), .no, "also mean an inspectional services department in a city or town", [], (.fact "also mean an inspectional services department in a city or town"), .review, 51422⟩,
  -- In any case in which a camp extends into the geographic jurisdiction of two or more boards, those boards may coordinate activities in effecting compliance with 105 CMR 430.000.
  ⟨.permission, "In any case in", (.fact "which a camp extends into the geographic jurisdiction of two or more boards, those boards"), .no, "coordinate activities in effecting compliance with 105 CMR 430.000", [], (.fact "coordinate activities in effecting compliance with 105 CMR 430.000"), .review, 51423⟩,
  -- Camp Director means an individual who has primary and direct responsibility for the day to day operation and supervision of a recreational camp for children including oversight of program operations, supportive services, business affairs, health matters, food, staff supervision and transportation.
  ⟨.definition, "Camp Director", .yes, .no, "an individual who has primary and direct responsibility for the day to day operation and supervision of a recreational camp for children including oversight of program operations, supportive services, business affairs, health matters, food, staff supervision and transportation", [], (.fact "an individual who has primary and direct responsibility for the day to day operation and supervision of a recreational camp for children including oversight of program operations, supportive services, business affairs, health matters, food, staff supervision and transportation"), .review, 51424⟩,
  -- Camper means a child who attends a recreational camp for children, including Counselors-in- Training.
  ⟨.definition, "Camper", .yes, .no, "a child who attends a recreational camp for children, including Counselors-in- Training", [], (.fact "a child who attends a recreational camp for children, including Counselors-in- Training"), .draft, 51425⟩,
  -- Certificate of Immunization shall mean either:
  ⟨.definition, "Certificate of Immunization", .yes, .no, "either", [], (.fact "either"), .review, 51426⟩,
  -- (1) any form or letter signed and dated by a physician or designee, or
  ⟨.statement, "", .yes, .no, "(1) any form or letter signed and dated by a physician or designee, or", [], (.fact "(1) any form or letter signed and dated by a physician or designee, or"), .nonoperative, 51427⟩,
  -- (2) a dated report from the Massachusetts Immunization Information System;
  ⟨.statement, "", .yes, .no, "(2) a dated report from the Massachusetts Immunization Information System;", [], (.fact "(2) a dated report from the Massachusetts Immunization Information System;"), .nonoperative, 51428⟩,
  -- provided that either document specifies the month and year of administration and the type/name of the vaccines(s) administered to the camper or staff person, or alternative evidence of immunity.
  ⟨.statement, "", .yes, .no, "provided that either document specifies the month and year of administration and the type/name of the vaccines(s) administered to the camper or staff person, or alternative evidence of immunity.", [], (.fact "provided that either document specifies the month and year of administration and the type/name of the vaccines(s) administered to the camper or staff person, or alternative evidence of immunity."), .nonoperative, 51429⟩,
  -- Child and Children means individuals who are younger than 18 years old.
  ⟨.definition, "Child and Children", .yes, .no, "individuals who are younger than 18 years old", [], (.fact "individuals who are younger than 18 years old"), .draft, 51430⟩,
  -- Counselor means an individual who supervises campers and who may have exclusive responsibility for campers.
  ⟨.definition, "Counselor", .yes, .no, "an individual who supervises campers and who may have exclusive responsibility for campers", [], (.fact "an individual who supervises campers and who may have exclusive responsibility for campers"), .review, 51431⟩,
  -- Counselor-in-Training means a camper who is training to become a counselor.
  ⟨.definition, "Counselor-in-Training", .yes, .no, "a camper who is training to become a counselor", [], (.fact "a camper who is training to become a counselor"), .draft, 51432⟩,
  -- CPR Certificate means a current certification in cardiopulmonaryresuscitation (CPR) applicable to the age groups at the camp issued by one of the following training programs that incorporate a hands-on practical test:
  ⟨.definition, "CPR Certificate", .yes, .no, "a current certification in cardiopulmonaryresuscitation (CPR) applicable to the age groups at the camp issued by one of the following training programs that incorporate a hands-on practical test", [], (.fact "a current certification in cardiopulmonaryresuscitation (CPR) applicable to the age groups at the camp issued by one of the following training programs that incorporate a hands-on practical test"), .review, 51433⟩,
  -- (1) the American Red Cross CPR Certificate for the Professional Rescuer;
  ⟨.statement, "", .yes, .no, "(1) the American Red Cross CPR Certificate for the Professional Rescuer;", [], (.fact "(1) the American Red Cross CPR Certificate for the Professional Rescuer;"), .nonoperative, 51434⟩,
  -- (2) American Heart Association CPR Certificate for Health Care Provider;
  ⟨.statement, "", .yes, .no, "(2) American Heart Association CPR Certificate for Health Care Provider;", [], (.fact "(2) American Heart Association CPR Certificate for Health Care Provider;"), .nonoperative, 51435⟩,
  -- (3) National Safety Council CPR Training;
  ⟨.statement, "", .yes, .no, "(3) National Safety Council CPR Training;", [], (.fact "(3) National Safety Council CPR Training;"), .nonoperative, 51436⟩,
  -- (4) Health and Safety Institute Basic Life Support;
  ⟨.statement, "", .yes, .no, "(4) Health and Safety Institute Basic Life Support;", [], (.fact "(4) Health and Safety Institute Basic Life Support;"), .nonoperative, 51437⟩,
  -- or (5) any equivalent CPR training recognized in writing by the Department.
  ⟨.statement, "", .yes, .no, "or (5) any equivalent CPR training recognized in writing by the Department.", [], (.fact "or (5) any equivalent CPR training recognized in writing by the Department."), .nonoperative, 51438⟩
]
def art3834p1 : Array Rule := #[
  -- Day Camp means a program which: (1) operates on a site for more than two hours but less than 24 hours a day;
  ⟨.definition, "Day Camp", .yes, .no, "a program which: (1) operates on a site for more than two hours but less than 24 hours a day", [⟨"more than two hours",.gt,2,1,"hour"⟩, ⟨"less than 24 hours",.lt,24,1,"hour"⟩], (.fact "a program which: (1) operates on a site for more than two hours but less than 24 hours a day"), .review, 51439⟩,
  -- (2) operates for at least four days during a 14 consecutive day period in a city or town;
  ⟨.statement, "", .yes, .no, "(2) operates for at least four days during a 14 consecutive day period in a city or town;", [⟨"at least four days",.ge,4,1,"day"⟩], (.fact "(2) operates for at least four days during a 14 consecutive day period in a city or town;"), .nonoperative, 51440⟩,
  -- and (3) meets the definition of a recreational camp for children.
  ⟨.statement, "", .yes, .no, "and (3) meets the definition of a recreational camp for children.", [], (.fact "and (3) meets the definition of a recreational camp for children."), .nonoperative, 51441⟩,
  -- Department means the Massachusetts Department of Public Health.
  ⟨.definition, "Department", .yes, .no, "the Massachusetts Department of Public Health", [], (.fact "the Massachusetts Department of Public Health"), .draft, 51442⟩,
  -- Direct Supervision means oversight of an individual authorized under 105 CMR 430.159(F) in a medical specialty camp by a licensed healthcare provider listed in 105 CMR 430.159(E) who is present on the camp property and readily available to furnish assistance and direction throughout the course of administration of medications.
  ⟨.definition, "Direct Supervision", .yes, .no, "oversight of an individual authorized under 105 CMR 430.159(F) in a medical specialty camp by a licensed healthcare provider listed in 105 CMR 430.159(E) who is present on the camp property and readily available to furnish assistance and direction throughout the course of administration of medications", [], (.fact "oversight of an individual authorized under 105 CMR 430.159(F) in a medical specialty camp by a licensed healthcare provider listed in 105 CMR 430.159(E) who is present on the camp property and readily available to furnish assistance and direction throughout the course of administration of medications"), .review, 51443⟩,
  -- First Aid Certificate means a current certification in first aid applicable to the age groups at the camp issued by one of the following training programs:
  ⟨.definition, "First Aid Certificate", .yes, .no, "a current certification in first aid applicable to the age groups at the camp issued by one of the following training programs", [], (.fact "a current certification in first aid applicable to the age groups at the camp issued by one of the following training programs"), .review, 51444⟩,
  -- (1) American Red Cross Standard First Aid Certificate;
  ⟨.statement, "", .yes, .no, "(1) American Red Cross Standard First Aid Certificate;", [], (.fact "(1) American Red Cross Standard First Aid Certificate;"), .nonoperative, 51445⟩,
  -- (2) National Safety Council Standard First Aid;
  ⟨.statement, "", .yes, .no, "(2) National Safety Council Standard First Aid;", [], (.fact "(2) National Safety Council Standard First Aid;"), .nonoperative, 51446⟩,
  -- (3) Health and Safety Institute Basic First Aid;
  ⟨.statement, "", .yes, .no, "(3) Health and Safety Institute Basic First Aid;", [], (.fact "(3) Health and Safety Institute Basic First Aid;"), .nonoperative, 51447⟩,
  -- or (4) An equivalent certification recognized in writing by the Department.
  ⟨.statement, "", .yes, .no, "or (4) An equivalent certification recognized in writing by the Department.", [], (.fact "or (4) An equivalent certification recognized in writing by the Department."), .nonoperative, 51448⟩,
  -- Garbage means the animal, vegetable or other organic waste resulting from the handling, preparing, cooking, consumption or cultivation of food, and containers and cans which have contained food unless such containers and cans have been cleaned or prepared for recycling.
  ⟨.definition, "Garbage", .yes, (.fact "unless such containers and cans have been cleaned or prepared for recycling"), "the animal, vegetable or other organic waste resulting from the handling, preparing, cooking, consumption or cultivation of food, and containers and cans which have contained food", [], (.fact "the animal, vegetable or other organic waste resulting from the handling, preparing, cooking, consumption or cultivation of food, and containers and cans which have contained food"), .review, 51449⟩,
  -- Habitation means a portion inside a building, tent, or other structure which is used for living, sleeping, cooking, or consumption of food.
  ⟨.definition, "Habitation", .yes, .no, "a portion inside a building, tent, or other structure which is used for living, sleeping, cooking, or consumption of food", [], (.fact "a portion inside a building, tent, or other structure which is used for living, sleeping, cooking, or consumption of food"), .review, 51450⟩,
  -- Health Care Consultant means a Massachusetts licensed physician, certified nurse practitioner, or physician assistant.
  ⟨.definition, "Health Care Consultant", .yes, .no, "a Massachusetts licensed physician, certified nurse practitioner, or physician assistant", [], (.fact "a Massachusetts licensed physician, certified nurse practitioner, or physician assistant"), .review, 51451⟩,
  -- Health Care Supervisor means a person on the staff of a recreational camp for children who is 18 years of age or older and who is responsible for the day to day operation of the health program or component.
  ⟨.definition, "Health Care Supervisor", .yes, .no, "a person on the staff of a recreational camp for children who is 18 years of age or older and who is responsible for the day to day operation of the health program or component", [], (.fact "a person on the staff of a recreational camp for children who is 18 years of age or older and who is responsible for the day to day operation of the health program or component"), .review, 51452⟩,
  -- The Health Care Supervisor shall be a Massachusetts licensed physician, physician assistant, nurse, or other person speciallytrained in accordance with 105 CMR 430.160 and has a current CPR and First Aid certificate.
  ⟨.construction, "The Health Care Supervisor", .yes, .no, "be a Massachusetts licensed physician, physician assistant, nurse, or other person speciallytrained in accordance with 105 CMR 430.160 and has a current CPR and First Aid certificate", [], (.fact "be a Massachusetts licensed physician, physician assistant, nurse, or other person speciallytrained in accordance with 105 CMR 430.160 and has a current CPR and First Aid certificate"), .review, 51453⟩,
  -- Junior Counselor means an individual who assists counselors in the performance of their duties, but who does not have exclusive responsibility for supervising campers.
  ⟨.definition, "Junior Counselor", .yes, .no, "an individual who assists counselors in the performance of their duties, but who does not have exclusive responsibility for supervising campers", [], (.fact "an individual who assists counselors in the performance of their duties, but who does not have exclusive responsibility for supervising campers"), .draft, 51454⟩,
  -- Lifeguard means a trained water safety professional who is at least 16 years old and holds the following current certifications:
  ⟨.definition, "Lifeguard", .yes, .no, "a trained water safety professional who is at least 16 years old and holds the following current certifications", [⟨"at least 16 years",.ge,16,1,"year"⟩], (.fact "a trained water safety professional who is at least 16 years old and holds the following current certifications"), .review, 51455⟩,
  -- (1) One of the following lifeguard training programs:
  ⟨.statement, "", .yes, .no, "(1) One of the following lifeguard training programs:", [], (.fact "(1) One of the following lifeguard training programs:"), .nonoperative, 51456⟩,
  -- (a) An American Red Cross Lifeguard Training Certificate;
  ⟨.statement, "", .yes, .no, "(a) An American Red Cross Lifeguard Training Certificate;", [], (.fact "(a) An American Red Cross Lifeguard Training Certificate;"), .nonoperative, 51457⟩,
  -- or (b) Lifesaving Society of Canada National Lifeguard Service;
  ⟨.statement, "", .yes, .no, "or (b) Lifesaving Society of Canada National Lifeguard Service;", [], (.fact "or (b) Lifesaving Society of Canada National Lifeguard Service;"), .nonoperative, 51458⟩,
  -- or (c) Boy Scouts of America Lifeguard Certificate;
  ⟨.statement, "", .yes, .no, "or (c) Boy Scouts of America Lifeguard Certificate;", [], (.fact "or (c) Boy Scouts of America Lifeguard Certificate;"), .nonoperative, 51459⟩,
  -- or (d) National YMCA Lifeguard Certificate;
  ⟨.statement, "", .yes, .no, "or (d) National YMCA Lifeguard Certificate;", [], (.fact "or (d) National YMCA Lifeguard Certificate;"), .nonoperative, 51460⟩,
  -- or (e) Ellis and Associates International Lifeguard Training Program;
  ⟨.statement, "", .yes, .no, "or (e) Ellis and Associates International Lifeguard Training Program;", [], (.fact "or (e) Ellis and Associates International Lifeguard Training Program;"), .nonoperative, 51461⟩,
  -- or (f) An equivalent certification, approved in writing by the Department, that contains all of the minimum requirements of one or more of the foregoing certification courses;
  ⟨.statement, "", .yes, .no, "or (f) An equivalent certification, approved in writing by the Department, that contains all of the minimum requirements of one or more of the foregoing certification courses;", [], (.fact "or (f) An equivalent certification, approved in writing by the Department, that contains all of the minimum requirements of one or more of the foregoing certification courses;"), .nonoperative, 51462⟩
]
def art3834p2 : Array Rule := #[
  -- and (2) A CPR Certificate; and (3) First Aid Certificate.
  ⟨.statement, "", .yes, .no, "and (2) A CPR Certificate; and (3) First Aid Certificate.", [], (.fact "and (2) A CPR Certificate; and (3) First Aid Certificate."), .nonoperative, 51463⟩,
  -- Medical Specialty Camp means a camp with a primary purpose to provide programs for campers with special medical or health needs.
  ⟨.definition, "Medical Specialty Camp", .yes, .no, "a camp with a primary purpose to provide programs for campers with special medical or health needs", [], (.fact "a camp with a primary purpose to provide programs for campers with special medical or health needs"), .review, 51464⟩,
  -- Mild Disability means a condition in which a person can function on his or her own in providing total self-care but needs assistance in other camp activities.
  ⟨.definition, "Mild Disability", .yes, .no, "a condition in which a person can function on his or her own in providing total self-care but needs assistance in other camp activities", [], (.fact "a condition in which a person can function on his or her own in providing total self-care but needs assistance in other camp activities"), .review, 51465⟩,
  -- Operator means any person who: (1) alone or jointly with others owns a recreational camp for children;
  ⟨.definition, "Operator", .yes, .no, "any person who: (1) alone or jointly with others owns a recreational camp for children", [], (.fact "any person who: (1) alone or jointly with others owns a recreational camp for children"), .review, 51466⟩,
  -- or (2) has care, charge or control of a recreational camp for children as agent or lessee of the owner or as an independent contractor;
  ⟨.statement, "", .yes, .no, "or (2) has care, charge or control of a recreational camp for children as agent or lessee of the owner or as an independent contractor;", [], (.fact "or (2) has care, charge or control of a recreational camp for children as agent or lessee of the owner or as an independent contractor;"), .nonoperative, 51467⟩,
  -- or (3) is the camp director. Person or Entity means an individual or his or her estate upon his or her death, or a corporation, a government agency, a partnership, a trust, an association, or an organized group of persons, whether incorporated or not, or any receiver, trustee, or other liquidating agent of any of the foregoing while acting in such capacity.
  ⟨.definition, "or (3) is the camp director. Person or Entity", (.fact "upon his or her death, or a corporation, a government agency, a partnership, a trust, an association, or an organized group of persons, whether incorporated or not, or any receiver, trustee, or other liquidating agent of any of the foregoing while acting in such capacity"), .no, "an individual or his or her estate", [], (.fact "an individual or his or her estate"), .review, 51468⟩,
  -- Primitive or Outpost Camp means a portion of the permanent camp premises or other site at which the basic needs for camp operation such as places of abode, water supply systems and permanent toilet and cooking facilities may not be provided.
  ⟨.definition, "Primitive or Outpost Camp", .yes, .no, "a portion of the permanent camp premises or other site at which the basic needs for camp operation such as places of abode, water supply systems and permanent toilet and cooking facilities may not be provided", [], (.fact "a portion of the permanent camp premises or other site at which the basic needs for camp operation such as places of abode, water supply systems and permanent toilet and cooking facilities may not be provided"), .review, 51469⟩,
  -- Qualified Dietitian means a person who is eligible for registration by the American Dietetic Association or has at least a baccalaureate degree in food and nutrition, dietetics, or food service management.
  ⟨.definition, "Qualified Dietitian", .yes, .no, "a person who is eligible for registration by the American Dietetic Association or has at least a baccalaureate degree in food and nutrition, dietetics, or food service management", [], (.fact "a person who is eligible for registration by the American Dietetic Association or has at least a baccalaureate degree in food and nutrition, dietetics, or food service management"), .review, 51470⟩,
  -- Recreational Camp for Children means:
  ⟨.definition, "Recreational Camp for Children", .yes, .no, "Recreational Camp for Children means:", [], (.fact "Recreational Camp for Children means:"), .review, 51471⟩,
  -- (1) any day, primitive or outpost, residential, sports, travel or trip camp conducted wholly or in part for recreation or recreational instruction which:
  ⟨.statement, "", .yes, .no, "(1) any day, primitive or outpost, residential, sports, travel or trip camp conducted wholly or in part for recreation or recreational instruction which:", [], (.fact "(1) any day, primitive or outpost, residential, sports, travel or trip camp conducted wholly or in part for recreation or recreational instruction which:"), .nonoperative, 51472⟩,
  -- (a) operates for profit or philanthropic or charitable purposes, whether or not a fee is charged;
  ⟨.statement, "", .yes, .no, "(a) operates for profit or philanthropic or charitable purposes, whether or not a fee is charged;", [], (.fact "(a) operates for profit or philanthropic or charitable purposes, whether or not a fee is charged;"), .nonoperative, 51473⟩,
  -- and (b) serves five or more children who are not members of the family or personal guests of the operator;
  ⟨.statement, "", .yes, .no, "and (b) serves five or more children who are not members of the family or personal guests of the operator;", [], (.fact "and (b) serves five or more children who are not members of the family or personal guests of the operator;"), .nonoperative, 51474⟩,
  -- and (c) operates for any period of time between June 1st and September 30th of any year or fewer than 15 business days during any other time of the year;
  ⟨.statement, "", .yes, .no, "and (c) operates for any period of time between June 1st and September 30th of any year or fewer than 15 business days during any other time of the year;", [], (.fact "and (c) operates for any period of time between June 1st and September 30th of any year or fewer than 15 business days during any other time of the year;"), .nonoperative, 51475⟩,
  -- or (2) any person, entity, or program that promotes or advertises itself as a camp, even if it does not meet the criteria listed above.
  ⟨.statement, "", .yes, .no, "or (2) any person, entity, or program that promotes or advertises itself as a camp, even if it does not meet the criteria listed above.", [], (.fact "or (2) any person, entity, or program that promotes or advertises itself as a camp, even if it does not meet the criteria listed above."), .nonoperative, 51476⟩,
  -- Residential Camp means a program which:
  ⟨.definition, "Residential Camp", .yes, .no, "a program which", [], (.fact "a program which"), .review, 51477⟩,
  -- (1) meets the definition of a recreational camp for children;
  ⟨.statement, "", .yes, .no, "(1) meets the definition of a recreational camp for children;", [], (.fact "(1) meets the definition of a recreational camp for children;"), .nonoperative, 51478⟩,
  -- (2) operates on a permanent site for three or more consecutive overnights;
  ⟨.statement, "", .yes, .no, "(2) operates on a permanent site for three or more consecutive overnights;", [], (.fact "(2) operates on a permanent site for three or more consecutive overnights;"), .nonoperative, 51479⟩,
  -- and (3) operates for at least four days during a 14 consecutive calendar day period in a city or town.
  ⟨.statement, "", .yes, .no, "and (3) operates for at least four days during a 14 consecutive calendar day period in a city or town.", [⟨"at least four days",.ge,4,1,"day"⟩], (.fact "and (3) operates for at least four days during a 14 consecutive calendar day period in a city or town."), .nonoperative, 51480⟩,
  -- Rubbish means waste materials including, but not limited to, such material as paper, rags, cartons, boxes, wood, rubber, leather, tin cans, metals, machine or machine parts, mineral matter, glass, plastic bags and containers, crockery, dust and the residue from the burning of wood, coal, coke, and other combustible materials.
  ⟨.definition, "Rubbish", .yes, .no, "waste materials including, but not limited to, such material as paper, rags, cartons, boxes, wood, rubber, leather, tin cans, metals, machine or machine parts, mineral matter, glass, plastic bags and containers, crockery, dust and the residue from the burning of wood, coal, coke, and other combustible materials", [], (.fact "waste materials including, but not limited to, such material as paper, rags, cartons, boxes, wood, rubber, leather, tin cans, metals, machine or machine parts, mineral matter, glass, plastic bags and containers, crockery, dust and the residue from the burning of wood, coal, coke, and other combustible materials"), .review, 51481⟩,
  -- Rubbish does not include garbage, yard waste, recyclable material, or bulk items.
  ⟨.exclusion, "Rubbish", .yes, .no, "garbage, yard waste, recyclable material, or bulk items", [], (.fact "garbage, yard waste, recyclable material, or bulk items"), .review, 51482⟩,
  -- Severe Disability means a condition in which a person needs assistance in self-care and camp activities.
  ⟨.definition, "Severe Disability", .yes, .no, "a condition in which a person needs assistance in self-care and camp activities", [], (.fact "a condition in which a person needs assistance in self-care and camp activities"), .review, 51483⟩,
  -- Specialized High Risk Activities means those activities posing an inherent risk of serious injury or death due to the nature of the activity regardless of reasonable precautions and supervision.
  ⟨.definition, "Specialized High Risk Activities", .yes, .no, "those activities posing an inherent risk of serious injury or death due to the nature of the activity regardless of reasonable precautions and supervision", [], (.fact "those activities posing an inherent risk of serious injury or death due to the nature of the activity regardless of reasonable precautions and supervision"), .review, 51484⟩,
  -- Such activities present an increased risk to health and safety beyond the routine risk of exercising and being active in various weather conditions.
  ⟨.statement, "", .yes, .no, "Such activities present an increased risk to health and safety beyond the routine risk of exercising and being active in various weather conditions.", [], (.fact "Such activities present an increased risk to health and safety beyond the routine risk of exercising and being active in various weather conditions."), .nonoperative, 51485⟩,
  -- Specialized high risk activities shall include, but not limited to, horseback riding, hiking, scuba diving, rock climbing, firearms, archery, challenge courses, climbing walls, and aquatic activities as defined in 105 CMR 430.020.
  ⟨.inclusion, "Specialized high risk activities", .yes, .no, "but not limited to, horseback riding, hiking, scuba diving, rock climbing, firearms, archery, challenge courses, climbing walls, and aquatic activities as defined in 105 CMR 430.020", [], (.fact "but not limited to, horseback riding, hiking, scuba diving, rock climbing, firearms, archery, challenge courses, climbing walls, and aquatic activities as defined in 105 CMR 430.020"), .review, 51486⟩
]
def art3834p3 : Array Rule := #[
  -- Sports means athletic activities including, but not limited to, football, soccer, dance, baseball, gymnastics, swimming, horseback riding, tennis, skating and basketball.
  ⟨.definition, "Sports", .yes, .no, "athletic activities including, but not limited to, football, soccer, dance, baseball, gymnastics, swimming, horseback riding, tennis, skating and basketball", [], (.fact "athletic activities including, but not limited to, football, soccer, dance, baseball, gymnastics, swimming, horseback riding, tennis, skating and basketball"), .review, 51487⟩,
  -- Sports Camp means a program which:
  ⟨.definition, "Sports Camp", .yes, .no, "a program which", [], (.fact "a program which"), .review, 51488⟩,
  -- (1) meets the definition of a recreational camp for children;
  ⟨.statement, "", .yes, .no, "(1) meets the definition of a recreational camp for children;", [], (.fact "(1) meets the definition of a recreational camp for children;"), .nonoperative, 51489⟩,
  -- (2) has a primary focus on one or more sports activities;
  ⟨.statement, "", .yes, .no, "(2) has a primary focus on one or more sports activities;", [], (.fact "(2) has a primary focus on one or more sports activities;"), .nonoperative, 51490⟩,
  -- (3) operates on a site for more than two hours but less than 24 hours a day;
  ⟨.statement, "", .yes, .no, "(3) operates on a site for more than two hours but less than 24 hours a day;", [⟨"more than two hours",.gt,2,1,"hour"⟩, ⟨"less than 24 hours",.lt,24,1,"hour"⟩], (.fact "(3) operates on a site for more than two hours but less than 24 hours a day;"), .nonoperative, 51491⟩,
  -- and (4) operates for at least four days during a 14 consecutive calendar day period in a city or town.
  ⟨.statement, "", .yes, .no, "and (4) operates for at least four days during a 14 consecutive calendar day period in a city or town.", [⟨"at least four days",.ge,4,1,"day"⟩], (.fact "and (4) operates for at least four days during a 14 consecutive calendar day period in a city or town."), .nonoperative, 51492⟩,
  -- Staff means any person employed by a recreational camp for children, not including a volunteer, who:
  ⟨.definition, "Staff", .yes, .no, "any person employed by a recreational camp for children, not including a volunteer, who", [], (.fact "any person employed by a recreational camp for children, not including a volunteer, who"), .review, 51493⟩,
  -- (1) is or may be present at any time at the camp when campers are present and is in the service of the camp under any contract of hire, express or implied, oral or written, where the camp operator has the power or right to control and direct the person in the material details of how their work is to be performed;
  ⟨.permission, "is or", (.fact "when campers are present and is in the service of the camp under any contract of hire, express or implied, oral or written, where the camp operator has the power or right to control and direct the person in the material details of how their work is to be performed"), .no, "be present at any time at the camp", [], (.fact "be present at any time at the camp"), .review, 51494⟩,
  -- and (2) is paid directly by the camp operator.
  ⟨.statement, "", .yes, .no, "and (2) is paid directly by the camp operator.", [], (.fact "and (2) is paid directly by the camp operator."), .nonoperative, 51495⟩,
  -- This does not include any person at the camp performing contracted services (e.g., delivery person, maintenance staff, bus driver, or third party vendors) while under the supervision of the camp operator or their designee.
  ⟨.exclusion, "This", .yes, .no, "any person at the camp performing contracted services (e.g., delivery person, maintenance staff, bus driver, or third party vendors) while under the supervision of the camp operator or their designee", [], (.fact "any person at the camp performing contracted services (e.g., delivery person, maintenance staff, bus driver, or third party vendors) while under the supervision of the camp operator or their designee"), .review, 51496⟩,
  -- Stairway means any group of stairs having three or more risers.
  ⟨.definition, "Stairway", .yes, .no, "any group of stairs having three or more risers", [], (.fact "any group of stairs having three or more risers"), .review, 51497⟩,
  -- Swimming and Diving Areas means aquatic facilities and operations generally known as swimming pools, wading pools, diving tanks, beaches, rivers, lakes, other natural bodies of water and similar areas and facilities.
  ⟨.definition, "Swimming and Diving Areas", .yes, .no, "aquatic facilities and operations generally known as swimming pools, wading pools, diving tanks, beaches, rivers, lakes, other natural bodies of water and similar areas and facilities", [], (.fact "aquatic facilities and operations generally known as swimming pools, wading pools, diving tanks, beaches, rivers, lakes, other natural bodies of water and similar areas and facilities"), .review, 51498⟩,
  -- Swimming Pool means a public or semi-public artificial pool of water having a depth of two feet or more at any point and used for swimming or bathing, located indoors or outdoors, and permitted as a swimming pool by the Board of Health in accordance with 105 CMR 435.000: Minimum Standards for Swimming Pools (State Sanitary Code, Chapter V).
  ⟨.definition, "Swimming Pool", .yes, .no, "a public or semi-public artificial pool of water having a depth of two feet or more at any point and used for swimming or bathing, located indoors or outdoors, and permitted as a swimming pool by the Board of Health in accordance with 105 CMR 435.000: Minimum Standards for Swimming Pools (State Sanitary Code, Chapter V)", [], (.fact "a public or semi-public artificial pool of water having a depth of two feet or more at any point and used for swimming or bathing, located indoors or outdoors, and permitted as a swimming pool by the Board of Health in accordance with 105 CMR 435.000: Minimum Standards for Swimming Pools (State Sanitary Code, Chapter V)"), .review, 51499⟩,
  -- Tent means any structure of which 25% or more of the roof or walls or both are constructed of canvas, or covered or protected by any fabric material.
  ⟨.definition, "Tent", .yes, .no, "any structure of which 25% or more of the roof or walls or both are constructed of canvas, or covered or protected by any fabric material", [], (.fact "any structure of which 25% or more of the roof or walls or both are constructed of canvas, or covered or protected by any fabric material"), .review, 51500⟩,
  -- Travel Camp means a program which provides care for not less than a 72-hour period, uses motorized transportation to move campers as a group from one site to another and meets the definition of a recreational camp for children.
  ⟨.definition, "Travel Camp", .yes, .no, "a program which provides care for not less than a 72-hour period, uses motorized transportation to move campers as a group from one site to another and meets the definition of a recreational camp for children", [], (.fact "a program which provides care for not less than a 72-hour period, uses motorized transportation to move campers as a group from one site to another and meets the definition of a recreational camp for children"), .review, 51501⟩,
  -- Trip Camp means a program which provides care for not less than a 72-hour period, moves campers under their own power or by a transportation mode permitting individual guidance of a vessel, vehicle or animal from one site to another and meets the definition of a recreational camp for children.
  ⟨.definition, "Trip Camp", .yes, .no, "a program which provides care for not less than a 72-hour period, moves campers under their own power or by a transportation mode permitting individual guidance of a vessel, vehicle or animal from one site to another and meets the definition of a recreational camp for children", [], (.fact "a program which provides care for not less than a 72-hour period, moves campers under their own power or by a transportation mode permitting individual guidance of a vessel, vehicle or animal from one site to another and meets the definition of a recreational camp for children"), .review, 51502⟩,
  -- Trip Camp includes, for example, a program which leads campers by bicycle, canoe or horseback from one site to another.
  ⟨.inclusion, "Trip Camp", .yes, .no, "for example, a program which leads campers by bicycle, canoe or horseback from one site to another", [], (.fact "for example, a program which leads campers by bicycle, canoe or horseback from one site to another"), .review, 51503⟩,
  -- Volunteer means any person who performs services in an unpaid capacity at a recreational camp for children.
  ⟨.definition, "Volunteer", .yes, .no, "any person who performs services in an unpaid capacity at a recreational camp for children", [], (.fact "any person who performs services in an unpaid capacity at a recreational camp for children"), .draft, 51504⟩
]
def art3834 : Article := ⟨3834,"105 CMR 430.020",((art3834p0 ++ art3834p1) ++ (art3834p2 ++ art3834p3))⟩

-- 105 CMR 430.050 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3835p0 : Array Rule := #[
  -- No recreational camp for children shall operate without a license from the Board of Health.
  ⟨.ban, "recreational camp for children", .yes, .no, "operate without a license from the Board of Health", [], (.fact "operate without a license from the Board of Health"), .review, 51505⟩,
  -- Any person or program that promotes or advertises itself as a camp, even if it does not meet the criteria of a Recreational Camp for Children as defined within 105 CMR 430.020, must be licensed as a recreational camp for children prior to operating.
  ⟨.duty, "Any person or program", (.both (.fact "if it does not meet the criteria of a Recreational Camp for Children as defined within 105 CMR 430.020") (.fact "that promotes or advertises itself as a camp, even")), .no, "be licensed as a recreational camp for children prior to operating", [], (.fact "be licensed as a recreational camp for children prior to operating"), .review, 51506⟩
]
def art3835 : Article := ⟨3835,"105 CMR 430.050",art3835p0⟩

-- 105 CMR 430.090 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3836p0 : Array Rule := #[
  -- (A) The operator shall develop and follow written procedures for the review of the background of each staff person and volunteer.
  ⟨.duty, "The operator", .yes, .no, "develop and follow written procedures for the review of the background of each staff person and volunteer", [], (.fact "develop and follow written procedures for the review of the background of each staff person and volunteer"), .review, 51507⟩,
  -- (B) Each staff person and volunteer shall have a background free of conduct that bears adversely upon his or her ability to provide for the safety and well-being of the campers.
  ⟨.duty, "Each staff person and volunteer", (.fact "upon his or her ability to provide for the safety and well-being of the campers"), .no, "have a background free of conduct that bears adversely", [], (.fact "have a background free of conduct that bears adversely"), .review, 51508⟩,
  -- The operator shall determine whether each staff person’s and volunteer’s conduct, criminal or otherwise, shall disqualify that person from employment or service at the camp.
  ⟨.duty, "The operator", .yes, .no, "determine whether each staff person’s and volunteer’s conduct, criminal or otherwise, shall disqualify that person from employment or service at the camp", [], (.fact "determine whether each staff person’s and volunteer’s conduct, criminal or otherwise, shall disqualify that person from employment or service at the camp"), .review, 51509⟩,
  -- In making this determination, the operator shall consider at a minimum information required under 105 CMR 430.090(C) and (D).
  ⟨.duty, "In making this determination, the operator", .yes, .no, "consider at a minimum information required under 105 CMR 430.090(C) and (D)", [], (.fact "consider at a minimum information required under 105 CMR 430.090(C) and (D)"), .review, 51510⟩,
  -- (C) At a minimum the operator shall require for each camping season the following with regard to each staff person:
  ⟨.duty, "At a minimum the operator", .yes, .no, "require for each camping season the following with regard to each staff person", [], (.fact "require for each camping season the following with regard to each staff person"), .review, 51511⟩,
  -- (1) Prior work history, including name, address and phone number of a contact person at each place of employment for the previous five years, and
  ⟨.statement, "", .yes, .no, "(1) Prior work history, including name, address and phone number of a contact person at each place of employment for the previous five years, and", [], (.fact "(1) Prior work history, including name, address and phone number of a contact person at each place of employment for the previous five years, and"), .nonoperative, 51512⟩,
  -- (2) Three positive reference checks from individuals not related to the staff person including, but not limited to, previous employers or school administrators.
  ⟨.statement, "", .yes, .no, "(2) Three positive reference checks from individuals not related to the staff person including, but not limited to, previous employers or school administrators.", [], (.fact "(2) Three positive reference checks from individuals not related to the staff person including, but not limited to, previous employers or school administrators."), .nonoperative, 51513⟩,
  -- Returning staff persons may use prior references on record with the camp provided if there is a gap in employment with the camp for one or more camp seasons, new references shall be required.
  ⟨.permission, "Returning staff persons", (.fact "if there is a gap in employment with the camp for one or more camp seasons, new references shall be required"), .no, "use prior references on record with the camp provided", [], (.fact "use prior references on record with the camp provided"), .review, 51514⟩,
  -- (3) Inquiry by the operator into each staff person’s prior criminal history.
  ⟨.statement, "", .yes, .no, "(3) Inquiry by the operator into each staff person’s prior criminal history.", [], (.fact "(3) Inquiry by the operator into each staff person’s prior criminal history."), .nonoperative, 51515⟩,
  -- Such inquiry shall include, at a minimum, a criminal history inquiry as indicated:
  ⟨.inclusion, "Such inquiry", .yes, .no, "at a minimum, a criminal history inquiry as indicated", [], (.fact "at a minimum, a criminal history inquiry as indicated"), .review, 51516⟩,
  -- (a) The operator shall obtain a sex offender registry information check from the Massachusetts Sex Offenders Registry Board for all prospective staff.
  ⟨.duty, "The operator", .yes, .no, "obtain a sex offender registry information check from the Massachusetts Sex Offenders Registry Board for all prospective staff", [], (.fact "obtain a sex offender registry information check from the Massachusetts Sex Offenders Registry Board for all prospective staff"), .draft, 51517⟩,
  -- International staff entering the country pursuant to a visa and who have not previously been in the United States are exempt.
  ⟨.statement, "", .yes, .no, "International staff entering the country pursuant to a visa and who have not previously been in the United States are exempt.", [], (.fact "International staff entering the country pursuant to a visa and who have not previously been in the United States are exempt."), .nonoperative, 51518⟩,
  -- (b) In accordance with M.G.L. c. 6, § 172G, operators shall obtain a CORI/Juvenile Report from the Department of Criminal Justice Information Services for all prospective staff.
  ⟨.duty, "In accordance with M.G.L. c. 6, § 172G, operators", .yes, .no, "obtain a CORI/Juvenile Report from the Department of Criminal Justice Information Services for all prospective staff", [], (.fact "obtain a CORI/Juvenile Report from the Department of Criminal Justice Information Services for all prospective staff"), .draft, 51519⟩,
  -- (c) For prospective staff whose permanent residence is not Massachusetts (out of state and international), the operator, where practicable, shall also obtain from the applicant’s state criminal information system, local chief of police, or other local authority with access to relevant information, a criminal record check or its nationally recognized equivalent (e.g., biometric data).
  ⟨.duty, "For prospective staff", (.both (.fact "where practicable") (.fact "whose permanent residence is not Massachusetts (out of state and international), the operator")), .no, "also obtain from the applicant’s state criminal information system, local chief of police, or other local authority with access to relevant information, a criminal record check or its nationally recognized equivalent (e.g., biometric data)", [], (.fact "also obtain from the applicant’s state criminal information system, local chief of police, or other local authority with access to relevant information, a criminal record check or its nationally recognized equivalent (e.g., biometric data)"), .review, 51520⟩,
  -- (d) If there is no interruption in the staff person’s employment by the camp or organization operating the camp from the time of the initial background check, a new criminal or sex offender history is required at a minimum every three years.
  ⟨.statement, "", .yes, .no, "(d) If there is no interruption in the staff person’s employment by the camp or organization operating the camp from the time of the initial background check, a new criminal or sex offender history is required at a minimum every three years.", [], (.fact "(d) If there is no interruption in the staff person’s employment by the camp or organization operating the camp from the time of the initial background check, a new criminal or sex offender history is required at a minimum every three years."), .nonoperative, 51521⟩,
  -- This applies only to permanent employees of the same camp or organization operating the camp.
  ⟨.statement, "", .yes, .no, "This applies only to permanent employees of the same camp or organization operating the camp.", [], (.fact "This applies only to permanent employees of the same camp or organization operating the camp."), .nonoperative, 51522⟩,
  -- Any break in employment service requires a new criminal history and sex offender inquiry for the staff person.
  ⟨.statement, "", .yes, .no, "Any break in employment service requires a new criminal history and sex offender inquiry for the staff person.", [], (.fact "Any break in employment service requires a new criminal history and sex offender inquiry for the staff person."), .nonoperative, 51523⟩,
  -- (D) At a minimum, the operator shall require for each camping season the following with regard to each volunteer:
  ⟨.duty, "At a minimum, the operator", .yes, .no, "require for each camping season the following with regard to each volunteer", [], (.fact "require for each camping season the following with regard to each volunteer"), .review, 51524⟩,
  -- (1) Prior work or volunteer history, including name, address and phone number of a contact person at each place of employment or volunteer service for the previous five years.
  ⟨.statement, "", .yes, .no, "(1) Prior work or volunteer history, including name, address and phone number of a contact person at each place of employment or volunteer service for the previous five years.", [], (.fact "(1) Prior work or volunteer history, including name, address and phone number of a contact person at each place of employment or volunteer service for the previous five years."), .nonoperative, 51525⟩,
  -- (2) A sex offender registry information check from the Massachusetts Sex Offenders Registry Board.
  ⟨.statement, "", .yes, .no, "(2) A sex offender registry information check from the Massachusetts Sex Offenders Registry Board.", [], (.fact "(2) A sex offender registry information check from the Massachusetts Sex Offenders Registry Board."), .nonoperative, 51526⟩,
  -- (3) In accordance with M.G.L. c. 6, § 172G, operators shall obtain a CORI/Juvenile Report from the Department of Criminal Justice Information Services.
  ⟨.duty, "In accordance with M.G.L. c. 6, § 172G, operators", .yes, .no, "obtain a CORI/Juvenile Report from the Department of Criminal Justice Information Services", [], (.fact "obtain a CORI/Juvenile Report from the Department of Criminal Justice Information Services"), .draft, 51527⟩,
  -- (E) The operator shall maintain written documentation verifying the background and character of each staff person and volunteer for three years, or as required by M.G.L. c. 149, § 52C, if applicable.
  ⟨.duty, "The operator", (.fact "if applicable"), .no, "maintain written documentation verifying the background and character of each staff person and volunteer for three years, or as required by M.G.L. c. 149, § 52C", [], (.fact "maintain written documentation verifying the background and character of each staff person and volunteer for three years, or as required by M.G.L. c. 149, § 52C"), .review, 51528⟩,
  -- (F) No person shall be employed or allowed to volunteer at a recreational camp for children until such time as the operator is in receipt of, reviews and makes a determination with regard to all background information required pursuant to 105 CMR 430.090(C) and (D).
  ⟨.ban, "person", .yes, .no, "be employed or allowed to volunteer at a recreational camp for children until such time as the operator is in receipt of, reviews and makes a determination with regard to all background information required pursuant to 105 CMR 430.090(C) and (D)", [], (.fact "be employed or allowed to volunteer at a recreational camp for children until such time as the operator is in receipt of, reviews and makes a determination with regard to all background information required pursuant to 105 CMR 430.090(C) and (D)"), .review, 51529⟩
]
def art3836 : Article := ⟨3836,"105 CMR 430.090",art3836p0⟩

-- 105 CMR 430.091 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3837p0 : Array Rule := #[
  -- (A) The operator shall provide orientation and training for all counselors, junior counselors, and other applicable camp staff and volunteers.
  ⟨.duty, "The operator", .yes, .no, "provide orientation and training for all counselors, junior counselors, and other applicable camp staff and volunteers", [], (.fact "provide orientation and training for all counselors, junior counselors, and other applicable camp staff and volunteers"), .review, 51530⟩,
  -- The operator shall describe, in writing, the camp's plan for orientation including at a minimum the camp's organization, policies and procedures.
  ⟨.duty, "The operator", .yes, .no, "describe, in writing, the camp's plan for orientation including at a minimum the camp's organization, policies and procedures", [], (.fact "describe, in writing, the camp's plan for orientation including at a minimum the camp's organization, policies and procedures"), .review, 51531⟩,
  -- Training shall include anynecessarytraining specific to overseeing certain camp activities or any specialized training to meet the needs of campers with unique physical or behavioral needs, as applicable.
  ⟨.inclusion, "Training", .yes, .no, "anynecessarytraining specific to overseeing certain camp activities or any specialized training to meet the needs of campers with unique physical or behavioral needs, as applicable", [], (.fact "anynecessarytraining specific to overseeing certain camp activities or any specialized training to meet the needs of campers with unique physical or behavioral needs, as applicable"), .review, 51532⟩,
  -- The operator shall provide each staff member and volunteer a copy of the health care policy and shall train staff and volunteers in the program's infection control procedures and implementation of the policy during orientation.
  ⟨.duty, "The operator", .yes, .no, "provide each staff member and volunteer a copy of the health care policy and shall train staff and volunteers in the program's infection control procedures and implementation of the policy during orientation", [], (.both (.fact "provide each staff member and volunteer a copy of the health care policy") (.fact "train staff and volunteers in the program's infection control procedures and implementation of the policy during orientation")), .review, 51533⟩,
  -- (B) As part of the orientation, all counselors, junior counselors, and other staff and volunteers shall complete one annual online head injury safety training program, such as the Centers for Disease Control and Prevention's "Heads-Up" training, National Federation of State High School Associations Concussion in Sports, or an equivalent training approved in writing by the Department.
  ⟨.duty, "As part of the orientation, all counselors, junior counselors, and other staff and volunteers", .yes, .no, "complete one annual online head injury safety training program, such as the Centers for Disease Control and Prevention's \"Heads-Up\" training, National Federation of State High School Associations Concussion in Sports, or an equivalent training approved in writing by the Department", [], (.fact "complete one annual online head injury safety training program, such as the Centers for Disease Control and Prevention's \"Heads-Up\" training, National Federation of State High School Associations Concussion in Sports, or an equivalent training approved in writing by the Department"), .review, 51534⟩,
  -- (C) The operator shall not assign any person to be responsible for a group of children nor utilize any staff or volunteer to supervise others until such person has received the minimum orientation described in 105 CMR 430.091.
  ⟨.ban, "The operator", .yes, .no, "assign any person to be responsible for a group of children nor utilize any staff or volunteer to supervise others until such person has received the minimum orientation described in 105 CMR 430.091", [], (.fact "assign any person to be responsible for a group of children nor utilize any staff or volunteer to supervise others until such person has received the minimum orientation described in 105 CMR 430.091"), .review, 51535⟩,
  -- (D) The operator shall maintain documentation of specific training components and attendance records for such trainings in accordance with 105 CMR 430.145.
  ⟨.duty, "The operator", .yes, .no, "maintain documentation of specific training components and attendance records for such trainings in accordance with 105 CMR 430.145", [], (.fact "maintain documentation of specific training components and attendance records for such trainings in accordance with 105 CMR 430.145"), .review, 51536⟩
]
def art3837 : Article := ⟨3837,"105 CMR 430.091",art3837p0⟩

-- 105 CMR 430.093 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3838p0 : Array Rule := #[
  -- (A) The operator shall have written policies and procedures in place to protect campers from both abuse and neglect (as defined in 110 CMR 2.00: Glossary) while in the camp’s care and custody.
  ⟨.duty, "The operator", .yes, .no, "have written policies and procedures in place to protect campers from both abuse and neglect (as defined in 110 CMR 2.00: Glossary) while in the camp’s care and custody", [], (.fact "have written policies and procedures in place to protect campers from both abuse and neglect (as defined in 110 CMR 2.00: Glossary) while in the camp’s care and custody"), .review, 51537⟩,
  -- (B) The operator shall develop and follow written procedures for reporting of any suspected incidents of child abuse or neglect in accordance with procedures described in M.G.L. c. 119, § 51A.
  ⟨.duty, "The operator", .yes, .no, "develop and follow written procedures for reporting of any suspected incidents of child abuse or neglect in accordance with procedures described in M.G.L. c. 119, § 51A", [], (.fact "develop and follow written procedures for reporting of any suspected incidents of child abuse or neglect in accordance with procedures described in M.G.L. c. 119, § 51A"), .review, 51538⟩,
  -- The procedures shall include: (1) All staff shall immediately report any suspected child abuse or neglect.
  ⟨.inclusion, "The procedures", .yes, .no, "(1) All staff shall immediately report any suspected child abuse or neglect", [], (.fact "(1) All staff shall immediately report any suspected child abuse or neglect"), .review, 51539⟩,
  -- The report shall be made either to the Massachusetts Department of Children and Families or its successor, or to the camp director.
  ⟨.duty, "The report", .yes, .no, "be made either to the Massachusetts Department of Children and Families or its successor, or to the camp director", [], (.fact "be made either to the Massachusetts Department of Children and Families or its successor, or to the camp director"), .review, 51540⟩,
  -- (2) The camp director shall immediately report suspected abuse or neglect to the Massachusetts Department of Children and Families, or its successor.
  ⟨.duty, "The camp director", .yes, .no, "immediately report suspected abuse or neglect to the Massachusetts Department of Children and Families, or its successor", [], (.fact "immediately report suspected abuse or neglect to the Massachusetts Department of Children and Families, or its successor"), .review, 51541⟩,
  -- (3) The camp director shall notify in writing the Department and the Board of Health if a report is filed pursuant to M.G.L. c. 119, § 51A alleging abuse or neglect of a child while in the care of the recreational camp for children or during a program-related activity.
  ⟨.duty, "The camp director", (.fact "if a report is filed pursuant to M.G.L. c. 119, § 51A alleging abuse or neglect of a child while in the care of the recreational camp for children or during a program-related activity"), .no, "notify in writing the Department and the Board of Health", [], (.fact "notify in writing the Department and the Board of Health"), .review, 51542⟩,
  -- The report filed pursuant to M.G.L. c. 119, § 51A itself shall not be forwarded to the Department or Board of Health.
  ⟨.ban, "The report filed pursuant to M.G.L. c. 119, § 51A itself", .yes, .no, "be forwarded to the Department or Board of Health", [], (.fact "be forwarded to the Department or Board of Health"), .review, 51543⟩,
  -- (C) The operator shall cooperate in all official investigations of abuse or neglect, including identifying parents of campers currently or previously enrolled in the camp who may have been in contact with the subject of the investigation.
  ⟨.duty, "The operator", .yes, .no, "cooperate in all official investigations of abuse or neglect, including identifying parents of campers currently or previously enrolled in the camp who may have been in contact with the subject of the investigation", [], (.fact "cooperate in all official investigations of abuse or neglect, including identifying parents of campers currently or previously enrolled in the camp who may have been in contact with the subject of the investigation"), .review, 51544⟩,
  -- (D) The operator shall ensure an allegedly abusive or neglectful staff person shall not have any unsupervised contact with campers until the Massachusetts Department of Children and Families investigation is completed.
  ⟨.duty, "The operator", .yes, .no, "ensure an allegedly abusive or neglectful staff person shall not have any unsupervised contact with campers until the Massachusetts Department of Children and Families investigation is completed", [], (.fact "ensure an allegedly abusive or neglectful staff person shall not have any unsupervised contact with campers until the Massachusetts Department of Children and Families investigation is completed"), .review, 51545⟩
]
def art3838 : Article := ⟨3838,"105 CMR 430.093",art3838p0⟩

-- 105 CMR 430.100 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3839p0 : Array Rule := #[
  -- (A) Each counselor in a recreational camp for children shall:
  ⟨.duty, "Each counselor in a recreational camp for children", .yes, .no, "(A) Each counselor in a recreational camp for children shall:", [], (.fact "(A) Each counselor in a recreational camp for children shall:"), .review, 51546⟩,
  -- (1) have at least four weeks experience as a junior counselor, have participated in structured group camping, or have at least four weeks experience in a supervisory role with children;
  ⟨.statement, "", .yes, .no, "(1) have at least four weeks experience as a junior counselor, have participated in structured group camping, or have at least four weeks experience in a supervisory role with children;", [⟨"at least four weeks",.ge,4,1,"week"⟩, ⟨"at least four weeks",.ge,4,1,"week"⟩], (.fact "(1) have at least four weeks experience as a junior counselor, have participated in structured group camping, or have at least four weeks experience in a supervisory role with children;"), .nonoperative, 51547⟩,
  -- and (2) have satisfactorily completed a camp counselor orientation and training program as specified in 105 CMR 430.091 prior to the arrival of campers.
  ⟨.statement, "", .yes, .no, "and (2) have satisfactorily completed a camp counselor orientation and training program as specified in 105 CMR 430.091 prior to the arrival of campers.", [], (.fact "and (2) have satisfactorily completed a camp counselor orientation and training program as specified in 105 CMR 430.091 prior to the arrival of campers."), .nonoperative, 51548⟩,
  -- (B) Each junior counselor in a recreational camp for children shall have satisfactorilycompleted a junior counselor orientation program prior to the arrival of campers.
  ⟨.duty, "Each junior counselor in a recreational camp for children", .yes, .no, "have satisfactorilycompleted a junior counselor orientation program prior to the arrival of campers", [], (.fact "have satisfactorilycompleted a junior counselor orientation program prior to the arrival of campers"), .draft, 51549⟩,
  -- (C) The age of counselors shall be as follows:
  ⟨.duty, "The age of counselors", .yes, .no, "be as follows", [], (.fact "be as follows"), .review, 51550⟩,
  -- (1) in residential, primitive, sports, travel, trip and medical specialty camps:
  ⟨.statement, "", .yes, .no, "(1) in residential, primitive, sports, travel, trip and medical specialty camps:", [], (.fact "(1) in residential, primitive, sports, travel, trip and medical specialty camps:"), .nonoperative, 51551⟩,
  -- (a) counselors shall be 18 years of age or older or have graduated from high school;
  ⟨.duty, "counselors", .yes, .no, "be 18 years of age or older or have graduated from high school", [], (.fact "be 18 years of age or older or have graduated from high school"), .review, 51552⟩,
  -- (b) junior counselors shall be 16 years of age or older;
  ⟨.duty, "junior counselors", .yes, .no, "be 16 years of age or older", [], (.fact "be 16 years of age or older"), .review, 51553⟩,
  -- (2) in a day camp (a) counselors shall be 16 years of age or older;
  ⟨.duty, "in a day camp (a) counselors", .yes, .no, "be 16 years of age or older", [], (.fact "be 16 years of age or older"), .review, 51554⟩,
  -- (b) junior counselors shall be 15 years of age or older.
  ⟨.duty, "junior counselors", .yes, .no, "be 15 years of age or older", [], (.fact "be 15 years of age or older"), .review, 51555⟩,
  -- (3) All counselors and junior counselors shall be at least three years older than the campers whom they supervise.
  ⟨.duty, "All counselors and junior counselors", .yes, .no, "be at least three years older than the campers whom they supervise", [⟨"at least three years",.ge,3,1,"year"⟩], (.fact "be at least three years older than the campers whom they supervise"), .review, 51556⟩
]
def art3839 : Article := ⟨3839,"105 CMR 430.100",art3839p0⟩

-- 105 CMR 430.101 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3840p0 : Array Rule := #[
  -- Each recreational camp for children shall have the following minimum ratio of counselors to campers:
  ⟨.duty, "Each recreational camp for children", .yes, .no, "have the following minimum ratio of counselors to campers", [], (.fact "have the following minimum ratio of counselors to campers"), .review, 51557⟩,
  -- (A) Residential and Day Camps. Residential, day, and sports camps shall have at least one counselor for every ten campers seven years of age or older and one counselor for every five campers younger than seven years old.
  ⟨.duty, "Residential and Day Camps. Residential, day, and sports camps", .yes, .no, "have at least one counselor for every ten campers seven years of age or older and one counselor for every five campers younger than seven years old", [], (.fact "have at least one counselor for every ten campers seven years of age or older and one counselor for every five campers younger than seven years old"), .review, 51558⟩,
  -- To meet these required ratios, counselors shall be within the line of sight or close proximity to campers at all times.
  ⟨.duty, "To meet these required ratios, counselors", .yes, .no, "be within the line of sight or close proximity to campers at all times", [], (.fact "be within the line of sight or close proximity to campers at all times"), .review, 51559⟩,
  -- Junior counselors may be included in meeting up to 50% of the camper to staff ratio within each unit, living or general activity group, but shall always be under the direct supervision of a counselor.
  ⟨.permission, "Junior counselors", .yes, .no, "be included in meeting up to 50% of the camper to staff ratio within each unit, living or general activity group, but shall always be under the direct supervision of a counselor", [], (.fact "be included in meeting up to 50% of the camper to staff ratio within each unit, living or general activity group, but shall always be under the direct supervision of a counselor"), .review, 51560⟩,
  -- Each residential or day camp serving campers with mild or severe disabilities shall have a staffing plan in place to ensure adequate staffing to supervise children with disabilities.
  ⟨.duty, "Each residential or day camp serving campers with mild or severe disabilities", .yes, .no, "have a staffing plan in place to ensure adequate staffing to supervise children with disabilities", [], (.fact "have a staffing plan in place to ensure adequate staffing to supervise children with disabilities"), .draft, 51561⟩,
  -- (B) Primitive, Travel and Trip Camps.
  ⟨.statement, "", .yes, .no, "(B) Primitive, Travel and Trip Camps.", [], (.fact "(B) Primitive, Travel and Trip Camps."), .nonoperative, 51562⟩,
  -- Each primitive, travel and trip camp shall have at least one counselor for every ten campers, with a minimum of two counselors, one of which shall be at least 21 years old.
  ⟨.duty, "Each primitive, travel and trip camp", .yes, .no, "have at least one counselor for every ten campers, with a minimum of two counselors, one of which shall be at least 21 years old", [⟨"at least 21 years",.ge,21,1,"year"⟩], (.fact "have at least one counselor for every ten campers, with a minimum of two counselors, one of which shall be at least 21 years old"), .review, 51563⟩,
  -- Each primitive, travel or trip camp serving campers with mild or severe disabilities shall have a staffing plan in place to ensure adequate staffing to supervise children with disabilities.
  ⟨.duty, "Each primitive, travel or trip camp serving campers with mild or severe disabilities", .yes, .no, "have a staffing plan in place to ensure adequate staffing to supervise children with disabilities", [], (.fact "have a staffing plan in place to ensure adequate staffing to supervise children with disabilities"), .draft, 51564⟩
]
def art3840 : Article := ⟨3840,"105 CMR 430.101",art3840p0⟩

-- 105 CMR 430.102 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3841p0 : Array Rule := #[
  -- Each recreational camp for children shall have at the camp at all times a director who meets the following:
  ⟨.duty, "Each recreational camp for children", .yes, .no, "have at the camp at all times a director who meets the following", [], (.fact "have at the camp at all times a director who meets the following"), .review, 51565⟩,
  -- (A) Residential Camp. Each residential camp shall have a director who is 25 years of age or older and who meets at least one of the following:
  ⟨.duty, "Residential Camp. Each residential camp", .yes, .no, "have a director who is 25 years of age or older and who meets at least one of the following", [], (.fact "have a director who is 25 years of age or older and who meets at least one of the following"), .review, 51566⟩,
  -- (1) Successful completion of a course in camping administration such as those offered by national professional camping associations, national agencies or their equivalent, or
  ⟨.statement, "", .yes, .no, "(1) Successful completion of a course in camping administration such as those offered by national professional camping associations, national agencies or their equivalent, or", [], (.fact "(1) Successful completion of a course in camping administration such as those offered by national professional camping associations, national agencies or their equivalent, or"), .nonoperative, 51567⟩,
  -- (2) At least two seasons of previous experience working as part of an administrative staff of a recreational camp for children.
  ⟨.statement, "", .yes, .no, "(2) At least two seasons of previous experience working as part of an administrative staff of a recreational camp for children.", [], (.fact "(2) At least two seasons of previous experience working as part of an administrative staff of a recreational camp for children."), .nonoperative, 51568⟩,
  -- (B) Day Camp. Each day camp shall have a director who is 21 years of age or older and who meets at least one of the following:
  ⟨.duty, "Day Camp. Each day camp", .yes, .no, "have a director who is 21 years of age or older and who meets at least one of the following", [], (.fact "have a director who is 21 years of age or older and who meets at least one of the following"), .review, 51569⟩,
  -- (1) Successful completion of a course in camping administration such as those offered by national professional camping associations, national agencies, or their equivalent, or
  ⟨.statement, "", .yes, .no, "(1) Successful completion of a course in camping administration such as those offered by national professional camping associations, national agencies, or their equivalent, or", [], (.fact "(1) Successful completion of a course in camping administration such as those offered by national professional camping associations, national agencies, or their equivalent, or"), .nonoperative, 51570⟩,
  -- (2) At least two seasons of previous experience working as part of the administrative staff of a recreational camp for children.
  ⟨.statement, "", .yes, .no, "(2) At least two seasons of previous experience working as part of the administrative staff of a recreational camp for children.", [], (.fact "(2) At least two seasons of previous experience working as part of the administrative staff of a recreational camp for children."), .nonoperative, 51571⟩,
  -- (C) Primitive, Travel and Trip Camps.
  ⟨.statement, "", .yes, .no, "(C) Primitive, Travel and Trip Camps.", [], (.fact "(C) Primitive, Travel and Trip Camps."), .nonoperative, 51572⟩,
  -- Each primitive, travel and trip camp shall have a director who shall:
  ⟨.duty, "Each primitive, travel and trip camp", .yes, .no, "have a director who shall", [], (.fact "have a director who shall"), .review, 51573⟩,
  -- (1) Be 25 years of age or older; and
  ⟨.statement, "", .yes, .no, "(1) Be 25 years of age or older; and", [], (.fact "(1) Be 25 years of age or older; and"), .nonoperative, 51574⟩,
  -- (2) Possess demonstrated proof of experience supervising a recreational camp for children in similar camping activities.
  ⟨.statement, "", .yes, .no, "(2) Possess demonstrated proof of experience supervising a recreational camp for children in similar camping activities.", [], (.fact "(2) Possess demonstrated proof of experience supervising a recreational camp for children in similar camping activities."), .nonoperative, 51575⟩,
  -- (D) The operator shall inform all staff on duty as to who is responsible for administration of the camp at any given time.
  ⟨.duty, "The operator", .yes, .no, "inform all staff on duty as to who is responsible for administration of the camp at any given time", [], (.fact "inform all staff on duty as to who is responsible for administration of the camp at any given time"), .draft, 51576⟩,
  -- In the event of the absence of the director, the director or operator shall appoint a designee who shall be at the camp at all times.
  ⟨.duty, "In the event of the absence of the director, the director or operator", .yes, .no, "appoint a designee who shall be at the camp at all times", [], (.fact "appoint a designee who shall be at the camp at all times"), .review, 51577⟩,
  -- The designee shall meet the qualifications as required by 105 CMR 430.102(A), (B) or (C).
  ⟨.duty, "The designee", .yes, .no, "meet the qualifications as required by 105 CMR 430.102(A), (B) or (C)", [], (.fact "meet the qualifications as required by 105 CMR 430.102(A), (B) or (C)"), .review, 51578⟩
]
def art3841 : Article := ⟨3841,"105 CMR 430.102",art3841p0⟩

-- 105 CMR 430.103 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3842p0 : Array Rule := #[
  -- Each recreational camp for children which conducts specialized high risk activities, either on or off-site, including, but not limited to, horseback riding, hiking, scuba diving, rock climbing, firearms, archery, challenge courses, climbing walls, watercraft and aquatic activities, shall conduct such activities only under the supervision of a counselor who has evidence of appropriate training, certification and experience in each activity under their supervision.
  ⟨.duty, "Each recreational camp for children", (.fact "which conducts specialized high risk activities, either on or off-site, including, but not limited to, horseback riding, hiking, scuba diving, rock climbing, firearms, archery, challenge courses, climbing walls, watercraft and aquatic activities"), .no, "conduct such activities only under the supervision of a counselor who has evidence of appropriate training, certification and experience in each activity under their supervision", [], (.fact "conduct such activities only under the supervision of a counselor who has evidence of appropriate training, certification and experience in each activity under their supervision"), .review, 51579⟩,
  -- Said counselor shall be present during periods of specialized high risk activity.
  ⟨.duty, "Said counselor", .yes, .no, "be present during periods of specialized high risk activity", [], (.fact "be present during periods of specialized high risk activity"), .review, 51580⟩,
  -- All camps that provide on-site aquatics activities shall have an aquatics director.
  ⟨.duty, "All camps", (.fact "that provide on-site aquatics activities"), .no, "have an aquatics director", [], (.fact "have an aquatics director"), .review, 51581⟩,
  -- If 50 or more campers are in the water or near the water, the aquatics director must be present to directly supervise the activities and may be one of the on-duty lifeguards.
  ⟨.duty, "the aquatics director", (.fact "If 50 or more campers are in the water or near the water"), .no, "be present to directly supervise the activities and may be one of the on-duty lifeguards", [], (.fact "be present to directly supervise the activities and may be one of the on-duty lifeguards"), .review, 51582⟩,
  -- The operator shall make adequate provisions to assure any special training necessary for camp personnel to protect the safety and health of campers with disabilities.
  ⟨.duty, "The operator", .yes, .no, "make adequate provisions to assure any special training necessary for camp personnel to protect the safety and health of campers with disabilities", [], (.fact "make adequate provisions to assure any special training necessary for camp personnel to protect the safety and health of campers with disabilities"), .review, 51583⟩,
  -- Any recreational camp for children that operates specialized high risk activities outside of Massachusetts shall comply with all state and local laws or regulations for such activities in the state or local jurisdiction where the activity is held and ensure that facilities hold any required licenses or permits for the specialized high risk activity where they operate.
  ⟨.duty, "Any recreational camp for children", (.both (.fact "where the activity is held and ensure that facilities hold any required licenses or permits for the specialized high risk activity where they operate") (.fact "that operates specialized high risk activities outside of Massachusetts")), .no, "comply with all state and local laws or regulations for such activities in the state or local jurisdiction", [], (.fact "comply with all state and local laws or regulations for such activities in the state or local jurisdiction"), .review, 51584⟩,
  -- (A) Swimming. Swimming shall be supervised by one counselor for every ten campers in the water or near the water.
  ⟨.duty, "Swimming. Swimming", .yes, .no, "be supervised by one counselor for every ten campers in the water or near the water", [], (.fact "be supervised by one counselor for every ten campers in the water or near the water"), .review, 51585⟩,
  -- For every 25 campers swimming, or portion thereof, there shall also be at least one lifeguard.
  ⟨.duty, "For every 25 campers swimming, or portion thereof, there", .yes, .no, "also be at least one lifeguard", [], (.fact "also be at least one lifeguard"), .draft, 51586⟩,
  -- If swimming activities occur at a location separate from the camp, the camp shall provide supervision by lifeguards as required in 105 CMR 430.103 but is not required to provide an aquatics director.
  ⟨.duty, "the camp", (.fact "If swimming activities occur at a location separate from the camp"), .no, "provide supervision by lifeguards as required in 105 CMR 430.103 but is not required to provide an aquatics director", [], (.fact "provide supervision by lifeguards as required in 105 CMR 430.103 but is not required to provide an aquatics director"), .review, 51587⟩,
  -- Supervision of swimming, if not provided by camp staff, may be allowed through a contractual agreement between the camp and the owner or operator of the swimming venue to supply dedicated lifeguards at the required ratio of one lifeguard for each 25 campers in or near the water.
  ⟨.permission, "Supervision of swimming", (.fact "if not provided by camp staff"), .no, "be allowed through a contractual agreement between the camp and the owner or operator of the swimming venue to supply dedicated lifeguards at the required ratio of one lifeguard for each 25 campers in or near the water", [], (.fact "be allowed through a contractual agreement between the camp and the owner or operator of the swimming venue to supply dedicated lifeguards at the required ratio of one lifeguard for each 25 campers in or near the water"), .review, 51588⟩,
  -- (B) Watercraft. (1) All watercraft activities shall be supervised by a minimum of one counselor for every ten campers in watercraft.
  ⟨.duty, "Watercraft. (1) All watercraft activities", .yes, .no, "be supervised by a minimum of one counselor for every ten campers in watercraft", [], (.fact "be supervised by a minimum of one counselor for every ten campers in watercraft"), .review, 51589⟩,
  -- For every 25 campers participating in watercraft activity, or portion thereof, one counselor shall be a lifeguard.
  ⟨.construction, "For every 25 campers participating in watercraft activity, or portion thereof, one counselor", .yes, .no, "be a lifeguard", [], (.fact "be a lifeguard"), .review, 51590⟩,
  -- Each counselor operating or supervising watercraft activities shall have documented in-person participatory training specific to the watercraft activities being overseen.
  ⟨.duty, "Each counselor operating or supervising watercraft activities", .yes, .no, "have documented in-person participatory training specific to the watercraft activities being overseen", [], (.fact "have documented in-person participatory training specific to the watercraft activities being overseen"), .draft, 51591⟩,
  -- (2) Each counselor operating or supervising paddle sport watercraft activities shall hold a lifeguard certification or hold certifications in American Red Cross Basic Water Rescue and either American Red Cross Small Craft Safety or the American Canoe Association Paddle Sports course, or an equivalent certification recognized in writing by the Department that demonstrates water rescue procedures specific to the type of water and activities conducted.
  ⟨.duty, "Each counselor operating or supervising paddle sport watercraft activities", .yes, .no, "hold a lifeguard certification or hold certifications in American Red Cross Basic Water Rescue and either American Red Cross Small Craft Safety or the American Canoe Association Paddle Sports course, or an equivalent certification recognized in writing by the Department that demonstrates water rescue procedures specific to the type of water and activities conducted", [], (.fact "hold a lifeguard certification or hold certifications in American Red Cross Basic Water Rescue and either American Red Cross Small Craft Safety or the American Canoe Association Paddle Sports course, or an equivalent certification recognized in writing by the Department that demonstrates water rescue procedures specific to the type of water and activities conducted"), .review, 51592⟩,
  -- (3) Each counselor operating or supervising sailing or motor-powered watercraft activities shall:
  ⟨.duty, "Each counselor operating or supervising sailing or motor-powered watercraft activities", .yes, .no, "(3) Each counselor operating or supervising sailing or motor-powered watercraft activities shall:", [], (.fact "(3) Each counselor operating or supervising sailing or motor-powered watercraft activities shall:"), .review, 51593⟩,
  -- (a) obtain a Boater Safety Education Certificate issued by the Commonwealth of Massachusetts or an equivalent recognized in writing by the Department;
  ⟨.statement, "", .yes, .no, "(a) obtain a Boater Safety Education Certificate issued by the Commonwealth of Massachusetts or an equivalent recognized in writing by the Department;", [], (.fact "(a) obtain a Boater Safety Education Certificate issued by the Commonwealth of Massachusetts or an equivalent recognized in writing by the Department;"), .nonoperative, 51594⟩,
  -- and (b) comply with all Federal and Massachusetts Boating Laws including M.G.L. c. 90B, 323 CMR 2.00: Use of Vessels, and 323 CMR 4.00: The Operation of Personal Watercraft.
  ⟨.statement, "", .yes, .no, "and (b) comply with all Federal and Massachusetts Boating Laws including M.G.L. c. 90B, 323 CMR 2.00: Use of Vessels, and 323 CMR 4.00: The Operation of Personal Watercraft.", [], (.fact "and (b) comply with all Federal and Massachusetts Boating Laws including M.G.L. c. 90B, 323 CMR 2.00: Use of Vessels, and 323 CMR 4.00: The Operation of Personal Watercraft."), .nonoperative, 51595⟩,
  -- (4) All paddle sport watercraft activities carried out on white water regardless of the number of campers, shall have a minimum of two counselors, each in separate watercraft, supervising the activity.
  ⟨.duty, "All paddle sport watercraft activities carried out on white water regardless of the number of campers", .yes, .no, "have a minimum of two counselors, each in separate watercraft, supervising the activity", [], (.fact "have a minimum of two counselors, each in separate watercraft, supervising the activity"), .draft, 51596⟩,
  -- All white water activities must be carried out on water determined to be no more difficult than Class III as defined by the International Scale of River Difficulty.
  ⟨.duty, "All white water activities", .yes, .no, "be carried out on water determined to be no more difficult than Class III as defined by the International Scale of River Difficulty", [], (.fact "be carried out on water determined to be no more difficult than Class III as defined by the International Scale of River Difficulty"), .review, 51597⟩,
  -- No trips shall be taken on unclassified white water.
  ⟨.ban, "trips", .yes, .no, "be taken on unclassified white water", [], (.fact "be taken on unclassified white water"), .review, 51598⟩,
  -- In addition to the certification and training required by 105 CMR 430.103(B)(2), each counselor shall have evidence of previous training and experience with this type of water activity totaling at least six hours on the water.
  ⟨.duty, "In addition to the certification and training required by 105 CMR 430.103(B)(2), each counselor", .yes, .no, "have evidence of previous training and experience with this type of water activity totaling at least six hours on the water", [⟨"at least six hours",.ge,6,1,"hour"⟩], (.fact "have evidence of previous training and experience with this type of water activity totaling at least six hours on the water"), .review, 51599⟩,
  -- Sailing and motor-powered watercraft activities shall not be conducted in hazardous salt or freshwater conditions.
  ⟨.ban, "Sailing and motor-powered watercraft activities", .yes, .no, "be conducted in hazardous salt or freshwater conditions", [], (.fact "be conducted in hazardous salt or freshwater conditions"), .review, 51600⟩,
  -- (5) Campers shall possess at least an American Red Cross Level 4 or higher Program Certificate, or an equivalent recognized by the Department, in swimming proficiency before being allowed to participate in white water paddle sport watercraft activities.
  ⟨.duty, "Campers", .yes, .no, "possess at least an American Red Cross Level 4 or higher Program Certificate, or an equivalent recognized by the Department, in swimming proficiency before being allowed to participate in white water paddle sport watercraft activities", [], (.fact "possess at least an American Red Cross Level 4 or higher Program Certificate, or an equivalent recognized by the Department, in swimming proficiency before being allowed to participate in white water paddle sport watercraft activities"), .review, 51601⟩,
  -- (6) The operator of each recreational camp conducting watercraft activities shall develop a written boating safety plan, in consultation with the Aquatics Director.
  ⟨.duty, "The operator of each recreational camp conducting watercraft activities", .yes, .no, "develop a written boating safety plan, in consultation with the Aquatics Director", [], (.fact "develop a written boating safety plan, in consultation with the Aquatics Director"), .draft, 51602⟩
]
def art3842p1 : Array Rule := #[
  -- Such plan shall include procedures for emergencies on the water and unexpected hazardous water conditions.
  ⟨.inclusion, "Such plan", .yes, .no, "procedures for emergencies on the water and unexpected hazardous water conditions", [], (.fact "procedures for emergencies on the water and unexpected hazardous water conditions"), .review, 51603⟩,
  -- (C) Scuba Diving. Scuba diving activities shall be supervised by individuals who are currently certified by a national or regional scuba training program such as the YMCA, National Association of Scuba Diving Schools, Professional Association of Diving Instructors, National association of Underwater Instructors, Scuba Schools International, or equivalent program recognized by the Department.
  ⟨.duty, "Scuba Diving. Scuba diving activities", .yes, .no, "be supervised by individuals who are currently certified by a national or regional scuba training program such as the YMCA, National Association of Scuba Diving Schools, Professional Association of Diving Instructors, National association of Underwater Instructors, Scuba Schools International, or equivalent program recognized by the Department", [], (.fact "be supervised by individuals who are currently certified by a national or regional scuba training program such as the YMCA, National Association of Scuba Diving Schools, Professional Association of Diving Instructors, National association of Underwater Instructors, Scuba Schools International, or equivalent program recognized by the Department"), .review, 51604⟩,
  -- All diving activities shall be conducted in accordance with the provisions of M.G.L. c. 90B, § 13A.
  ⟨.duty, "All diving activities", .yes, .no, "be conducted in accordance with the provisions of M.G.L. c. 90B, § 13A", [], (.fact "be conducted in accordance with the provisions of M.G.L. c. 90B, § 13A"), .review, 51605⟩,
  -- (D) Firearms. All firearm activities shall be directly supervised by an individual who possesses a current National Rifle Association Instructor's certification and maintains compliance with M.G.L. c. 140, § 129B - Firearm identification cards;
  ⟨.duty, "Firearms. All firearm activities", .yes, .no, "be directly supervised by an individual who possesses a current National Rifle Association Instructor's certification and maintains compliance with M.G.L. c. 140, § 129B - Firearm identification cards", [], (.fact "be directly supervised by an individual who possesses a current National Rifle Association Instructor's certification and maintains compliance with M.G.L. c. 140, § 129B - Firearm identification cards"), .review, 51606⟩,
  -- M.G.L. c. 140, § 129C(m) - Exemption for instruction, or M.G.L. c. 140, § 131 - Licenses to carry firearms, as applicable.
  ⟨.statement, "", .yes, .no, "M.G.L. c. 140, § 129C(m) - Exemption for instruction, or M.G.L. c. 140, § 131 - Licenses to carry firearms, as applicable.", [], (.fact "M.G.L. c. 140, § 129C(m) - Exemption for instruction, or M.G.L. c. 140, § 131 - Licenses to carry firearms, as applicable."), .nonoperative, 51607⟩,
  -- A ratio of one counselor for every ten campers on the range shall be maintained at all times.
  ⟨.duty, "A ratio of one counselor for every ten campers on the range", .yes, .no, "be maintained at all times", [], (.fact "be maintained at all times"), .review, 51608⟩,
  -- This ratio may include the instructor.
  ⟨.permission, "This ratio", .yes, .no, "include the instructor", [], (.fact "include the instructor"), .draft, 51609⟩,
  -- (E) Archery. A ratio of one counselor for every ten campers shall be maintained on the archery range at all times.
  ⟨.duty, "Archery. A ratio of one counselor for every ten campers", .yes, .no, "be maintained on the archery range at all times", [], (.fact "be maintained on the archery range at all times"), .review, 51610⟩,
  -- (F) Horseback Riding. All riding instructors used by a recreational camp for children whether staff of the camp or of another facility used by the camp, shall be licensed in accordance with M.G.L. c. 128, § 2A.
  ⟨.duty, "Horseback Riding. All riding instructors used by a recreational camp for children whether staff of the camp or of another facility used by the camp", .yes, .no, "be licensed in accordance with M.G.L. c. 128, § 2A", [], (.fact "be licensed in accordance with M.G.L. c. 128, § 2A"), .review, 51611⟩,
  -- (G) Challenge Course or Climbing Wall.
  ⟨.statement, "", .yes, .no, "(G) Challenge Course or Climbing Wall.", [], (.fact "(G) Challenge Course or Climbing Wall."), .nonoperative, 51612⟩,
  -- Camps that either operate or use challenge courses or climbing walls shall:
  ⟨.duty, "Camps", (.fact "that either operate or use challenge courses or climbing walls"), .no, "Camps that either operate or use challenge courses or climbing walls shall:", [], (.fact "Camps that either operate or use challenge courses or climbing walls shall:"), .review, 51613⟩,
  -- (1) Obtain documentation that any challenge course or climbing wall located in Massachusetts is licensed and maintained pursuant to 520 CMR 5.00: Amusement Devices;
  ⟨.statement, "", .yes, .no, "(1) Obtain documentation that any challenge course or climbing wall located in Massachusetts is licensed and maintained pursuant to 520 CMR 5.00: Amusement Devices;", [], (.fact "(1) Obtain documentation that any challenge course or climbing wall located in Massachusetts is licensed and maintained pursuant to 520 CMR 5.00: Amusement Devices;"), .nonoperative, 51614⟩,
  -- (2) Comply with the following requirements of American Camp Association Accreditation Process Guide:
  ⟨.statement, "", .yes, .no, "(2) Comply with the following requirements of American Camp Association Accreditation Process Guide:", [], (.fact "(2) Comply with the following requirements of American Camp Association Accreditation Process Guide:"), .nonoperative, 51615⟩,
  -- (a) at least an annual inspection by qualified personnel to ensure the integrity of the hardware, material and equipment for each element of the challenge course, climbing wall or other apparatus;
  ⟨.statement, "", .yes, .no, "(a) at least an annual inspection by qualified personnel to ensure the integrity of the hardware, material and equipment for each element of the challenge course, climbing wall or other apparatus;", [], (.fact "(a) at least an annual inspection by qualified personnel to ensure the integrity of the hardware, material and equipment for each element of the challenge course, climbing wall or other apparatus;"), .nonoperative, 51616⟩,
  -- and (b) a written report of such inspection(s) including recommendations concerning the safety of the challenge course or climbing wall and appropriate remedial actions needed to correct any deficiencies noted in the report;
  ⟨.statement, "", .yes, .no, "and (b) a written report of such inspection(s) including recommendations concerning the safety of the challenge course or climbing wall and appropriate remedial actions needed to correct any deficiencies noted in the report;", [], (.fact "and (b) a written report of such inspection(s) including recommendations concerning the safety of the challenge course or climbing wall and appropriate remedial actions needed to correct any deficiencies noted in the report;"), .nonoperative, 51617⟩,
  -- and (3) Maintain a ratio of one counselor for every ten campers at all times.
  ⟨.statement, "", .yes, .no, "and (3) Maintain a ratio of one counselor for every ten campers at all times.", [], (.fact "and (3) Maintain a ratio of one counselor for every ten campers at all times."), .nonoperative, 51618⟩
]
def art3842 : Article := ⟨3842,"105 CMR 430.103",(art3842p0 ++ art3842p1)⟩

-- 105 CMR 430.140 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3843p0 : Array Rule := #[
  -- Any medical waste, as defined in 105 CMR 480.000: Minimum Requirements for the Management of Medical or Biological Waste (State Sanitary Code, Chapter VIII), shall be maintained and disposed of in accordance with the requirements of 105 CMR 480.000.
  ⟨.duty, "Any medical waste, as defined in 105 CMR 480.000: Minimum Requirements for the Management of Medical or Biological Waste (State Sanitary Code, Chapter VIII)", .yes, .no, "be maintained and disposed of in accordance with the requirements of 105 CMR 480.000", [], (.fact "be maintained and disposed of in accordance with the requirements of 105 CMR 480.000"), .review, 51619⟩
]
def art3843 : Article := ⟨3843,"105 CMR 430.140",art3843p0⟩

-- 105 CMR 430.145 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3844p0 : Array Rule := #[
  -- (A) Camp operators shall maintain all records relating to campers, staff and volunteers for a minimum of three years.
  ⟨.duty, "Camp operators", .yes, .no, "maintain all records relating to campers, staff and volunteers for a minimum of three years", [], (.fact "maintain all records relating to campers, staff and volunteers for a minimum of three years"), .review, 51620⟩,
  -- (B) Operators shall be responsible for destruction of records in a manner that protects the privacy of all campers, staff, and volunteers.
  ⟨.duty, "Operators", .yes, .no, "be responsible for destruction of records in a manner that protects the privacy of all campers, staff, and volunteers", [], (.fact "be responsible for destruction of records in a manner that protects the privacy of all campers, staff, and volunteers"), .review, 51621⟩,
  -- Criminal Offender Record Information (CORI) must be destroyed in accordance with 803 CMR 2.15: Destruction of CORI and CORI Acknowledgment Forms.
  ⟨.duty, "Criminal Offender Record Information (CORI)", .yes, .no, "be destroyed in accordance with 803 CMR 2.15: Destruction of CORI and CORI Acknowledgment Forms", [], (.fact "be destroyed in accordance with 803 CMR 2.15: Destruction of CORI and CORI Acknowledgment Forms"), .review, 51622⟩
]
def art3844 : Article := ⟨3844,"105 CMR 430.145",art3844p0⟩

-- 105 CMR 430.150 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3845p0 : Array Rule := #[
  -- Each recreational camp for children shall maintain a health record for each camper and for each staff person who is younger than 18 years old.
  ⟨.duty, "Each recreational camp for children", .yes, .no, "maintain a health record for each camper and for each staff person who is younger than 18 years old", [], (.fact "maintain a health record for each camper and for each staff person who is younger than 18 years old"), .review, 51623⟩,
  -- Camps shall maintain written authorization for emergency medical care for all adult staff and volunteers.
  ⟨.duty, "Camps", .yes, .no, "maintain written authorization for emergency medical care for all adult staff and volunteers", [], (.fact "maintain written authorization for emergency medical care for all adult staff and volunteers"), .review, 51624⟩,
  -- The health record shall be readily available at all times in electronic or hard copy form that is secure from unauthorized access and shall include at least the following:
  ⟨.duty, "The health record", .yes, .no, "be readily available at all times in electronic or hard copy form that is secure from unauthorized access and shall include at least the following", [], (.both (.fact "be readily available at all times in electronic or hard copy form that is secure from unauthorized access") (.fact "include at least the following")), .review, 51625⟩,
  -- (A) The camper’s or staff member’s name and home address;
  ⟨.statement, "", .yes, .no, "(A) The camper’s or staff member’s name and home address;", [], (.fact "(A) The camper’s or staff member’s name and home address;"), .nonoperative, 51626⟩,
  -- (B) The name, address and telephone number of the camper’s or staff member’s parent(s) or guardian(s);
  ⟨.statement, "", .yes, .no, "(B) The name, address and telephone number of the camper’s or staff member’s parent(s) or guardian(s);", [], (.fact "(B) The name, address and telephone number of the camper’s or staff member’s parent(s) or guardian(s);"), .nonoperative, 51627⟩,
  -- (C) A written authorization for emergency medical care signed by a parent or guardian;
  ⟨.statement, "", .yes, .no, "(C) A written authorization for emergency medical care signed by a parent or guardian;", [], (.fact "(C) A written authorization for emergency medical care signed by a parent or guardian;"), .nonoperative, 51628⟩,
  -- (D) The travel location(s) and telephone number(s) of the camper’s or staff member’s parent(s) or guardian(s) if the parent(s) or guardian(s) will be traveling during the camping season;
  ⟨.procedure, "The travel location(s) and telephone number(s) of the camper’s or staff member’s parent(s) or guardian(s)", (.fact "if the parent(s) or guardian(s)"), .no, "be traveling during the camping season", [], (.fact "be traveling during the camping season"), .review, 51629⟩,
  -- (E) The name, address and telephone numbers of the camper’s or staff member’s family health care provider or health maintenance organization, if any;
  ⟨.statement, "", .yes, .no, "(E) The name, address and telephone numbers of the camper’s or staff member’s family health care provider or health maintenance organization, if any;", [], (.fact "(E) The name, address and telephone numbers of the camper’s or staff member’s family health care provider or health maintenance organization, if any;"), .nonoperative, 51630⟩,
  -- (F) If the camper or staff member brings a prescribed medication from home, a written authorization to administer the medication signed by a parent or guardian;
  ⟨.statement, "", .yes, .no, "(F) If the camper or staff member brings a prescribed medication from home, a written authorization to administer the medication signed by a parent or guardian;", [], (.fact "(F) If the camper or staff member brings a prescribed medication from home, a written authorization to administer the medication signed by a parent or guardian;"), .nonoperative, 51631⟩,
  -- (G) Copies of injury and incident reports, if any, required by 105 CMR 430.154;
  ⟨.statement, "", .yes, .no, "(G) Copies of injury and incident reports, if any, required by 105 CMR 430.154;", [], (.fact "(G) Copies of injury and incident reports, if any, required by 105 CMR 430.154;"), .nonoperative, 51632⟩,
  -- (H) A certificate of immunization indicating compliance with 105 CMR 430.152;
  ⟨.statement, "", .yes, .no, "(H) A certificate of immunization indicating compliance with 105 CMR 430.152;", [], (.fact "(H) A certificate of immunization indicating compliance with 105 CMR 430.152;"), .nonoperative, 51633⟩,
  -- and (I) In addition, in each residential, sports, travel and trip camp: the health history and report of physical examination required by 105 CMR 430.151.
  ⟨.statement, "", .yes, .no, "and (I) In addition, in each residential, sports, travel and trip camp: the health history and report of physical examination required by 105 CMR 430.151.", [], (.fact "and (I) In addition, in each residential, sports, travel and trip camp: the health history and report of physical examination required by 105 CMR 430.151."), .nonoperative, 51634⟩
]
def art3845 : Article := ⟨3845,"105 CMR 430.150",art3845p0⟩

-- 105 CMR 430.151 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3846p0 : Array Rule := #[
  -- (A) Every camper and staff person shall prior to attending or after receiving a conditional offer of employment from a residential, travel, sports, or trip camp, furnish to the camp the following, prepared and signed by a licensed health care provider:
  ⟨.duty, "Every camper and staff person", .yes, .no, "prior to attending or after receiving a conditional offer of employment from a residential, travel, sports, or trip camp, furnish to the camp the following, prepared and signed by a licensed health care provider", [], (.fact "prior to attending or after receiving a conditional offer of employment from a residential, travel, sports, or trip camp, furnish to the camp the following, prepared and signed by a licensed health care provider"), .review, 51635⟩,
  -- (1) A current medical history which lists allergies, required medications, and any health conditions or impairments which may affect the individual’s activities while attending the camp;
  ⟨.permission, "A current medical history", (.fact "which lists allergies, required medications, and any health conditions or impairments which"), .no, "affect the individual’s activities while attending the camp", [], (.fact "affect the individual’s activities while attending the camp"), .review, 51636⟩,
  -- (2) A report of a physical examination conducted during the preceding 18 months;
  ⟨.statement, "", .yes, .no, "(2) A report of a physical examination conducted during the preceding 18 months;", [], (.fact "(2) A report of a physical examination conducted during the preceding 18 months;"), .nonoperative, 51637⟩,
  -- and (3) A certificate of immunization.
  ⟨.statement, "", .yes, .no, "and (3) A certificate of immunization.", [], (.fact "and (3) A certificate of immunization."), .nonoperative, 51638⟩,
  -- (B) Every camper and staff person shall prior to attending or after receiving a conditional offer of employment from a day camp, furnish to the camp:
  ⟨.duty, "Every camper and staff person", .yes, .no, "prior to attending or after receiving a conditional offer of employment from a day camp, furnish to the camp", [], (.fact "prior to attending or after receiving a conditional offer of employment from a day camp, furnish to the camp"), .review, 51639⟩,
  -- (1) A current medical history which lists allergies, required medications, and any health conditions or impairments which may affect the individual’s activities while attending the camp.
  ⟨.permission, "A current medical history", (.fact "which lists allergies, required medications, and any health conditions or impairments which"), .no, "affect the individual’s activities while attending the camp", [], (.fact "affect the individual’s activities while attending the camp"), .review, 51640⟩,
  -- The medical history shall be signed by a parent or guardian, or by a licensed health care provider, however, in the case of a staff member 18 years of age or older, the staff member’s signature shall be sufficient;
  ⟨.duty, "The medical history", .yes, .no, "be signed by a parent or guardian, or by a licensed health care provider, however, in the case of a staff member 18 years of age or older, the staff member’s signature shall be sufficient", [], (.fact "be signed by a parent or guardian, or by a licensed health care provider, however, in the case of a staff member 18 years of age or older, the staff member’s signature shall be sufficient"), .review, 51641⟩,
  -- and (2) A certificate of immunization.
  ⟨.statement, "", .yes, .no, "and (2) A certificate of immunization.", [], (.fact "and (2) A certificate of immunization."), .nonoperative, 51642⟩,
  -- (C) No person known to be suffering from tuberculosis in a communicable form, or having evidence of symptoms thereof, shall be allowed to work or attend a recreational camp for children in any capacity which might bring him or her into contact with any camper at such camp.
  ⟨.ban, "person known to be suffering from tuberculosis in a communicable form, or having evidence of symptoms thereof", .yes, .no, "be allowed to work or attend a recreational camp for children in any capacity which might bring him or her into contact with any camper at such camp", [], (.fact "be allowed to work or attend a recreational camp for children in any capacity which might bring him or her into contact with any camper at such camp"), .review, 51643⟩,
  -- Screening and testing for tuberculosis shall be in accordance with guidance issued by the Department.
  ⟨.duty, "Screening and testing for tuberculosis", .yes, .no, "be in accordance with guidance issued by the Department", [], (.fact "be in accordance with guidance issued by the Department"), .review, 51644⟩
]
def art3846 : Article := ⟨3846,"105 CMR 430.151",art3846p0⟩

-- 105 CMR 430.152 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3847p0 : Array Rule := #[
  -- Written documentation of immunization in accordance with the most current Department immunization schedules developed pursuant to recommendations of the Centers for Disease Control and Prevention shall be required for all campers and staff.
  ⟨.duty, "Written documentation of immunization in accordance with the most current Department immunization schedules developed pursuant to recommendations of the Centers for Disease Control and Prevention", .yes, .no, "be required for all campers and staff", [], (.fact "be required for all campers and staff"), .review, 51645⟩
]
def art3847 : Article := ⟨3847,"105 CMR 430.152",art3847p0⟩

-- 105 CMR 430.153 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3848p0 : Array Rule := #[
  -- (A) Religious Exemption. If a camper or staff member has religious objections to physical examinations or immunizations, the camper or staff member shall submit a written statement, signed by a parent or legal guardian of the camper or staff member if a minor, stating that the individual is in good health and stating the general reason for such objections.
  ⟨.duty, "Religious Exemption. the camper or staff member", (.both (.fact "If a camper or staff member has religious objections to physical examinations or immunizations") (.fact "if a minor, stating that the individual is in good health and stating the general reason for such objections")), .no, "submit a written statement, signed by a parent or legal guardian of the camper or staff member", [], (.fact "submit a written statement, signed by a parent or legal guardian of the camper or staff member"), .review, 51646⟩,
  -- (B) Immunization Contraindicated. Any immunization specified in 105 CMR 430.152 shall not be required if the health history required by 105 CMR 430.151 includes a certification by a physician certifying they have examined the individual and in the physician's opinion the physical condition of the individual is such that their health would be endangered by such immunization.
  ⟨.ban, "Immunization Contraindicated. Any immunization specified in 105 CMR 430.152", (.fact "if the health history required by 105 CMR 430.151 includes a certification by a physician certifying they have examined the individual and in the physician's opinion the physical condition of the individual is such that their health would be endangered by such immunization"), .no, "be required", [], (.fact "be required"), .review, 51647⟩,
  -- (C) Exclusion. In situations when one or more cases of a vaccine-preventable or any other communicable disease are present in a camp, all susceptible children, including those with medical or religious exemptions, are subject to exclusion as described in 105 CMR 300.000: Reportable Diseases, Surveillance, and Isolation and Quarantine Requirements.
  ⟨.scope, "Exclusion. In situations all susceptible children, including those with medical or religious exemptions", (.fact "when one or more cases of a vaccine-preventable or any other communicable disease are present in a camp"), .no, "exclusion as described in 105 CMR 300.000: Reportable Diseases, Surveillance, and Isolation and Quarantine Requirements", [], (.fact "exclusion as described in 105 CMR 300.000: Reportable Diseases, Surveillance, and Isolation and Quarantine Requirements"), .review, 51648⟩
]
def art3848 : Article := ⟨3848,"105 CMR 430.153",art3848p0⟩

-- 105 CMR 430.154 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3849p0 : Array Rule := #[
  -- (A) A report shall be completed on a form available from the Department for each fatality or serious injury or incident that results in a camper, staff person, or volunteer being sent home or brought to the hospital or treated by a health care provider, and where a positive diagnosis is made.
  ⟨.duty, "A report", (.fact "where a positive diagnosis is made"), .no, "be completed on a form available from the Department for each fatality or serious injury or incident that results in a camper, staff person, or volunteer being sent home or brought to the hospital or treated by a health care provider, and", [], (.fact "be completed on a form available from the Department for each fatality or serious injury or incident that results in a camper, staff person, or volunteer being sent home or brought to the hospital or treated by a health care provider, and"), .review, 51649⟩,
  -- A copy of each injury or incident report shall be sent to the Department, as well as the Board of Health, as soon as possible but no later than seven calendar days after the occurrence of the injury or incident.
  ⟨.duty, "A copy of each injury or incident report", .yes, .no, "be sent to the Department, as well as the Board of Health, as soon as possible but no later than seven calendar days after the occurrence of the injury or incident", [⟨"no later than seven calendar days",.le,7,1,"calendar day"⟩], (.fact "be sent to the Department, as well as the Board of Health, as soon as possible but no later than seven calendar days after the occurrence of the injury or incident"), .review, 51650⟩,
  -- Such injuries or incidents shall include, but not be limited to:
  ⟨.inclusion, "Such injuries or incidents", .yes, .no, "but not be limited to", [], (.fact "but not be limited to"), .review, 51651⟩,
  -- (1) cuts or lacerations for which suturing is required;
  ⟨.statement, "", .yes, .no, "(1) cuts or lacerations for which suturing is required;", [], (.fact "(1) cuts or lacerations for which suturing is required;"), .nonoperative, 51652⟩,
  -- (2) when resuscitation or other life saving measures are required;
  ⟨.statement, "", .yes, .no, "(2) when resuscitation or other life saving measures are required;", [], (.fact "(2) when resuscitation or other life saving measures are required;"), .nonoperative, 51653⟩,
  -- (3) fracture or dislocation; (4) concussion;
  ⟨.statement, "", .yes, .no, "(3) fracture or dislocation; (4) concussion;", [], (.fact "(3) fracture or dislocation; (4) concussion;"), .nonoperative, 51654⟩,
  -- or (5) administration of an epinephrine auto-injector;
  ⟨.statement, "", .yes, .no, "or (5) administration of an epinephrine auto-injector;", [], (.fact "or (5) administration of an epinephrine auto-injector;"), .nonoperative, 51655⟩,
  -- or (6) those resulting from errors in the administration of medications including diabetes care.
  ⟨.statement, "", .yes, .no, "or (6) those resulting from errors in the administration of medications including diabetes care.", [], (.fact "or (6) those resulting from errors in the administration of medications including diabetes care."), .nonoperative, 51656⟩,
  -- (B) Any operator of a camp that has a challenge course or climbing wall operating at the camp and is subject to licensure pursuant to 520 CMR 5.00: Amusement Devices shall comply with the reporting requirements in 520 CMR 5.00 for each fatality or serious injury, as defined in 520 CMR 5.00, related to the challenge course or climbing wall.
  ⟨.duty, "Any operator of a camp", (.both (.fact "subject to licensure pursuant to 520 CMR 5.00: Amusement Devices") (.fact "that has a challenge course or climbing wall operating at the camp and is")), .no, "comply with the reporting requirements in 520 CMR 5.00 for each fatality or serious injury, as defined in 520 CMR 5.00, related to the challenge course or climbing wall", [], (.fact "comply with the reporting requirements in 520 CMR 5.00 for each fatality or serious injury, as defined in 520 CMR 5.00, related to the challenge course or climbing wall"), .review, 51657⟩,
  -- (C) The health care provider who meets the requirements of 105 CMR 430.159(E) or the camp director shall comply with all applicable reporting requirements of M.G.L. c. 94C as well as 105 CMR 700.000: Implementation of M.G.L. c. 94C, including reporting any administration of prescription medication in a manner inconsistent with the individual's prescription or in violation of 105 CMR 700.000 to the Department, as well as the Board of Health, within seven calendar days of the incident.
  ⟨.duty, "The health care provider", (.fact "who meets the requirements of 105 CMR 430.159(E) or the camp director"), .no, "comply with all applicable reporting requirements of M.G.L. c. 94C as well as 105 CMR 700.000: Implementation of M.G.L. c. 94C, including reporting any administration of prescription medication in a manner inconsistent with the individual's prescription or in violation of 105 CMR 700.000 to the Department, as well as the Board of Health, within seven calendar days of the incident", [⟨"within seven calendar days",.le,7,1,"calendar day"⟩], (.fact "comply with all applicable reporting requirements of M.G.L. c. 94C as well as 105 CMR 700.000: Implementation of M.G.L. c. 94C, including reporting any administration of prescription medication in a manner inconsistent with the individual's prescription or in violation of 105 CMR 700.000 to the Department, as well as the Board of Health, within seven calendar days of the incident"), .review, 51658⟩,
  -- Any incident resulting in the administration of glucagon shall be considered a serious injury and must be included in the injury or incident report.
  ⟨.construction, "Any incident resulting in the administration of glucagon", .yes, .no, "be considered a serious injury and must be included in the injury or incident report", [], (.fact "be considered a serious injury and must be included in the injury or incident report"), .review, 51659⟩
]
def art3849 : Article := ⟨3849,"105 CMR 430.154",art3849p0⟩

-- 105 CMR 430.155 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3850p0 : Array Rule := #[
  -- Each recreational camp for children shall maintain a medical log which shall contain a record of all camper and staff health complaints and treatments.
  ⟨.duty, "Each recreational camp for children", .yes, .no, "maintain a medical log which shall contain a record of all camper and staff health complaints and treatments", [], (.fact "maintain a medical log which shall contain a record of all camper and staff health complaints and treatments"), .review, 51660⟩,
  -- The medical log shall list the date and time, name of patient, complaint, and treatment for each incident, and shall include information on all medication administration errors, whether or not resulting in injury.
  ⟨.duty, "The medical log", .yes, .no, "list the date and time, name of patient, complaint, and treatment for each incident, and shall include information on all medication administration errors, whether or not resulting in injury", [], (.both (.fact "list the date and time, name of patient, complaint, and treatment for each incident,") (.fact "include information on all medication administration errors, whether or not resulting in injury")), .review, 51661⟩,
  -- The medical log shall be maintained in a readily available format and shall be signed by an authorized staff person.
  ⟨.duty, "The medical log", .yes, .no, "be maintained in a readily available format and shall be signed by an authorized staff person", [], (.both (.fact "be maintained in a readily available format") (.fact "be signed by an authorized staff person")), .review, 51662⟩
]
def art3850 : Article := ⟨3850,"105 CMR 430.155",art3850p0⟩

-- 105 CMR 430.156 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3851p0 : Array Rule := #[
  -- (A) All health records and medical logs shall be readily available to the health care supervisor, camp nurse or camp doctor or other health personnel.
  ⟨.duty, "All health records and medical logs", .yes, .no, "be readily available to the health care supervisor, camp nurse or camp doctor or other health personnel", [], (.fact "be readily available to the health care supervisor, camp nurse or camp doctor or other health personnel"), .review, 51663⟩,
  -- (B) All health records and medical logs shall be made available upon request to authorized representatives of the Department and of the Board of Health which licenses the camp.
  ⟨.duty, "All health records and medical logs", (.fact "upon request to authorized representatives of the Department and of the Board of Health which licenses the camp"), .no, "be made available", [], (.fact "be made available"), .review, 51664⟩,
  -- The Department and the Board of Health shall maintain the confidentiality of information relating to individual campers and staff.
  ⟨.duty, "The Department and the Board of Health", .yes, .no, "maintain the confidentiality of information relating to individual campers and staff", [], (.fact "maintain the confidentiality of information relating to individual campers and staff"), .review, 51665⟩
]
def art3851 : Article := ⟨3851,"105 CMR 430.156",art3851p0⟩

-- 105 CMR 430.157 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3852p0 : Array Rule := #[
  -- (A) The operator of a recreational camp for children, in consultation with the camp’s health care consultant, shall immediately report each case of communicable disease listed as reportable under 105 CMR 300.000: Reportable Diseases, Surveillance and Isolation and Quarantine Requirements occurring in a camp to the Board of Health and the Department.
  ⟨.duty, "The operator of a recreational camp for children, in consultation with the camp’s health care consultant", .yes, .no, "immediately report each case of communicable disease listed as reportable under 105 CMR 300.000: Reportable Diseases, Surveillance and Isolation and Quarantine Requirements occurring in a camp to the Board of Health and the Department", [], (.fact "immediately report each case of communicable disease listed as reportable under 105 CMR 300.000: Reportable Diseases, Surveillance and Isolation and Quarantine Requirements occurring in a camp to the Board of Health and the Department"), .review, 51666⟩,
  -- Such report shall include the name and home address of any individual in the camp known to have or suspected of having such disease.
  ⟨.inclusion, "Such report", .yes, .no, "the name and home address of any individual in the camp known to have or suspected of having such disease", [], (.fact "the name and home address of any individual in the camp known to have or suspected of having such disease"), .review, 51667⟩,
  -- Until action on such case has been taken by the camp health care consultant, strict isolation of affected individuals shall be maintained.
  ⟨.duty, "Until action on such case has been taken by the camp health care consultant, strict isolation of affected individuals", .yes, .no, "be maintained", [], (.fact "be maintained"), .review, 51668⟩,
  -- (B) The operator of a recreational camp for children, in consultation with the camp’s health care consultant, shall be responsible for ensuring each suspected case of food poisoning or any unusual prevalence of anyillness in which fever, rash, diarrhea, sore throat, vomiting, or jaundice is a prominent symptom is reported immediately to the Board of Health and to the Department, by email or telephone.
  ⟨.duty, "The operator of a recreational camp for children, in consultation with the camp’s health care consultant", .yes, .no, "be responsible for ensuring each suspected case of food poisoning or any unusual prevalence of anyillness in which fever, rash, diarrhea, sore throat, vomiting, or jaundice is a prominent symptom is reported immediately to the Board of Health and to the Department, by email or telephone", [], (.fact "be responsible for ensuring each suspected case of food poisoning or any unusual prevalence of anyillness in which fever, rash, diarrhea, sore throat, vomiting, or jaundice is a prominent symptom is reported immediately to the Board of Health and to the Department, by email or telephone"), .review, 51669⟩,
  -- This report shall be made by the health care consultant, health care supervisor, or the camp director or operator.
  ⟨.duty, "This report", .yes, .no, "be made by the health care consultant, health care supervisor, or the camp director or operator", [], (.fact "be made by the health care consultant, health care supervisor, or the camp director or operator"), .review, 51670⟩,
  -- (C) Information regarding meningococcal disease and immunization shall be provided annually to the parent or legal guardian of each camper in accordance with M.G.L. c. 111, § 219.
  ⟨.duty, "Information regarding meningococcal disease and immunization", .yes, .no, "be provided annually to the parent or legal guardian of each camper in accordance with M.G.L. c. 111, § 219", [], (.fact "be provided annually to the parent or legal guardian of each camper in accordance with M.G.L. c. 111, § 219"), .review, 51671⟩,
  -- (D) Prior to admitting a child to the camp, the camp operator shall provide to parents and guardians a copy of the policy pertaining to the care of mildly ill campers, administration of medication and the procedures for providing emergency health care.
  ⟨.duty, "Prior to admitting a child to the camp, the camp operator", .yes, .no, "provide to parents and guardians a copy of the policy pertaining to the care of mildly ill campers, administration of medication and the procedures for providing emergency health care", [], (.fact "provide to parents and guardians a copy of the policy pertaining to the care of mildly ill campers, administration of medication and the procedures for providing emergency health care"), .review, 51672⟩,
  -- A complete copy of the health care policy shall be furnished to parents and guardians upon their request.
  ⟨.duty, "A complete copy of the health care policy", (.fact "upon their request"), .no, "be furnished to parents and guardians", [], (.fact "be furnished to parents and guardians"), .review, 51673⟩,
  -- (E) The operator shall inform parents in writing at the time application forms are provided that they may request copies of background check, health care, and discipline policies as well as procedures for filing grievances.
  ⟨.duty, "The operator", (.fact "provided that they may request copies of background check, health care, and discipline policies as well as procedures for filing grievances"), .no, "inform parents in writing at the time application forms are", [], (.fact "inform parents in writing at the time application forms are"), .review, 51674⟩
]
def art3852 : Article := ⟨3852,"105 CMR 430.157",art3852p0⟩

-- 105 CMR 430.159 https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
def art3853p0 : Array Rule := #[
  -- The operator of each recreational camp for children shall provide:
  ⟨.duty, "The operator of each recreational camp for children", .yes, .no, "provide", [], (.fact "provide"), .review, 51675⟩,
  -- (A) A designated camp health care consultant.
  ⟨.statement, "", .yes, .no, "(A) A designated camp health care consultant.", [], (.fact "(A) A designated camp health care consultant."), .nonoperative, 51676⟩,
  -- The consultant shall: (1) Assist in the development of the camp's health care policy as described in 105 CMR 430.159(B);
  ⟨.duty, "The consultant", .yes, .no, "(1) Assist in the development of the camp's health care policy as described in 105 CMR 430.159(B)", [], (.fact "(1) Assist in the development of the camp's health care policy as described in 105 CMR 430.159(B)"), .review, 51677⟩,
  -- (2) Review and approve the policy initially and at least annually thereafter;
  ⟨.statement, "", .yes, .no, "(2) Review and approve the policy initially and at least annually thereafter;", [], (.fact "(2) Review and approve the policy initially and at least annually thereafter;"), .nonoperative, 51678⟩,
  -- (3) Approve any changes in the policy;
  ⟨.statement, "", .yes, .no, "(3) Approve any changes in the policy;", [], (.fact "(3) Approve any changes in the policy;"), .nonoperative, 51679⟩,
  -- (4) Review and approve the first aid training of staff;
  ⟨.statement, "", .yes, .no, "(4) Review and approve the first aid training of staff;", [], (.fact "(4) Review and approve the first aid training of staff;"), .nonoperative, 51680⟩,
  -- (5) Be available for consultation at all times;
  ⟨.statement, "", .yes, .no, "(5) Be available for consultation at all times;", [], (.fact "(5) Be available for consultation at all times;"), .nonoperative, 51681⟩,
  -- (6) Develop and sign written orders, including for prescription medication administration, to be followed by the on-site camp health care supervisor in the administration of his or her health related duties;
  ⟨.statement, "", .yes, .no, "(6) Develop and sign written orders, including for prescription medication administration, to be followed by the on-site camp health care supervisor in the administration of his or her health related duties;", [], (.fact "(6) Develop and sign written orders, including for prescription medication administration, to be followed by the on-site camp health care supervisor in the administration of his or her health related duties;"), .nonoperative, 51682⟩,
  -- and (7) Provide trainings as required by 105 CMR 430.160 to the health care supervisor(s) and other camp staff.
  ⟨.statement, "", .yes, .no, "and (7) Provide trainings as required by 105 CMR 430.160 to the health care supervisor(s) and other camp staff.", [], (.fact "and (7) Provide trainings as required by 105 CMR 430.160 to the health care supervisor(s) and other camp staff."), .nonoperative, 51683⟩,
  -- (B) A written camp health care policy, approved by the Board of Health and by the camp health care consultant.
  ⟨.statement, "", .yes, .no, "(B) A written camp health care policy, approved by the Board of Health and by the camp health care consultant.", [], (.fact "(B) A written camp health care policy, approved by the Board of Health and by the camp health care consultant."), .nonoperative, 51684⟩,
  -- Such policy shall include, but not be limited to:
  ⟨.inclusion, "Such policy", .yes, .no, "but not be limited to", [], (.fact "but not be limited to"), .review, 51685⟩,
  -- (1) Daily health supervision; (2) Infection control;
  ⟨.statement, "", .yes, .no, "(1) Daily health supervision; (2) Infection control;", [], (.fact "(1) Daily health supervision; (2) Infection control;"), .nonoperative, 51686⟩,
  -- (3) Medication storage and administration, including self-administration when appropriate, pursuant to the requirements of 105 CMR 430.160;
  ⟨.statement, "", .yes, .no, "(3) Medication storage and administration, including self-administration when appropriate, pursuant to the requirements of 105 CMR 430.160;", [], (.fact "(3) Medication storage and administration, including self-administration when appropriate, pursuant to the requirements of 105 CMR 430.160;"), .nonoperative, 51687⟩,
  -- (4) Procedures for using insect repellant and conducting tick checks;
  ⟨.statement, "", .yes, .no, "(4) Procedures for using insect repellant and conducting tick checks;", [], (.fact "(4) Procedures for using insect repellant and conducting tick checks;"), .nonoperative, 51688⟩,
  -- (5) Promoting allergy awareness; (6) Handling health emergencies and accidents, including parental/guardian notifications;
  ⟨.statement, "", .yes, .no, "(5) Promoting allergy awareness; (6) Handling health emergencies and accidents, including parental/guardian notifications;", [], (.fact "(5) Promoting allergy awareness; (6) Handling health emergencies and accidents, including parental/guardian notifications;"), .nonoperative, 51689⟩,
  -- (7) Available ambulance services;
  ⟨.statement, "", .yes, .no, "(7) Available ambulance services;", [], (.fact "(7) Available ambulance services;"), .nonoperative, 51690⟩,
  -- (8) Provision for medical, nursing and first aid services;
  ⟨.statement, "", .yes, .no, "(8) Provision for medical, nursing and first aid services;", [], (.fact "(8) Provision for medical, nursing and first aid services;"), .nonoperative, 51691⟩,
  -- (9) The name of the designated on-site camp health care supervisor;
  ⟨.statement, "", .yes, .no, "(9) The name of the designated on-site camp health care supervisor;", [], (.fact "(9) The name of the designated on-site camp health care supervisor;"), .nonoperative, 51692⟩,
  -- (10) The name, address, and phone number of the camp health care consultant required by 105 CMR 430.159(A);
  ⟨.statement, "", .yes, .no, "(10) The name, address, and phone number of the camp health care consultant required by 105 CMR 430.159(A);", [], (.fact "(10) The name, address, and phone number of the camp health care consultant required by 105 CMR 430.159(A);"), .nonoperative, 51693⟩,
  -- and (11) The name of the health care supervisor(s) required by 105 CMR 430.159(E), if applicable.
  ⟨.statement, "", .yes, .no, "and (11) The name of the health care supervisor(s) required by 105 CMR 430.159(E), if applicable.", [], (.fact "and (11) The name of the health care supervisor(s) required by 105 CMR 430.159(E), if applicable."), .nonoperative, 51694⟩,
  -- (C) At least one health care supervisor, or more as determined by the camp operator based on camp size and ability to provide for the needs of the camp must be present at the camp at all times.
  ⟨.duty, "or more as determined by the camp operator based on camp size and ability to provide for the needs of the camp", (.fact "At least one health care supervisor"), .no, "be present at the camp at all times", [], (.fact "be present at the camp at all times"), .review, 51695⟩,
  -- Primitive, travel, and trip camps shall have at least one individual who possesses a current CPR and first aid certificate in addition to the health care supervisor accompanying the campers.
  ⟨.duty, "Primitive, travel, and trip camps", .yes, .no, "have at least one individual who possesses a current CPR and first aid certificate in addition to the health care supervisor accompanying the campers", [], (.fact "have at least one individual who possesses a current CPR and first aid certificate in addition to the health care supervisor accompanying the campers"), .review, 51696⟩,
  -- (D) In residential camps in which the total number of on-site campers and staff is less than 150 and in all day camps, the health care supervisor may have additional non-health related duties but shall at all times be available at the camp to render emergency first aid.
  ⟨.permission, "In residential camps in", (.fact "which the total number of on-site campers and staff is less than 150 and in all day camps, the health care supervisor"), .no, "have additional non-health related duties but shall at all times be available at the camp to render emergency first aid", [], (.fact "have additional non-health related duties but shall at all times be available at the camp to render emergency first aid"), .review, 51697⟩,
  -- (E) Except as otherwise provided in 105 CMR 430.159(F), in camps operated specifically for children with mild or severe disabilities, medical specialty camps, residential camps for children where the total number of on-site campers and staff is 150 or greater, and at any other camp when so advised by the health care consultant, the health care supervisor shall be:
  ⟨.duty, "in camps operated specifically for children with mild or severe disabilities, medical specialty camps, residential camps for children and at any other camp the health care supervisor", (.both (.fact "where the total number of on-site campers and staff is 150 or greater") (.fact "when so advised by the health care consultant")), (.fact "Except as otherwise provided in 105 CMR 430.159(F)"), "be", [], (.fact "be"), .review, 51698⟩
]
def art3853p1 : Array Rule := #[
  -- (1) A nurse licensed to practice in the Commonwealth;
  ⟨.statement, "", .yes, .no, "(1) A nurse licensed to practice in the Commonwealth;", [], (.fact "(1) A nurse licensed to practice in the Commonwealth;"), .nonoperative, 51699⟩,
  -- (2) A physician licensed to practice in the Commonwealth;
  ⟨.statement, "", .yes, .no, "(2) A physician licensed to practice in the Commonwealth;", [], (.fact "(2) A physician licensed to practice in the Commonwealth;"), .nonoperative, 51700⟩,
  -- or (3) A physician assistant licensed to practice in the Commonwealth.
  ⟨.statement, "", .yes, .no, "or (3) A physician assistant licensed to practice in the Commonwealth.", [], (.fact "or (3) A physician assistant licensed to practice in the Commonwealth."), .nonoperative, 51701⟩,
  -- (F) In a medical specialty camp, an individual that administers medications for diabetes care shall be a health care provider listed in 105 CMR 430.159(E) or, when under direct supervision of a health care provider listed in 105 CMR 430.159(E), shall be an individual 18 years of age or older who is:
  ⟨.construction, "In a medical specialty camp, an individual", (.both (.fact "when under direct supervision of a health care provider listed in 105 CMR 430.159(E), shall be an individual 18 years of age or older who is") (.fact "that administers medications for diabetes care")), .no, "be a health care provider listed in 105 CMR 430.159(E) or", [], (.fact "be a health care provider listed in 105 CMR 430.159(E) or"), .review, 51702⟩,
  -- (1) A student nurse or a nursing school graduate who is not yet licensed;
  ⟨.statement, "", .yes, .no, "(1) A student nurse or a nursing school graduate who is not yet licensed;", [], (.fact "(1) A student nurse or a nursing school graduate who is not yet licensed;"), .nonoperative, 51703⟩,
  -- (2) A staff person trained by the health care consultant to administer medications for diabetes care;
  ⟨.statement, "", .yes, .no, "(2) A staff person trained by the health care consultant to administer medications for diabetes care;", [], (.fact "(2) A staff person trained by the health care consultant to administer medications for diabetes care;"), .nonoperative, 51704⟩,
  -- or (3) A Certified Diabetes Care and Education Specialist in good standing with the Certification Board for Diabetes Care and Education.
  ⟨.statement, "", .yes, .no, "or (3) A Certified Diabetes Care and Education Specialist in good standing with the Certification Board for Diabetes Care and Education.", [], (.fact "or (3) A Certified Diabetes Care and Education Specialist in good standing with the Certification Board for Diabetes Care and Education."), .nonoperative, 51705⟩
]
def art3853 : Article := ⟨3853,"105 CMR 430.159",(art3853p0 ++ art3853p1)⟩

-- Check artificial fact patterns against the actual declarations above.
#eval Bench.checkAll #[art3631, art3632, art3633, art3634, art3635, art3636, art3637, art3638, art3639, art3640, art3641, art3642, art3643, art3644, art3645, art3646, art3647, art3648, art3649, art3650, art3651, art3652, art3653, art3654, art3655, art3656, art3657, art3658, art3659, art3660, art3661, art3662, art3663, art3664, art3665, art3666, art3667, art3668, art3669, art3670, art3671, art3672, art3673, art3674, art3675, art3676, art3677, art3678, art3679, art3680, art3681, art3682, art3683, art3684, art3685, art3686, art3687, art3688, art3689, art3690, art3691, art3692, art3693, art3694, art3695, art3696, art3697, art3698, art3699, art3700, art3701, art3702, art3703, art3704, art3705, art3706, art3707, art3708, art3709, art3710, art3711, art3712, art3713, art3714, art3715, art3716, art3717, art3718, art3719, art3720, art3721, art3722, art3723, art3724, art3725, art3726, art3727, art3728, art3729, art3730, art3731, art3732, art3733, art3734, art3735, art3736, art3737, art3738, art3739, art3740, art3741, art3742, art3743, art3744, art3745, art3746, art3747, art3748, art3749, art3750, art3751, art3752, art3753, art3754, art3755, art3756, art3757, art3758, art3759, art3760, art3761, art3762, art3763, art3764, art3765, art3766, art3767, art3768, art3769, art3770, art3771, art3772, art3773, art3774, art3775, art3776, art3777, art3778, art3779, art3780, art3781, art3782, art3783, art3784, art3785, art3786, art3787, art3788, art3789, art3790, art3791, art3792, art3793, art3794, art3795, art3796, art3797, art3798, art3799, art3800, art3801, art3802, art3803, art3804, art3805, art3806, art3807, art3808, art3809, art3810, art3811, art3812, art3813, art3814, art3815, art3816, art3817, art3818, art3819, art3820, art3821, art3822, art3823, art3824, art3825, art3826, art3827, art3828, art3829, art3830, art3831, art3832, art3833, art3834, art3835, art3836, art3837, art3838, art3839, art3840, art3841, art3842, art3843, art3844, art3845, art3846, art3847, art3848, art3849, art3850, art3851, art3852, art3853]

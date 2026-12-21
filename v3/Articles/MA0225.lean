import Bench
open MADepth
namespace MADepth.Library
set_option maxRecDepth 8000
set_option maxHeartbeats 5000000

-- 950 CMR 33.26 https://www.mass.gov/regulations/950-CMR-3300-fair-information-practices-regulations
def art17370p0 : Array Rule := #[
  -- The Supervisor of Public Records or his designee receiving an appeal filed pursuant to 950 CMR 33.25 shall on request of the data subject hold an adjudicatory hearing, in accordance with the provisions of M.G.L. c. 30A, within 30 days of the receipt of such appeal, and render a decision on the merits within 30 days of the conclusion of the hearing.
  ⟨.duty, "The Supervisor of Public Records or his designee receiving an appeal filed pursuant to 950 CMR 33.25", .yes, .no, "on request of the data subject hold an adjudicatory hearing, in accordance with the provisions of M.G.L. c. 30A, within 30 days of the receipt of such appeal, and render a decision on the merits within 30 days of the conclusion of the hearing", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "on request of the data subject hold an adjudicatory hearing, in accordance with the provisions of M.G.L. c. 30A, within 30 days of the receipt of such appeal, and render a decision on the merits within 30 days of the conclusion of the hearing"), .review, 306192⟩,
  -- The Supervisor of Public Records shall, within seven days of rendering a decision, notify the data subject and the person responsible for the data system of the decision and opportunities for further appeal.
  ⟨.duty, "The Supervisor of Public Records", .yes, .no, "within seven days of rendering a decision, notify the data subject and the person responsible for the data system of the decision and opportunities for further appeal", [⟨"within seven days",.le,7,1,"day"⟩], (.fact "within seven days of rendering a decision, notify the data subject and the person responsible for the data system of the decision and opportunities for further appeal"), .review, 306193⟩
]
def art17370 : Article := ⟨17370,"950 CMR 33.26",art17370p0⟩

-- 950 CMR 33.27 https://www.mass.gov/regulations/950-CMR-3300-fair-information-practices-regulations
def art17371p0 : Array Rule := #[
  -- Any failure to render a decision at any stage of the appeal process within the time periods provided may be treated as denial of the relief sought for purposes of further appeal unless the time period has been extended by agreement between the data subject and the person required to render the decision.
  ⟨.permission, "Any failure to render a decision at any stage of the appeal process within the time periods provided", .yes, (.fact "unless the time period has been extended by agreement between the data subject and the person required to render the decision"), "be treated as denial of the relief sought for purposes of further appeal", [], (.fact "be treated as denial of the relief sought for purposes of further appeal"), .review, 306194⟩
]
def art17371 : Article := ⟨17371,"950 CMR 33.27",art17371p0⟩

-- 950 CMR 33.28 https://www.mass.gov/regulations/950-CMR-3300-fair-information-practices-regulations
def art17372p0 : Array Rule := #[
  -- No provision of these regulations shall be interpreted in such a way as to preclude a data subject or the Attorney General from bringing an action in a court of proper jurisdiction in accordance with M.G.L. c. 124, § 3B.
  ⟨.ban, "provision of these regulations", .yes, .no, "be interpreted in such a way as to preclude a data subject or the Attorney General from bringing an action in a court of proper jurisdiction in accordance with M.G.L. c. 124, § 3B", [], (.fact "be interpreted in such a way as to preclude a data subject or the Attorney General from bringing an action in a court of proper jurisdiction in accordance with M.G.L. c. 124, § 3B"), .review, 306195⟩
]
def art17372 : Article := ⟨17372,"950 CMR 33.28",art17372p0⟩

-- 950 CMR 33.29 https://www.mass.gov/regulations/950-CMR-3300-fair-information-practices-regulations
def art17373p0 : Array Rule := #[
  -- Any employee of an agency found breaching the confidentiality of data subjects through violation of these regulations shall be subject to reprimand, suspension, dismissal, or other disciplinary actions by the employer agency consistent with the rules and regulations of the Commonwealth governing its employees, and may be denied future contact with personal data and removed from holding responsibility.
  ⟨.status, "Any employee of an agency found breaching the confidentiality of data subjects through violation of these regulations", (.fact "subject to reprimand, suspension, dismissal, or other disciplinary actions by the employer agency consistent with the rules and regulations of the Commonwealth governing its employees, and may be denied future contact with personal data and removed from holding responsibility"), .no, "shall be", [], (.fact "shall be"), .review, 306196⟩,
  -- Any agency which violates the terms of 950 CMR 33.00 may be liable to individuals injured, pursuant to M.G.L. c. 214, § 3B and may be subject to legal action to enjoin such violations brought by the Attorney General.
  ⟨.permission, "Any agency", (.both (.fact "subject to legal action to enjoin such violations brought by the Attorney General") (.fact "which violates the terms of 950 CMR 33.00")), .no, "be liable to individuals injured, pursuant to M.G.L. c. 214, § 3B and may be", [], (.fact "be liable to individuals injured, pursuant to M.G.L. c. 214, § 3B and may be"), .review, 306197⟩,
  -- Any entity other than an agency which violates any provision of these regulations shall be subject to a review and an investigation by the appropriate administrative agency of the State Secretary's office which may lead to suspension of any contractual relationship and to legal sanctions brought by the Attorney General.
  ⟨.status, "Any entity", (.fact "subject to a review and an investigation by the appropriate administrative agency of the State Secretary's office which may lead to suspension of any contractual relationship and to legal sanctions brought by the Attorney General"), (.fact "other than an agency which violates any provision of these regulations"), "shall be", [], (.fact "shall be"), .review, 306198⟩
]
def art17373 : Article := ⟨17373,"950 CMR 33.29",art17373p0⟩

-- 950 CMR 33.30 https://www.mass.gov/regulations/950-CMR-3300-fair-information-practices-regulations
def art17374p0 : Array Rule := #[
  -- The State Secretary, or his designee, shall be responsible for monitoring compliance with these regulations in cooperation with the Office of the Attorney General pursuant to M.G.L. c. 214, § 3B.
  ⟨.duty, "The State Secretary, or his designee", .yes, .no, "be responsible for monitoring compliance with these regulations in cooperation with the Office of the Attorney General pursuant to M.G.L. c. 214, § 3B", [], (.fact "be responsible for monitoring compliance with these regulations in cooperation with the Office of the Attorney General pursuant to M.G.L. c. 214, § 3B"), .review, 306199⟩
]
def art17374 : Article := ⟨17374,"950 CMR 33.30",art17374p0⟩

-- 950 CMR 33.31 https://www.mass.gov/regulations/950-CMR-3300-fair-information-practices-regulations
def art17375p0 : Array Rule := #[
  -- All agencies required to file notice with the State Secretary under M.G.L. c. 30, § 63, shall do so on a form approved by the Supervisor of Public Records which form shall be attached to a be a part of 950 CMR 33.00.
  ⟨.duty, "All agencies required to file notice with the State Secretary under M.G.L. c. 30, § 63", .yes, .no, "do so on a form approved by the Supervisor of Public Records which form shall be attached to a be a part of 950 CMR 33.00", [], (.fact "do so on a form approved by the Supervisor of Public Records which form shall be attached to a be a part of 950 CMR 33.00"), .review, 306200⟩
]
def art17375 : Article := ⟨17375,"950 CMR 33.31",art17375p0⟩

-- 950 CMR 33.32 https://www.mass.gov/regulations/950-CMR-3300-fair-information-practices-regulations
def art17376p0 : Array Rule := #[
  -- Form 1. The following information is required to be filed with the State Secretary for compliance with the Fair Information Practices Act.
  ⟨.duty, "Form 1. The following information", .yes, .no, "be filed with the State Secretary for compliance with the Fair Information Practices Act", [], (.fact "be filed with the State Secretary for compliance with the Fair Information Practices Act"), .review, 306201⟩,
  -- AGENCY: ________________ EXECUTIVE OFFICE __________________________________________________________ PERSON RESPONSIBLE FOR SYSTEM: ____________________________________________________________________ TITLE: _________________ BUSINESS ADDRESS: ___________________________________________________________ SYSTEM NAME: ________________________________________________________________________________________ NATURE AND PURPOSE OF SYSTEM: _____________________________________________________________________ ________________________________________________________________________________________________________ CATEGORIES OF DATA;
  ⟨.purpose, "AGENCY: ________________ EXECUTIVE OFFICE __________________________________________________________ PERSON RESPONSIBLE FOR SYSTEM: ____________________________________________________________________ TITLE: _________________ BUSINESS ADDRESS: ___________________________________________________________ SYSTEM NAME: ________________________________________________________________________________________ NATURE AND", .yes, .no, "SYSTEM: _____________________________________________________________________ ________________________________________________________________________________________________________ CATEGORIES OF DATA", [], (.fact "SYSTEM: _____________________________________________________________________ ________________________________________________________________________________________________________ CATEGORIES OF DATA"), .review, 306202⟩,
  -- NUMBER OF DATA SUBJECTS WITHIN CATEGORIES: _______________________________ IS SYSTEM AUTOMATED: YES _____ NO _____ PARTIALLY ________________________________________________ IF AUTOMATED OR PARTIALLY SO, DESCRIBE: ___________________________________________________________ METHODS OF STORAGE: ________________________________________________________________________________ RETENTION AND DISPOSITION SCHEDULES: (as approved by the Records Conservation Board)__________________________________________________________________________________________________ CATEGORIES OF DATA SOURCES: _______________________________________________________________________ CATEGORIES OF DATA ELEMENTS: ______________________________________________________________________ Form 1.
  ⟨.statement, "", .yes, .no, "NUMBER OF DATA SUBJECTS WITHIN CATEGORIES: _______________________________ IS SYSTEM AUTOMATED: YES _____ NO _____ PARTIALLY ________________________________________________ IF AUTOMATED OR PARTIALLY SO, DESCRIBE: ___________________________________________________________ METHODS OF STORAGE: ________________________________________________________________________________ RETENTION AND DISPOSITION SCHEDULES: (as approved by the Records Conservation Board)__________________________________________________________________________________________________ CATEGORIES OF DATA SOURCES: _______________________________________________________________________ CATEGORIES OF DATA ELEMENTS: ______________________________________________________________________ Form 1.", [], (.fact "NUMBER OF DATA SUBJECTS WITHIN CATEGORIES: _______________________________ IS SYSTEM AUTOMATED: YES _____ NO _____ PARTIALLY ________________________________________________ IF AUTOMATED OR PARTIALLY SO, DESCRIBE: ___________________________________________________________ METHODS OF STORAGE: ________________________________________________________________________________ RETENTION AND DISPOSITION SCHEDULES: (as approved by the Records Conservation Board)__________________________________________________________________________________________________ CATEGORIES OF DATA SOURCES: _______________________________________________________________________ CATEGORIES OF DATA ELEMENTS: ______________________________________________________________________ Form 1."), .nonoperative, 306203⟩,
  -- (continued) USES OF DATA AND DESCRIPTION OF CLASSES OF USERS:_________________________________________________ DISCLOSURES OUTSIDE AGENCY: _______________________________________________________________________ ACTIONS TAKEN TO COMPLY WITH CHAPTER 66A: _______________________________________________________ SIGNATURE __________________________________________________________
  ⟨.statement, "", .yes, .no, "(continued) USES OF DATA AND DESCRIPTION OF CLASSES OF USERS:_________________________________________________ DISCLOSURES OUTSIDE AGENCY: _______________________________________________________________________ ACTIONS TAKEN TO COMPLY WITH CHAPTER 66A: _______________________________________________________ SIGNATURE __________________________________________________________", [], (.fact "(continued) USES OF DATA AND DESCRIPTION OF CLASSES OF USERS:_________________________________________________ DISCLOSURES OUTSIDE AGENCY: _______________________________________________________________________ ACTIONS TAKEN TO COMPLY WITH CHAPTER 66A: _______________________________________________________ SIGNATURE __________________________________________________________"), .nonoperative, 306204⟩,
  -- REGULATORY AUTHORITY 950 CMR 33.00: M.G.L. c. 66A.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 950 CMR 33.00: M.G.L. c. 66A.", [], (.fact "REGULATORY AUTHORITY 950 CMR 33.00: M.G.L. c. 66A."), .nonoperative, 306205⟩
]
def art17376 : Article := ⟨17376,"950 CMR 33.32",art17376p0⟩

-- 950 CMR 34.01 https://www.mass.gov/regulations/950-CMR-3400-commonwealth-of-massachusetts-flags-arms-and-seal-specifications
def art17377p0 : Array Rule := #[
  -- (1) The legal descriptions of the state flag, Governor's flag, naval and maritime flag, and the coat of arms and seal of Massachusetts and the authority under which the present specifications for them are issued may be found in M.G.L. c. 2, §§ 1 through 6.
  ⟨.permission, "The legal descriptions of the state flag, Governor's flag, naval and maritime flag, and the coat of arms and seal of Massachusetts and the authority under", (.fact "which the present specifications for them are issued"), .no, "be found in M.G.L. c. 2, §§ 1 through 6", [], (.fact "be found in M.G.L. c. 2, §§ 1 through 6"), .review, 306206⟩,
  -- (a) The coat of arms of the commonwealth shall consist of a blue shield with an Indian thereon, dressed in a shirt, leggings, and moccasins, holding in his right hand a bow, and in his left hand an arrow, point downward, all of gold;
  ⟨.construction, "The coat of arms of the commonwealth", .yes, .no, "consist of a blue shield with an Indian thereon, dressed in a shirt, leggings, and moccasins, holding in his right hand a bow, and in his left hand an arrow, point downward, all of gold", [], (.fact "consist of a blue shield with an Indian thereon, dressed in a shirt, leggings, and moccasins, holding in his right hand a bow, and in his left hand an arrow, point downward, all of gold"), .review, 306207⟩,
  -- and, in the upper right-hand corner ofthe field a silver star of five points.
  ⟨.statement, "", .yes, .no, "and, in the upper right-hand corner ofthe field a silver star of five points.", [], (.fact "and, in the upper right-hand corner ofthe field a silver star of five points."), .nonoperative, 306208⟩,
  -- The crest shall be, on a wreath of gold and blue, a right arm, bent at the elbow, clothed and ruffled, and grasping a broad-sword, all of gold.
  ⟨.duty, "The crest", .yes, .no, "be, on a wreath of gold and blue, a right arm, bent at the elbow, clothed and ruffled, and grasping a broad-sword, all of gold", [], (.fact "be, on a wreath of gold and blue, a right arm, bent at the elbow, clothed and ruffled, and grasping a broad-sword, all of gold"), .review, 306209⟩,
  -- The motto "Ense petit placidam sub libertate quietem" shall appear in gold on a blue ribbon.
  ⟨.duty, "The motto \"Ense petit placidam sub libertate quietem\"", .yes, .no, "appear in gold on a blue ribbon", [], (.fact "appear in gold on a blue ribbon"), .draft, 306210⟩,
  -- (b) The seal of the commonwealth shall be circular in form, bearing upon its face a representation of the arms ofthe commonwealthencircled with the inscription within a beaded border. "Sigillum Reipublicae Massachusettensis".
  ⟨.duty, "The seal of the commonwealth", (.fact "upon its face a representation of the arms ofthe commonwealthencircled with the inscription within a beaded border. \"Sigillum Reipublicae Massachusettensis\""), .no, "be circular in form, bearing", [], (.fact "be circular in form, bearing"), .review, 306211⟩,
  -- The colors of the arms shall not be anessentialpart ofsaid seal, and an impression from a seal engraved according to said design, on any commission, paper, or document shall be validwithoutsuchcolors or the representation thereof by heraldic lines or marks.
  ⟨.ban, "The colors of the arms", .yes, .no, "be anessentialpart ofsaid seal, and an impression from a seal engraved according to said design, on any commission, paper, or document shall be validwithoutsuchcolors or the representation thereof by heraldic lines or marks", [], (.fact "be anessentialpart ofsaid seal, and an impression from a seal engraved according to said design, on any commission, paper, or document shall be validwithoutsuchcolors or the representation thereof by heraldic lines or marks"), .review, 306212⟩,
  -- (c) The flag of the commonwealth shall consist of a white rectangular field, bearing oneither side a representation of the arms of the commonwealth, except that the star shall be white.
  ⟨.construction, "The flag of the commonwealth", .yes, (.fact "except that the star shall be white"), "consist of a white rectangular field, bearing oneither side a representation of the arms of the commonwealth", [], (.fact "consist of a white rectangular field, bearing oneither side a representation of the arms of the commonwealth"), .review, 306213⟩,
  -- The naval and maritime flag of the commonwealth shall consist of a white rectangular field bearing on either side a representation of a green pine tree.
  ⟨.construction, "The naval and maritime flag of the commonwealth", .yes, .no, "consist of a white rectangular field bearing on either side a representation of a green pine tree", [], (.fact "consist of a white rectangular field bearing on either side a representation of a green pine tree"), .review, 306214⟩,
  -- (d) The flag of the governor shall conform to the designofthe flag of the commonwealth, except that the field of the flag of the governor shall be triangular in shape.
  ⟨.duty, "The flag of the governor", .yes, (.fact "except that the field of the flag of the governor shall be triangular in shape"), "conform to the designofthe flag of the commonwealth", [], (.fact "conform to the designofthe flag of the commonwealth"), .review, 306215⟩,
  -- (e) The state secretary shall be the custodian of the coat of arms, seal and flags of the commonwealth and all representations of said arms, seal and flags shall conform strictly to the specifications which shall be prepared under the direction of the state secretary in the year nineteen hundred and seventy-one and deposited in his office.
  ⟨.construction, "The state secretary", .yes, .no, "be the custodian of the coat of arms, seal and flags of the commonwealth and all representations of said arms, seal and flags shall conform strictly to the specifications which shall be prepared under the direction of the state secretary in the year nineteen hundred and seventy-one and deposited in his office", [], (.fact "be the custodian of the coat of arms, seal and flags of the commonwealth and all representations of said arms, seal and flags shall conform strictly to the specifications which shall be prepared under the direction of the state secretary in the year nineteen hundred and seventy-one and deposited in his office"), .review, 306216⟩,
  -- The proper use and display of said arms, seal and flags of the commonwealth and their manufactureareherebysubject tosuch regulations relating thereto which the state secretary may from time to time issue, provided that such regulations shall be in conformity with flags shall be in conformity with all the relevant legislation of the United States and of the commonwealth.
  ⟨.permission, "The proper use and display of said arms, seal and flags of the commonwealth and their manufactureareherebysubject tosuch regulations relating thereto", (.both (.fact "provided that such regulations shall be in conformity with flags shall be in conformity with all the relevant legislation of the United States and of the commonwealth") (.fact "which the state secretary")), .no, "from time to time issue", [], (.fact "from time to time issue"), .review, 306217⟩,
  -- (f) The flag of the United States and the flag of the commonwealth should be displayed on the main or administration building of each public institution ofthe commonwealth.
  ⟨.procedure, "The flag of the United States and the flag of the commonwealth", .yes, .no, "be displayed on the main or administration building of each public institution ofthe commonwealth", [], (.fact "be displayed on the main or administration building of each public institution ofthe commonwealth"), .review, 306218⟩,
  -- The flags shall be of suitable dimensions and shall be flown every day when the weather permits.
  ⟨.duty, "The flags", (.fact "when the weather permits"), .no, "be of suitable dimensions and shall be flown every day", [], (.both (.fact "be of suitable dimensions") (.fact "be flown every day")), .review, 306219⟩,
  -- (2) Manufacturers intending to sell the state and/or naval and maritime flags ofMassachusetts to any branch of any Federal, State, county, municipal, or other government agency within Massachusetts are required to submit to the Secretary of the Commonwealth one sample flag in each size to be manufactured, in order that he may determine whether the flags in question meet the design and quality requirements of the present specifications.
  ⟨.duty, "Manufacturers intending to sell the state and/or naval and maritime flags ofMassachusetts to any branch of any Federal, State, county, municipal, or other government agency within Massachusetts", .yes, .no, "submit to the Secretary of the Commonwealth one sample flag in each size to be manufactured, in order that he may determine whether the flags in question meet the design and quality requirements of the present specifications", [], (.fact "submit to the Secretary of the Commonwealth one sample flag in each size to be manufactured, in order that he may determine whether the flags in question meet the design and quality requirements of the present specifications"), .review, 306220⟩,
  -- (3) Alterations in the designs, proportions, and colors of the arms, seal, and flag given in these specifications are not authorized.
  ⟨.statement, "", .yes, .no, "(3) Alterations in the designs, proportions, and colors of the arms, seal, and flag given in these specifications are not authorized.", [], (.fact "(3) Alterations in the designs, proportions, and colors of the arms, seal, and flag given in these specifications are not authorized."), .nonoperative, 306221⟩,
  -- (4) Notwithstanding 950 CMR51.01(3), the Secretaryofthe Commonwealth is authorized to issue revised specifications whenever changes in manufacturing techniques or flag usage make such changes necessary or advisable.
  ⟨.permission, "the Secretaryofthe Commonwealth", (.both (.fact "Notwithstanding 950 CMR51.01(3)") (.fact "whenever changes in manufacturing techniques or flag usage make such changes necessary or advisable")), .no, "issue revised specifications", [], (.fact "issue revised specifications"), .review, 306222⟩,
  -- (5) The apparent silence of these specifications as to any detail shall be regarded as meaning that only the best commercial practice is to prevail and that only materials and workmanship of the first quality are to be used.
  ⟨.duty, "The apparent silence of these specifications as to any detail", .yes, .no, "be regarded as meaning that only the best commercial practice is to prevail and that only materials and workmanship of the first quality are to be used", [], (.fact "be regarded as meaning that only the best commercial practice is to prevail and that only materials and workmanship of the first quality are to be used"), .review, 306223⟩,
  -- All interpretations of these specifications shall be made upon this basis.
  ⟨.duty, "All interpretations of these specifications", (.fact "upon this basis"), .no, "be made", [], (.fact "be made"), .review, 306224⟩
]
def art17377 : Article := ⟨17377,"950 CMR 34.01",art17377p0⟩

-- 950 CMR 34.02 https://www.mass.gov/regulations/950-CMR-3400-commonwealth-of-massachusetts-flags-arms-and-seal-specifications
def art17378p0 : Array Rule := #[
  -- (1) The drawing shown in Figure 1 in 950 CMR 34.06 shall be the only authentic representation of the arms of Massachusetts.
  ⟨.construction, "The drawing shown in Figure 1 in 950 CMR 34.06", .yes, .no, "be the only authentic representation of the arms of Massachusetts", [], (.fact "be the only authentic representation of the arms of Massachusetts"), .review, 306225⟩,
  -- As such it shall appear on the state and Governor's flags of Massachusetts, whether illustrated or manufactured, and regardless of the size of the flag.
  ⟨.duty, "As such it", .yes, .no, "appear on the state and Governor's flags of Massachusetts, whether illustrated or manufactured, and regardless of the size of the flag", [], (.fact "appear on the state and Governor's flags of Massachusetts, whether illustrated or manufactured, and regardless of the size of the flag"), .review, 306226⟩,
  -- (2) The drawing shown in Figure 2 in 950 CMR 34.06 shall be the only authentic representation of the seal of Massachusetts for use in printed illustrations.
  ⟨.construction, "The drawing shown in Figure 2 in 950 CMR 34.06", .yes, .no, "be the only authentic representation of the seal of Massachusetts for use in printed illustrations", [], (.fact "be the only authentic representation of the seal of Massachusetts for use in printed illustrations"), .review, 306227⟩,
  -- (3) The drawing shown in Figure 3 in 950 CMR 34.06 shall be the only authentic representation of the pine tree for use in the naval and maritime flag of Massachusetts, whether illustrated or manufactured, and regardless of the size of the flag.
  ⟨.construction, "The drawing shown in Figure 3 in 950 CMR 34.06", .yes, .no, "be the only authentic representation of the pine tree for use in the naval and maritime flag of Massachusetts, whether illustrated or manufactured, and regardless of the size of the flag", [], (.fact "be the only authentic representation of the pine tree for use in the naval and maritime flag of Massachusetts, whether illustrated or manufactured, and regardless of the size of the flag"), .review, 306228⟩,
  -- (4) The reproduction of the arms on the reverse of the state and Governor's flags shall be equal in quality in all respects to that appearing on the obverse of those flags.
  ⟨.duty, "The reproduction of the arms on the reverse of the state and Governor's flags", .yes, .no, "be equal in quality in all respects to that appearing on the obverse of those flags", [], (.fact "be equal in quality in all respects to that appearing on the obverse of those flags"), .review, 306229⟩,
  -- Such reproduction may only appear in the form represented in Figure 1 in950 CMR 34.06 or as an exact mirror-image of the same.
  ⟨.permission, "Such reproduction", .yes, .no, "only appear in the form represented in Figure 1 in950 CMR 34.06 or as an exact mirror-image of the same", [], (.fact "only appear in the form represented in Figure 1 in950 CMR 34.06 or as an exact mirror-image of the same"), .review, 306230⟩,
  -- (5) Illustrators and manufacturers of flags are authorized to reproduce Figures 1 and 3 in 950 CMR 34.06 in the proportions given in Figures 4 and 5 in 950 CMR 34.06 respectively, by photographic or other means.
  ⟨.permission, "Illustrators and manufacturers of flags", .yes, .no, "reproduce Figures 1 and 3 in 950 CMR 34.06 in the proportions given in Figures 4 and 5 in 950 CMR 34.06 respectively, by photographic or other means", [], (.fact "reproduce Figures 1 and 3 in 950 CMR 34.06 in the proportions given in Figures 4 and 5 in 950 CMR 34.06 respectively, by photographic or other means"), .review, 306231⟩
]
def art17378 : Article := ⟨17378,"950 CMR 34.02",art17378p0⟩

-- 950 CMR 34.03 https://www.mass.gov/regulations/950-CMR-3400-commonwealth-of-massachusetts-flags-arms-and-seal-specifications
def art17379p0 : Array Rule := #[
  -- (1) Except for the cases noted in 950 CMR 34.03(5), the Standard Proportions given in Figures 4 through 6 in 950 CMR 34.06 must be observed for all authentic Massachusetts flags, whether illustrated or manufactured in cloth, paper, or any other material, regardless of the size of the flags.
  ⟨.duty, "the Standard Proportions given in Figures 4 through 6 in 950 CMR 34.06", .yes, (.fact "Except for the cases noted in 950 CMR 34.03(5)"), "be observed for all authentic Massachusetts flags, whether illustrated or manufactured in cloth, paper, or any other material, regardless of the size of the flags", [], (.fact "be observed for all authentic Massachusetts flags, whether illustrated or manufactured in cloth, paper, or any other material, regardless of the size of the flags"), .review, 306232⟩,
  -- (2) The ratios given in Figures 4 through 6 in 950 CMR 34.06 are expressed in terms of A, which corresponds in each case to the width of the flag.
  ⟨.statement, "", .yes, .no, "(2) The ratios given in Figures 4 through 6 in 950 CMR 34.06 are expressed in terms of A, which corresponds in each case to the width of the flag.", [], (.fact "(2) The ratios given in Figures 4 through 6 in 950 CMR 34.06 are expressed in terms of A, which corresponds in each case to the width of the flag."), .nonoperative, 306233⟩,
  -- (3) All measurements in Figures 4 through 6 in 950 CMR 34.06 apply to both the obverse and the reverse of the flags in question.
  ⟨.scope, "All measurements in Figures 4 through 6 in 950 CMR 34.06", .yes, .no, "both the obverse and the reverse of the flags in question", [], (.fact "both the obverse and the reverse of the flags in question"), .review, 306234⟩,
  -- (NB: When the obverse of the Flag is seen, the hoist is on the left;
  ⟨.statement, "", .yes, .no, "(NB: When the obverse of the Flag is seen, the hoist is on the left;", [], (.fact "(NB: When the obverse of the Flag is seen, the hoist is on the left;"), .nonoperative, 306235⟩,
  -- when the reverse is seen, it is to the right and F and G should be measured accordingly.)
  ⟨.procedure, "it is to the right and F and G", (.fact "when the reverse is seen"), .no, "be measured accordingly.)", [], (.fact "be measured accordingly.)"), .review, 306236⟩,
  -- (4) All measurements apply to the finish size of the flags, exclusive of any heading or sleeve at the hoist and of any fringe.
  ⟨.scope, "All measurements", .yes, .no, "the finish size of the flags, exclusive of any heading or sleeve at the hoist and of any fringe", [], (.fact "the finish size of the flags, exclusive of any heading or sleeve at the hoist and of any fringe"), .review, 306237⟩,
  -- (5) The Alternate Proportions given in Figures 4 and 5 in 950 CMR 34.06 of these specifications should be used only when it is necessary to manufacture a state or naval and maritime flag in proportions of 2x3 or 4 a x 5 ½ for the sake of uniformity with the other flags with which it will be flown.
  ⟨.procedure, "The Alternate Proportions given in Figures 4 and 5 in 950 CMR 34.06 of these specifications", (.fact "when it is necessary to manufacture a state or naval and maritime flag in proportions of 2x3 or 4 a x 5 ½ for the sake of uniformity with the other flags with which it will be flown"), .no, "be used only", [], (.fact "be used only"), .review, 306238⟩,
  -- It is also permissible for the height of the arms in a flag ofsize 4' x6' to be 31"(rather than29" high) so that its manufacture may be based on screens and patterns used for flags of size 4'4"x5'6".
  ⟨.permission, "It is also permissible for the height of the arms in a flag ofsize 4' x6' to be 31\"(rather than29\" high) so", (.fact "that its manufacture"), .no, "be based on screens and patterns used for flags of size 4'4\"x5'6\"", [], (.fact "be based on screens and patterns used for flags of size 4'4\"x5'6\""), .review, 306239⟩,
  -- (6) Illustrators and manufacturers are authorized to reproduce the state and naval and maritime flags in any dimensions conforming to the proportions givenin Figures 4 and 5 in 950 CMR 34.06.
  ⟨.permission, "Illustrators and manufacturers", .yes, .no, "reproduce the state and naval and maritime flags in any dimensions conforming to the proportions givenin Figures 4 and 5 in 950 CMR 34.06", [], (.fact "reproduce the state and naval and maritime flags in any dimensions conforming to the proportions givenin Figures 4 and 5 in 950 CMR 34.06"), .review, 306240⟩,
  -- Exact measurements based on these proportions are also given in Figures 4 and 5 in 950 CMR 34.06 for common flag sizes.
  ⟨.statement, "", .yes, .no, "Exact measurements based on these proportions are also given in Figures 4 and 5 in 950 CMR 34.06 for common flag sizes.", [], (.fact "Exact measurements based on these proportions are also given in Figures 4 and 5 in 950 CMR 34.06 for common flag sizes."), .nonoperative, 306241⟩,
  -- (7) A maximum tolerance of plus or minus 2% is allowable on all dimensions given in these specifications.
  ⟨.statement, "", .yes, .no, "(7) A maximum tolerance of plus or minus 2% is allowable on all dimensions given in these specifications.", [], (.fact "(7) A maximum tolerance of plus or minus 2% is allowable on all dimensions given in these specifications."), .nonoperative, 306242⟩
]
def art17379 : Article := ⟨17379,"950 CMR 34.03",art17379p0⟩

-- 950 CMR 34.04 https://www.mass.gov/regulations/950-CMR-3400-commonwealth-of-massachusetts-flags-arms-and-seal-specifications
def art17380p0 : Array Rule := #[
  -- (1) The colors to be employed in all authentic printedormanufacturedreproductions of the flags, arms, and seal of Massachusetts shall be as follows:
  ⟨.duty, "The colors to be employed in all authentic printedormanufacturedreproductions of the flags, arms, and seal of Massachusetts", .yes, .no, "be as follows", [], (.fact "be as follows"), .review, 306243⟩,
  -- (a) The state flag has a white field displaying the coat of arms, which consists of a blue shield bearing a white star and a gold Indian with a gold bow and arrow.
  ⟨.statement, "", .yes, .no, "(a) The state flag has a white field displaying the coat of arms, which consists of a blue shield bearing a white star and a gold Indian with a gold bow and arrow.", [], (.fact "(a) The state flag has a white field displaying the coat of arms, which consists of a blue shield bearing a white star and a gold Indian with a gold bow and arrow."), .nonoperative, 306244⟩,
  -- The outlines on the Indian's clothing and arrow are blue.
  ⟨.statement, "", .yes, .no, "The outlines on the Indian's clothing and arrow are blue.", [], (.fact "The outlines on the Indian's clothing and arrow are blue."), .nonoperative, 306245⟩,
  -- Around the shield is a blue ribbon bearing the state motto in gold letters.
  ⟨.statement, "", .yes, .no, "Around the shield is a blue ribbon bearing the state motto in gold letters.", [], (.fact "Around the shield is a blue ribbon bearing the state motto in gold letters."), .nonoperative, 306246⟩,
  -- Above the shield is a gold clothed arm grasping a gold sword.
  ⟨.statement, "", .yes, .no, "Above the shield is a gold clothed arm grasping a gold sword.", [], (.fact "Above the shield is a gold clothed arm grasping a gold sword."), .nonoperative, 306247⟩,
  -- The arm is set on a heraldic torse of gold and blue alternating, that segment of the torse nearest the star in the shield being gold.
  ⟨.statement, "", .yes, .no, "The arm is set on a heraldic torse of gold and blue alternating, that segment of the torse nearest the star in the shield being gold.", [], (.fact "The arm is set on a heraldic torse of gold and blue alternating, that segment of the torse nearest the star in the shield being gold."), .nonoperative, 306248⟩,
  -- The arm and sword and the gold segment of the torse are outlined in blue, or, for flags made by embroidery or applique, in gold.
  ⟨.statement, "", .yes, .no, "The arm and sword and the gold segment of the torse are outlined in blue, or, for flags made by embroidery or applique, in gold.", [], (.fact "The arm and sword and the gold segment of the torse are outlined in blue, or, for flags made by embroidery or applique, in gold."), .nonoperative, 306249⟩,
  -- The shield and ribbon must not be outlined in gold.
  ⟨.ban, "The shield and ribbon", .yes, .no, "be outlined in gold", [], (.fact "be outlined in gold"), .review, 306250⟩,
  -- The outlines referred to in the present paragraph shall correspond to the stitching of a flag made by applique or the holding line in a printed or screened flag.
  ⟨.duty, "The outlines referred to in the present paragraph", .yes, .no, "correspond to the stitching of a flag made by applique or the holding line in a printed or screened flag", [], (.fact "correspond to the stitching of a flag made by applique or the holding line in a printed or screened flag"), .review, 306251⟩,
  -- (b) The Governor's flag has the same colors as the state flag.
  ⟨.statement, "", .yes, .no, "(b) The Governor's flag has the same colors as the state flag.", [], (.fact "(b) The Governor's flag has the same colors as the state flag."), .nonoperative, 306252⟩,
  -- (c) The naval and maritime flag has a white field with a green pine tree.
  ⟨.statement, "", .yes, .no, "(c) The naval and maritime flag has a white field with a green pine tree.", [], (.fact "(c) The naval and maritime flag has a white field with a green pine tree."), .nonoperative, 306253⟩,
  -- (d) The seal should be represented as line artwork only (exactly as it appears in Figure 2 in 950 CMR 34.06), normally in black or dark blue against a white background.
  ⟨.procedure, "The seal", .yes, .no, "be represented as line artwork only (exactly as it appears in Figure 2 in 950 CMR 34.06), normally in black or dark blue against a white background", [], (.fact "be represented as line artwork only (exactly as it appears in Figure 2 in 950 CMR 34.06), normally in black or dark blue against a white background"), .review, 306254⟩,
  -- (2) Except as noted under 950 CMR 34.04(3), the color shades to be employed in all authentic printed or manufactured reproductions of the arms and flags of Massachusetts shall correspond to the colors with the following names and cable numbers found in the "Standard Color Card of America" (Ninth Edition, second issue): white = 70001 (White) gold = 70068 (Spanish Yellow) blue = 70087 (Royal Blue) green = 70168 (Irish Green)
  ⟨.duty, "the color shades to be employed in all authentic printed or manufactured reproductions of the arms and flags of Massachusetts", .yes, (.fact "Except as noted under 950 CMR 34.04(3)"), "correspond to the colors with the following names and cable numbers found in the \"Standard Color Card of America\" (Ninth Edition, second issue): white = 70001 (White) gold = 70068 (Spanish Yellow) blue = 70087 (Royal Blue) green = 70168 (Irish Green)", [], (.fact "correspond to the colors with the following names and cable numbers found in the \"Standard Color Card of America\" (Ninth Edition, second issue): white = 70001 (White) gold = 70068 (Spanish Yellow) blue = 70087 (Royal Blue) green = 70168 (Irish Green)"), .review, 306255⟩,
  -- (3) In any painted or printed reproduction of the Massachusetts coat of arms, other than on the state flag, metallic gold and metallic silver may be substituted for golden yellow and white, respectively.
  ⟨.permission, "In any painted or printed reproduction of the Massachusetts coat of arms, metallic gold and metallic silver", .yes, (.fact "other than on the state flag"), "be substituted for golden yellow and white, respectively", [], (.fact "be substituted for golden yellow and white, respectively"), .review, 306256⟩
]
def art17380 : Article := ⟨17380,"950 CMR 34.04",art17380p0⟩

-- 950 CMR 34.05 https://www.mass.gov/regulations/950-CMR-3400-commonwealth-of-massachusetts-flags-arms-and-seal-specifications
def art17381p0 : Array Rule := #[
  -- (1) State flags made for military or civil parade use or office display, or for use on an automobile, may be edged withgold fringe and the poles to which they are attached may be decorated withgold cords and tassels and/or topped with a gold finial of the spearhead, ball, or flat truck pattern only.
  ⟨.permission, "State flags made for military or civil parade use or office display, or for use on an automobile", .yes, .no, "be edged withgold fringe and the poles to which they are attached may be decorated withgold cords and tassels and/or topped with a gold finial of the spearhead, ball, or flat truck pattern only", [], (.fact "be edged withgold fringe and the poles to which they are attached may be decorated withgold cords and tassels and/or topped with a gold finial of the spearhead, ball, or flat truck pattern only"), .review, 306257⟩,
  -- Flags 12"x18" or smaller, permanently fixed to a staff, may have the same accessories.
  ⟨.permission, "Flags 12\"x18\" or smaller, permanently fixed to a staff", .yes, .no, "have the same accessories", [], (.fact "have the same accessories"), .draft, 306258⟩,
  -- Flags made for daily outdoor display on permanent or removable poles, or for use on any vessel, and all naval and maritime flags should not be fringed and should not be accompanied by cords and tassels.
  ⟨.procedure, "Flags made for daily outdoor display on permanent or removable poles, or for use on any vessel, and all naval and maritime flags", .yes, .no, "be fringed and should not be accompanied by cords and tassels", [], (.fact "be fringed and should not be accompanied by cords and tassels"), .review, 306259⟩,
  -- The Governor's flag (except for use ona boat) must be edged with gold fringe and the pole to which it is attached (except for use on automobile or boat) must be decorated with gold cords and tassels and topped witha gold spearhead finial.
  ⟨.duty, "The Governor's flag (", .yes, (.either (.fact "except for use ona boat)") (.fact "except for use on automobile or boat) must be decorated with gold cords and tassels and topped witha gold spearhead finial")), "be edged with gold fringe and the pole to which it is attached (", [], (.fact "be edged with gold fringe and the pole to which it is attached ("), .review, 306260⟩,
  -- (2) Each flag made in the size 2'x3' or larger should bear a permanent label, sewn to or stamped on the top end of the headingor sewninside the sleeve where it may be easily seen.
  ⟨.permission, "Each flag made in the size 2'x3' or larger should bear a permanent label, sewn to or stamped on the top end of the headingor sewninside the sleeve", (.fact "where it"), .no, "be easily seen", [], (.fact "be easily seen"), .review, 306261⟩,
  -- The label must bear in letters no greater than ½" in height the words MASSACHUSETTS STATE FLAG or MASSACHUSETTS NAVAL FLAG, as appropriate, as well as the name of the manufacturer and the dimensions of the flag in smaller letters.
  ⟨.duty, "The label", .yes, .no, "bear in letters no greater than ½\" in height the words MASSACHUSETTS STATE FLAG or MASSACHUSETTS NAVAL FLAG, as appropriate, as well as the name of the manufacturer and the dimensions of the flag in smaller letters", [], (.fact "bear in letters no greater than ½\" in height the words MASSACHUSETTS STATE FLAG or MASSACHUSETTS NAVAL FLAG, as appropriate, as well as the name of the manufacturer and the dimensions of the flag in smaller letters"), .review, 306262⟩,
  -- (3) Each flag in the size 2'x3' or larger should be individually packaged in a cardboard box or plastic bag.
  ⟨.procedure, "Each flag in the size 2'x3' or larger", .yes, .no, "be individually packaged in a cardboard box or plastic bag", [], (.fact "be individually packaged in a cardboard box or plastic bag"), .review, 306263⟩
]
def art17381 : Article := ⟨17381,"950 CMR 34.05",art17381p0⟩

-- 950 CMR 34.06 https://www.mass.gov/regulations/950-CMR-3400-commonwealth-of-massachusetts-flags-arms-and-seal-specifications
def art17382p0 : Array Rule := #[
  -- Figure 1 Figure 2. Figure 3. Figure 4.
  ⟨.statement, "", .yes, .no, "Figure 1 Figure 2. Figure 3. Figure 4.", [], (.fact "Figure 1 Figure 2. Figure 3. Figure 4."), .nonoperative, 306264⟩,
  -- STATE FLAG STANDARD ALTERNATE PROPORTIONS PROPORTIONS LETTER PART OF FLAG RATIO LETTER TYPE I TYPE II A width of flag 1 A 1 1 B length of flag 5:3 B 3/2 33/26 C greatest height 3:5 C 3/5 3/5 of arms D from top of arms 1:6 D 1/6 1/6 to top edge of flag E from bottom of arms 7:30 E 7/30 7/30 to lower edge of flag F from hoist to vertical 7:9 F 7/10 31/52 bisector of arms G from fly to vertical 8:9 G 4/53 5/52 bisector of arms STANDARD DIMENSIONS LETTER 4"x6" 12"x18" 2'x3' 3'x5' 4a' x 5½' A 4" 12" 2' 3' 4'4" B 6" 18" 3' 5' 5'6" C 2d" 7¼" 14.5" 21.5" 31¼" D ¾" 2" 4" 6" 8¾" E f" 2¾" 5.5" 8.5" 12" F 2.75" 8½" 16.75" 28" 31" G 3.25" 9½" 19.25" 32" 35" FIGURE 5.
  ⟨.statement, "", .yes, .no, "STATE FLAG STANDARD ALTERNATE PROPORTIONS PROPORTIONS LETTER PART OF FLAG RATIO LETTER TYPE I TYPE II A width of flag 1 A 1 1 B length of flag 5:3 B 3/2 33/26 C greatest height 3:5 C 3/5 3/5 of arms D from top of arms 1:6 D 1/6 1/6 to top edge of flag E from bottom of arms 7:30 E 7/30 7/30 to lower edge of flag F from hoist to vertical 7:9 F 7/10 31/52 bisector of arms G from fly to vertical 8:9 G 4/53 5/52 bisector of arms STANDARD DIMENSIONS LETTER 4\"x6\" 12\"x18\" 2'x3' 3'x5' 4a' x 5½' A 4\" 12\" 2' 3' 4'4\" B 6\" 18\" 3' 5' 5'6\" C 2d\" 7¼\" 14.5\" 21.5\" 31¼\" D ¾\" 2\" 4\" 6\" 8¾\" E f\" 2¾\" 5.5\" 8.5\" 12\" F 2.75\" 8½\" 16.75\" 28\" 31\" G 3.25\" 9½\" 19.25\" 32\" 35\" FIGURE 5.", [], (.fact "STATE FLAG STANDARD ALTERNATE PROPORTIONS PROPORTIONS LETTER PART OF FLAG RATIO LETTER TYPE I TYPE II A width of flag 1 A 1 1 B length of flag 5:3 B 3/2 33/26 C greatest height 3:5 C 3/5 3/5 of arms D from top of arms 1:6 D 1/6 1/6 to top edge of flag E from bottom of arms 7:30 E 7/30 7/30 to lower edge of flag F from hoist to vertical 7:9 F 7/10 31/52 bisector of arms G from fly to vertical 8:9 G 4/53 5/52 bisector of arms STANDARD DIMENSIONS LETTER 4\"x6\" 12\"x18\" 2'x3' 3'x5' 4a' x 5½' A 4\" 12\" 2' 3' 4'4\" B 6\" 18\" 3' 5' 5'6\" C 2d\" 7¼\" 14.5\" 21.5\" 31¼\" D ¾\" 2\" 4\" 6\" 8¾\" E f\" 2¾\" 5.5\" 8.5\" 12\" F 2.75\" 8½\" 16.75\" 28\" 31\" G 3.25\" 9½\" 19.25\" 32\" 35\" FIGURE 5."), .nonoperative, 306265⟩,
  -- NAVAL AND MARITIME FLAG STANDARD ALTERNATE STANDARD PROPORTIONS PROPORTIONS DIMENSIONS LETTER PART OF FLAG RATIO RATIO 4"x6" 12"x18" 2'x3' 3'x5' A width of hoist 1 1 4" 12" 2' 3' B length of fly 5:3 3:2 6" 18" 3' 5' C greatest height 3:4 3:4 3" 9" 18" 27" of tree D from top of tree 1:8 1:8 ½" 1½" 3"4 ½" to top edge of flag E from bottom of 1:8 1:8 ½" 1½" 3" 4½" tree to lower edge of flag F from hoist to 7:9 7:10 2¾" 8½" 17" 28" vertical bisector of tree G from fly to 8:9 4:53 ¼" 9½" 19" 32" vertical bisector of tree FIGURE 6.
  ⟨.statement, "", .yes, .no, "NAVAL AND MARITIME FLAG STANDARD ALTERNATE STANDARD PROPORTIONS PROPORTIONS DIMENSIONS LETTER PART OF FLAG RATIO RATIO 4\"x6\" 12\"x18\" 2'x3' 3'x5' A width of hoist 1 1 4\" 12\" 2' 3' B length of fly 5:3 3:2 6\" 18\" 3' 5' C greatest height 3:4 3:4 3\" 9\" 18\" 27\" of tree D from top of tree 1:8 1:8 ½\" 1½\" 3\"4 ½\" to top edge of flag E from bottom of 1:8 1:8 ½\" 1½\" 3\" 4½\" tree to lower edge of flag F from hoist to 7:9 7:10 2¾\" 8½\" 17\" 28\" vertical bisector of tree G from fly to 8:9 4:53 ¼\" 9½\" 19\" 32\" vertical bisector of tree FIGURE 6.", [], (.fact "NAVAL AND MARITIME FLAG STANDARD ALTERNATE STANDARD PROPORTIONS PROPORTIONS DIMENSIONS LETTER PART OF FLAG RATIO RATIO 4\"x6\" 12\"x18\" 2'x3' 3'x5' A width of hoist 1 1 4\" 12\" 2' 3' B length of fly 5:3 3:2 6\" 18\" 3' 5' C greatest height 3:4 3:4 3\" 9\" 18\" 27\" of tree D from top of tree 1:8 1:8 ½\" 1½\" 3\"4 ½\" to top edge of flag E from bottom of 1:8 1:8 ½\" 1½\" 3\" 4½\" tree to lower edge of flag F from hoist to 7:9 7:10 2¾\" 8½\" 17\" 28\" vertical bisector of tree G from fly to 8:9 4:53 ¼\" 9½\" 19\" 32\" vertical bisector of tree FIGURE 6."), .nonoperative, 306266⟩,
  -- GOVERNOR'S FLAG STANDARD PROPORTIONS STANDARD DIMENSIONS LETTER PART OF FLAG RATIO LETTER AUTOMOBILE OFFICE AND FLAG PARADE FLAG A width of hoist 1 A 12" 43" B length of fly 3:2 B 18" 64.5" C greatest height 1:2 C 6" 21.5" of arms D from top of hoist 1:2 D 6" 21.5" to horizontal bi- sector of arms E from bottom of 1:2 E 6" 21.5" hoist to horizon­ tal bisector of arms F from hoist to 1:3 F 4" 14.25" vertical bisector of arms G from point of fly 7:6 G 14" 50.25" to vertical bi- sector of arms
  ⟨.statement, "", .yes, .no, "GOVERNOR'S FLAG STANDARD PROPORTIONS STANDARD DIMENSIONS LETTER PART OF FLAG RATIO LETTER AUTOMOBILE OFFICE AND FLAG PARADE FLAG A width of hoist 1 A 12\" 43\" B length of fly 3:2 B 18\" 64.5\" C greatest height 1:2 C 6\" 21.5\" of arms D from top of hoist 1:2 D 6\" 21.5\" to horizontal bi- sector of arms E from bottom of 1:2 E 6\" 21.5\" hoist to horizon­ tal bisector of arms F from hoist to 1:3 F 4\" 14.25\" vertical bisector of arms G from point of fly 7:6 G 14\" 50.25\" to vertical bi- sector of arms", [], (.fact "GOVERNOR'S FLAG STANDARD PROPORTIONS STANDARD DIMENSIONS LETTER PART OF FLAG RATIO LETTER AUTOMOBILE OFFICE AND FLAG PARADE FLAG A width of hoist 1 A 12\" 43\" B length of fly 3:2 B 18\" 64.5\" C greatest height 1:2 C 6\" 21.5\" of arms D from top of hoist 1:2 D 6\" 21.5\" to horizontal bi- sector of arms E from bottom of 1:2 E 6\" 21.5\" hoist to horizon­ tal bisector of arms F from hoist to 1:3 F 4\" 14.25\" vertical bisector of arms G from point of fly 7:6 G 14\" 50.25\" to vertical bi- sector of arms"), .nonoperative, 306267⟩
]
def art17382 : Article := ⟨17382,"950 CMR 34.06",art17382p0⟩

-- 950 CMR 34.07 https://www.mass.gov/regulations/950-CMR-3400-commonwealth-of-massachusetts-flags-arms-and-seal-specifications
def art17383p0 : Array Rule := #[
  -- 950 CMR 34.07 through 34.14 is hereby issued by the Secretary of the Commonwealth pursuant to the authority of M.G.L. c. 2, § 5 (1986 ed.).
  ⟨.statement, "", .yes, .no, "950 CMR 34.07 through 34.14 is hereby issued by the Secretary of the Commonwealth pursuant to the authority of M.G.L. c. 2, § 5 (1986 ed.).", [], (.fact "950 CMR 34.07 through 34.14 is hereby issued by the Secretary of the Commonwealth pursuant to the authority of M.G.L. c. 2, § 5 (1986 ed.)."), .nonoperative, 306268⟩
]
def art17383 : Article := ⟨17383,"950 CMR 34.07",art17383p0⟩

-- 950 CMR 34.08 https://www.mass.gov/regulations/950-CMR-3400-commonwealth-of-massachusetts-flags-arms-and-seal-specifications
def art17384p0 : Array Rule := #[
  -- These regulatory provisions shall be construed to ensure the proper use and display of the flags, coat of arms and seal of the Commonwealth.
  ⟨.construction, "These regulatory provisions", .yes, .no, "shall be construed to ensure the proper use and display of the flags, coat of arms and seal of the Commonwealth", [], (.fact "shall be construed to ensure the proper use and display of the flags, coat of arms and seal of the Commonwealth"), .review, 306269⟩
]
def art17384 : Article := ⟨17384,"950 CMR 34.08",art17384p0⟩

-- 950 CMR 34.09 https://www.mass.gov/regulations/950-CMR-3400-commonwealth-of-massachusetts-flags-arms-and-seal-specifications
def art17385p0 : Array Rule := #[
  -- Coat ofArms means the coat of arms of the Commonwealth as described in M.G.L. c. 2, § 1 (1986 ed.) and 950 CMR.
  ⟨.definition, "Coat ofArms", .yes, .no, "the coat of arms of the Commonwealth as described in M.G.L. c. 2, § 1 (1986 ed.) and 950 CMR", [], (.fact "the coat of arms of the Commonwealth as described in M.G.L. c. 2, § 1 (1986 ed.) and 950 CMR"), .review, 306270⟩,
  -- 34.01(1)(a). Flags means the flag of the Commonwealth as described in M.G.L. c. 2, § 3 (1986 ed.) and 950 CMR.
  ⟨.definition, "34.01(1)(a). Flags", .yes, .no, "the flag of the Commonwealth as described in M.G.L. c. 2, § 3 (1986 ed.) and 950 CMR", [], (.fact "the flag of the Commonwealth as described in M.G.L. c. 2, § 3 (1986 ed.) and 950 CMR"), .review, 306271⟩,
  -- 34.01(1)(c), the naval and maritime flag of the Commonwealth as described in M.G.L. c. 2, § 3 (1986 ed.) and 950 CMR 34.01(1)(c), and the flag of the governor of the Commonwealth as described in M.G.L. c. 2, § 4 (1986 ed.) and 950 CMR 34.01(1)(d).
  ⟨.statement, "", .yes, .no, "34.01(1)(c), the naval and maritime flag of the Commonwealth as described in M.G.L. c. 2, § 3 (1986 ed.) and 950 CMR 34.01(1)(c), and the flag of the governor of the Commonwealth as described in M.G.L. c. 2, § 4 (1986 ed.) and 950 CMR 34.01(1)(d).", [], (.fact "34.01(1)(c), the naval and maritime flag of the Commonwealth as described in M.G.L. c. 2, § 3 (1986 ed.) and 950 CMR 34.01(1)(c), and the flag of the governor of the Commonwealth as described in M.G.L. c. 2, § 4 (1986 ed.) and 950 CMR 34.01(1)(d)."), .nonoperative, 306272⟩,
  -- Governmental Entitymeans the Judiciary, the GeneralCourt, any authority established by the General Court to serve a public purpose and any department, office, commission, committee, council, board, division, bureau or other agency within the Executive Branch of the Commonwealth or any of its political subdivisions.
  ⟨.statement, "", .yes, .no, "Governmental Entitymeans the Judiciary, the GeneralCourt, any authority established by the General Court to serve a public purpose and any department, office, commission, committee, council, board, division, bureau or other agency within the Executive Branch of the Commonwealth or any of its political subdivisions.", [], (.fact "Governmental Entitymeans the Judiciary, the GeneralCourt, any authority established by the General Court to serve a public purpose and any department, office, commission, committee, council, board, division, bureau or other agency within the Executive Branch of the Commonwealth or any of its political subdivisions."), .nonoperative, 306273⟩,
  -- Seal means the seal of the Commonwealth as described in M.G.L. c. 2, § 2 (1986 ed.) and 950 CMR 34.01(1)(b).
  ⟨.definition, "Seal", .yes, .no, "the seal of the Commonwealth as described in M.G.L. c. 2, § 2 (1986 ed.) and 950 CMR 34.01(1)(b)", [], (.fact "the seal of the Commonwealth as described in M.G.L. c. 2, § 2 (1986 ed.) and 950 CMR 34.01(1)(b)"), .review, 306274⟩,
  -- Secretarymeans the Secretaryofthe Commonwealth, who is custodian of the flags, coat of arms and seal by the authority of M.G.L. c. 2, § 5 (1986 ed.), or his designated representative.
  ⟨.statement, "", .yes, .no, "Secretarymeans the Secretaryofthe Commonwealth, who is custodian of the flags, coat of arms and seal by the authority of M.G.L. c. 2, § 5 (1986 ed.), or his designated representative.", [], (.fact "Secretarymeans the Secretaryofthe Commonwealth, who is custodian of the flags, coat of arms and seal by the authority of M.G.L. c. 2, § 5 (1986 ed.), or his designated representative."), .nonoperative, 306275⟩
]
def art17385 : Article := ⟨17385,"950 CMR 34.09",art17385p0⟩

-- 950 CMR 34.10 https://www.mass.gov/regulations/950-CMR-3400-commonwealth-of-massachusetts-flags-arms-and-seal-specifications
def art17386p0 : Array Rule := #[
  -- (1) All communications regarding the appropriate display or uses of the flags, coat of arms or seal shall be addressed or delivered to: Secretary of the Commonwealth Division of Public Records One Ashburton Place, 17th Floor Boston, Massachusetts 02108
  ⟨.duty, "All communications regarding the appropriate display or uses of the flags, coat of arms or seal", .yes, .no, "be addressed or delivered to: Secretary of the Commonwealth Division of Public Records One Ashburton Place, 17th Floor Boston, Massachusetts 02108", [], (.fact "be addressed or delivered to: Secretary of the Commonwealth Division of Public Records One Ashburton Place, 17th Floor Boston, Massachusetts 02108"), .review, 306276⟩,
  -- (2) The office will be open from 8:45 a.m. to 5:00 p.m. each weekday except Saturdays, Sundays and legal holidays.
  ⟨.procedure, "The office", .yes, (.fact "except Saturdays, Sundays and legal holidays"), "be open from 8:45 a.m. to 5:00 p.m. each weekday", [], (.fact "be open from 8:45 a.m. to 5:00 p.m. each weekday"), .review, 306277⟩
]
def art17386 : Article := ⟨17386,"950 CMR 34.10",art17386p0⟩

-- 950 CMR 34.11 https://www.mass.gov/regulations/950-CMR-3400-commonwealth-of-massachusetts-flags-arms-and-seal-specifications
def art17387p0 : Array Rule := #[
  -- (1) The following displays of the flags, coat of arms and seal are appropriate:
  ⟨.statement, "", .yes, .no, "(1) The following displays of the flags, coat of arms and seal are appropriate:", [], (.fact "(1) The following displays of the flags, coat of arms and seal are appropriate:"), .nonoperative, 306278⟩,
  -- (a) Display of the flags by any person so long as the display is not for a prohibited use listed in 950 CMR 34.12(1)(a) through (c), and provided that the display allows the flags to fall freely.
  ⟨.statement, "", .yes, .no, "(a) Display of the flags by any person so long as the display is not for a prohibited use listed in 950 CMR 34.12(1)(a) through (c), and provided that the display allows the flags to fall freely.", [], (.fact "(a) Display of the flags by any person so long as the display is not for a prohibited use listed in 950 CMR 34.12(1)(a) through (c), and provided that the display allows the flags to fall freely."), .nonoperative, 306279⟩,
  -- Additionally, in a vertical display, the flags must be displayed in a position which is beneath the flag of the United States ofAmerica and above allother flags or pennants.
  ⟨.duty, "Additionally, in a vertical display, the flags", .yes, .no, "be displayed in a position which is beneath the flag of the United States ofAmerica and above allother flags or pennants", [], (.fact "be displayed in a position which is beneath the flag of the United States ofAmerica and above allother flags or pennants"), .review, 306280⟩,
  -- In a horizontal display, the flags must be displayed to the left (anobserver's right) ofthe flag of the United States of America.
  ⟨.duty, "In a horizontal display, the flags", .yes, .no, "be displayed to the left (anobserver's right) ofthe flag of the United States of America", [], (.fact "be displayed to the left (anobserver's right) ofthe flag of the United States of America"), .review, 306281⟩,
  -- (b) Display of the coat of arms on any official document, building, monument, equipment or structure of any governmental entity.
  ⟨.statement, "", .yes, .no, "(b) Display of the coat of arms on any official document, building, monument, equipment or structure of any governmental entity.", [], (.fact "(b) Display of the coat of arms on any official document, building, monument, equipment or structure of any governmental entity."), .nonoperative, 306282⟩,
  -- The coat of arms may also be displayed on the stationery, business card or badge of any regular employee of a governmental entity.
  ⟨.permission, "The coat of arms", .yes, .no, "also be displayed on the stationery, business card or badge of any regular employee of a governmental entity", [], (.fact "also be displayed on the stationery, business card or badge of any regular employee of a governmental entity"), .review, 306283⟩,
  -- (c) The Secretary, and any other official of a governmental entity who is specifically authorized bystatute, mayuse the sealto authenticate official documents.
  ⟨.statement, "", .yes, .no, "(c) The Secretary, and any other official of a governmental entity who is specifically authorized bystatute, mayuse the sealto authenticate official documents.", [], (.fact "(c) The Secretary, and any other official of a governmental entity who is specifically authorized bystatute, mayuse the sealto authenticate official documents."), .nonoperative, 306284⟩,
  -- The seal may also be displayed on any building, monument, equipment or structure of any governmental entity, and may be displayed during an event sponsored by a governmental entity.
  ⟨.permission, "The seal", .yes, .no, "also be displayed on any building, monument, equipment or structure of any governmental entity, and may be displayed during an event sponsored by a governmental entity", [], (.fact "also be displayed on any building, monument, equipment or structure of any governmental entity, and may be displayed during an event sponsored by a governmental entity"), .review, 306285⟩
]
def art17387 : Article := ⟨17387,"950 CMR 34.11",art17387p0⟩

-- 950 CMR 34.12 https://www.mass.gov/regulations/950-CMR-3400-commonwealth-of-massachusetts-flags-arms-and-seal-specifications
def art17388p0 : Array Rule := #[
  -- (1) The following uses of the flags, coat of arms and seal are prohibited:
  ⟨.ban, "The following uses of the flags, coat of arms and seal", .yes, .no, "(1) The following uses of the flags, coat of arms and seal are prohibited:", [], (.fact "(1) The following uses of the flags, coat of arms and seal are prohibited:"), .review, 306286⟩,
  -- (a) Commercial: which shall include any display on any product which is offered for sale or as an inducement for the purchase of goods or services.
  ⟨.inclusion, "Commercial", (.fact "which"), .no, "any display on any product which is offered for sale or as an inducement for the purchase of goods or services", [], (.fact "any display on any product which is offered for sale or as an inducement for the purchase of goods or services"), .review, 306287⟩,
  -- (b) Advertising: which shall include any display which is intended to induce the purchase of goods or services.
  ⟨.inclusion, "Advertising", (.fact "which"), .no, "any display which is intended to induce the purchase of goods or services", [], (.fact "any display which is intended to induce the purchase of goods or services"), .review, 306288⟩,
  -- (c) Misrepresenting the LawEnforcement Authority of a Governmental Entity: which shall include the display in a manner which incorrectly suggests that a person is acting on behalf of a law enforcement component of a governmental entity.
  ⟨.inclusion, "Misrepresenting the LawEnforcement Authority of a Governmental Entity", (.fact "which"), .no, "the display in a manner which incorrectly suggests that a person is acting on behalf of a law enforcement component of a governmental entity", [], (.fact "the display in a manner which incorrectly suggests that a person is acting on behalf of a law enforcement component of a governmental entity"), .review, 306289⟩
]
def art17388 : Article := ⟨17388,"950 CMR 34.12",art17388p0⟩

-- 950 CMR 34.13 https://www.mass.gov/regulations/950-CMR-3400-commonwealth-of-massachusetts-flags-arms-and-seal-specifications
def art17389p0 : Array Rule := #[
  -- The Secretary shall receive requests for advisory opinions regarding the appropriateness of an intended use or display of the flags, coat of arms or seal.
  ⟨.duty, "The Secretary", .yes, .no, "receive requests for advisory opinions regarding the appropriateness of an intended use or display of the flags, coat of arms or seal", [], (.fact "receive requests for advisory opinions regarding the appropriateness of an intended use or display of the flags, coat of arms or seal"), .review, 306290⟩,
  -- All requests shall be made in writing and may be submitted inpersonor bymail.
  ⟨.duty, "All requests", .yes, .no, "be made in writing and may be submitted inpersonor bymail", [], (.fact "be made in writing and may be submitted inpersonor bymail"), .review, 306291⟩,
  -- All requests shall provide a reasonable description of the intended use or display of the flags, coat of arms or seal in sufficient detail to allow the Secretary to consider the appropriateness of such intended use or display.
  ⟨.duty, "All requests", .yes, .no, "provide a reasonable description of the intended use or display of the flags, coat of arms or seal in sufficient detail to allow the Secretary to consider the appropriateness of such intended use or display", [], (.fact "provide a reasonable description of the intended use or display of the flags, coat of arms or seal in sufficient detail to allow the Secretary to consider the appropriateness of such intended use or display"), .review, 306292⟩,
  -- Advisory opinions shall be issued by the Secretary in a timely fashion.
  ⟨.duty, "Advisory opinions", .yes, .no, "be issued by the Secretary in a timely fashion", [], (.fact "be issued by the Secretary in a timely fashion"), .review, 306293⟩
]
def art17389 : Article := ⟨17389,"950 CMR 34.13",art17389p0⟩

-- 950 CMR 34.14 https://www.mass.gov/regulations/950-CMR-3400-commonwealth-of-massachusetts-flags-arms-and-seal-specifications
def art17390p0 : Array Rule := #[
  -- (1) The Secretaryshallreceive signed, written complaints which allege improper uses or displays of the flags, coat of arms or seal.
  ⟨.statement, "", .yes, .no, "(1) The Secretaryshallreceive signed, written complaints which allege improper uses or displays of the flags, coat of arms or seal.", [], (.fact "(1) The Secretaryshallreceive signed, written complaints which allege improper uses or displays of the flags, coat of arms or seal."), .nonoperative, 306294⟩,
  -- The Secretary shall, upon request, keep the identity of the complainant confidential.
  ⟨.duty, "The Secretary", (.fact "upon request"), .no, "keep the identity of the complainant confidential", [], (.fact "keep the identity of the complainant confidential"), .draft, 306295⟩,
  -- (2) The Secretary shall conduct an investigation to determine the validity of all complaints received.
  ⟨.duty, "The Secretary", .yes, .no, "conduct an investigation to determine the validity of all complaints received", [], (.fact "conduct an investigation to determine the validity of all complaints received"), .draft, 306296⟩,
  -- The Secretary may call a conference at any time during the investigation to allow the complainant or alleged offender to present evidence.
  ⟨.permission, "The Secretary", .yes, .no, "call a conference at any time during the investigation to allow the complainant or alleged offender to present evidence", [], (.fact "call a conference at any time during the investigation to allow the complainant or alleged offender to present evidence"), .review, 306297⟩,
  -- Upon completion of the investigation, the Secretary shall issue written findings to the complainant and alleged offender.
  ⟨.duty, "the Secretary", (.fact "Upon completion of the investigation"), .no, "issue written findings to the complainant and alleged offender", [], (.fact "issue written findings to the complainant and alleged offender"), .review, 306298⟩,
  -- (3) Where the Secretary finds the complaint to be valid, he shall order the offender to discontinue the prohibited use or display immediately and to provide a written statement indicating that the improper use or display has been discontinued.
  ⟨.duty, "he", (.fact "Where the Secretary finds the complaint to be valid"), .no, "order the offender to discontinue the prohibited use or display immediately and to provide a written statement indicating that the improper use or display has been discontinued", [], (.fact "order the offender to discontinue the prohibited use or display immediately and to provide a written statement indicating that the improper use or display has been discontinued"), .review, 306299⟩,
  -- The Secretary may request the Attorney General to take any appropriate measures to secure enforcement of the order.
  ⟨.permission, "The Secretary", .yes, .no, "request the Attorney General to take any appropriate measures to secure enforcement of the order", [], (.fact "request the Attorney General to take any appropriate measures to secure enforcement of the order"), .draft, 306300⟩,
  -- REGULATORY AUTHORITY 950 CMR 34.00: M.G.L. c. 2, §§ 1 through 6.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 950 CMR 34.00: M.G.L. c. 2, §§ 1 through 6.", [], (.fact "REGULATORY AUTHORITY 950 CMR 34.00: M.G.L. c. 2, §§ 1 through 6."), .nonoperative, 306301⟩
]
def art17390 : Article := ⟨17390,"950 CMR 34.14",art17390p0⟩

-- 950 CMR 38.01 https://www.mass.gov/regulations/950-CMR-3800-access-to-fragile-records
def art17391p0 : Array Rule := #[
  -- 950 CMR 38.00 is hereby issued by the Archivist of the Commonwealth under the authority of M.G.L. c. 9, § 2, and St. 1987, c. 457, as most recently amended.
  ⟨.statement, "", .yes, .no, "950 CMR 38.00 is hereby issued by the Archivist of the Commonwealth under the authority of M.G.L. c. 9, § 2, and St. 1987, c. 457, as most recently amended.", [], (.fact "950 CMR 38.00 is hereby issued by the Archivist of the Commonwealth under the authority of M.G.L. c. 9, § 2, and St. 1987, c. 457, as most recently amended."), .nonoperative, 306302⟩
]
def art17391 : Article := ⟨17391,"950 CMR 38.01",art17391p0⟩

-- 950 CMR 38.02 https://www.mass.gov/regulations/950-CMR-3800-access-to-fragile-records
def art17392p0 : Array Rule := #[
  -- 950 CMR 38.00 shall be construed to apply to all records in the custody of the Archives of the Commonwealth and all requests for access regardless of source.
  ⟨.construction, "950 CMR 38.00", .yes, .no, "shall be construed to apply to all records in the custody of the Archives of the Commonwealth and all requests for access regardless of source", [], (.fact "shall be construed to apply to all records in the custody of the Archives of the Commonwealth and all requests for access regardless of source"), .review, 306303⟩
]
def art17392 : Article := ⟨17392,"950 CMR 38.02",art17392p0⟩

-- 950 CMR 38.03 https://www.mass.gov/regulations/950-CMR-3800-access-to-fragile-records
def art17393p0 : Array Rule := #[
  -- As used in 950 CMR 38.00: Archives means the Archives of the Commonwealth.
  ⟨.definition, "As used in 950 CMR 38.00: Archives", .yes, .no, "the Archives of the Commonwealth", [], (.fact "the Archives of the Commonwealth"), .review, 306304⟩,
  -- Archivist means the Archivist of the Commonwealth.
  ⟨.definition, "Archivist", .yes, .no, "the Archivist of the Commonwealth", [], (.fact "the Archivist of the Commonwealth"), .draft, 306305⟩,
  -- Fragile means the condition where ordinary use would result in a loss of discrete information or artifactual integrity.
  ⟨.definition, "Fragile", (.fact "where ordinary use would result in a loss of discrete information or artifactual integrity"), .no, "the condition", [], (.fact "the condition"), .review, 306306⟩,
  -- Ordinary use means the application of a record in the manner for which it was created.
  ⟨.definition, "Ordinary use", .yes, .no, "the application of a record in the manner for which it was created", [], (.fact "the application of a record in the manner for which it was created"), .draft, 306307⟩,
  -- Preservation means the processes and activities used to enhance the longevity and utility of records.
  ⟨.definition, "Preservation", .yes, .no, "the processes and activities used to enhance the longevity and utility of records", [], (.fact "the processes and activities used to enhance the longevity and utility of records"), .review, 306308⟩,
  -- Records means all documentary materials, data, or objects, regardless of source, vintage, physical form or characteristics.
  ⟨.definition, "Records", .yes, .no, "all documentary materials, data, or objects, regardless of source, vintage, physical form or characteristics", [], (.fact "all documentary materials, data, or objects, regardless of source, vintage, physical form or characteristics"), .review, 306309⟩,
  -- Reformat means the process of duplicating a record in another medium to maximize the accessibility of the information and the preservation of the original record in which it is contained.
  ⟨.definition, "Reformat", .yes, .no, "the process of duplicating a record in another medium to maximize the accessibility of the information and the preservation of the original record in which it is contained", [], (.fact "the process of duplicating a record in another medium to maximize the accessibility of the information and the preservation of the original record in which it is contained"), .review, 306310⟩,
  -- Reformatted copy means the duplicate that results from the reformatting of an original record.
  ⟨.definition, "Reformatted copy", .yes, .no, "the duplicate that results from the reformatting of an original record", [], (.fact "the duplicate that results from the reformatting of an original record"), .draft, 306311⟩,
  -- Restoration means the process by which records are returned to a condition where they can undergo ordinary use without loss of discrete information or artifactual integrity.
  ⟨.definition, "Restoration", (.fact "where they can undergo ordinary use without loss of discrete information or artifactual integrity"), .no, "the process by which records are returned to a condition", [], (.fact "the process by which records are returned to a condition"), .review, 306312⟩
]
def art17393 : Article := ⟨17393,"950 CMR 38.03",art17393p0⟩

-- 950 CMR 38.04 https://www.mass.gov/regulations/950-CMR-3800-access-to-fragile-records
def art17394p0 : Array Rule := #[
  -- Custodial Obligations. The Archivist shall balance the dual statutory requirements of preservation and access in managing records in the custody of the Archives.
  ⟨.duty, "Custodial Obligations. The Archivist", .yes, .no, "balance the dual statutory requirements of preservation and access in managing records in the custody of the Archives", [], (.fact "balance the dual statutory requirements of preservation and access in managing records in the custody of the Archives"), .review, 306313⟩,
  -- The Archivist shall meet the obligation to:
  ⟨.duty, "The Archivist", .yes, .no, "meet the obligation to", [], (.fact "meet the obligation to"), .review, 306314⟩,
  -- (a) Preserve Records. The Archivist shall preserve the records in the custody of the Archives.
  ⟨.duty, "Preserve Records. The Archivist", .yes, .no, "preserve the records in the custody of the Archives", [], (.fact "preserve the records in the custody of the Archives"), .review, 306315⟩,
  -- Such preservation activities shall include, but not be limited to, the provision of secure storage to preserve records from fire, theft, and other hazards, the prevention of mutilation of records, the establishment of a plan for disaster preparedness and recovery, and an ongoing program to enhance the longevity and utility of records.
  ⟨.inclusion, "Such preservation activities", .yes, .no, "but not be limited to, the provision of secure storage to preserve records from fire, theft, and other hazards, the prevention of mutilation of records, the establishment of a plan for disaster preparedness and recovery, and an ongoing program to enhance the longevity and utility of records", [], (.fact "but not be limited to, the provision of secure storage to preserve records from fire, theft, and other hazards, the prevention of mutilation of records, the establishment of a plan for disaster preparedness and recovery, and an ongoing program to enhance the longevity and utility of records"), .review, 306316⟩,
  -- (b) Provide Access to Records. The Archivist shall permit the inspection and copying of records in the custody of the Archives, subject to the limitations expressed in 950 CMR 32.00, 950 CMR 38.05, and 950 CMR 38.06.
  ⟨.duty, "Provide Access to Records. The Archivist", (.fact "subject to the limitations expressed in 950 CMR 32.00, 950 CMR 38.05, and 950 CMR 38.06"), .no, "permit the inspection and copying of records in the custody of the Archives", [], (.fact "permit the inspection and copying of records in the custody of the Archives"), .review, 306317⟩
]
def art17394 : Article := ⟨17394,"950 CMR 38.04",art17394p0⟩

-- 950 CMR 38.05 https://www.mass.gov/regulations/950-CMR-3800-access-to-fragile-records
def art17395p0 : Array Rule := #[
  -- (1) Use of Records. To preserve original records, the Archivist shall require access to reformatted copies wherever they exist in preference to original records.
  ⟨.duty, "Use of Records. To preserve original records, the Archivist", .yes, .no, "require access to reformatted copies wherever they exist in preference to original records", [], (.fact "require access to reformatted copies wherever they exist in preference to original records"), .review, 306318⟩,
  -- (2) Exceptions. Original records may be used even where reformatted copies are available under the following circumstances:
  ⟨.permission, "Exceptions. Original records", (.fact "where reformatted copies are available under the following circumstances"), .no, "be used even", [], (.fact "be used even"), .review, 306319⟩,
  -- (a) the type of research undertaken by the requester encompasses the study of the record format and the reformatted copy does not adequately reproduce the original format for the purposes of the research;
  ⟨.statement, "", .yes, .no, "(a) the type of research undertaken by the requester encompasses the study of the record format and the reformatted copy does not adequately reproduce the original format for the purposes of the research;", [], (.fact "(a) the type of research undertaken by the requester encompasses the study of the record format and the reformatted copy does not adequately reproduce the original format for the purposes of the research;"), .nonoperative, 306320⟩,
  -- (b) the intrinsic value of the record cannot be duplicated in a reformatted copy.
  ⟨.ban, "the intrinsic value of the record", .yes, .no, "be duplicated in a reformatted copy", [], (.fact "be duplicated in a reformatted copy"), .review, 306321⟩
]
def art17395 : Article := ⟨17395,"950 CMR 38.05",art17395p0⟩

-- 950 CMR 38.06 https://www.mass.gov/regulations/950-CMR-3800-access-to-fragile-records
def art17396p0 : Array Rule := #[
  -- (1) Denial of Access. The Archivist shall deny access to fragile records.
  ⟨.duty, "Denial of Access. The Archivist", .yes, .no, "deny access to fragile records", [], (.fact "deny access to fragile records"), .review, 306322⟩,
  -- In denying access, the Archivist shall inform the requester of the reasons for denial and shall make an effort to assist the requester to locate alternate sources of records or information.
  ⟨.duty, "In denying access, the Archivist", .yes, .no, "inform the requester of the reasons for denial and shall make an effort to assist the requester to locate alternate sources of records or information", [], (.both (.fact "inform the requester of the reasons for denial") (.fact "make an effort to assist the requester to locate alternate sources of records or information")), .review, 306323⟩,
  -- (2) Remedy. If access to a fragile record is denied, the Archivist shall establish a plan to:
  ⟨.duty, "Remedy. the Archivist", (.fact "If access to a fragile record is denied"), .no, "establish a plan to", [], (.fact "establish a plan to"), .review, 306324⟩,
  -- (a) determine the restoration needs of the record, which may include reformatting;
  ⟨.permission, "determine the restoration needs of the record", (.fact "which"), .no, "include reformatting", [], (.fact "include reformatting"), .review, 306325⟩,
  -- (b) identify the process by which those needs shall be met;
  ⟨.duty, "identify the process by", (.fact "which those needs"), .no, "be met", [], (.fact "be met"), .review, 306326⟩,
  -- (c) set a time line for the accomplishment of the restoration activities and the opening of access to the original record or to the reformatted copy.
  ⟨.statement, "", .yes, .no, "(c) set a time line for the accomplishment of the restoration activities and the opening of access to the original record or to the reformatted copy.", [], (.fact "(c) set a time line for the accomplishment of the restoration activities and the opening of access to the original record or to the reformatted copy."), .nonoperative, 306327⟩,
  -- (3) Inform requester. The Archivist shall inform the requester of the details of the plan.
  ⟨.duty, "Inform requester. The Archivist", .yes, .no, "inform the requester of the details of the plan", [], (.fact "inform the requester of the details of the plan"), .review, 306328⟩,
  -- REGULATORY AUTHORITY 950 CMR 38.00: M.G.L. c. 9, § 2;
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 950 CMR 38.00: M.G.L. c. 9, § 2;", [], (.fact "REGULATORY AUTHORITY 950 CMR 38.00: M.G.L. c. 9, § 2;"), .nonoperative, 306329⟩,
  -- St. 1987, c. 457.
  ⟨.statement, "", .yes, .no, "St. 1987, c. 457.", [], (.fact "St. 1987, c. 457."), .nonoperative, 306330⟩
]
def art17396 : Article := ⟨17396,"950 CMR 38.06",art17396p0⟩

-- 950 CMR 39.01 https://www.mass.gov/regulations/950-CMR-3900-regulations-on-using-microfilm
def art17397p0 : Array Rule := #[
  -- 950 CMR 39.00 shall apply to all records defined as public records by M.G.L. c. 4, § 7, clause 26, M.G.L. c. 66.
  ⟨.construction, "950 CMR 39.00", .yes, .no, "apply to all records defined as public records by M.G.L. c. 4, § 7, clause 26, M.G.L. c. 66", [], (.fact "apply to all records defined as public records by M.G.L. c. 4, § 7, clause 26, M.G.L. c. 66"), .review, 306331⟩,
  -- The purpose of 950 CMR 39.00 is to ensure that microfilmed copies of public records have a life expectancy equal to or greater than the retention period assigned to the original record.
  ⟨.purpose, "The", .yes, .no, "950 CMR 39.00 is to ensure that microfilmed copies of public records have a life expectancy equal to or greater than the retention period assigned to the original record", [], (.fact "950 CMR 39.00 is to ensure that microfilmed copies of public records have a life expectancy equal to or greater than the retention period assigned to the original record"), .review, 306332⟩,
  -- The minimum standards set out in 950 CMR 39.00 shall be adhered to in all microfilm applications for records the retention of which has been designated as more than 15 years by the Records Conservation Board for the records of the Commonwealth and by the Supervisor of Public Records for the records of counties, cities and towns, and to all records for which retention periods have not been assigned.
  ⟨.duty, "The minimum standards set out in 950 CMR 39.00", .yes, .no, "be adhered to in all microfilm applications for records the retention of which has been designated as more than 15 years by the Records Conservation Board for the records of the Commonwealth and by the Supervisor of Public Records for the records of counties, cities and towns, and to all records for which retention periods have not been assigned", [⟨"more than 15 years",.gt,15,1,"year"⟩], (.fact "be adhered to in all microfilm applications for records the retention of which has been designated as more than 15 years by the Records Conservation Board for the records of the Commonwealth and by the Supervisor of Public Records for the records of counties, cities and towns, and to all records for which retention periods have not been assigned"), .review, 306333⟩,
  -- No records shallbe destroyed after microfilmingwithout the written permission of the Records Conservation Board or the Supervisor of Public Records, as appropriate.
  ⟨.statement, "", .yes, .no, "No records shallbe destroyed after microfilmingwithout the written permission of the Records Conservation Board or the Supervisor of Public Records, as appropriate.", [], (.fact "No records shallbe destroyed after microfilmingwithout the written permission of the Records Conservation Board or the Supervisor of Public Records, as appropriate."), .nonoperative, 306334⟩,
  -- 950 CMR 39.00 shall apply to all in-house preparations of such records, as well as to work contracted with microfilm service bureaus.
  ⟨.construction, "950 CMR 39.00", .yes, .no, "apply to all in-house preparations of such records, as well as to work contracted with microfilm service bureaus", [], (.fact "apply to all in-house preparations of such records, as well as to work contracted with microfilm service bureaus"), .review, 306335⟩,
  -- It is the responsibility of the contracting agency to inform the microfilm service bureau of the requirements of 950 CMR 39.00.
  ⟨.statement, "", .yes, .no, "It is the responsibility of the contracting agency to inform the microfilm service bureau of the requirements of 950 CMR 39.00.", [], (.fact "It is the responsibility of the contracting agency to inform the microfilm service bureau of the requirements of 950 CMR 39.00."), .nonoperative, 306336⟩,
  -- It is recommended that records with a retention period of less than 15 years be microfilmed on base stock and processed in such a manner as required herein for long-term records.
  ⟨.statement, "", .yes, .no, "It is recommended that records with a retention period of less than 15 years be microfilmed on base stock and processed in such a manner as required herein for long-term records.", [⟨"less than 15 years",.lt,15,1,"year"⟩], (.fact "It is recommended that records with a retention period of less than 15 years be microfilmed on base stock and processed in such a manner as required herein for long-term records."), .nonoperative, 306337⟩,
  -- However, for economic reasons and for certain systems applications, other film types may be better suited for microforms containing short-term records;
  ⟨.permission, "However, for economic reasons and for certain systems applications, other film types", .yes, .no, "be better suited for microforms containing short-term records", [], (.fact "be better suited for microforms containing short-term records"), .review, 306338⟩,
  -- care should be taken that these film types are used and processed so as to provide a life expectancy equal to or greater than the retention period of the record.
  ⟨.procedure, "care", .yes, .no, "be taken that these film types are used and processed so as to provide a life expectancy equal to or greater than the retention period of the record", [], (.fact "be taken that these film types are used and processed so as to provide a life expectancy equal to or greater than the retention period of the record"), .review, 306339⟩,
  -- All filming and processing shall be in accordance with manufacturers' specifications and all applicable ANSI and ISO standards.
  ⟨.duty, "All filming and processing", .yes, .no, "be in accordance with manufacturers' specifications and all applicable ANSI and ISO standards", [], (.fact "be in accordance with manufacturers' specifications and all applicable ANSI and ISO standards"), .review, 306340⟩,
  -- Microfilm of short-term records shall be stored under the conditions prescribed in the appendix to ANSI IT9.2.
  ⟨.duty, "Microfilm of short-term records", .yes, .no, "be stored under the conditions prescribed in the appendix to ANSI IT9.2", [], (.fact "be stored under the conditions prescribed in the appendix to ANSI IT9.2"), .review, 306341⟩
]
def art17397 : Article := ⟨17397,"950 CMR 39.01",art17397p0⟩

-- 950 CMR 39.02 https://www.mass.gov/regulations/950-CMR-3900-regulations-on-using-microfilm
def art17398p0 : Array Rule := #[
  -- The following standards of the American National Standards Institute (ANSI)and the International Organization for Standardization (ISO) contain provisions that, by reference in this text, constitute provisions of 950 CMR 39.00.
  ⟨.statement, "", .yes, .no, "The following standards of the American National Standards Institute (ANSI)and the International Organization for Standardization (ISO) contain provisions that, by reference in this text, constitute provisions of 950 CMR 39.00.", [], (.fact "The following standards of the American National Standards Institute (ANSI)and the International Organization for Standardization (ISO) contain provisions that, by reference in this text, constitute provisions of 950 CMR 39.00."), .nonoperative, 306342⟩,
  -- These standards are subject to revision.
  ⟨.scope, "These standards", .yes, .no, "revision", [], (.fact "revision"), .review, 306343⟩,
  -- Where a standard has been revised, the most current revision shall apply.
  ⟨.construction, "the most current revision", (.fact "Where a standard has been revised"), .no, "apply", [], (.fact "apply"), .review, 306344⟩,
  -- ANSI PH 1.25 Photography (Film) - Safety Photographic Film ANSI/NAPM IT 9.1 Imaging Media (Film) - Silver Gelatin Type - Specifications for Stability ANSI PH 1.43 Photography (Film) - Processed Safety Film - Storage ANSI PH 1.51 Photographic Film - Micrographic Sheet and Roll Films - Dimensions ANSI PH 2.51 American National Standard for Photography (Film) - Source Document Microfilms ­ Determination of ASA Speed and Average Gradient ANSI IT 9.2 Photography (Processing) - Processed Films, Plates and Papers - Filing Enclosures and Containers for Storage ANSI PH 4.8 Photography (Chemicals) - Residual Thiosulfate and Other Chemicals in Films, Plates and Papers - Determination and Measurement ANSI/ISO 3334 Micro copying - ISO Test Chart No.2 - Description and Use in Photographic Documentary Reproduction ANSI/AIIM MS 1 Recommended Practice for Alphanumeric Computer-Output Microforms ­ Operational Practices and Quality Control ANSI/AIIM MS 5 Micrographics - Microfiche ANSI/AIIM MS 14 Specifications for 16 and 35mm Microfilms in Roll Form ANSI/AIIM MS 17 Test Chart for Rotary Microfilm Cameras ANSI/AIIM MS 18 Splices for Imaged Film - Dimensions and Operational Constraints ANSI/AIIM MS 19 Recommended Practice for Identification of Microforms ANSI/AIIM MS 23 Practice for Operation Procedures/Inspection and Quality Control of First- Generation, Silver-Gelatin Microfilm of Documents ANSI/AIIM MS 35 Recommended Practice for the Requirements and Characteristics of Original Documents to be Microfilmed ANSI/AIIM MS 37 Recommended Practice for Microphotography of Cartographic Materials ANSI/AIIM MS 43 Recommended Practice for Operational Procedures/Inspection and Quality Control of Duplicate Microforms of Documents and from COM ANSI/AIIM MS 45 Recommended Practice for Inspection of Stored Silver Gelatin Micro- forms for Evidence of Deterioration ANSI Z 39.32 Information on Microfiche Headings ANSI/NFPA 232 Protection of Records
  ⟨.statement, "", .yes, .no, "ANSI PH 1.25 Photography (Film) - Safety Photographic Film ANSI/NAPM IT 9.1 Imaging Media (Film) - Silver Gelatin Type - Specifications for Stability ANSI PH 1.43 Photography (Film) - Processed Safety Film - Storage ANSI PH 1.51 Photographic Film - Micrographic Sheet and Roll Films - Dimensions ANSI PH 2.51 American National Standard for Photography (Film) - Source Document Microfilms ­ Determination of ASA Speed and Average Gradient ANSI IT 9.2 Photography (Processing) - Processed Films, Plates and Papers - Filing Enclosures and Containers for Storage ANSI PH 4.8 Photography (Chemicals) - Residual Thiosulfate and Other Chemicals in Films, Plates and Papers - Determination and Measurement ANSI/ISO 3334 Micro copying - ISO Test Chart No.2 - Description and Use in Photographic Documentary Reproduction ANSI/AIIM MS 1 Recommended Practice for Alphanumeric Computer-Output Microforms ­ Operational Practices and Quality Control ANSI/AIIM MS 5 Micrographics - Microfiche ANSI/AIIM MS 14 Specifications for 16 and 35mm Microfilms in Roll Form ANSI/AIIM MS 17 Test Chart for Rotary Microfilm Cameras ANSI/AIIM MS 18 Splices for Imaged Film - Dimensions and Operational Constraints ANSI/AIIM MS 19 Recommended Practice for Identification of Microforms ANSI/AIIM MS 23 Practice for Operation Procedures/Inspection and Quality Control of First- Generation, Silver-Gelatin Microfilm of Documents ANSI/AIIM MS 35 Recommended Practice for the Requirements and Characteristics of Original Documents to be Microfilmed ANSI/AIIM MS 37 Recommended Practice for Microphotography of Cartographic Materials ANSI/AIIM MS 43 Recommended Practice for Operational Procedures/Inspection and Quality Control of Duplicate Microforms of Documents and from COM ANSI/AIIM MS 45 Recommended Practice for Inspection of Stored Silver Gelatin Micro- forms for Evidence of Deterioration ANSI Z 39.32 Information on Microfiche Headings ANSI/NFPA 232 Protection of Records", [], (.fact "ANSI PH 1.25 Photography (Film) - Safety Photographic Film ANSI/NAPM IT 9.1 Imaging Media (Film) - Silver Gelatin Type - Specifications for Stability ANSI PH 1.43 Photography (Film) - Processed Safety Film - Storage ANSI PH 1.51 Photographic Film - Micrographic Sheet and Roll Films - Dimensions ANSI PH 2.51 American National Standard for Photography (Film) - Source Document Microfilms ­ Determination of ASA Speed and Average Gradient ANSI IT 9.2 Photography (Processing) - Processed Films, Plates and Papers - Filing Enclosures and Containers for Storage ANSI PH 4.8 Photography (Chemicals) - Residual Thiosulfate and Other Chemicals in Films, Plates and Papers - Determination and Measurement ANSI/ISO 3334 Micro copying - ISO Test Chart No.2 - Description and Use in Photographic Documentary Reproduction ANSI/AIIM MS 1 Recommended Practice for Alphanumeric Computer-Output Microforms ­ Operational Practices and Quality Control ANSI/AIIM MS 5 Micrographics - Microfiche ANSI/AIIM MS 14 Specifications for 16 and 35mm Microfilms in Roll Form ANSI/AIIM MS 17 Test Chart for Rotary Microfilm Cameras ANSI/AIIM MS 18 Splices for Imaged Film - Dimensions and Operational Constraints ANSI/AIIM MS 19 Recommended Practice for Identification of Microforms ANSI/AIIM MS 23 Practice for Operation Procedures/Inspection and Quality Control of First- Generation, Silver-Gelatin Microfilm of Documents ANSI/AIIM MS 35 Recommended Practice for the Requirements and Characteristics of Original Documents to be Microfilmed ANSI/AIIM MS 37 Recommended Practice for Microphotography of Cartographic Materials ANSI/AIIM MS 43 Recommended Practice for Operational Procedures/Inspection and Quality Control of Duplicate Microforms of Documents and from COM ANSI/AIIM MS 45 Recommended Practice for Inspection of Stored Silver Gelatin Micro- forms for Evidence of Deterioration ANSI Z 39.32 Information on Microfiche Headings ANSI/NFPA 232 Protection of Records"), .nonoperative, 306345⟩
]
def art17398 : Article := ⟨17398,"950 CMR 39.02",art17398p0⟩

-- 950 CMR 39.03 https://www.mass.gov/regulations/950-CMR-3900-regulations-on-using-microfilm
def art17399p0 : Array Rule := #[
  -- Definitions appropriate to 950 CMR 39.00 can be found in the Association of Information and Image Management publication, Glossary of Micrographics, TR-2-1992, or the latest revision thereof.
  ⟨.statement, "", .yes, .no, "Definitions appropriate to 950 CMR 39.00 can be found in the Association of Information and Image Management publication, Glossary of Micrographics, TR-2-1992, or the latest revision thereof.", [], (.fact "Definitions appropriate to 950 CMR 39.00 can be found in the Association of Information and Image Management publication, Glossary of Micrographics, TR-2-1992, or the latest revision thereof."), .nonoperative, 306346⟩
]
def art17399 : Article := ⟨17399,"950 CMR 39.03",art17399p0⟩

-- 950 CMR 39.04 https://www.mass.gov/regulations/950-CMR-3900-regulations-on-using-microfilm
def art17400p0 : Array Rule := #[
  -- (1) Original film. All microfilm records regulated by 950 CMR 39.00 shallbegeneratedon polyester- base silver gelatin-type film.
  ⟨.statement, "", .yes, .no, "(1) Original film. All microfilm records regulated by 950 CMR 39.00 shallbegeneratedon polyester- base silver gelatin-type film.", [], (.fact "(1) Original film. All microfilm records regulated by 950 CMR 39.00 shallbegeneratedon polyester- base silver gelatin-type film."), .nonoperative, 306347⟩,
  -- All such film shall conform to the standards set forth in the American National Standards Institute publication, Specifications for Safety Photographic Film, ANSI PH 1.25.
  ⟨.duty, "All such film", .yes, .no, "conform to the standards set forth in the American National Standards Institute publication, Specifications for Safety Photographic Film, ANSI PH 1.25", [], (.fact "conform to the standards set forth in the American National Standards Institute publication, Specifications for Safety Photographic Film, ANSI PH 1.25"), .draft, 306348⟩,
  -- Such film shall comply with the minimum standards of quality for film rated LE-500 described in Imaging Media (Film) -Silver-GelatinType - Specifications for Stability, ANSI/NAPM IT 9.1.
  ⟨.duty, "Such film", .yes, .no, "comply with the minimum standards of quality for film rated LE-500 described in Imaging Media (Film) -Silver-GelatinType - Specifications for Stability, ANSI/NAPM IT 9.1", [], (.fact "comply with the minimum standards of quality for film rated LE-500 described in Imaging Media (Film) -Silver-GelatinType - Specifications for Stability, ANSI/NAPM IT 9.1"), .review, 306349⟩,
  -- (2) Duplicates. The original, or first generation silver film shall be maintained for security purposes and not for reference.
  ⟨.duty, "Duplicates. The original, or first generation silver film", .yes, .no, "be maintained for security purposes and not for reference", [], (.fact "be maintained for security purposes and not for reference"), .review, 306350⟩,
  -- At least one duplicate copy of all records filmed shall be prepared for reference purposes.
  ⟨.duty, "At least one duplicate copy of all records filmed", .yes, .no, "be prepared for reference purposes", [], (.fact "be prepared for reference purposes"), .review, 306351⟩,
  -- For records having a permanent retention period or for records for which a retention period has not been assigned, a duplication master shall be produced from the master negative.
  ⟨.duty, "For records having a permanent retention period or for records for", (.fact "which a retention period has not been assigned, a duplication master"), .no, "be produced from the master negative", [], (.fact "be produced from the master negative"), .review, 306352⟩,
  -- Duplicate copies for reference or additional duplicate copies for security may be of the diazo, silver halide or vesicular composition.
  ⟨.permission, "Duplicate copies for reference or additional duplicate copies for security", .yes, .no, "be of the diazo, silver halide or vesicular composition", [], (.fact "be of the diazo, silver halide or vesicular composition"), .review, 306353⟩,
  -- Duplicates shall be commensurate in quality with the original and shall comply with the minimum standards set forth in Recommended Practice for Operational Procedures/Inspection and Quality Control of Duplicate Microforms of Documents and from COM, ANSI/AIIM MS 43.
  ⟨.duty, "Duplicates", .yes, .no, "be commensurate in quality with the original and shall comply with the minimum standards set forth in Recommended Practice for Operational Procedures/Inspection and Quality Control of Duplicate Microforms of Documents and from COM, ANSI/AIIM MS 43", [], (.both (.fact "be commensurate in quality with the original") (.fact "comply with the minimum standards set forth in Recommended Practice for Operational Procedures/Inspection and Quality Control of Duplicate Microforms of Documents and from COM, ANSI/AIIM MS 43")), .review, 306354⟩
]
def art17400 : Article := ⟨17400,"950 CMR 39.04",art17400p0⟩

-- 950 CMR 39.05 https://www.mass.gov/regulations/950-CMR-3900-regulations-on-using-microfilm
def art17401p0 : Array Rule := #[
  -- (1) Original Records. Original source documents should be of sufficient legibility and high quality to ensure a microfilm of high quality.
  ⟨.procedure, "Original Records. Original source documents", .yes, .no, "be of sufficient legibility and high quality to ensure a microfilm of high quality", [], (.fact "be of sufficient legibility and high quality to ensure a microfilm of high quality"), .review, 306355⟩,
  -- Should the source documents be of inferior legibility or of low quality, the microfilm output will be of similarly inferior legibility.
  ⟨.procedure, "", .yes, .no, "the source documents be of inferior legibility or of low quality, the microfilm output will be of similarly inferior legibility", [], (.fact "the source documents be of inferior legibility or of low quality, the microfilm output will be of similarly inferior legibility"), .review, 306356⟩,
  -- Proper care shall be taken in the preparation and arrangement of original records for filming to ensure that a true and accurate reproduction will be made.
  ⟨.duty, "Proper care", .yes, .no, "be taken in the preparation and arrangement of original records for filming to ensure that a true and accurate reproduction will be made", [], (.fact "be taken in the preparation and arrangement of original records for filming to ensure that a true and accurate reproduction will be made"), .review, 306357⟩,
  -- Insofar as is possible, preparation and arrangement shall be in accordance with Practice for Operational Procedures/Inspection and Quality Control of First-generation, Silver Microfilm of Documents, ANSI/AIIM MS 23.
  ⟨.duty, "Insofar as is possible, preparation and arrangement", .yes, .no, "be in accordance with Practice for Operational Procedures/Inspection and Quality Control of First-generation, Silver Microfilm of Documents, ANSI/AIIM MS 23", [], (.fact "be in accordance with Practice for Operational Procedures/Inspection and Quality Control of First-generation, Silver Microfilm of Documents, ANSI/AIIM MS 23"), .review, 306358⟩,
  -- All staples, paper clips, folds, attachments, etc. shall be removed before document filming.
  ⟨.duty, "All staples, paper clips, folds, attachments, etc", .yes, .no, "be removed before document filming", [], (.fact "be removed before document filming"), .review, 306359⟩,
  -- Source documents shall be arranged and filmed in a manner consistent with their customary reference and usage.
  ⟨.duty, "Source documents", .yes, .no, "be arranged and filmed in a manner consistent with their customary reference and usage", [], (.fact "be arranged and filmed in a manner consistent with their customary reference and usage"), .review, 306360⟩,
  -- (2) Reduction Ratio. Regardless of format, the guiding consideration in establishing a reduction ratio shall be the reproduction of readable records on film, which shall be system-compatible in usage.
  ⟨.construction, "Reduction Ratio. Regardless of format, the guiding consideration in establishing a reduction ratio", .yes, .no, "be the reproduction of readable records on film, which shall be system-compatible in usage", [], (.fact "be the reproduction of readable records on film, which shall be system-compatible in usage"), .review, 306361⟩,
  -- The reduction ratio employed shall be such as to ensure a Quality Index resolution levelof8 as described below.
  ⟨.duty, "The reduction ratio employed", .yes, .no, "be such as to ensure a Quality Index resolution levelof8 as described below", [], (.fact "be such as to ensure a Quality Index resolution levelof8 as described below"), .review, 306362⟩,
  -- It should be observed that reduction ratios of24Xare regarded as optimalinregular (16 mm) roll film production.
  ⟨.procedure, "It", .yes, .no, "be observed that reduction ratios of24Xare regarded as optimalinregular (16 mm) roll film production", [], (.fact "be observed that reduction ratios of24Xare regarded as optimalinregular (16 mm) roll film production"), .review, 306363⟩,
  -- Unitized microforms also are becoming standardized on the basis of 24X.
  ⟨.statement, "", .yes, .no, "Unitized microforms also are becoming standardized on the basis of 24X.", [], (.fact "Unitized microforms also are becoming standardized on the basis of 24X."), .nonoperative, 306364⟩,
  -- Certain applications may require variations fromthisstandard.
  ⟨.permission, "Certain applications", .yes, .no, "require variations fromthisstandard", [], (.fact "require variations fromthisstandard"), .draft, 306365⟩,
  -- For example, lower reduction may be beneficial where 35 mm film is used;
  ⟨.permission, "For example, lower reduction", (.fact "where 35 mm film is used"), .no, "be beneficial", [], (.fact "be beneficial"), .review, 306366⟩,
  -- higher reduction may be necessary where 105 mm film is used or where duplex filming is performed on a rotary camera, and 32X reduction is the norm for filming computer output pages.
  ⟨.permission, "higher reduction", (.either (.fact "where 105 mm film is used") (.fact "where duplex filming is performed on a rotary camera, and 32X reduction is the norm for filming computer output pages")), .no, "be necessary", [], (.fact "be necessary"), .review, 306367⟩,
  -- While such factors may necessitate variations, the 24X optimum shall be followed as closely as possible.
  ⟨.permission, "While such factors", .yes, .no, "necessitate variations, the 24X optimum shall be followed as closely as possible", [], (.fact "necessitate variations, the 24X optimum shall be followed as closely as possible"), .review, 306368⟩,
  -- The reductionstandard for computer output microfilm (COM) is 48X, as defined in Recommended Practice for Alphanumeric Computer-Output Microforms - Operational Practices and Quality Control, ANSI/AIIM MS 1.
  ⟨.definition, "The reductionstandard for computer output microfilm (COM) is 48X", .yes, .no, "Recommended Practice for Alphanumeric Computer-Output Microforms - Operational Practices and Quality Control, ANSI/AIIM MS 1", [], (.fact "Recommended Practice for Alphanumeric Computer-Output Microforms - Operational Practices and Quality Control, ANSI/AIIM MS 1"), .review, 306369⟩,
  -- (3) Resolution. The method for determining the minimum required resolution shall conform to the Quality Index Method of determining resolution as given in the Practice for Operational Procedures/Inspection and Quality Control of First-Generation, Silver-Gelatin Microfilm of Documents, ANSI/AIIM MS 23, and Recommended Practice for Operational Procedures/Inspection and Quality Control of Duplicate Microforms of Documents and from COM, ANSI/AIIM MS 43.
  ⟨.duty, "Resolution. The method for determining the minimum required resolution", .yes, .no, "conform to the Quality Index Method of determining resolution as given in the Practice for Operational Procedures/Inspection and Quality Control of First-Generation, Silver-Gelatin Microfilm of Documents, ANSI/AIIM MS 23, and Recommended Practice for Operational Procedures/Inspection and Quality Control of Duplicate Microforms of Documents and from COM, ANSI/AIIM MS 43", [], (.fact "conform to the Quality Index Method of determining resolution as given in the Practice for Operational Procedures/Inspection and Quality Control of First-Generation, Silver-Gelatin Microfilm of Documents, ANSI/AIIM MS 23, and Recommended Practice for Operational Procedures/Inspection and Quality Control of Duplicate Microforms of Documents and from COM, ANSI/AIIM MS 43"), .review, 306370⟩,
  -- Resolution shall be sufficient for the production of film producing fine detail and sharpness of image.
  ⟨.duty, "Resolution", .yes, .no, "be sufficient for the production of film producing fine detail and sharpness of image", [], (.fact "be sufficient for the production of film producing fine detail and sharpness of image"), .review, 306371⟩,
  -- Resolution tests shall be performed using a NIST-SRM 1010a Microcopy Resolution Test Chart (a calibrated and certified photographic reproduction) as specified in ISO Resolution Test Chart No. 2 - Description and Use, ANSI/ISO 3334 (ANSI/AIIM MS 51) and the patterns will be read followingthe instructions ofANSI/ISO 3334.
  ⟨.duty, "Resolution tests", .yes, .no, "be performed using a NIST-SRM 1010a Microcopy Resolution Test Chart (a calibrated and certified photographic reproduction) as specified in ISO Resolution Test Chart No. 2 - Description and Use, ANSI/ISO 3334 (ANSI/AIIM MS 51) and the patterns will be read followingthe instructions ofANSI/ISO 3334", [], (.fact "be performed using a NIST-SRM 1010a Microcopy Resolution Test Chart (a calibrated and certified photographic reproduction) as specified in ISO Resolution Test Chart No. 2 - Description and Use, ANSI/ISO 3334 (ANSI/AIIM MS 51) and the patterns will be read followingthe instructions ofANSI/ISO 3334"), .review, 306372⟩,
  -- Rotary camera targets shall conform to the specifications and be used in accordance with Test Chart for Rotary Microfilm Cameras, ANSI/AIIM MS 17.
  ⟨.duty, "Rotary camera targets", .yes, .no, "conform to the specifications and be used in accordance with Test Chart for Rotary Microfilm Cameras, ANSI/AIIM MS 17", [], (.fact "conform to the specifications and be used in accordance with Test Chart for Rotary Microfilm Cameras, ANSI/AIIM MS 17"), .review, 306373⟩,
  -- A minimum Quality Index level of 8.0 (high quality) shall be maintained;
  ⟨.duty, "A minimum Quality Index level of 8.0 (high quality)", .yes, .no, "be maintained", [], (.fact "be maintained"), .review, 306374⟩,
  -- i.e., a lower case "e" that is 2mmhighand willbe reproduced to three generations shall be filmed on a system that willresolve the 5.0 pattern, regardless of the reduction ratio or the type of camera used.
  ⟨.duty, "i.e., a lower case \"e\"", (.fact "that is 2mmhighand willbe reproduced to three generations"), .no, "be filmed on a system that willresolve the 5.0 pattern, regardless of the reduction ratio or the type of camera used", [], (.fact "be filmed on a system that willresolve the 5.0 pattern, regardless of the reduction ratio or the type of camera used"), .review, 306375⟩,
  -- Computer output microfilm shall meet the requirements of Recommended Practice for AlphanumericComputerOutput Microforms - Operational Practices for Inspection and Quality Control, ANSI/AIIM MS 1.
  ⟨.duty, "Computer output microfilm", .yes, .no, "meet the requirements of Recommended Practice for AlphanumericComputerOutput Microforms - Operational Practices for Inspection and Quality Control, ANSI/AIIM MS 1", [], (.fact "meet the requirements of Recommended Practice for AlphanumericComputerOutput Microforms - Operational Practices for Inspection and Quality Control, ANSI/AIIM MS 1"), .review, 306376⟩,
  -- (4) Density. Throughout filming, density shall be monitored constantly.
  ⟨.duty, "Density. Throughout filming, density", .yes, .no, "be monitored constantly", [], (.fact "be monitored constantly"), .review, 306377⟩,
  -- If density values are too low, the film will appear faded or "washed out." On the other hand, if the density is too high, fine or light lines from the original document will tend to fill in and bold black lines will tend to spread.
  ⟨.procedure, "the film", (.both (.fact "If density values are too low") (.fact "if the density is too high, fine or light lines from the original document will tend to fill in and bold black lines will tend to spread")), .no, "appear faded or \"washed out.\" On the other hand", [], (.fact "appear faded or \"washed out.\" On the other hand"), .review, 306378⟩
]
def art17401p1 : Array Rule := #[
  -- Density values shall be such that exposed filmshallhave clear and open lines, as well as an absence of spread and/or widened letters (characters).
  ⟨.duty, "Density values", .yes, .no, "be such that exposed filmshallhave clear and open lines, as well as an absence of spread and/or widened letters (characters)", [], (.fact "be such that exposed filmshallhave clear and open lines, as well as an absence of spread and/or widened letters (characters)"), .review, 306379⟩,
  -- The most favorable background density values, in the case of first generation film, and when the base­ plus-fog density of the film is less than or equal to 0.10, range from 0.80 to 1.50, depending on the original documents to be filmed.
  ⟨.statement, "", .yes, .no, "The most favorable background density values, in the case of first generation film, and when the base­ plus-fog density of the film is less than or equal to 0.10, range from 0.80 to 1.50, depending on the original documents to be filmed.", [], (.fact "The most favorable background density values, in the case of first generation film, and when the base­ plus-fog density of the film is less than or equal to 0.10, range from 0.80 to 1.50, depending on the original documents to be filmed."), .nonoperative, 306380⟩,
  -- Optimum values for various original documents set forth in Practice for Operational Procedures/Inspection and Quality Control of First-Generation, Silver-Gelatin Microfilm of Documents, ANSI/AIIM MS 23, are indicated below.
  ⟨.statement, "", .yes, .no, "Optimum values for various original documents set forth in Practice for Operational Procedures/Inspection and Quality Control of First-Generation, Silver-Gelatin Microfilm of Documents, ANSI/AIIM MS 23, are indicated below.", [], (.fact "Optimum values for various original documents set forth in Practice for Operational Procedures/Inspection and Quality Control of First-Generation, Silver-Gelatin Microfilm of Documents, ANSI/AIIM MS 23, are indicated below."), .nonoperative, 306381⟩,
  -- CLASSIFICATION DESCRIPTION OF DOCUMENT BACKGROUND DENSITY GROUP 1........
  ⟨.statement, "", .yes, .no, "CLASSIFICATION DESCRIPTION OF DOCUMENT BACKGROUND DENSITY GROUP 1........", [], (.fact "CLASSIFICATION DESCRIPTION OF DOCUMENT BACKGROUND DENSITY GROUP 1........"), .nonoperative, 306382⟩,
  -- High-quality, high-contrast printed books, periodicals and 1.30 - 1.50 black typing GROUP 2........
  ⟨.statement, "", .yes, .no, "High-quality, high-contrast printed books, periodicals and 1.30 - 1.50 black typing GROUP 2........", [], (.fact "High-quality, high-contrast printed books, periodicals and 1.30 - 1.50 black typing GROUP 2........"), .nonoperative, 306383⟩,
  -- Fine-line originals, black opaque pencil writing, and 1.15 - 1.40 documents with high contrast printing GROUP 3........
  ⟨.statement, "", .yes, .no, "Fine-line originals, black opaque pencil writing, and 1.15 - 1.40 documents with high contrast printing GROUP 3........", [], (.fact "Fine-line originals, black opaque pencil writing, and 1.15 - 1.40 documents with high contrast printing GROUP 3........"), .nonoperative, 306384⟩,
  -- Pencil and ink drawings, faded printing, and very small 1.0 - 1.20 printing, such as footnotes at the bottom of a printed page GROUP 4........
  ⟨.statement, "", .yes, .no, "Pencil and ink drawings, faded printing, and very small 1.0 - 1.20 printing, such as footnotes at the bottom of a printed page GROUP 4........", [], (.fact "Pencil and ink drawings, faded printing, and very small 1.0 - 1.20 printing, such as footnotes at the bottom of a printed page GROUP 4........"), .nonoperative, 306385⟩,
  -- Low-contrast manuscripts and drawings, graph paper with 0.80 - 1.0 pale, fine colored lines;
  ⟨.statement, "", .yes, .no, "Low-contrast manuscripts and drawings, graph paper with 0.80 - 1.0 pale, fine colored lines;", [], (.fact "Low-contrast manuscripts and drawings, graph paper with 0.80 - 1.0 pale, fine colored lines;"), .nonoperative, 306386⟩,
  -- letters typed with a worn ribbon; and poorly-printed, faint documents GROUP 5........
  ⟨.statement, "", .yes, .no, "letters typed with a worn ribbon; and poorly-printed, faint documents GROUP 5........", [], (.fact "letters typed with a worn ribbon; and poorly-printed, faint documents GROUP 5........"), .nonoperative, 306387⟩,
  -- Poor-contrast documents (special ex ception) 0.70 - 0.85 Recommended visual diffuse transmission densities for computer-generated images are as follows: FILM TYPE PROCESS DENSITY MIN.
  ⟨.statement, "", .yes, .no, "Poor-contrast documents (special ex ception) 0.70 - 0.85 Recommended visual diffuse transmission densities for computer-generated images are as follows: FILM TYPE PROCESS DENSITY MIN.", [], (.fact "Poor-contrast documents (special ex ception) 0.70 - 0.85 Recommended visual diffuse transmission densities for computer-generated images are as follows: FILM TYPE PROCESS DENSITY MIN."), .nonoperative, 306388⟩,
  -- MAX. MINIMUM MEASURE­ DMAX.* DMIN.* DENSITY MENT MET­ DIFFERENCE HOD Silver gelatin Conventional Printing or 0.75 0.15 or 0.10 0.60
  ⟨.statement, "", .yes, .no, "MAX. MINIMUM MEASURE­ DMAX.* DMIN.* DENSITY MENT MET­ DIFFERENCE HOD Silver gelatin Conventional Printing or 0.75 0.15 or 0.10 0.60", [], (.fact "MAX. MINIMUM MEASURE­ DMAX.* DMIN.* DENSITY MENT MET­ DIFFERENCE HOD Silver gelatin Conventional Printing or 0.75 0.15 or 0.10 0.60"), .nonoperative, 306389⟩,
  -- (1P) diffuse plus base^ Silver gelatin Full reversal Printing 1.50 0.20 plus 1.30
  ⟨.statement, "", .yes, .no, "(1P) diffuse plus base^ Silver gelatin Full reversal Printing 1.50 0.20 plus 1.30", [], (.fact "(1P) diffuse plus base^ Silver gelatin Full reversal Printing 1.50 0.20 plus 1.30"), .nonoperative, 306390⟩,
  -- (1N) base^** *Character or line density, measured with a micro densitometer or by comparing the film under a microscope with an image of a known density. ^Base equals the density of the uncoated base. **Character or line density, measured with a micro densitometer or by comparing the film under a microscope with an image of a known density;
  ⟨.statement, "", .yes, .no, "(1N) base^** *Character or line density, measured with a micro densitometer or by comparing the film under a microscope with an image of a known density. ^Base equals the density of the uncoated base. **Character or line density, measured with a micro densitometer or by comparing the film under a microscope with an image of a known density;", [], (.fact "(1N) base^** *Character or line density, measured with a micro densitometer or by comparing the film under a microscope with an image of a known density. ^Base equals the density of the uncoated base. **Character or line density, measured with a micro densitometer or by comparing the film under a microscope with an image of a known density;"), .nonoperative, 306391⟩,
  -- the cut mark is useful for processing control only.
  ⟨.statement, "", .yes, .no, "the cut mark is useful for processing control only.", [], (.fact "the cut mark is useful for processing control only."), .nonoperative, 306392⟩,
  -- Targets and document samples shall be test filmed and density checked for the camera negative, each user generation to be used, and reader-printer blowbacks.
  ⟨.duty, "Targets and document samples", .yes, .no, "be test filmed and density checked for the camera negative, each user generation to be used, and reader-printer blowbacks", [], (.fact "be test filmed and density checked for the camera negative, each user generation to be used, and reader-printer blowbacks"), .review, 306393⟩,
  -- The procedure for measurement of density is described in ANSI/AIIM MS 23.
  ⟨.statement, "", .yes, .no, "The procedure for measurement of density is described in ANSI/AIIM MS 23.", [], (.fact "The procedure for measurement of density is described in ANSI/AIIM MS 23."), .nonoperative, 306394⟩,
  -- (5) Film Identification. Specifications for film identification should be followed as given in the Recommended Practice for the Identification of Microforms, ANSI/AIIM MS 19.
  ⟨.procedure, "Film Identification. Specifications for film identification", .yes, .no, "be followed as given in the Recommended Practice for the Identification of Microforms, ANSI/AIIM MS 19", [], (.fact "be followed as given in the Recommended Practice for the Identification of Microforms, ANSI/AIIM MS 19"), .review, 306395⟩,
  -- At a minimum, identificationtargets shall display the following information: name of the agency by which records are held;
  ⟨.duty, "At a minimum, identificationtargets", .yes, .no, "display the following information: name of the agency by which records are held", [], (.fact "display the following information: name of the agency by which records are held"), .review, 306396⟩,
  -- the declarations by the records custodian and camera operator;
  ⟨.statement, "", .yes, .no, "the declarations by the records custodian and camera operator;", [], (.fact "the declarations by the records custodian and camera operator;"), .nonoperative, 306397⟩,
  -- the title of the records (with identification of contents if not evident from series title);
  ⟨.statement, "", .yes, .no, "the title of the records (with identification of contents if not evident from series title);", [], (.fact "the title of the records (with identification of contents if not evident from series title);"), .nonoperative, 306398⟩,
  -- the microfilm reel number; camera number (where applicable);
  ⟨.statement, "", .yes, .no, "the microfilm reel number; camera number (where applicable);", [], (.fact "the microfilm reel number; camera number (where applicable);"), .nonoperative, 306399⟩,
  -- legal citation for access restriction (if any);
  ⟨.statement, "", .yes, .no, "legal citation for access restriction (if any);", [], (.fact "legal citation for access restriction (if any);"), .nonoperative, 306400⟩,
  -- the date of filming; and where possible, the inclusive dates, numbers, names or other data identifying the first and last records on the roll.
  ⟨.statement, "", .yes, .no, "the date of filming; and where possible, the inclusive dates, numbers, names or other data identifying the first and last records on the roll.", [], (.fact "the date of filming; and where possible, the inclusive dates, numbers, names or other data identifying the first and last records on the roll."), .nonoperative, 306401⟩,
  -- Unitized microforms (i.e., fiche, aperture cards, and jacketed film) shall contain records identification information in eye-readable headings in the appropriate places at the top (heading area) of the film material, or on the film jacket.
  ⟨.duty, "Unitized microforms (i.e., fiche, aperture cards, and jacketed film)", .yes, .no, "contain records identification information in eye-readable headings in the appropriate places at the top (heading area) of the film material, or on the film jacket", [], (.fact "contain records identification information in eye-readable headings in the appropriate places at the top (heading area) of the film material, or on the film jacket"), .review, 306402⟩
]
def art17401p2 : Array Rule := #[
  -- Any indexes, registers, orother finding aids shall be microfilmed and located in a readily identifiable place within the collection of microfilmed records.
  ⟨.duty, "Any indexes, registers, orother finding aids", .yes, .no, "be microfilmed and located in a readily identifiable place within the collection of microfilmed records", [], (.fact "be microfilmed and located in a readily identifiable place within the collection of microfilmed records"), .review, 306403⟩,
  -- (6) Targets. Standard targets shall be employed pursuant to ANSI/AIIM 19 and ANSI/AIIM MS 23.
  ⟨.duty, "Targets. Standard targets", .yes, .no, "be employed pursuant to ANSI/AIIM 19 and ANSI/AIIM MS 23", [], (.fact "be employed pursuant to ANSI/AIIM 19 and ANSI/AIIM MS 23"), .review, 306404⟩,
  -- These shall include appropriate technical targets, restriction or classification targets, targeting for start/end of film record, camera operator's report, and records identification.
  ⟨.inclusion, "These", .yes, .no, "appropriate technical targets, restriction or classification targets, targeting for start/end of film record, camera operator's report, and records identification", [], (.fact "appropriate technical targets, restriction or classification targets, targeting for start/end of film record, camera operator's report, and records identification"), .review, 306405⟩,
  -- Other targets, including retake, start file, or space targets, shall be used as necessary.
  ⟨.duty, "Other targets, including retake, start file, or space targets", .yes, .no, "be used as necessary", [], (.fact "be used as necessary"), .review, 306406⟩,
  -- (7) Film Processing. As soon after the date of exposure as possible, (ideally within 24-48 hours), all film shall be processed in order that the film images be properly fixed.
  ⟨.duty, "Film Processing. As soon after the date of exposure as possible, (ideally within 24-48 hours), all film", .yes, .no, "be processed in order that the film images be properly fixed", [], (.fact "be processed in order that the film images be properly fixed"), .review, 306407⟩,
  -- Hypo-residue (sodium thiosulfate) shall meet the standards of Imaging Media (Film) - Silver- Gelatin Type - Specifications for Stability, ANSI/NAPM IT 9.1.
  ⟨.duty, "Hypo-residue (sodium thiosulfate)", .yes, .no, "meet the standards of Imaging Media (Film) - Silver- Gelatin Type - Specifications for Stability, ANSI/NAPM IT 9.1", [], (.fact "meet the standards of Imaging Media (Film) - Silver- Gelatin Type - Specifications for Stability, ANSI/NAPM IT 9.1"), .review, 306408⟩,
  -- In all such cases, film shall be washed to reduce the hypo residue to within allowable tolerances as defined inANSI/NAPM IT9.1.
  ⟨.duty, "In all such cases, film", .yes, .no, "be washed to reduce the hypo residue to within allowable tolerances as defined inANSI/NAPM IT9.1", [], (.fact "be washed to reduce the hypo residue to within allowable tolerances as defined inANSI/NAPM IT9.1"), .review, 306409⟩,
  -- 2 The amount of thiosulfate ion residue shall be greater than 0 and less than 0.014 gram/meter .
  ⟨.duty, "2 The amount of thiosulfate ion residue", .yes, .no, "be greater than 0 and less than 0.014 gram/meter", [], (.fact "be greater than 0 and less than 0.014 gram/meter"), .review, 306410⟩,
  -- To confirm these tolerances, the chemicaltestingofprocessed film shall be required.
  ⟨.duty, "To confirm these tolerances, the chemicaltestingofprocessed film", .yes, .no, "be required", [], (.fact "be required"), .review, 306411⟩,
  -- The tests to be used in meeting this requirement are specified in Photography (Chemicals) Residual Thiosulfate and Other Chemicals in Films, Plates and Papers - Determination and Measurement.
  ⟨.statement, "", .yes, .no, "The tests to be used in meeting this requirement are specified in Photography (Chemicals) Residual Thiosulfate and Other Chemicals in Films, Plates and Papers - Determination and Measurement.", [], (.fact "The tests to be used in meeting this requirement are specified in Photography (Chemicals) Residual Thiosulfate and Other Chemicals in Films, Plates and Papers - Determination and Measurement."), .nonoperative, 306412⟩,
  -- ANSI/ASC PH 4.8. If reversal processing will be used, it must be full photographic reversal and not the halide-type reversal.
  ⟨.duty, "ANSI/ASC PH 4.8. it", (.fact "If reversal processing will be used"), .no, "be full photographic reversal and not the halide-type reversal", [], (.fact "be full photographic reversal and not the halide-type reversal"), .review, 306413⟩,
  -- The use of polysulfide or other treatment approved by the Image Permanence Institute to retard the deterioration of processed film is encouraged.
  ⟨.statement, "", .yes, .no, "The use of polysulfide or other treatment approved by the Image Permanence Institute to retard the deterioration of processed film is encouraged.", [], (.fact "The use of polysulfide or other treatment approved by the Image Permanence Institute to retard the deterioration of processed film is encouraged."), .nonoperative, 306414⟩,
  -- (8) Post-filming Inspection. It is the responsibility of the records custodian to ensure that, as soon after processing as possible, all film shall be inspected to determine if the material has been filmed in propersequence, and to determine if photographic and physical requirements have been met.
  ⟨.duty, "Post-filming Inspection. It is the responsibility of the records custodian to ensure", (.both (.fact "if the material has been filmed in propersequence, and to determine if photographic and physical requirements have been met") (.fact "that, as soon after processing as possible, all film")), .no, "be inspected to determine", [], (.fact "be inspected to determine"), .review, 306415⟩,
  -- This shall include resolution, density, and residual thiosulfate ion checks, as well as visual inspections for the quality of the filmed product.
  ⟨.inclusion, "This", .yes, .no, "resolution, density, and residual thiosulfate ion checks, as well as visual inspections for the quality of the filmed product", [], (.fact "resolution, density, and residual thiosulfate ion checks, as well as visual inspections for the quality of the filmed product"), .review, 306416⟩,
  -- Inspections shall be made as recommended by ANSI/AIIM MS 23 and reports shall be prepared detailing defects and errors, if any, and indicating any corrections which may be made.
  ⟨.duty, "Inspections", (.fact "if any, and indicating any corrections which may be made"), .no, "be made as recommended by ANSI/AIIM MS 23 and reports shall be prepared detailing defects and errors", [], (.fact "be made as recommended by ANSI/AIIM MS 23 and reports shall be prepared detailing defects and errors"), .review, 306417⟩,
  -- Said reports will be returned to the custodian of the records involved.
  ⟨.procedure, "Said reports", .yes, .no, "be returned to the custodian of the records involved", [], (.fact "be returned to the custodian of the records involved"), .review, 306418⟩,
  -- In regard to roll film, corrections and/or retakes are to be spliced in at the beginning of each reel in a retake section along with targets for retake certificates.
  ⟨.statement, "", .yes, .no, "In regard to roll film, corrections and/or retakes are to be spliced in at the beginning of each reel in a retake section along with targets for retake certificates.", [], (.fact "In regard to roll film, corrections and/or retakes are to be spliced in at the beginning of each reel in a retake section along with targets for retake certificates."), .nonoperative, 306419⟩,
  -- Splices shall be made in accordance with Splices for Imaged Film - Dimensions and Operational Constraints, ANSI/AIIM MS 18.
  ⟨.duty, "Splices", .yes, .no, "be made in accordance with Splices for Imaged Film - Dimensions and Operational Constraints, ANSI/AIIM MS 18", [], (.fact "be made in accordance with Splices for Imaged Film - Dimensions and Operational Constraints, ANSI/AIIM MS 18"), .review, 306420⟩,
  -- Equivalent procedures shall be applied in the correction of unitized microforms.
  ⟨.duty, "Equivalent procedures", .yes, .no, "be applied in the correction of unitized microforms", [], (.fact "be applied in the correction of unitized microforms"), .review, 306421⟩,
  -- 39.06 Storage Standards for storing original or duplicate film shall comply with Processed Safety Photographic Film - Storage, ANSI IT 9.11.
  ⟨.duty, "39.06 Storage Standards for storing original or duplicate film", .yes, .no, "comply with Processed Safety Photographic Film - Storage, ANSI IT 9.11", [], (.fact "comply with Processed Safety Photographic Film - Storage, ANSI IT 9.11"), .draft, 306422⟩,
  -- In regard to the original film, the following storage standards shall be met:
  ⟨.duty, "In regard to the original film, the following storage standards", .yes, .no, "be met", [], (.fact "be met"), .review, 306423⟩,
  -- (1) Film Enclosures. Film enclosures shall be chemically stable and shall meet the requirements of ANSI IT 9.2.
  ⟨.duty, "Film Enclosures. Film enclosures", .yes, .no, "be chemically stable and shall meet the requirements of ANSI IT 9.2", [], (.both (.fact "be chemically stable") (.fact "meet the requirements of ANSI IT 9.2")), .review, 306424⟩,
  -- Materials used for film enclosures shall be free of acids and peroxides that may be released over time and cause degradation of the film.
  ⟨.duty, "Materials used for film enclosures", .yes, .no, "be free of acids and peroxides that may be released over time and cause degradation of the film", [], (.fact "be free of acids and peroxides that may be released over time and cause degradation of the film"), .review, 306425⟩,
  -- Paper and paperboard materials shall meet the requirements of the photographic activity test as outlined in ANSI IT 9.2.
  ⟨.duty, "Paper and paperboard materials", .yes, .no, "meet the requirements of the photographic activity test as outlined in ANSI IT 9.2", [], (.fact "meet the requirements of the photographic activity test as outlined in ANSI IT 9.2"), .draft, 306426⟩
]
def art17401p3 : Array Rule := #[
  -- Only enclosures of inert plastic ornon-corrodingmetal such as anodized aluminum or stainless steel shall be used.
  ⟨.duty, "Only enclosures of inert plastic ornon-corrodingmetal such as anodized aluminum or stainless steel", .yes, .no, "be used", [], (.fact "be used"), .review, 306427⟩,
  -- Steelwillbe permitted onlyif such reels are well-protected by lacquer, enamel, tinning, or other corrosion-resistant finish.
  ⟨.statement, "", .yes, .no, "Steelwillbe permitted onlyif such reels are well-protected by lacquer, enamel, tinning, or other corrosion-resistant finish.", [], (.fact "Steelwillbe permitted onlyif such reels are well-protected by lacquer, enamel, tinning, or other corrosion-resistant finish."), .nonoperative, 306428⟩,
  -- Enclosure materials shall be sufficiently fire-resistive that they willnot ignite or emit reactive fumes o after heating for four hours at 150 F.
  ⟨.duty, "Enclosure materials", .yes, .no, "be sufficiently fire-resistive that they willnot ignite or emit reactive fumes o after heating for four hours at 150 F", [], (.fact "be sufficiently fire-resistive that they willnot ignite or emit reactive fumes o after heating for four hours at 150 F"), .review, 306429⟩,
  -- Melting and distortion of the enclosure materials after such heating shall not damage or prevent the film from being removed from the enclosure.
  ⟨.ban, "Melting and distortion of the enclosure materials after such heating", .yes, .no, "damage or prevent the film from being removed from the enclosure", [], (.fact "damage or prevent the film from being removed from the enclosure"), .review, 306430⟩,
  -- Plastics and lacquers that might give off reactive fumes or emissions during storage shall not be used.
  ⟨.ban, "Plastics and lacquers", (.fact "that might give off reactive fumes or emissions during storage"), .no, "be used", [], (.fact "be used"), .review, 306431⟩,
  -- Suitable plastic enclosure materials are photographic film support material such as uncoated polyester or cellulose acetate.
  ⟨.statement, "", .yes, .no, "Suitable plastic enclosure materials are photographic film support material such as uncoated polyester or cellulose acetate.", [], (.fact "Suitable plastic enclosure materials are photographic film support material such as uncoated polyester or cellulose acetate."), .nonoperative, 306432⟩,
  -- Highly plasticized sheetings or coatings shall not be used.
  ⟨.ban, "Highly plasticized sheetings or coatings", .yes, .no, "be used", [], (.fact "be used"), .review, 306433⟩,
  -- The plastics must be free of peroxides.
  ⟨.duty, "The plastics", .yes, .no, "be free of peroxides", [], (.fact "be free of peroxides"), .review, 306434⟩,
  -- The use of rubber bands, tape, paper strips, etc. for fastening film onto reels or cores is prohibited.
  ⟨.ban, "The use of rubber bands, tape, paper strips, etc. for fastening film onto reels or cores", .yes, .no, "The use of rubber bands, tape, paper strips, etc. for fastening film onto reels or cores is prohibited.", [], (.fact "The use of rubber bands, tape, paper strips, etc. for fastening film onto reels or cores is prohibited."), .review, 306435⟩,
  -- The materials used shall not ignite, decompose, or develop reactive fumes or vapors.
  ⟨.ban, "The materials used", .yes, .no, "ignite, decompose, or develop reactive fumes or vapors", [], (.fact "ignite, decompose, or develop reactive fumes or vapors"), .review, 306436⟩,
  -- Filmonreelsmay be confined by tucking the film end between the roll and the flange.
  ⟨.statement, "", .yes, .no, "Filmonreelsmay be confined by tucking the film end between the roll and the flange.", [], (.fact "Filmonreelsmay be confined by tucking the film end between the roll and the flange."), .nonoperative, 306437⟩,
  -- All adhesives shall meet the standards of ANSI IT 9.2.
  ⟨.duty, "All adhesives", .yes, .no, "meet the standards of ANSI IT 9.2", [], (.fact "meet the standards of ANSI IT 9.2"), .draft, 306438⟩,
  -- (2) Storage Containers. The filmshallbe packaged either inchemicallystable containers of metal or inert plastic of proven quality or paper-board boxes of low acidic composition.
  ⟨.statement, "", .yes, .no, "(2) Storage Containers. The filmshallbe packaged either inchemicallystable containers of metal or inert plastic of proven quality or paper-board boxes of low acidic composition.", [], (.fact "(2) Storage Containers. The filmshallbe packaged either inchemicallystable containers of metal or inert plastic of proven quality or paper-board boxes of low acidic composition."), .nonoperative, 306439⟩,
  -- Plastics and lacquers that might give off reactive fumes or emissions during storage shall not be used.
  ⟨.ban, "Plastics and lacquers", (.fact "that might give off reactive fumes or emissions during storage"), .no, "be used", [], (.fact "be used"), .review, 306440⟩,
  -- The plastics must be free of peroxides.
  ⟨.duty, "The plastics", .yes, .no, "be free of peroxides", [], (.fact "be free of peroxides"), .review, 306441⟩,
  -- All containers and adhesives shallmeet the standards ofANSI IT 9.2.
  ⟨.statement, "", .yes, .no, "All containers and adhesives shallmeet the standards ofANSI IT 9.2.", [], (.fact "All containers and adhesives shallmeet the standards ofANSI IT 9.2."), .nonoperative, 306442⟩,
  -- Containers shall be sealed when necessary to maintain prescribed humidity limits or to protect the film against gaseous impurities.
  ⟨.duty, "Containers", (.fact "when necessary to maintain prescribed humidity limits or to protect the film against gaseous impurities"), .no, "be sealed", [], (.fact "be sealed"), .review, 306443⟩,
  -- If proper temperature and humidity are maintained as prescribed in 950 CMR 39.06(4), and if there is good ventilation and cleanair in the storage area, the containers need not be sealed.
  ⟨.statement, "", .yes, .no, "If proper temperature and humidity are maintained as prescribed in 950 CMR 39.06(4), and if there is good ventilation and cleanair in the storage area, the containers need not be sealed.", [], (.fact "If proper temperature and humidity are maintained as prescribed in 950 CMR 39.06(4), and if there is good ventilation and cleanair in the storage area, the containers need not be sealed."), .nonoperative, 306444⟩,
  -- Each container shall be properly labeled with the series title, reel numbers, and number of documents(where possible).
  ⟨.duty, "Each container", (.fact "where possible)"), .no, "be properly labeled with the series title, reel numbers, and number of documents(", [], (.fact "be properly labeled with the series title, reel numbers, and number of documents("), .review, 306445⟩,
  -- All inks used for labeling shall pass the photographic activity test outlined in ANSI IT 9.2.
  ⟨.duty, "All inks used for labeling", .yes, .no, "pass the photographic activity test outlined in ANSI IT 9.2", [], (.fact "pass the photographic activity test outlined in ANSI IT 9.2"), .draft, 306446⟩,
  -- (3) Storage Housings. Microfilm shall be stored in closed housings such as drawers or shelving units equipped with doors, unless the film is in closed containers, in which case open racks and shelves may be used.
  ⟨.duty, "Storage Housings. Microfilm", .yes, (.fact "unless the film is in closed containers, in which case open racks and shelves may be used"), "be stored in closed housings such as drawers or shelving units equipped with doors", [], (.fact "be stored in closed housings such as drawers or shelving units equipped with doors"), .review, 306447⟩,
  -- Storage housings shall be noncorrosive and noncombustible.
  ⟨.duty, "Storage housings", .yes, .no, "be noncorrosive and noncombustible", [], (.fact "be noncorrosive and noncombustible"), .review, 306448⟩,
  -- Air conditioning or ventilation shall be provided in accordance with ANSI IT 9.11.
  ⟨.duty, "Air conditioning or ventilation", .yes, .no, "be provided in accordance with ANSI IT 9.11", [], (.fact "be provided in accordance with ANSI IT 9.11"), .review, 306449⟩,
  -- (4) Storage Facilities. All original film shall be housed in clean, dust-free, environmentally controlled circumstances affording the maximuminsecurity.
  ⟨.duty, "Storage Facilities. All original film", .yes, .no, "be housed in clean, dust-free, environmentally controlled circumstances affording the maximuminsecurity", [], (.fact "be housed in clean, dust-free, environmentally controlled circumstances affording the maximuminsecurity"), .review, 306450⟩
]
def art17401p4 : Array Rule := #[
  -- All storage areas shall be constructed and maintained in accordance with Processed Safety Photographic Film - Storage, ANSI IT9.11.
  ⟨.duty, "All storage areas", .yes, .no, "be constructed and maintained in accordance with Processed Safety Photographic Film - Storage, ANSI IT9.11", [], (.fact "be constructed and maintained in accordance with Processed Safety Photographic Film - Storage, ANSI IT9.11"), .review, 306451⟩,
  -- Heat and humidity can deform the film base and weaken the emulsion.
  ⟨.statement, "", .yes, .no, "Heat and humidity can deform the film base and weaken the emulsion.", [], (.fact "Heat and humidity can deform the film base and weaken the emulsion."), .nonoperative, 306452⟩,
  -- Since the emulsion is an organic product, mold growth can also occur.
  ⟨.statement, "", .yes, .no, "Since the emulsion is an organic product, mold growth can also occur.", [], (.fact "Since the emulsion is an organic product, mold growth can also occur."), .nonoperative, 306453⟩,
  -- The average relative humidity in areas in which first generation, master film is stored shallbe between20% and 30% with daily fluctuations not to exceed o 5%.
  ⟨.statement, "", .yes, .no, "The average relative humidity in areas in which first generation, master film is stored shallbe between20% and 30% with daily fluctuations not to exceed o 5%.", [], (.fact "The average relative humidity in areas in which first generation, master film is stored shallbe between20% and 30% with daily fluctuations not to exceed o 5%."), .nonoperative, 306454⟩,
  -- Temperature shall not exceed 70 F. with lower temperatures providing better keeping characteristics.
  ⟨.ban, "Temperature", .yes, .no, "exceed 70 F. with lower temperatures providing better keeping characteristics", [], (.fact "exceed 70 F. with lower temperatures providing better keeping characteristics"), .draft, 306455⟩,
  -- Storage areas shall be equipped with air filters since air-entrained impurities, in the form of particulates, can cause abrasion of the film and certain fumes may react with the film to degrade the image.
  ⟨.duty, "Storage areas", .yes, .no, "be equipped with air filters since air-entrained impurities, in the form of particulates, can cause abrasion of the film and certain fumes may react with the film to degrade the image", [], (.fact "be equipped with air filters since air-entrained impurities, in the form of particulates, can cause abrasion of the film and certain fumes may react with the film to degrade the image"), .review, 306456⟩,
  -- First generation, master film shall be stored in fire resistant safes or vaults.
  ⟨.duty, "First generation, master film", .yes, .no, "be stored in fire resistant safes or vaults", [], (.fact "be stored in fire resistant safes or vaults"), .review, 306457⟩,
  -- Safes shall be UL Class 150 rated four hours.
  ⟨.duty, "Safes", .yes, .no, "be UL Class 150 rated four hours", [], (.fact "be UL Class 150 rated four hours"), .review, 306458⟩,
  -- Vaults shall provide protection equivalent to ANSI/NFPA 232 except that provisionfor air-conditioningshallbe made inaccordance with ANSI IT9.11.
  ⟨.duty, "Vaults", .yes, (.fact "except that provisionfor air-conditioningshallbe made inaccordance with ANSI IT9.11"), "provide protection equivalent to ANSI/NFPA 232", [], (.fact "provide protection equivalent to ANSI/NFPA 232"), .draft, 306459⟩,
  -- Except in fire resistant buildings, all safes shall be on ground-supported flooring.
  ⟨.duty, "all safes", .yes, (.fact "Except in fire resistant buildings"), "be on ground-supported flooring", [], (.fact "be on ground-supported flooring"), .review, 306460⟩
]
def art17401 : Article := ⟨17401,"950 CMR 39.05",((art17401p0 ++ art17401p1) ++ (art17401p2 ++ (art17401p3 ++ art17401p4)))⟩

-- 950 CMR 39.06 https://www.mass.gov/regulations/950-CMR-3900-regulations-on-using-microfilm
def art17402p0 : Array Rule := #[
  -- 39.07: Inspection
  ⟨.statement, "", .yes, .no, "39.07: Inspection", [], (.fact "39.07: Inspection"), .nonoperative, 306461⟩
]
def art17402 : Article := ⟨17402,"950 CMR 39.06",art17402p0⟩

-- 950 CMR 39.07 https://www.mass.gov/regulations/950-CMR-3900-regulations-on-using-microfilm
def art17403p0 : Array Rule := #[
  -- Regular procedures for the periodic inspection of film shall be followed.
  ⟨.duty, "Regular procedures for the periodic inspection of film", .yes, .no, "be followed", [], (.fact "be followed"), .review, 306462⟩,
  -- These procedures are the responsibility of the custodian of the records, except that the State Records Center will have the responsibility for inspecting the film stored in its vault.
  ⟨.procedure, "These procedures are the responsibility of the custodian of the records", .yes, (.fact "except that the State Records Center"), "have the responsibility for inspecting the film stored in its vault", [], (.fact "have the responsibility for inspecting the film stored in its vault"), .review, 306463⟩,
  -- (1) Inspection Procedure. At approximately two-year intervals, a randomlyselected sample of one hundred microforms (i.e., rolls, fiche, aperture cards, etc.) or one tenth of onepercentofthe collection, whichever is greater, shallbe inspected.
  ⟨.statement, "", .yes, .no, "(1) Inspection Procedure. At approximately two-year intervals, a randomlyselected sample of one hundred microforms (i.e., rolls, fiche, aperture cards, etc.) or one tenth of onepercentofthe collection, whichever is greater, shallbe inspected.", [], (.fact "(1) Inspection Procedure. At approximately two-year intervals, a randomlyselected sample of one hundred microforms (i.e., rolls, fiche, aperture cards, etc.) or one tenth of onepercentofthe collection, whichever is greater, shallbe inspected."), .nonoperative, 306464⟩,
  -- For any collection of less than 100 microforms of microfilm, the entire collection must be inspected.
  ⟨.duty, "For any collection of less than 100 microforms of microfilm, the entire collection", .yes, .no, "be inspected", [], (.fact "be inspected"), .review, 306465⟩,
  -- For each biennial inspection a different lot sample shall be chosen, allowing some overlapping to note any changes in previously inspected samples.
  ⟨.duty, "For each biennial inspection a different lot sample", .yes, .no, "be chosen, allowing some overlapping to note any changes in previously inspected samples", [], (.fact "be chosen, allowing some overlapping to note any changes in previously inspected samples"), .review, 306466⟩,
  -- Sampling and inspection shall be as described in Recommended Practice for Inspection of Stored Silver-Gelatin Microforms for Evidence of Deterioration, ANSI/AIIM MS 45.
  ⟨.duty, "Sampling and inspection", .yes, .no, "be as described in Recommended Practice for Inspection of Stored Silver-Gelatin Microforms for Evidence of Deterioration, ANSI/AIIM MS 45", [], (.fact "be as described in Recommended Practice for Inspection of Stored Silver-Gelatin Microforms for Evidence of Deterioration, ANSI/AIIM MS 45"), .review, 306467⟩,
  -- The film shall be inspected for microbial growths, residual processing chemicals, excessive brittleness, film curl or discoloration, evidence of separation ofthe emulsion from the base ("blocking or fused film"), adhesion of the emulsion, base shrinkage and the presence of redox blemishes.
  ⟨.duty, "The film", .yes, .no, "be inspected for microbial growths, residual processing chemicals, excessive brittleness, film curl or discoloration, evidence of separation ofthe emulsion from the base (\"blocking or fused film\"), adhesion of the emulsion, base shrinkage and the presence of redox blemishes", [], (.fact "be inspected for microbial growths, residual processing chemicals, excessive brittleness, film curl or discoloration, evidence of separation ofthe emulsion from the base (\"blocking or fused film\"), adhesion of the emulsion, base shrinkage and the presence of redox blemishes"), .review, 306468⟩,
  -- A re-reading of resolution test targets and a remeasurement of the film density shall be made.
  ⟨.duty, "A re-reading of resolution test targets and a remeasurement of the film density", .yes, .no, "be made", [], (.fact "be made"), .review, 306469⟩,
  -- Cans, boxes or reels used to store the film shall also be inspected for evidence of rust, corrosion and other deterioration.
  ⟨.duty, "Cans, boxes or reels used to store the film", .yes, .no, "also be inspected for evidence of rust, corrosion and other deterioration", [], (.fact "also be inspected for evidence of rust, corrosion and other deterioration"), .review, 306470⟩,
  -- Additional samples of any lot of film rated as in fair condition shall be inspected and the entire lot of any film rated as poor or bad shall be inspected.
  ⟨.duty, "Additional samples of any lot of film rated as in fair condition", .yes, .no, "be inspected and the entire lot of any film rated as poor or bad shall be inspected", [], (.fact "be inspected and the entire lot of any film rated as poor or bad shall be inspected"), .review, 306471⟩,
  -- (2) Inspection Reports. On the basis of inspections, reports shall be prepared and filed regularly with the Supervisor of Public Records.
  ⟨.duty, "Inspection Reports. On the basis of inspections, reports", .yes, .no, "be prepared and filed regularly with the Supervisor of Public Records", [], (.fact "be prepared and filed regularly with the Supervisor of Public Records"), .review, 306472⟩,
  -- Reports shall include: (a) quantity and identity of microfilm on hand;
  ⟨.inclusion, "Reports", .yes, .no, "(a) quantity and identity of microfilm on hand", [], (.fact "(a) quantity and identity of microfilm on hand"), .review, 306473⟩,
  -- (b) quantity and identity of microfilm inspected;
  ⟨.statement, "", .yes, .no, "(b) quantity and identity of microfilm inspected;", [], (.fact "(b) quantity and identity of microfilm inspected;"), .nonoperative, 306474⟩,
  -- (c) condition of the microfilm; (d) corrective action required if necessary.
  ⟨.statement, "", .yes, .no, "(c) condition of the microfilm; (d) corrective action required if necessary.", [], (.fact "(c) condition of the microfilm; (d) corrective action required if necessary."), .nonoperative, 306475⟩,
  -- In the case of film stored at the State Records Center, the State Records Center shall report to the agency having custody, the condition of any of its film that has been inspected.
  ⟨.duty, "the State Records Center", (.fact "In the case of film stored at the State Records Center"), .no, "report to the agency having custody, the condition of any of its film that has been inspected", [], (.fact "report to the agency having custody, the condition of any of its film that has been inspected"), .review, 306476⟩,
  -- (3) Deteriorating Film. If deterioration is found among the microfilm of permanent records, a more extensive inspection shall be undertaken to locate all deteriorating film.
  ⟨.duty, "Deteriorating Film. a more extensive inspection", (.fact "If deterioration is found among the microfilm of permanent records"), .no, "be undertaken to locate all deteriorating film", [], (.fact "be undertaken to locate all deteriorating film"), .review, 306477⟩,
  -- A silver duplicate shall be prepared to replace all deteriorating film.
  ⟨.duty, "A silver duplicate", .yes, .no, "be prepared to replace all deteriorating film", [], (.fact "be prepared to replace all deteriorating film"), .review, 306478⟩,
  -- A silver duplicate shallbe prepared to replace all film rated as poor or bad.
  ⟨.statement, "", .yes, .no, "A silver duplicate shallbe prepared to replace all film rated as poor or bad.", [], (.fact "A silver duplicate shallbe prepared to replace all film rated as poor or bad."), .nonoperative, 306479⟩,
  -- (4) Short-term Records. Inspection of the microfilm of records with a retention period of less than 15 years is recommended but not required.
  ⟨.statement, "", .yes, .no, "(4) Short-term Records. Inspection of the microfilm of records with a retention period of less than 15 years is recommended but not required.", [⟨"less than 15 years",.lt,15,1,"year"⟩], (.fact "(4) Short-term Records. Inspection of the microfilm of records with a retention period of less than 15 years is recommended but not required."), .nonoperative, 306480⟩,
  -- REGULATORY AUTHORITY 950 CMR 39.00: M.G.L. c .66, §§ 1, 3, 8, 8A, 11.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 950 CMR 39.00: M.G.L. c .66, §§ 1, 3, 8, 8A, 11.", [], (.fact "REGULATORY AUTHORITY 950 CMR 39.00: M.G.L. c .66, §§ 1, 3, 8, 8A, 11."), .nonoperative, 306481⟩
]
def art17403 : Article := ⟨17403,"950 CMR 39.07",art17403p0⟩

-- 950 CMR 41.01 https://www.mass.gov/regulations/950-CMR-4100-gravestone-restoration-and-reproduction
def art17404p0 : Array Rule := #[
  -- (1) Permits to restore and reproduce gravestones under the provisions of St. 1973, c. 448 shall be issued by the Secretary of the Commonwealth after he shall have satisfied himself that the proposals for such restoration and/or reproduction meet the standards of educational value, community interest, and professional competence.
  ⟨.duty, "Permits to restore and reproduce gravestones under the provisions of St. 1973, c. 448", .yes, .no, "be issued by the Secretary of the Commonwealth after he shall have satisfied himself that the proposals for such restoration and/or reproduction meet the standards of educational value, community interest, and professional competence", [], (.fact "be issued by the Secretary of the Commonwealth after he shall have satisfied himself that the proposals for such restoration and/or reproduction meet the standards of educational value, community interest, and professional competence"), .review, 306482⟩,
  -- In making this determination the Secretary may call upon the assistance of the staff and members of the Massachusetts Historical Commission, also staff members of local Historical Commissions, local Historical District Commissions, and local, regional, state-wide and national historical and other learned societies and individuals whose expertise he may deem relevant.
  ⟨.permission, "In making this determination the Secretary", (.fact "upon the assistance of the staff and members of the Massachusetts Historical Commission, also staff members of local Historical Commissions, local Historical District Commissions, and local, regional, state-wide and national historical and other learned societies and individuals whose expertise he may deem relevant"), .no, "call", [], (.fact "call"), .review, 306483⟩,
  -- (2) Reproduction of gravestones mayonlybe done for historical purposes by non-profit organizations.
  ⟨.statement, "", .yes, .no, "(2) Reproduction of gravestones mayonlybe done for historical purposes by non-profit organizations.", [], (.fact "(2) Reproduction of gravestones mayonlybe done for historical purposes by non-profit organizations."), .nonoperative, 306484⟩,
  -- (3) Request for a permit must be submitted upon application form and shall give a detailed plan of the gravestone restoration project.
  ⟨.duty, "Request for a permit", (.fact "upon application form and shall give a detailed plan of the gravestone restoration project"), .no, "be submitted", [], (.fact "be submitted"), .review, 306485⟩
]
def art17404 : Article := ⟨17404,"950 CMR 41.01",art17404p0⟩

-- 950 CMR 41.02 https://www.mass.gov/regulations/950-CMR-4100-gravestone-restoration-and-reproduction
def art17405p0 : Array Rule := #[
  -- Form 1 Application for Permit to Restore & Reproduce Gravestones (See detailed instructions) Organization Date Address Contact Phone Cemetery Location Owned or Controlled by Size Earliest Gravestone Before 1885 Designated Landmark
  ⟨.statement, "", .yes, .no, "Form 1 Application for Permit to Restore & Reproduce Gravestones (See detailed instructions) Organization Date Address Contact Phone Cemetery Location Owned or Controlled by Size Earliest Gravestone Before 1885 Designated Landmark", [], (.fact "Form 1 Application for Permit to Restore & Reproduce Gravestones (See detailed instructions) Organization Date Address Contact Phone Cemetery Location Owned or Controlled by Size Earliest Gravestone Before 1885 Designated Landmark"), .nonoperative, 306486⟩,
  -- (Yes) (No) Cemetery Condition Proposed Work: (General Cleanup) (De-soil) (Replant) (Clean Stones) (Repair Stones) Other City or Town Acceptance of enabling Act, St. 1973, c. 272, § 73A Date Project approval, Coordination, and Participation: City or Town Historical Commission Owner Technical Assistance From Form 1.
  ⟨.statement, "", .yes, .no, "(Yes) (No) Cemetery Condition Proposed Work: (General Cleanup) (De-soil) (Replant) (Clean Stones) (Repair Stones) Other City or Town Acceptance of enabling Act, St. 1973, c. 272, § 73A Date Project approval, Coordination, and Participation: City or Town Historical Commission Owner Technical Assistance From Form 1.", [], (.fact "(Yes) (No) Cemetery Condition Proposed Work: (General Cleanup) (De-soil) (Replant) (Clean Stones) (Repair Stones) Other City or Town Acceptance of enabling Act, St. 1973, c. 272, § 73A Date Project approval, Coordination, and Participation: City or Town Historical Commission Owner Technical Assistance From Form 1."), .nonoperative, 306487⟩,
  -- (continued) Project Funded by Total In Hand Contributions From Total Project to Start Completion Date Attachments
  ⟨.statement, "", .yes, .no, "(continued) Project Funded by Total In Hand Contributions From Total Project to Start Completion Date Attachments", [], (.fact "(continued) Project Funded by Total In Hand Contributions From Total Project to Start Completion Date Attachments"), .nonoperative, 306488⟩,
  -- (1) Description of organization, including membership, governance, non-profit status, etc.
  ⟨.statement, "", .yes, .no, "(1) Description of organization, including membership, governance, non-profit status, etc.", [], (.fact "(1) Description of organization, including membership, governance, non-profit status, etc."), .nonoperative, 306489⟩,
  -- (2) Statement of Historical significance of Cemetery.
  ⟨.statement, "", .yes, .no, "(2) Statement of Historical significance of Cemetery.", [], (.fact "(2) Statement of Historical significance of Cemetery."), .nonoperative, 306490⟩,
  -- (3) Statement of Acceptance and Approval of Project by Owner or Controlling Agency such as Town, Council, etc.
  ⟨.statement, "", .yes, .no, "(3) Statement of Acceptance and Approval of Project by Owner or Controlling Agency such as Town, Council, etc.", [], (.fact "(3) Statement of Acceptance and Approval of Project by Owner or Controlling Agency such as Town, Council, etc."), .nonoperative, 306491⟩,
  -- (4) Statement of Work Plan and Financial Plan and Budget.
  ⟨.statement, "", .yes, .no, "(4) Statement of Work Plan and Financial Plan and Budget.", [], (.fact "(4) Statement of Work Plan and Financial Plan and Budget."), .nonoperative, 306492⟩,
  -- (5) Listing of Local Resource People and their Part in Project.
  ⟨.statement, "", .yes, .no, "(5) Listing of Local Resource People and their Part in Project.", [], (.fact "(5) Listing of Local Resource People and their Part in Project."), .nonoperative, 306493⟩,
  -- (6) Statement from School Systems Indicating Role of Schools and Students in Project if any.
  ⟨.statement, "", .yes, .no, "(6) Statement from School Systems Indicating Role of Schools and Students in Project if any.", [], (.fact "(6) Statement from School Systems Indicating Role of Schools and Students in Project if any."), .nonoperative, 306494⟩,
  -- (7) Official Statement of City or Town Acceptance of the Enabling Act Allowing Restoration.
  ⟨.statement, "", .yes, .no, "(7) Official Statement of City or Town Acceptance of the Enabling Act Allowing Restoration.", [], (.fact "(7) Official Statement of City or Town Acceptance of the Enabling Act Allowing Restoration."), .nonoperative, 306495⟩,
  -- (8) Statement from Supporting Agencies Indicating Extent of Financial Support, Real or in Kind.
  ⟨.statement, "", .yes, .no, "(8) Statement from Supporting Agencies Indicating Extent of Financial Support, Real or in Kind.", [], (.fact "(8) Statement from Supporting Agencies Indicating Extent of Financial Support, Real or in Kind."), .nonoperative, 306496⟩,
  -- Official Use Only Approval: Organization Project Resources Competence Coordination Approved Secretary of the Commonwealth DIRECTIONS FOR COMPLETING APPLICATION FORM Organization: Give name of applicant organization Contact: Name of person to contact concerning proposal Cemetery: Give name of cemetery Size: Give dimensions of cemetery Owned or controlled by: Give name of owner of cemetery or town agency that has authority to provide access and approval for restoration project Earliest gravestone: Give earliest known or recorded date Before 1885: Total number of stones dated before 1885 Designated landmark: Is cemetery a designated landmark of the Mass.
  ⟨.permission, "Official Use Only Approval: Organization Project Resources Competence Coordination Approved Secretary of the Commonwealth DIRECTIONS FOR COMPLETING APPLICATION FORM Organization: Give name of applicant organization Contact: Name of person to contact concerning proposal Cemetery: Give name of cemetery Size: Give dimensions of cemetery Owned or controlled by: Give name of owner of cemetery or town agency", (.fact "that"), .no, "provide access and approval for restoration project Earliest gravestone: Give earliest known or recorded date Before 1885: Total number of stones dated before 1885 Designated landmark: Is cemetery a designated landmark of the Mass", [], (.fact "provide access and approval for restoration project Earliest gravestone: Give earliest known or recorded date Before 1885: Total number of stones dated before 1885 Designated landmark: Is cemetery a designated landmark of the Mass"), .review, 306497⟩,
  -- Historical Commission, (yes) (no) Cemetery condition: Indicate whether cemeteryis abandoned, overgrown, vandalized, etc. and how many stones are broken or missing Proposed work: Circle all restoration tasks you are planning to undertake City or town acceptance of enabling act: city or town must give date of acceptance Project approval: Indicate by check mark which agencies have approved project Project funded by: Give name of agencies, foundations, or persons providing funds and give total Technical assistance: Give name of persons or organization who will provide technical assistance to project In kind contributions: List agencies, organizations, or individuals making substantial in-kind contributions (sweat equity) to project and estimated total value
  ⟨.duty, "Historical Commission, (yes) (no) Cemetery condition: Indicate whether cemeteryis abandoned, overgrown, vandalized, etc. and how many stones are broken or missing Proposed work: Circle all restoration tasks you are planning to undertake City or town acceptance of enabling act: city or town", .yes, .no, "give date of acceptance Project approval: Indicate by check mark which agencies have approved project Project funded by: Give name of agencies, foundations, or persons providing funds and give total Technical assistance: Give name of persons or organization who will provide technical assistance to project In kind contributions: List agencies, organizations, or individuals making substantial in-kind contributions (sweat equity) to project and estimated total value", [], (.fact "give date of acceptance Project approval: Indicate by check mark which agencies have approved project Project funded by: Give name of agencies, foundations, or persons providing funds and give total Technical assistance: Give name of persons or organization who will provide technical assistance to project In kind contributions: List agencies, organizations, or individuals making substantial in-kind contributions (sweat equity) to project and estimated total value"), .review, 306498⟩,
  -- REGULATORY AUTHORITY 950 CMR 41.00: M.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 950 CMR 41.00: M.", [], (.fact "REGULATORY AUTHORITY 950 CMR 41.00: M."), .nonoperative, 306499⟩,
  -- G. L. c. 272, § 73A.
  ⟨.statement, "", .yes, .no, "G. L. c. 272, § 73A.", [], (.fact "G. L. c. 272, § 73A."), .nonoperative, 306500⟩
]
def art17405 : Article := ⟨17405,"950 CMR 41.02",art17405p0⟩

-- 950 CMR 46.01 https://www.mass.gov/regulations/950-CMR-4600-post-election-audit-procedures
def art17406p0 : Array Rule := #[
  -- (1) Definitions. Terms shall have the meanings provided in M.G.L. c. 50, § 1.
  ⟨.duty, "Definitions. Terms", .yes, .no, "have the meanings provided in M.G.L. c. 50, § 1", [], (.fact "have the meanings provided in M.G.L. c. 50, § 1"), .review, 306501⟩,
  -- In addition: Audited Precinct shall mean any precinct selected under M.G.L. c. 54, § 109A(c) to be audited.
  ⟨.definition, "In addition: Audited Precinct", .yes, .no, "any precinct selected under M.G.L. c. 54, § 109A(c) to be audited", [], (.fact "any precinct selected under M.G.L. c. 54, § 109A(c) to be audited"), .review, 306502⟩,
  -- Local Election Official shall mean a city or town clerk, members of the boards of registrars or election commissioners.
  ⟨.definition, "Local Election Official", .yes, .no, "a city or town clerk, members of the boards of registrars or election commissioners", [], (.fact "a city or town clerk, members of the boards of registrars or election commissioners"), .review, 306503⟩,
  -- Secretary shall mean the Secretary of the Commonwealth or his or her designee.
  ⟨.definition, "Secretary", .yes, .no, "the Secretary of the Commonwealth or his or her designee", [], (.fact "the Secretary of the Commonwealth or his or her designee"), .review, 306504⟩,
  -- (2) Application. The procedures set forth in 950 CMR 46.00 shall apply to the administration of audits conducted following any presidential general election, except to the extent provided otherwise.
  ⟨.construction, "Application. The procedures set forth in 950 CMR 46.00", .yes, (.fact "except to the extent provided otherwise"), "apply to the administration of audits conducted following any presidential general election", [], (.fact "apply to the administration of audits conducted following any presidential general election"), .review, 306505⟩,
  -- (3) Amendment. 950 CMR 46.00 may be amended at any time in the manner provided by law.
  ⟨.permission, "Amendment. 950 CMR 46.00", .yes, .no, "be amended at any time in the manner provided by law", [], (.fact "be amended at any time in the manner provided by law"), .review, 306506⟩,
  -- Any interested person may petition the Secretary requesting the adoption, amendment, or repeal of any regulation, under M.G.L. c. 30A, § 4.
  ⟨.permission, "Any interested person", .yes, .no, "petition the Secretary requesting the adoption, amendment, or repeal of any regulation, under M.G.L. c. 30A, § 4", [], (.fact "petition the Secretary requesting the adoption, amendment, or repeal of any regulation, under M.G.L. c. 30A, § 4"), .review, 306507⟩,
  -- This petition shall be considered by the Secretary within 30 days after filing.
  ⟨.construction, "This petition", .yes, .no, "be considered by the Secretary within 30 days after filing", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "be considered by the Secretary within 30 days after filing"), .review, 306508⟩
]
def art17406 : Article := ⟨17406,"950 CMR 46.01",art17406p0⟩

-- 950 CMR 46.02 https://www.mass.gov/regulations/950-CMR-4600-post-election-audit-procedures
def art17407p0 : Array Rule := #[
  -- (1) Each precinct selected pursuant to M.G.L. c. 54, § 109A(c) shall conduct a hand-counted audit of votes cast on the day of election of:
  ⟨.duty, "Each precinct selected pursuant to M.G.L. c. 54, § 109A(c)", .yes, .no, "conduct a hand-counted audit of votes cast on the day of election of", [], (.fact "conduct a hand-counted audit of votes cast on the day of election of"), .review, 306509⟩,
  -- (a) the following races in which more than one candidate's name appears on the ballot: 1. president and vice president;
  ⟨.statement, "", .yes, .no, "(a) the following races in which more than one candidate's name appears on the ballot: 1. president and vice president;", [], (.fact "(a) the following races in which more than one candidate's name appears on the ballot: 1. president and vice president;"), .nonoperative, 306510⟩,
  -- 2. representative in congress; 3. senator in congress;
  ⟨.statement, "", .yes, .no, "2. representative in congress; 3. senator in congress;", [], (.fact "2. representative in congress; 3. senator in congress;"), .nonoperative, 306511⟩,
  -- 4. representative in the general court;
  ⟨.statement, "", .yes, .no, "4. representative in the general court;", [], (.fact "4. representative in the general court;"), .nonoperative, 306512⟩,
  -- and 5. senator in the general court.
  ⟨.statement, "", .yes, .no, "and 5. senator in the general court.", [], (.fact "and 5. senator in the general court."), .nonoperative, 306513⟩,
  -- (b) one statewide ballot question, if any appear on the ballot, chosen by random drawing.
  ⟨.statement, "", .yes, .no, "(b) one statewide ballot question, if any appear on the ballot, chosen by random drawing.", [], (.fact "(b) one statewide ballot question, if any appear on the ballot, chosen by random drawing."), .nonoperative, 306514⟩,
  -- (2) If a valid petition for a recount is made pursuant to M.G.L. c. 54, § 135 for a race subject to audit by M.G.L. c. 54, § 109A, then the votes for that race shall not be audited in any precinct named in the petition;
  ⟨.ban, "§ 135 for a race § 109A, then the votes for", (.both (.fact "If a valid petition for a recount is made pursuant to M.G.L. c. 54") (.both (.fact "subject to audit by M.G.L. c. 54") (.fact "that race"))), .no, "be audited in any precinct named in the petition", [], (.fact "be audited in any precinct named in the petition"), .review, 306515⟩,
  -- provided, however, that if an audit has commenced in a precinct where the valid petition for a recount is made, the audit in the precinct shall be stopped.
  ⟨.duty, "the audit in the precinct", (.fact "provided, however, that if an audit has commenced in a precinct where the valid petition for a recount is made"), .no, "be stopped", [], (.fact "be stopped"), .review, 306516⟩,
  -- The audit of the race in question shall proceed in any precinct selected pursuant to M.G.L. c. 54, § 109A(c) not included in the petition for a recount.
  ⟨.duty, "The audit of the race in question", .yes, .no, "proceed in any precinct selected pursuant to M.G.L. c. 54, § 109A(c) not included in the petition for a recount", [], (.fact "proceed in any precinct selected pursuant to M.G.L. c. 54, § 109A(c) not included in the petition for a recount"), .review, 306517⟩
]
def art17407 : Article := ⟨17407,"950 CMR 46.02",art17407p0⟩

-- 950 CMR 46.03 https://www.mass.gov/regulations/950-CMR-4600-post-election-audit-procedures
def art17408p0 : Array Rule := #[
  -- (1) The precincts to be audited shall be chosen in a random, publicly verifiable, non- computerized drawing supervised by the Secretary within 48 hours after polls are closed.
  ⟨.duty, "The precincts to be audited", .yes, .no, "be chosen in a random, publicly verifiable, non- computerized drawing supervised by the Secretary within 48 hours after polls are closed", [⟨"within 48 hours",.le,48,1,"hour"⟩], (.both (.fact "be chosen in a random, publicly verifiable, non- computerized drawing supervised by the Secretary") (.quantity "elapsed | within 48 hours after polls are closed" ⟨"within 48 hours",.le,48,1,"hour"⟩)), .review, 306518⟩,
  -- (2) Notice of the time and place of the drawing shall be given at least ten days before the election on the electronic website of the Secretary.
  ⟨.duty, "Notice of the time and place of the drawing", .yes, .no, "be given at least ten days before the election on the electronic website of the Secretary", [⟨"at least ten days",.ge,10,1,"day"⟩], (.fact "be given at least ten days before the election on the electronic website of the Secretary"), .review, 306519⟩,
  -- (MA REG. # 1335, Dated 3-24-17) (3) The drawing shall be fully observable to the public and representatives of each political party and shall use a procedure that can be easily understood to be random.
  ⟨.duty, "(MA REG. # 1335, Dated 3-24-17) (3) The drawing", .yes, .no, "be fully observable to the public and representatives of each political party and shall use a procedure that can be easily understood to be random", [], (.both (.fact "be fully observable to the public and representatives of each political party") (.fact "use a procedure that can be easily understood to be random")), .review, 306520⟩,
  -- (4) The number of precincts selected to be audited in this drawing shall be equal to 3% of all precincts in the commonwealth, rounded up to the next highest whole number.
  ⟨.duty, "The number of precincts selected to be audited in this drawing", .yes, .no, "be equal to 3% of all precincts in the commonwealth, rounded up to the next highest whole number", [], (.fact "be equal to 3% of all precincts in the commonwealth, rounded up to the next highest whole number"), .review, 306521⟩,
  -- (5) As soon after the drawing as is practicable, the Secretary shall notify the municipalities where one or more precincts have been selected to be audited and post the selected precincts on the website of the Secretary.
  ⟨.duty, "As soon after the drawing as is practicable, the Secretary", (.fact "where one or more precincts have been selected to be audited and post the selected precincts on the website of the Secretary"), .no, "notify the municipalities", [], (.fact "notify the municipalities"), .review, 306522⟩
]
def art17408 : Article := ⟨17408,"950 CMR 46.03",art17408p0⟩

-- 950 CMR 46.04 https://www.mass.gov/regulations/950-CMR-4600-post-election-audit-procedures
def art17409p0 : Array Rule := #[
  -- (1) Notice. The time and place of the audits in a municipality where one or more precincts selected to be audited are located shall be publicly announced no less than 24 hours prior to the commencement of the audit.
  ⟨.duty, "Notice. The time and place of the audits in a municipality", (.fact "where one or more precincts selected to be audited are located"), .no, "be publicly announced no less than 24 hours prior to the commencement of the audit", [⟨"no less than 24 hours",.ge,24,1,"hour"⟩], (.fact "be publicly announced no less than 24 hours prior to the commencement of the audit"), .review, 306523⟩,
  -- The local election official shall notify the Secretary of the time and place of the audit no less than 24 hours prior to the commencement of the audit.
  ⟨.duty, "The local election official", .yes, .no, "notify the Secretary of the time and place of the audit no less than 24 hours prior to the commencement of the audit", [], (.fact "notify the Secretary of the time and place of the audit no less than 24 hours prior to the commencement of the audit"), .review, 306524⟩
]
def art17409 : Article := ⟨17409,"950 CMR 46.04",art17409p0⟩

-- 950 CMR 46.05 https://www.mass.gov/regulations/950-CMR-4600-post-election-audit-procedures
def art17410p0 : Array Rule := #[
  -- (1) Selected Precincts. The board of registrars or election commission in a municipality where one or more precincts selected to be audited are located shall conduct the audit.
  ⟨.duty, "Selected Precincts. The board of registrars or election commission in a municipality", (.fact "where one or more precincts selected to be audited are located"), .no, "conduct the audit", [], (.fact "conduct the audit"), .review, 306525⟩,
  -- The board of registrars or election commission may employ tally clerks to count the ballots.
  ⟨.permission, "The board of registrars or election commission", .yes, .no, "employ tally clerks to count the ballots", [], (.fact "employ tally clerks to count the ballots"), .draft, 306526⟩,
  -- (2) Timing. Audits shall begin not later than two business days following the random drawing of precincts and shall continue on each successive business day or other day at the discretion of the board or commission in each municipality.
  ⟨.duty, "Timing. Audits", .yes, .no, "begin not later than two business days following the random drawing of precincts and shall continue on each successive business day or other day at the discretion of the board or commission in each municipality", [⟨"not later than two business days",.le,2,1,"business day"⟩], (.both (.fact "begin not later than two business days following the random drawing of precincts") (.fact "continue on each successive business day or other day at the discretion of the board or commission in each municipality")), .review, 306527⟩,
  -- (3) Location. The audits shall be shall be performed:
  ⟨.duty, "Location. The audits", .yes, .no, "be shall be performed", [], (.fact "be shall be performed"), .review, 306528⟩,
  -- (a) In an accessible location; and
  ⟨.statement, "", .yes, .no, "(a) In an accessible location; and", [], (.fact "(a) In an accessible location; and"), .nonoperative, 306529⟩,
  -- (b) In full public view. (4) Prior to the beginning of the audit, the local election official shall deliver to the audit location the envelopes or containers containing all records of the election, including the sealed envelopes containing the ballots cast, the original tally sheets, the envelopes containing the spoiled and unused ballots, the voting lists used at the election, the certificates issued to voters omitted from the voting list, the precinct clerk's election record, the absentee ballot envelopes and applications for such absentee ballots as were cast at the election, the lists of voters who were sent absentee ballots with the notation as to whether such ballots were cast or rejected or whether such voter voted in person, the early ballot envelopes and applications for early voting ballots by mail as were cast at the election, the lists of voters who were sent early voting ballots with the notation as to whether such ballots were cast or rejected or whether such voter voted in person at an early voting location or by mail, and the sealed envelopes containing the ballots rejected as defective.
  ⟨.duty, "In full public view. (4) Prior to the beginning of the audit, the local election official", .yes, .no, "deliver to the audit location the envelopes or containers containing all records of the election, including the sealed envelopes containing the ballots cast, the original tally sheets, the envelopes containing the spoiled and unused ballots, the voting lists used at the election, the certificates issued to voters omitted from the voting list, the precinct clerk's election record, the absentee ballot envelopes and applications for such absentee ballots as were cast at the election, the lists of voters who were sent absentee ballots with the notation as to whether such ballots were cast or rejected or whether such voter voted in person, the early ballot envelopes and applications for early voting ballots by mail as were cast at the election, the lists of voters who were sent early voting ballots with the notation as to whether such ballots were cast or rejected or whether such voter voted in person at an early voting location or by mail, and the sealed envelopes containing the ballots rejected as defective", [], (.fact "deliver to the audit location the envelopes or containers containing all records of the election, including the sealed envelopes containing the ballots cast, the original tally sheets, the envelopes containing the spoiled and unused ballots, the voting lists used at the election, the certificates issued to voters omitted from the voting list, the precinct clerk's election record, the absentee ballot envelopes and applications for such absentee ballots as were cast at the election, the lists of voters who were sent absentee ballots with the notation as to whether such ballots were cast or rejected or whether such voter voted in person, the early ballot envelopes and applications for early voting ballots by mail as were cast at the election, the lists of voters who were sent early voting ballots with the notation as to whether such ballots were cast or rejected or whether such voter voted in person at an early voting location or by mail, and the sealed envelopes containing the ballots rejected as defective"), .review, 306530⟩,
  -- (5) To conduct the audit, the board or commission shall unseal the envelopes or containers containing the ballots.
  ⟨.duty, "To conduct the audit, the board or commission", .yes, .no, "unseal the envelopes or containers containing the ballots", [], (.fact "unseal the envelopes or containers containing the ballots"), .review, 306531⟩,
  -- (a) Ballots for an audited precinct shall be separated into blocks of 50.
  ⟨.duty, "Ballots for an audited precinct", .yes, .no, "be separated into blocks of 50", [], (.fact "be separated into blocks of 50"), .review, 306532⟩,
  -- (b) Blocks of ballots shall be audited by a team of two workers, both of whom shall view each ballot.
  ⟨.duty, "Blocks of ballots", .yes, .no, "be audited by a team of two workers, both of whom shall view each ballot", [], (.fact "be audited by a team of two workers, both of whom shall view each ballot"), .review, 306533⟩,
  -- One worker shall read the votes, and the other shall record the votes on a tally sheet.
  ⟨.duty, "One worker", .yes, .no, "read the votes, and the other shall record the votes on a tally sheet", [], (.fact "read the votes, and the other shall record the votes on a tally sheet"), .review, 306534⟩,
  -- Only the worker actually marking the tally sheet shall have any marking device, which must be a red pencil or red pen.
  ⟨.duty, "Only the worker actually marking the tally sheet", .yes, .no, "have any marking device, which must be a red pencil or red pen", [], (.fact "have any marking device, which must be a red pencil or red pen"), .review, 306535⟩,
  -- (c) Each team shall receive a block of ballots, the corresponding block tally sheet, and an envelope.
  ⟨.duty, "Each team", .yes, .no, "receive a block of ballots, the corresponding block tally sheet, and an envelope", [], (.fact "receive a block of ballots, the corresponding block tally sheet, and an envelope"), .review, 306536⟩,
  -- The block tally sheet and envelope shall be marked with a block number.
  ⟨.duty, "The block tally sheet and envelope", .yes, .no, "be marked with a block number", [], (.fact "be marked with a block number"), .review, 306537⟩,
  -- (d) Tellers shall count each audited office and ballot question in its entirety before proceeding to the next ballot.
  ⟨.duty, "Tellers", .yes, .no, "count each audited office and ballot question in its entirety before proceeding to the next ballot", [], (.fact "count each audited office and ballot question in its entirety before proceeding to the next ballot"), .review, 306538⟩,
  -- They shall begin with the office at the top of the ballot, reading aloud the names of the candidates selected by the voter.
  ⟨.duty, "They", .yes, .no, "begin with the office at the top of the ballot, reading aloud the names of the candidates selected by the voter", [], (.fact "begin with the office at the top of the ballot, reading aloud the names of the candidates selected by the voter"), .review, 306539⟩,
  -- They shall continue reading each office aloud in turn in the order in which they are printed on the ballot and proceed to the selected ballot question, if any.
  ⟨.duty, "They", (.fact "if any"), .no, "continue reading each office aloud in turn in the order in which they are printed on the ballot and proceed to the selected ballot question", [], (.fact "continue reading each office aloud in turn in the order in which they are printed on the ballot and proceed to the selected ballot question"), .review, 306540⟩,
  -- They shall count all offices on one ballot and then proceed to the next.
  ⟨.duty, "They", .yes, .no, "count all offices on one ballot and then proceed to the next", [], (.fact "count all offices on one ballot and then proceed to the next"), .review, 306541⟩,
  -- They shall keep the ballots in the order counted.
  ⟨.duty, "They", .yes, .no, "keep the ballots in the order counted", [], (.fact "keep the ballots in the order counted"), .review, 306542⟩,
  -- (6) Methods of Recording Votes. Two suggested methods of tallying are:
  ⟨.statement, "", .yes, .no, "(6) Methods of Recording Votes. Two suggested methods of tallying are:", [], (.fact "(6) Methods of Recording Votes. Two suggested methods of tallying are:"), .nonoperative, 306543⟩,
  -- (a) Tellers Shall Use Red Pencil or Red Pen.
  ⟨.duty, "Tellers", .yes, .no, "Use Red Pencil or Red Pen", [], (.fact "Use Red Pencil or Red Pen"), .review, 306544⟩,
  -- A teller shall read ballot # 1 and a marker shall record all voters for selected candidate or blank in column #1.
  ⟨.duty, "A teller", .yes, .no, "read ballot # 1 and a marker shall record all voters for selected candidate or blank in column #1", [], (.fact "read ballot # 1 and a marker shall record all voters for selected candidate or blank in column #1"), .review, 306545⟩,
  -- A teller shall read ballot # 2 and a marker shall record the vote in the first vacant consecutive space on the tally sheet for that candidate.
  ⟨.duty, "A teller", .yes, .no, "read ballot # 2 and a marker shall record the vote in the first vacant consecutive space on the tally sheet for that candidate", [], (.fact "read ballot # 2 and a marker shall record the vote in the first vacant consecutive space on the tally sheet for that candidate"), .review, 306546⟩,
  -- Counting shall continue one ballot at a time working to the right using consecutive boxes as selected candidates are called until the entire stack of ballots is completely tallied.
  ⟨.duty, "Counting", .yes, .no, "continue one ballot at a time working to the right using consecutive boxes as selected candidates are called until the entire stack of ballots is completely tallied", [], (.fact "continue one ballot at a time working to the right using consecutive boxes as selected candidates are called until the entire stack of ballots is completely tallied"), .draft, 306547⟩,
  -- (b) Tellers Shall Use Red Pencil or Red Pen.
  ⟨.duty, "Tellers", .yes, .no, "Use Red Pencil or Red Pen", [], (.fact "Use Red Pencil or Red Pen"), .review, 306548⟩
]
def art17410p1 : Array Rule := #[
  -- A teller shall record votes in the space corresponding to the order in which the ballot appears in the block.
  ⟨.duty, "A teller", .yes, .no, "record votes in the space corresponding to the order in which the ballot appears in the block", [], (.fact "record votes in the space corresponding to the order in which the ballot appears in the block"), .draft, 306549⟩,
  -- A teller shall read ballot # 1, and a marker shall record all votes for selected candidates or blanks in column # 1.
  ⟨.duty, "A teller", .yes, .no, "read ballot # 1, and a marker shall record all votes for selected candidates or blanks in column # 1", [], (.fact "read ballot # 1, and a marker shall record all votes for selected candidates or blanks in column # 1"), .review, 306550⟩,
  -- A teller shall read ballot # 2 and a marker shall record all votes for elected candidates or blanks in column # 2.
  ⟨.duty, "A teller", .yes, .no, "read ballot # 2 and a marker shall record all votes for elected candidates or blanks in column # 2", [], (.fact "read ballot # 2 and a marker shall record all votes for elected candidates or blanks in column # 2"), .review, 306551⟩,
  -- Counting shall continue one ballot at a time working to the right using the box corresponding to the order of the ballot within the block.
  ⟨.duty, "Counting", .yes, .no, "continue one ballot at a time working to the right using the box corresponding to the order of the ballot within the block", [], (.fact "continue one ballot at a time working to the right using the box corresponding to the order of the ballot within the block"), .draft, 306552⟩,
  -- (c) If a voter does not cast a vote for a candidate or question, that vote for that office or question is tallied as a blank.
  ⟨.statement, "", .yes, .no, "(c) If a voter does not cast a vote for a candidate or question, that vote for that office or question is tallied as a blank.", [], (.fact "(c) If a voter does not cast a vote for a candidate or question, that vote for that office or question is tallied as a blank."), .nonoperative, 306553⟩,
  -- If the voter has marked more than one vote indicator for any office or question, the vote for that specific office or question is tallied as an overvote.
  ⟨.statement, "", .yes, .no, "If the voter has marked more than one vote indicator for any office or question, the vote for that specific office or question is tallied as an overvote.", [], (.fact "If the voter has marked more than one vote indicator for any office or question, the vote for that specific office or question is tallied as an overvote."), .nonoperative, 306554⟩,
  -- Each vote for an office shall be recorded either in a candidate space, a space for blanks or an overvote space on the tally sheet.
  ⟨.duty, "Each vote for an office", .yes, .no, "be recorded either in a candidate space, a space for blanks or an overvote space on the tally sheet", [], (.fact "be recorded either in a candidate space, a space for blanks or an overvote space on the tally sheet"), .review, 306555⟩,
  -- Each vote for a ballot question shall be recorded either in a yes space, a no space, a blank space or an overvote space on the tally sheet.
  ⟨.duty, "Each vote for a ballot question", .yes, .no, "be recorded either in a yes space, a no space, a blank space or an overvote space on the tally sheet", [], (.fact "be recorded either in a yes space, a no space, a blank space or an overvote space on the tally sheet"), .review, 306556⟩,
  -- (7) Voter Intent Shall Be the Standard for Counting Votes.
  ⟨.construction, "Voter Intent", .yes, .no, "Be the Standard for Counting Votes", [], (.fact "Be the Standard for Counting Votes"), .review, 306557⟩,
  -- (a) If the marks on the ballot fairly indicate the voter's intent, the vote should be counted in accordance with that intent, as long as the voter has essentially complied with the election laws.
  ⟨.procedure, "the vote", (.fact "If the marks on the ballot fairly indicate the voter's intent"), .no, "be counted in accordance with that intent, as long as the voter has essentially complied with the election laws", [], (.fact "be counted in accordance with that intent, as long as the voter has essentially complied with the election laws"), .review, 306558⟩,
  -- If the ballot is marked in a way that leaves the intent of the voter unclear, the vote should not be counted and tallied as a blank.
  ⟨.purpose, "", (.fact "If the ballot is marked in a way that leaves the"), .no, "the voter unclear, the vote should not be counted and tallied as a blank", [], (.fact "the voter unclear, the vote should not be counted and tallied as a blank"), .review, 306559⟩,
  -- (b) Individuals charged with tabulating votes during the audit shall disregard the omission or inaccuracy of initials, the omission, inaccuracy or misspelling of given names and the misspelling of surnames if the intent of the voter to express a preference for any particular individual can be ascertained.
  ⟨.duty, "Individuals charged with tabulating votes during the audit", (.fact "if the intent of the voter to express a preference for any particular individual can be ascertained"), .no, "disregard the omission or inaccuracy of initials, the omission, inaccuracy or misspelling of given names and the misspelling of surnames", [], (.fact "disregard the omission or inaccuracy of initials, the omission, inaccuracy or misspelling of given names and the misspelling of surnames"), .review, 306560⟩,
  -- (c) Individuals charged with tabulating votes during the audit shall record the number of votes for each contest for which voter intent is discernible but that are not marked by the voter according to the instructions provided to the voters under M.G.L. c. 54, § 48.
  ⟨.duty, "Individuals charged with tabulating votes during the audit", .yes, .no, "record the number of votes for each contest for which voter intent is discernible but that are not marked by the voter according to the instructions provided to the voters under M.G.L. c. 54, § 48", [], (.fact "record the number of votes for each contest for which voter intent is discernible but that are not marked by the voter according to the instructions provided to the voters under M.G.L. c. 54, § 48"), .draft, 306561⟩,
  -- They may include additional explanatory notes related thereto including, but not limited to, the way in which the markings for candidates and questions on the ballot were made.
  ⟨.permission, "They", .yes, .no, "include additional explanatory notes related thereto including, but not limited to, the way in which the markings for candidates and questions on the ballot were made", [], (.fact "include additional explanatory notes related thereto including, but not limited to, the way in which the markings for candidates and questions on the ballot were made"), .review, 306562⟩,
  -- (d) If the tally clerk is unable to determine the intent of the voter, the board of registrars shall decide the intent.
  ⟨.duty, "the board of registrars", (.fact "If the tally clerk is unable to determine the intent of the voter"), .no, "decide the intent", [], (.fact "decide the intent"), .draft, 306563⟩,
  -- (8) After the block has been counted and tallied, the tellers shall record the total number of tally marks in each line for each candidate for each office.
  ⟨.duty, "the tellers", (.fact "After the block has been counted and tallied"), .no, "record the total number of tally marks in each line for each candidate for each office", [], (.fact "record the total number of tally marks in each line for each candidate for each office"), .review, 306564⟩,
  -- They shall total all candidate votes, blank votes and overvotes in each office and for the selected ballot question.
  ⟨.duty, "They", .yes, .no, "total all candidate votes, blank votes and overvotes in each office and for the selected ballot question", [], (.fact "total all candidate votes, blank votes and overvotes in each office and for the selected ballot question"), .review, 306565⟩,
  -- (9) The votes for each candidate and office shall be counted, tabulated and entered on official audit report forms provided by the Secretary.
  ⟨.duty, "The votes for each candidate and office", .yes, .no, "be counted, tabulated and entered on official audit report forms provided by the Secretary", [], (.fact "be counted, tabulated and entered on official audit report forms provided by the Secretary"), .review, 306566⟩
]
def art17410 : Article := ⟨17410,"950 CMR 46.05",(art17410p0 ++ art17410p1)⟩

-- 950 CMR 46.06 https://www.mass.gov/regulations/950-CMR-4600-post-election-audit-procedures
def art17411p0 : Array Rule := #[
  -- (1) When the audit is complete, the board or commission shall enclose all the ballots in their proper envelopes or containers, secure each envelope or container with a seal and certify upon each envelope or container that it has been opened and again sealed in conformity to law.
  ⟨.duty, "the board or commission", (.both (.fact "When the audit is complete") (.fact "upon each envelope or container that it has been opened and again sealed in conformity to law")), .no, "enclose all the ballots in their proper envelopes or containers, secure each envelope or container with a seal and certify", [], (.fact "enclose all the ballots in their proper envelopes or containers, secure each envelope or container with a seal and certify"), .review, 306567⟩,
  -- (2) Upon completion of the audit in each municipality, the board of registrars or election commission shall record each race audited in each precinct on a separate audit report form provided by the Secretary.
  ⟨.duty, "the board of registrars or election commission", (.fact "Upon completion of the audit in each municipality"), .no, "record each race audited in each precinct on a separate audit report form provided by the Secretary", [], (.fact "record each race audited in each precinct on a separate audit report form provided by the Secretary"), .draft, 306568⟩,
  -- (3) The registrars or commissioners shall submit the completed audit report forms to the Secretary not later than 14 calendar days following the election.
  ⟨.duty, "The registrars or commissioners", .yes, .no, "submit the completed audit report forms to the Secretary not later than 14 calendar days following the election", [⟨"not later than 14 calendar days",.le,14,1,"calendar day"⟩], (.both (.fact "submit the completed audit report forms to the Secretary") (.quantity "elapsed | not later than 14 calendar days following the election" ⟨"not later than 14 calendar days",.le,14,1,"calendar day"⟩)), .review, 306569⟩,
  -- (4) An audit report form shall provide for the entry of:
  ⟨.duty, "An audit report form", .yes, .no, "provide for the entry of", [], (.fact "provide for the entry of"), .review, 306570⟩,
  -- (a) the number of votes for each candidate or each yes and no vote and the blank votes and over-votes as recorded in the audit hand count;
  ⟨.statement, "", .yes, .no, "(a) the number of votes for each candidate or each yes and no vote and the blank votes and over-votes as recorded in the audit hand count;", [], (.fact "(a) the number of votes for each candidate or each yes and no vote and the blank votes and over-votes as recorded in the audit hand count;"), .nonoperative, 306571⟩,
  -- (b) the election night tallies reported for each candidate or each yes and no vote and the blank votes for the same ballots that were counted in the audit;
  ⟨.statement, "", .yes, .no, "(b) the election night tallies reported for each candidate or each yes and no vote and the blank votes for the same ballots that were counted in the audit;", [], (.fact "(b) the election night tallies reported for each candidate or each yes and no vote and the blank votes for the same ballots that were counted in the audit;"), .nonoperative, 306572⟩,
  -- (c) the differences between the audit hand count results and the election night tallies for each candidate, yes and no question and blank votes excepting the overvotes;
  ⟨.statement, "", .yes, .no, "(c) the differences between the audit hand count results and the election night tallies for each candidate, yes and no question and blank votes excepting the overvotes;", [], (.fact "(c) the differences between the audit hand count results and the election night tallies for each candidate, yes and no question and blank votes excepting the overvotes;"), .nonoperative, 306573⟩,
  -- (d) the number of votes for each contest for which voter intent is discernible but that are not marked by the voter according to the instructions provided to the voters under M.G.L. c. 54, § 48 and any explanatory notes related thereto;
  ⟨.statement, "", .yes, .no, "(d) the number of votes for each contest for which voter intent is discernible but that are not marked by the voter according to the instructions provided to the voters under M.G.L. c. 54, § 48 and any explanatory notes related thereto;", [], (.fact "(d) the number of votes for each contest for which voter intent is discernible but that are not marked by the voter according to the instructions provided to the voters under M.G.L. c. 54, § 48 and any explanatory notes related thereto;"), .nonoperative, 306574⟩,
  -- and (e) any additional notes on perceived causes of discrepancies.
  ⟨.statement, "", .yes, .no, "and (e) any additional notes on perceived causes of discrepancies.", [], (.fact "and (e) any additional notes on perceived causes of discrepancies."), .nonoperative, 306575⟩
]
def art17411 : Article := ⟨17411,"950 CMR 46.06",art17411p0⟩

-- 950 CMR 46.07 https://www.mass.gov/regulations/950-CMR-4600-post-election-audit-procedures
def art17412p0 : Array Rule := #[
  -- If there is a discrepancy between the results reached pursuant to an audit and originally reported tallies, the hand count of the official paper ballots conducted pursuant to the audit shall be the official vote of record and the board of registrars or election commission shall amend each precinct tally sheet, official return book and check list delivered to the office of the registrars.
  ⟨.construction, "the hand count of the official paper ballots conducted pursuant to the audit", (.fact "If there is a discrepancy between the results reached pursuant to an audit and originally reported tallies"), .no, "be the official vote of record and the board of registrars or election commission shall amend each precinct tally sheet, official return book and check list delivered to the office of the registrars", [], (.fact "be the official vote of record and the board of registrars or election commission shall amend each precinct tally sheet, official return book and check list delivered to the office of the registrars"), .review, 306576⟩
]
def art17412 : Article := ⟨17412,"950 CMR 46.07",art17412p0⟩

-- 950 CMR 46.08 https://www.mass.gov/regulations/950-CMR-4600-post-election-audit-procedures
def art17413p0 : Array Rule := #[
  -- (1) If there is a discrepancy between the results reached in a precinct pursuant to an audit and the originally reported tallies in that precinct in any audited race or any audited ballot question that reasonably leads to doubt about the outcome of the election or systemic failure to accurately count ballots, the Secretary may order audits of additional precincts, offices or ballot questions as shall be necessary to ensure that the outcome of the election is accurate and that the cause of the systemic failure is identified.
  ⟨.permission, "the Secretary", (.fact "If there is a discrepancy between the results reached in a precinct pursuant to an audit and the originally reported tallies in that precinct in any audited race or any audited ballot question that reasonably leads to doubt about the outcome of the election or systemic failure to accurately count ballots"), .no, "order audits of additional precincts, offices or ballot questions as shall be necessary to ensure that the outcome of the election is accurate and that the cause of the systemic failure is identified", [], (.fact "order audits of additional precincts, offices or ballot questions as shall be necessary to ensure that the outcome of the election is accurate and that the cause of the systemic failure is identified"), .review, 306577⟩,
  -- (2) Any additional precinct audits ordered by the Secretary shall be performed and completed according to a schedule and notice set by the Secretary and conducted in the same manner set out in 950 CMR 46.00.
  ⟨.duty, "Any additional precinct audits ordered by the Secretary", .yes, .no, "be performed and completed according to a schedule and notice set by the Secretary and conducted in the same manner set out in 950 CMR 46.00", [], (.fact "be performed and completed according to a schedule and notice set by the Secretary and conducted in the same manner set out in 950 CMR 46.00"), .review, 306578⟩
]
def art17413 : Article := ⟨17413,"950 CMR 46.08",art17413p0⟩

-- 950 CMR 46.09 https://www.mass.gov/regulations/950-CMR-4600-post-election-audit-procedures
def art17414p0 : Array Rule := #[
  -- (1) Upon receipt of the results of the audit, the Secretary shall make information in the audit reports publicly available on a precinct-by-precinct basis as soon as practicable, but not later than ten days after receipt of the audit report form, in both human and machine readable formats, such as a spreadsheet or comma-separated-value file.
  ⟨.duty, "the Secretary", (.fact "Upon receipt of the results of the audit"), .no, "make information in the audit reports publicly available on a precinct-by-precinct basis as soon as practicable, but not later than ten days after receipt of the audit report form, in both human and machine readable formats, such as a spreadsheet or comma-separated-value file", [⟨"not later than ten days",.le,10,1,"day"⟩], (.fact "make information in the audit reports publicly available on a precinct-by-precinct basis as soon as practicable, but not later than ten days after receipt of the audit report form, in both human and machine readable formats, such as a spreadsheet or comma-separated-value file"), .review, 306579⟩,
  -- This information shall also be posted on the electronic website of the Secretary.
  ⟨.duty, "This information", .yes, .no, "also be posted on the electronic website of the Secretary", [], (.fact "also be posted on the electronic website of the Secretary"), .draft, 306580⟩,
  -- (2) The Secretary shall publish the results of the audit in the report required by M.G.L. c. 54, § 133 or in some other document in which the results of the audit may easily be compared with the number of votes originally reported for each candidate for election for which an audit was conducted in accordance with law.
  ⟨.duty, "The Secretary", .yes, .no, "publish the results of the audit in the report required by M.G.L. c. 54, § 133 or in some other document in which the results of the audit may easily be compared with the number of votes originally reported for each candidate for election for which an audit was conducted in accordance with law", [], (.fact "publish the results of the audit in the report required by M.G.L. c. 54, § 133 or in some other document in which the results of the audit may easily be compared with the number of votes originally reported for each candidate for election for which an audit was conducted in accordance with law"), .review, 306581⟩,
  -- (3) The audit and publication of the results shall be completed prior to the time the Commonwealth shall make a final determination concerning the appointment of its presidential electors.
  ⟨.duty, "The audit and publication of the results", .yes, .no, "be completed prior to the time the Commonwealth shall make a final determination concerning the appointment of its presidential electors", [], (.fact "be completed prior to the time the Commonwealth shall make a final determination concerning the appointment of its presidential electors"), .review, 306582⟩,
  -- REGULATORY AUTHORITY 950 CMR 46.00: M.G.L. c. 54, § 109A.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 950 CMR 46.00: M.G.L. c. 54, § 109A.", [], (.fact "REGULATORY AUTHORITY 950 CMR 46.00: M.G.L. c. 54, § 109A."), .nonoperative, 306583⟩
]
def art17414 : Article := ⟨17414,"950 CMR 46.09",art17414p0⟩

-- 950 CMR 47.01 https://www.mass.gov/regulations/950-CMR-4700-early-voting-procedures
def art17415p0 : Array Rule := #[
  -- (1) The terms in 950 CMR 47.00 shall have the meanings provided in M.G.L. c. 50, § 1.
  ⟨.duty, "The terms in 950 CMR 47.00", .yes, .no, "have the meanings provided in M.G.L. c. 50, § 1", [], (.fact "have the meanings provided in M.G.L. c. 50, § 1"), .review, 306584⟩,
  -- In addition: Application. 950 CMR 47.00 applies to all state elections, except to the extent provided otherwise.
  ⟨.scope, "In addition: Application. 950 CMR 47.00", .yes, (.fact "except to the extent provided otherwise"), "all state elections", [], (.fact "all state elections"), .review, 306585⟩,
  -- Centralized Tabulation Facility. A location designated by the local election official at least 21 days before Election Day for the tabulation of early voting ballots received before Election Day.
  ⟨.definition, "Centralized Tabulation Facility", .yes, .no, "A location designated by the local election official at least 21 days before Election Day for the tabulation of early voting ballots received before Election Day", [⟨"at least 21 days",.ge,21,1,"day"⟩], (.fact "A location designated by the local election official at least 21 days before Election Day for the tabulation of early voting ballots received before Election Day"), .review, 306586⟩,
  -- Local Election Official. A city or town clerk, members of the boards of registrars or election commissioners.
  ⟨.definition, "Local Election Official", .yes, .no, "A city or town clerk, members of the boards of registrars or election commissioners", [], (.fact "A city or town clerk, members of the boards of registrars or election commissioners"), .review, 306587⟩,
  -- Secretary. Secretary of the Commonwealth.
  ⟨.statement, "", .yes, .no, "Secretary. Secretary of the Commonwealth.", [], (.fact "Secretary. Secretary of the Commonwealth."), .nonoperative, 306588⟩,
  -- (2) Any interested person may petition the Secretary requesting the adoption, amendment, or repeal of any regulation, under M.G.L. c. 30A, § 4.
  ⟨.permission, "Any interested person", .yes, .no, "petition the Secretary requesting the adoption, amendment, or repeal of any regulation, under M.G.L. c. 30A, § 4", [], (.fact "petition the Secretary requesting the adoption, amendment, or repeal of any regulation, under M.G.L. c. 30A, § 4"), .review, 306589⟩,
  -- This petition shall be considered by the Secretary within 30 days after filing.
  ⟨.construction, "This petition", .yes, .no, "be considered by the Secretary within 30 days after filing", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "be considered by the Secretary within 30 days after filing"), .review, 306590⟩
]
def art17415 : Article := ⟨17415,"950 CMR 47.01",art17415p0⟩

-- 950 CMR 47.02 https://www.mass.gov/regulations/950-CMR-4700-early-voting-procedures
def art17416p0 : Array Rule := #[
  -- Qualified voters may vote early in person at a designated early voting location or by mail.
  ⟨.permission, "Qualified voters", .yes, .no, "vote early in person at a designated early voting location or by mail", [], (.fact "vote early in person at a designated early voting location or by mail"), .review, 306591⟩,
  -- A voter may only vote early by mail or at an early voting location for the city or town in which he or she is registered to vote.
  ⟨.permission, "A voter", .yes, .no, "only vote early by mail or at an early voting location for the city or town in which he or she is registered to vote", [], (.fact "only vote early by mail or at an early voting location for the city or town in which he or she is registered to vote"), .review, 306592⟩
]
def art17416 : Article := ⟨17416,"950 CMR 47.02",art17416p0⟩

-- 950 CMR 47.03 https://www.mass.gov/regulations/950-CMR-4700-early-voting-procedures
def art17417p0 : Array Rule := #[
  -- (1) The voting period for early voting shall run from the 11th business day preceding the general election until the close of business on the business day preceding the business day before the election;
  ⟨.duty, "The voting period for early voting", .yes, .no, "run from the 11th business day preceding the general election until the close of business on the business day preceding the business day before the election", [], (.fact "run from the 11th business day preceding the general election until the close of business on the business day preceding the business day before the election"), .review, 306593⟩,
  -- provided, however, that if the 11th business day before the election falls on a legal holiday the early voting period shall begin on the first business day prior to the legal holiday.
  ⟨.duty, "", (.fact "provided, however, that if the 11th business day before the election falls on a legal holiday the early voting period"), .no, "begin on the first business day prior to the legal holiday", [], (.fact "begin on the first business day prior to the legal holiday"), .review, 306594⟩,
  -- (2) Early voting shall be conducted during the usual business hours of each local election official.
  ⟨.duty, "Early voting", .yes, .no, "be conducted during the usual business hours of each local election official", [], (.fact "be conducted during the usual business hours of each local election official"), .review, 306595⟩,
  -- A city or town may, in its discretion, provide for additional early voting hours beyond the hours required by 950 CMR 47.03, including weekend hours.
  ⟨.permission, "A city or town", .yes, .no, "in its discretion, provide for additional early voting hours beyond the hours required by 950 CMR 47.03, including weekend hours", [], (.fact "in its discretion, provide for additional early voting hours beyond the hours required by 950 CMR 47.03, including weekend hours"), .review, 306596⟩,
  -- (MA REG. # 1320, Dated 8-29-16)
  ⟨.statement, "", .yes, .no, "(MA REG. # 1320, Dated 8-29-16)", [], (.fact "(MA REG. # 1320, Dated 8-29-16)"), .nonoperative, 306597⟩
]
def art17417 : Article := ⟨17417,"950 CMR 47.03",art17417p0⟩

-- 950 CMR 47.04 https://www.mass.gov/regulations/950-CMR-4700-early-voting-procedures
def art17418p0 : Array Rule := #[
  -- (1) Each city and town shall establish one or more early voting sites that shall include the election office for the city or town or other suitable location within the building in which the election office is located;
  ⟨.duty, "Each city and town", .yes, .no, "establish one or more early voting sites that shall include the election office for the city or town or other suitable location within the building in which the election office is located", [], (.fact "establish one or more early voting sites that shall include the election office for the city or town or other suitable location within the building in which the election office is located"), .review, 306598⟩,
  -- provided however, that if the city or town determines that the office is unavailable within the building or unsuitable for early voting, the local election officials of each city or town shall identify and provide for an alternative, centrally-located, suitable and convenient public building within each city or town as an early voting site.
  ⟨.duty, "provided however", (.both (.fact "if the city or town determines that the office is unavailable within the building or unsuitable for early voting") (.fact "that the local election officials of each city or town")), .no, "identify and provide for an alternative, centrally-located, suitable and convenient public building within each city or town as an early voting site", [], (.fact "identify and provide for an alternative, centrally-located, suitable and convenient public building within each city or town as an early voting site"), .review, 306599⟩,
  -- (2) The designation of an early voting site shall be made not less than 14 days prior to the beginning of the early voting period.
  ⟨.duty, "The designation of an early voting site", .yes, .no, "be made not less than 14 days prior to the beginning of the early voting period", [⟨"not less than 14 days",.ge,14,1,"day"⟩], (.fact "be made not less than 14 days prior to the beginning of the early voting period"), .review, 306600⟩,
  -- (a) Not less than seven days prior to the beginning of the early voting period and at least once during the early voting period, the local election officials shall publish the location of the early voting sites as well as the applicable dates and hours.
  ⟨.duty, "Not less than seven days prior to the beginning of the early voting period and at least once during the early voting period, the local election officials", .yes, .no, "publish the location of the early voting sites as well as the applicable dates and hours", [⟨"Not less than seven days",.ge,7,1,"day"⟩], (.fact "publish the location of the early voting sites as well as the applicable dates and hours"), .review, 306601⟩,
  -- (b) Notice shall be published in every newspaper listed for the city or town in the New England Newspaper & Press Association and shall be conspicuously posted in the office of the local election official or on the principal bulletin board of each city or town, on any other public building considered necessary, on the city or town's website, if any, and on the website of the Secretary.
  ⟨.duty, "Notice", (.fact "if any, and on the website of the Secretary"), .no, "be published in every newspaper listed for the city or town in the New England Newspaper & Press Association and shall be conspicuously posted in the office of the local election official or on the principal bulletin board of each city or town, on any other public building considered necessary, on the city or town's website", [], (.both (.fact "be published in every newspaper listed for the city or town in the New England Newspaper & Press Association") (.fact "be conspicuously posted in the office of the local election official or on the principal bulletin board of each city or town, on any other public building considered necessary, on the city or town's website")), .review, 306602⟩,
  -- (c) Local election officials must provide the Secretary with the designated early voting locations, including addresses and hours, within two business days of designation.
  ⟨.duty, "Local election officials", .yes, .no, "provide the Secretary with the designated early voting locations, including addresses and hours, within two business days of designation", [⟨"within two business days",.le,2,1,"business day"⟩], (.fact "provide the Secretary with the designated early voting locations, including addresses and hours, within two business days of designation"), .review, 306603⟩,
  -- (3) If city or town hall is not designated as an early voting site, the notice provided to the Secretary must contain a statement certifying that the city or town hall is unsuitable or unavailable.
  ⟨.duty, "the notice provided to the Secretary", (.fact "If city or town hall is not designated as an early voting site"), .no, "contain a statement certifying that the city or town hall is unsuitable or unavailable", [], (.fact "contain a statement certifying that the city or town hall is unsuitable or unavailable"), .review, 306604⟩,
  -- A city or town may also provide for additional early voting sites at the discretion of the local election officials for that city or town.
  ⟨.permission, "A city or town", .yes, .no, "also provide for additional early voting sites at the discretion of the local election officials for that city or town", [], (.fact "also provide for additional early voting sites at the discretion of the local election officials for that city or town"), .review, 306605⟩,
  -- (a) Any proposed additional early voting site must be determined at least 14 days before the start of the early voting period and notice of such determination must be sent within two business days to the Secretary.
  ⟨.duty, "Any proposed additional early voting site", .yes, .no, "be determined at least 14 days before the start of the early voting period and notice of such determination must be sent within two business days to the Secretary", [⟨"at least 14 days",.ge,14,1,"day"⟩, ⟨"within two business days",.le,2,1,"business day"⟩], (.fact "be determined at least 14 days before the start of the early voting period and notice of such determination must be sent within two business days to the Secretary"), .review, 306606⟩,
  -- (b) The notice shall contain the name of the approved additional early voting site, the address, a statement certifying that the location complies with the accessibility regulations set forth in 950 CMR 51.00: Polling Place Accessibility for Elderly and Handicapped Voters and the dates and hours at which early voting will be conducted at this location.
  ⟨.duty, "The notice", .yes, .no, "contain the name of the approved additional early voting site, the address, a statement certifying that the location complies with the accessibility regulations set forth in 950 CMR 51.00: Polling Place Accessibility for Elderly and Handicapped Voters and the dates and hours at which early voting will be conducted at this location", [], (.fact "contain the name of the approved additional early voting site, the address, a statement certifying that the location complies with the accessibility regulations set forth in 950 CMR 51.00: Polling Place Accessibility for Elderly and Handicapped Voters and the dates and hours at which early voting will be conducted at this location"), .review, 306607⟩,
  -- (4) Each early voting site shall be accessible to persons with disabilities in accordance with the provisions of 950 CMR 51.00: Polling Place Accessibility for Elderly and Handicapped Voters and must be equipped with an accessible marking unit.
  ⟨.duty, "Each early voting site", .yes, .no, "be accessible to persons with disabilities in accordance with the provisions of 950 CMR 51.00: Polling Place Accessibility for Elderly and Handicapped Voters and must be equipped with an accessible marking unit", [], (.both (.fact "be accessible to persons with disabilities in accordance with the provisions of 950 CMR 51.00: Polling Place Accessibility for Elderly and Handicapped Voters") (.fact "be equipped with an accessible marking unit")), .review, 306608⟩,
  -- (5) Each early voting location must be suitably equipped to provide an early voter with sufficient privacy to mark their ballot.
  ⟨.duty, "Each early voting location", .yes, .no, "be suitably equipped to provide an early voter with sufficient privacy to mark their ballot", [], (.fact "be suitably equipped to provide an early voter with sufficient privacy to mark their ballot"), .review, 306609⟩
]
def art17418 : Article := ⟨17418,"950 CMR 47.04",art17418p0⟩

-- 950 CMR 47.05 https://www.mass.gov/regulations/950-CMR-4700-early-voting-procedures
def art17419p0 : Array Rule := #[
  -- Local election officials shall designate sufficient staffing for the orderly administration of early voting for each early voting site.
  ⟨.duty, "Local election officials", .yes, .no, "designate sufficient staffing for the orderly administration of early voting for each early voting site", [], (.fact "designate sufficient staffing for the orderly administration of early voting for each early voting site"), .draft, 306610⟩,
  -- The requirements of M.G.L. c. 54, §§ 11 and 12 shall not apply to early voting locations.
  ⟨.exceptionRule, "The requirements of M.G.L. c. 54, §§ 11 and 12", .yes, .no, "to early voting locations", [], (.fact "to early voting locations"), .draft, 306611⟩
]
def art17419 : Article := ⟨17419,"950 CMR 47.05",art17419p0⟩

-- 950 CMR 47.06 https://www.mass.gov/regulations/950-CMR-4700-early-voting-procedures
def art17420p0 : Array Rule := #[
  -- (1) At least 21 days prior to each biennial state election, the Secretary shall deliver to each city or town, in quantities as the Secretary determines necessary, the following papers:
  ⟨.duty, "the Secretary", (.fact "At least 21 days prior to each biennial state election"), .no, "deliver to each city or town, in quantities as the Secretary determines necessary, the following papers", [⟨"At least 21 days",.ge,21,1,"day"⟩], (.fact "deliver to each city or town, in quantities as the Secretary determines necessary, the following papers"), .review, 306612⟩,
  -- (a) official early voting ballots, similar to the official ballot to be used at the election;
  ⟨.statement, "", .yes, .no, "(a) official early voting ballots, similar to the official ballot to be used at the election;", [], (.fact "(a) official early voting ballots, similar to the official ballot to be used at the election;"), .nonoperative, 306613⟩,
  -- and (b) envelopes of sufficient size to contain the early voting ballots bearing on their reverse the voter's affidavit in compliance with the requirements of M.G.L. c. 54, § 25B(j), hereinafter referred to as the "affidavit envelope."
  ⟨.statement, "", .yes, .no, "and (b) envelopes of sufficient size to contain the early voting ballots bearing on their reverse the voter's affidavit in compliance with the requirements of M.G.L. c. 54, § 25B(j), hereinafter referred to as the \"affidavit envelope.\"", [], (.fact "and (b) envelopes of sufficient size to contain the early voting ballots bearing on their reverse the voter's affidavit in compliance with the requirements of M.G.L. c. 54, § 25B(j), hereinafter referred to as the \"affidavit envelope.\""), .nonoperative, 306614⟩,
  -- (2) The Secretary shall provide electronic files of early voting applications to local election officials for use in the early voting process.
  ⟨.duty, "The Secretary", .yes, .no, "provide electronic files of early voting applications to local election officials for use in the early voting process", [], (.fact "provide electronic files of early voting applications to local election officials for use in the early voting process"), .draft, 306615⟩,
  -- Local election officials may develop their own applications and/or accept any written request submitted from a registered voter for early voting purposes.
  ⟨.permission, "Local election officials", .yes, .no, "develop their own applications and/or accept any written request submitted from a registered voter for early voting purposes", [], (.fact "develop their own applications and/or accept any written request submitted from a registered voter for early voting purposes"), .review, 306616⟩
]
def art17420 : Article := ⟨17420,"950 CMR 47.06",art17420p0⟩

-- 950 CMR 47.07 https://www.mass.gov/regulations/950-CMR-4700-early-voting-procedures
def art17421p0 : Array Rule := #[
  -- (1) Any qualified voter wanting to vote early by mail may file with his or her local election official an application for an early voting ballot.
  ⟨.permission, "Any qualified voter wanting to vote early by mail", .yes, .no, "file with his or her local election official an application for an early voting ballot", [], (.fact "file with his or her local election official an application for an early voting ballot"), .review, 306617⟩,
  -- (2) Any form of written communication evidencing a desire to have an early voting ballot be sent for use for voting at an election shall be given the same effect as an application made in the form prescribed by the Secretary.
  ⟨.duty, "Any form of written communication evidencing a desire to have an early voting ballot be sent for use for voting at an election", .yes, .no, "be given the same effect as an application made in the form prescribed by the Secretary", [], (.fact "be given the same effect as an application made in the form prescribed by the Secretary"), .review, 306618⟩,
  -- (3) No application shall be deemed to be seasonably filed unless it is received in the office of the local election official before noon on the last day of the early voting period as prescribed in M.G.L. c. 54, § 25B(c).
  ⟨.construction, "No application", .yes, (.fact "unless it is received in the office of the local election official before noon on the last day of the early voting period as prescribed in M.G.L. c. 54, § 25B(c)"), "shall be deemed to be seasonably filed", [], (.fact "shall be deemed to be seasonably filed"), .review, 306619⟩
]
def art17421 : Article := ⟨17421,"950 CMR 47.07",art17421p0⟩

-- 950 CMR 47.08 https://www.mass.gov/regulations/950-CMR-4700-early-voting-procedures
def art17422p0 : Array Rule := #[
  -- (1) If an application for an official early voting ballot is received by the local election official from a qualified voter containing an original signature of said voter, the local election official shall cause to be placed on the voting lists prepared as required by M.G.L. c. 51, § 60, opposite the name of each voter on whose application such certificate has been so executed, the letters EV.
  ⟨.duty, "the local election official", (.fact "If an application for an official early voting ballot is received by the local election official from a qualified voter containing an original signature of said voter"), .no, "cause to be placed on the voting lists prepared as required by M.G.L. c. 51, § 60, opposite the name of each voter on whose application such certificate has been so executed, the letters EV", [], (.fact "cause to be placed on the voting lists prepared as required by M.G.L. c. 51, § 60, opposite the name of each voter on whose application such certificate has been so executed, the letters EV"), .draft, 306620⟩,
  -- (2) If the local election official finds the person signing the application not to be a duly registered voter, the local election official shall send him or her written notice to that effect and shall preserve the application during the time fixed by law for the preservation of ballots cast in the coming election, after which time said application shall be destroyed.
  ⟨.duty, "the local election official", (.fact "If the local election official finds the person signing the application not to be a duly registered voter"), .no, "send him or her written notice to that effect and shall preserve the application during the time fixed by law for the preservation of ballots cast in the coming election, after which time said application shall be destroyed", [], (.fact "send him or her written notice to that effect and shall preserve the application during the time fixed by law for the preservation of ballots cast in the coming election, after which time said application shall be destroyed"), .review, 306621⟩,
  -- (3) If the name and address of a voter applying to vote early appears on the voting list as an inactive voter, the local election official shall allow such inactive voter to vote upon written affirmation by the inactive voter of his or her current and continuous residence in the municipality or residence in the municipality within the previous six months, signed under the penalties of perjury.
  ⟨.duty, "the local election official", (.both (.fact "If the name and address of a voter applying to vote early appears on the voting list as an inactive voter") (.fact "upon written affirmation by the inactive voter of his or her current and continuous residence in the municipality or residence in the municipality within the previous six months, signed under the penalties of perjury")), .no, "allow such inactive voter to vote", [], (.fact "allow such inactive voter to vote"), .review, 306622⟩,
  -- Such written affirmation shall be preserved with the voting records, and such inactive voter shall be restored to the active voting list at his or her current residence, without requiring further action by the person.
  ⟨.duty, "Such written affirmation", .yes, .no, "be preserved with the voting records, and such inactive voter shall be restored to the active voting list at his or her current residence, without requiring further action by the person", [], (.fact "be preserved with the voting records, and such inactive voter shall be restored to the active voting list at his or her current residence, without requiring further action by the person"), .review, 306623⟩,
  -- (4) If the inactive voter has moved within the city or town, the voter will write the address at which he or she last registered to vote, as well as his or her current address.
  ⟨.procedure, "the voter", (.fact "If the inactive voter has moved within the city or town"), .no, "write the address at which he or she last registered to vote, as well as his or her current address", [], (.fact "write the address at which he or she last registered to vote, as well as his or her current address"), .review, 306624⟩,
  -- The inactive voter will vote from the address which corresponds to his or her address as it appears on the inactive voting list.
  ⟨.procedure, "The inactive voter", .yes, .no, "vote from the address which corresponds to his or her address as it appears on the inactive voting list", [], (.fact "vote from the address which corresponds to his or her address as it appears on the inactive voting list"), .review, 306625⟩,
  -- After the election, if the voter has moved within the city or town, the voter shall be restored to the active voting list at his or her current address, without requiring further action by the person.
  ⟨.duty, "the voter", (.both (.fact "After the election") (.fact "if the voter has moved within the city or town")), .no, "be restored to the active voting list at his or her current address, without requiring further action by the person", [], (.fact "be restored to the active voting list at his or her current address, without requiring further action by the person"), .review, 306626⟩,
  -- (5) All inactive voters shall be asked to provide suitable identification showing his or her name and current address.
  ⟨.duty, "All inactive voters", .yes, .no, "be asked to provide suitable identification showing his or her name and current address", [], (.fact "be asked to provide suitable identification showing his or her name and current address"), .review, 306627⟩,
  -- Suitable identification shall be defined in 950 CMR 52.03(5)(b): Standard and 54.04(6B): Identification.
  ⟨.duty, "Suitable identification", .yes, .no, "be defined in 950 CMR 52.03(5)(b): Standard and 54.04(6B): Identification", [], (.fact "be defined in 950 CMR 52.03(5)(b): Standard and 54.04(6B): Identification"), .review, 306628⟩,
  -- Inactive voters who fail to show suitable identification must be allowed to vote.
  ⟨.duty, "Inactive voters", (.fact "who fail to show suitable identification"), .no, "be allowed to vote", [], (.fact "be allowed to vote"), .review, 306629⟩,
  -- However, an election officer shall, and any other person may, challenge their right to vote under M.G.L. c. 54, § 85;
  ⟨.duty, "However, an election officer", .yes, .no, "and any other person may, challenge their right to vote under M.G.L. c. 54, § 85", [], (.fact "and any other person may, challenge their right to vote under M.G.L. c. 54, § 85"), .review, 306630⟩,
  -- 950 CMR 52.03(23): Challenges and 54.04(23): Challenges.
  ⟨.statement, "", .yes, .no, "950 CMR 52.03(23): Challenges and 54.04(23): Challenges.", [], (.fact "950 CMR 52.03(23): Challenges and 54.04(23): Challenges."), .nonoperative, 306631⟩,
  -- (6) The local election officials shall prepare lists arranged by voting precincts, of the names and addresses of all voters who have submitted applications for early voting ballot, as provided in 950 CMR 47.08(1), and shall have such lists available for public inspection upon request.
  ⟨.duty, "The local election officials", (.fact "upon request"), .no, "prepare lists arranged by voting precincts, of the names and addresses of all voters who have submitted applications for early voting ballot, as provided in 950 CMR 47.08(1), and shall have such lists available for public inspection", [], (.both (.fact "prepare lists arranged by voting precincts, of the names and addresses of all voters who have submitted applications for early voting ballot, as provided in 950 CMR 47.08(1),") (.fact "have such lists available for public inspection")), .review, 306632⟩,
  -- (7) An applicant for an early voting ballot who has been furnished a certificate of supplementary registration, as authorized by M.G.L. c. 51, § 51, shall submit such certificate with his or her application, and the local election official shall cause to be placed on such certificate opposite the name of the applicant the letters EV.
  ⟨.duty, "An applicant for an early voting ballot", (.fact "who has been furnished a certificate of supplementary registration, as authorized by M.G.L. c. 51, § 51"), .no, "submit such certificate with his or her application, and the local election official shall cause to be placed on such certificate opposite the name of the applicant the letters EV", [], (.fact "submit such certificate with his or her application, and the local election official shall cause to be placed on such certificate opposite the name of the applicant the letters EV"), .review, 306633⟩,
  -- Every such certificate shall be kept with and considered part of the voting lists used for early voting.
  ⟨.duty, "Every such certificate", .yes, .no, "be kept with and considered part of the voting lists used for early voting", [], (.fact "be kept with and considered part of the voting lists used for early voting"), .review, 306634⟩
]
def art17422 : Article := ⟨17422,"950 CMR 47.08",art17422p0⟩

-- 950 CMR 47.09 https://www.mass.gov/regulations/950-CMR-4700-early-voting-procedures
def art17423p0 : Array Rule := #[
  -- (1) Delivery. Upon entering an early voting location in his or her city or town, a voter shall state his or her name and address to the local election official.
  ⟨.duty, "Delivery. a voter", (.fact "Upon entering an early voting location in his or her city or town"), .no, "state his or her name and address to the local election official", [], (.fact "state his or her name and address to the local election official"), .review, 306635⟩,
  -- Upon verification of the registration of a voter at an early voting location for the city or town, the local election official shall provide the voter with the appropriate early voting ballot and accompanying papers and indicate on the early voting list that the voter has been provided an early voting ballot.
  ⟨.duty, "the local election official", (.fact "Upon verification of the registration of a voter at an early voting location for the city or town"), .no, "provide the voter with the appropriate early voting ballot and accompanying papers and indicate on the early voting list that the voter has been provided an early voting ballot", [], (.fact "provide the voter with the appropriate early voting ballot and accompanying papers and indicate on the early voting list that the voter has been provided an early voting ballot"), .review, 306636⟩,
  -- If an early voter is listed as inactive, the local election official shall require the early voter to complete an affirmation of current and continuous residence and show identification, as set forth in 950 CMR 53.03(5): Name Dropped or Listed Incorrectly and 54.04(6): Name Dropped or Listed Incorrectly.
  ⟨.duty, "the local election official", (.fact "If an early voter is listed as inactive"), .no, "require the early voter to complete an affirmation of current and continuous residence and show identification, as set forth in 950 CMR 53.03(5): Name Dropped or Listed Incorrectly and 54.04(6): Name Dropped or Listed Incorrectly", [], (.fact "require the early voter to complete an affirmation of current and continuous residence and show identification, as set forth in 950 CMR 53.03(5): Name Dropped or Listed Incorrectly and 54.04(6): Name Dropped or Listed Incorrectly"), .review, 306637⟩,
  -- (2) Method of Voting. Each early voting location shall have space available for early voters to mark their ballots privately.
  ⟨.duty, "Method of Voting. Each early voting location", .yes, .no, "have space available for early voters to mark their ballots privately", [], (.fact "have space available for early voters to mark their ballots privately"), .review, 306638⟩,
  -- After marking his or her ballot, each early voter shall enclose it in the envelope provided, execute the affidavit contained thereon and seal the envelope.
  ⟨.duty, "each early voter", (.fact "After marking his or her ballot"), .no, "enclose it in the envelope provided, execute the affidavit contained thereon and seal the envelope", [], (.fact "enclose it in the envelope provided, execute the affidavit contained thereon and seal the envelope"), .review, 306639⟩,
  -- (3) Instruction and Assistance to Early Voters.
  ⟨.statement, "", .yes, .no, "(3) Instruction and Assistance to Early Voters.", [], (.fact "(3) Instruction and Assistance to Early Voters."), .nonoperative, 306640⟩,
  -- (a) Instruct Voters. A local election official may answer questions and instruct the voter on the proper method of marking the ballot.
  ⟨.permission, "Instruct Voters. A local election official", .yes, .no, "answer questions and instruct the voter on the proper method of marking the ballot", [], (.fact "answer questions and instruct the voter on the proper method of marking the ballot"), .review, 306641⟩,
  -- (b) Instruction is Different from Assistance.
  ⟨.statement, "", .yes, .no, "(b) Instruction is Different from Assistance.", [], (.fact "(b) Instruction is Different from Assistance."), .nonoperative, 306642⟩,
  -- Instruction shall consist of informing the voter on the proper method of marking a ballot;
  ⟨.construction, "Instruction", .yes, .no, "consist of informing the voter on the proper method of marking a ballot", [], (.fact "consist of informing the voter on the proper method of marking a ballot"), .review, 306643⟩,
  -- assistance shall consist of marking the ballot at the request of the voter.
  ⟨.construction, "assistance", .yes, .no, "consist of marking the ballot at the request of the voter", [], (.fact "consist of marking the ballot at the request of the voter"), .review, 306644⟩,
  -- Except as the law permits, a voter must mark his or her ballot in secret.
  ⟨.duty, "a voter", .yes, (.fact "Except as the law permits"), "mark his or her ballot in secret", [], (.fact "mark his or her ballot in secret"), .review, 306645⟩,
  -- (c) Assistance to Voter. If a voter asks for assistance in marking his or her ballot or executing the affidavit on the envelope due to blindness, physical disability or inability to read or to read English, he or she may be assisted by a person of his or her own choice or by a local election official.
  ⟨.permission, "Assistance to Voter. physical disability or inability to read or to read English, he or she", (.fact "If a voter asks for assistance in marking his or her ballot or executing the affidavit on the envelope due to blindness"), .no, "be assisted by a person of his or her own choice or by a local election official", [], (.fact "be assisted by a person of his or her own choice or by a local election official"), .review, 306646⟩,
  -- Such designated person shall add his or her name in the appropriate space on the affidavit envelope.
  ⟨.duty, "Such designated person", .yes, .no, "add his or her name in the appropriate space on the affidavit envelope", [], (.fact "add his or her name in the appropriate space on the affidavit envelope"), .review, 306647⟩,
  -- Local election officials shall notify early voters requesting assistance that an accessible marking unit is available.
  ⟨.duty, "Local election officials", .yes, .no, "notify early voters requesting assistance that an accessible marking unit is available", [], (.fact "notify early voters requesting assistance that an accessible marking unit is available"), .draft, 306648⟩,
  -- (d) Do Not Influence Voter. Local election officials shall not in any manner request or seek to persuade or influence any voter to vote for or against any person or political party or ballot question.
  ⟨.ban, "Do Not Influence Voter. Local election officials", .yes, .no, "in any manner request or seek to persuade or influence any voter to vote for or against any person or political party or ballot question", [], (.fact "in any manner request or seek to persuade or influence any voter to vote for or against any person or political party or ballot question"), .review, 306649⟩,
  -- (4) Spoiled Ballots. If an early voter makes a mistake in marking his or her ballot at an early voting location, the voter shall return the ballot to the local election official and request a new ballot.
  ⟨.duty, "Spoiled Ballots. the voter", (.fact "If an early voter makes a mistake in marking his or her ballot at an early voting location"), .no, "return the ballot to the local election official and request a new ballot", [], (.fact "return the ballot to the local election official and request a new ballot"), .review, 306650⟩,
  -- Voters shall be allowed up to a total of three ballots.
  ⟨.duty, "Voters", .yes, .no, "be allowed up to a total of three ballots", [], (.fact "be allowed up to a total of three ballots"), .review, 306651⟩,
  -- Upon receipt of a spoiled ballot, the local election official shall mark it "spoiled" and shall enclose it in a spoiled ballot envelope.
  ⟨.duty, "the local election official", (.fact "Upon receipt of a spoiled ballot"), .no, "mark it \"spoiled\" and shall enclose it in a spoiled ballot envelope", [], (.both (.fact "mark it \"spoiled\"") (.fact "enclose it in a spoiled ballot envelope")), .review, 306652⟩,
  -- (5) Return of Early Voting Ballot.
  ⟨.statement, "", .yes, .no, "(5) Return of Early Voting Ballot.", [], (.fact "(5) Return of Early Voting Ballot."), .nonoperative, 306653⟩,
  -- Each early voter shall return the sealed affidavit envelope containing his or her early voting ballot to the local election official.
  ⟨.duty, "Each early voter", .yes, .no, "return the sealed affidavit envelope containing his or her early voting ballot to the local election official", [], (.fact "return the sealed affidavit envelope containing his or her early voting ballot to the local election official"), .review, 306654⟩,
  -- (a) Upon receipt of a sealed envelope containing a completed early voting ballot, the local election official shall examine the affidavit for completeness before accepting the ballot.
  ⟨.duty, "the local election official", (.fact "Upon receipt of a sealed envelope containing a completed early voting ballot"), .no, "examine the affidavit for completeness before accepting the ballot", [], (.fact "examine the affidavit for completeness before accepting the ballot"), .draft, 306655⟩,
  -- (b) If the local election official finds that such affidavit has been improperly executed, or is incomplete, the local election official shall notify the early voter that the ballot cannot be processed without completion of the affidavit and provide the early voter with the opportunity to complete the affidavit.
  ⟨.duty, "or is incomplete, the local election official", (.fact "If the local election official finds that such affidavit has been improperly executed"), .no, "notify the early voter that the ballot cannot be processed without completion of the affidavit and provide the early voter with the opportunity to complete the affidavit", [], (.both (.fact "notify the early voter that the ballot cannot be processed without completion of the affidavit") (.fact "provide the early voter with the opportunity to complete the affidavit")), .review, 306656⟩,
  -- (c) If the affidavit is not executed, the local election official shall notify the early voter that the ballot cannot be processed.
  ⟨.duty, "the local election official", (.fact "If the affidavit is not executed"), .no, "notify the early voter that the ballot cannot be processed", [], (.fact "notify the early voter that the ballot cannot be processed"), .review, 306657⟩,
  -- (d) If the early voter declines to remedy any deficiencies in the affidavit when notified by the local election official, the local election official shall mark across the face thereof "Rejected as defective", and shall place on the early voting disposition list required by 950 CMR 47.08, as the case may be, opposite the name of the voter the capital letter R.
  ⟨.duty, "the local election official", (.fact "If the early voter declines to remedy any deficiencies in the affidavit when notified by the local election official"), .no, "mark across the face thereof \"Rejected as defective\", and shall place on the early voting disposition list required by 950 CMR 47.08, as the case may be, opposite the name of the voter the capital letter R", [], (.both (.fact "mark across the face thereof \"Rejected as defective\",") (.fact "place on the early voting disposition list required by 950 CMR 47.08, as the case may be, opposite the name of the voter the capital letter R")), .review, 306658⟩
]
def art17423p1 : Array Rule := #[
  -- (e) If the affidavit appears to be complete, the local election official shall accept the early voting ballot.
  ⟨.duty, "the local election official", (.fact "If the affidavit appears to be complete"), .no, "accept the early voting ballot", [], (.fact "accept the early voting ballot"), .draft, 306659⟩,
  -- The local election official shall update the voting list used on election day to indicate voters whose early voting ballots have been received and accepted.
  ⟨.duty, "The local election official", .yes, .no, "update the voting list used on election day to indicate voters whose early voting ballots have been received and accepted", [], (.fact "update the voting list used on election day to indicate voters whose early voting ballots have been received and accepted"), .review, 306660⟩,
  -- (6) Voters shall not remove an early voting ballot from the early voting location.
  ⟨.ban, "Voters", .yes, .no, "remove an early voting ballot from the early voting location", [], (.fact "remove an early voting ballot from the early voting location"), .draft, 306661⟩,
  -- (7) Upon acceptance of an affidavit envelope containing an early voting ballot, the ballot shall be considered cast and such voter shall not be eligible to vote by mail, in person at an early voting location, or at the polls on Election Day.
  ⟨.construction, "the ballot", (.fact "Upon acceptance of an affidavit envelope containing an early voting ballot"), .no, "be considered cast and such voter shall not be eligible to vote by mail, in person at an early voting location, or at the polls on Election Day", [], (.fact "be considered cast and such voter shall not be eligible to vote by mail, in person at an early voting location, or at the polls on Election Day"), .review, 306662⟩
]
def art17423 : Article := ⟨17423,"950 CMR 47.09",(art17423p0 ++ art17423p1)⟩

-- 950 CMR 47.10 https://www.mass.gov/regulations/950-CMR-4700-early-voting-procedures
def art17424p0 : Array Rule := #[
  -- (1) Delivery. Upon receipt of an application for an early voting ballot by mail by a registered voter, the local election official shall mail the ballot and accompanying papers to the address provided by the voter.
  ⟨.duty, "Delivery. the local election official", (.fact "Upon receipt of an application for an early voting ballot by mail by a registered voter"), .no, "mail the ballot and accompanying papers to the address provided by the voter", [], (.fact "mail the ballot and accompanying papers to the address provided by the voter"), .review, 306663⟩,
  -- (a) The local election official shall provide the early voter with an early voting ballot, instructions for marking the ballot and returning it, an affidavit envelope, and an outer envelope for returning the ballot to the local election official.
  ⟨.duty, "The local election official", .yes, .no, "provide the early voter with an early voting ballot, instructions for marking the ballot and returning it, an affidavit envelope, and an outer envelope for returning the ballot to the local election official", [], (.fact "provide the early voter with an early voting ballot, instructions for marking the ballot and returning it, an affidavit envelope, and an outer envelope for returning the ballot to the local election official"), .review, 306664⟩,
  -- (b) If the voter was listed as inactive, the local election official shall include an affirmation of current and continuous residence with the early voting materials, unless the voter has affirmed that the address at which he or she is listed as inactive is his or her address for voting purposes.
  ⟨.inclusion, "the local election official", (.fact "If the voter was listed as inactive"), (.fact "unless the voter has affirmed that the address at which he or she is listed as inactive is his or her address for voting purposes"), "an affirmation of current and continuous residence with the early voting materials", [], (.fact "an affirmation of current and continuous residence with the early voting materials"), .review, 306665⟩,
  -- (2) Method of Voting. A voter who has received an official early voting ballot by mail shall mark it in the presence of no other person, except as provided in 950 CMR 47.10(3).
  ⟨.duty, "Method of Voting. A voter", (.fact "who has received an official early voting ballot by mail"), (.fact "except as provided in 950 CMR 47.10(3)"), "mark it in the presence of no other person", [], (.fact "mark it in the presence of no other person"), .review, 306666⟩,
  -- The voter shall then enclose and seal the ballot in the affidavit envelope provided, and execute the affidavit on such envelope.
  ⟨.duty, "The voter", .yes, .no, "then enclose and seal the ballot in the affidavit envelope provided, and execute the affidavit on such envelope", [], (.fact "then enclose and seal the ballot in the affidavit envelope provided, and execute the affidavit on such envelope"), .review, 306667⟩,
  -- The voter shall return the ballot, sealed in such envelope, as hereinafter provided.
  ⟨.duty, "The voter", .yes, .no, "return the ballot, sealed in such envelope, as hereinafter provided", [], (.fact "return the ballot, sealed in such envelope, as hereinafter provided"), .draft, 306668⟩,
  -- (3) Assistance to Early Voters. If an early voter is unable to mark his or her ballot or execute the affidavit on the envelope due to blindness, physical disability or inability to read or to read English, he or she may be assisted by a person he or she designates.
  ⟨.permission, "Assistance to Early Voters. physical disability or inability to read or to read English, he or she", (.fact "If an early voter is unable to mark his or her ballot or execute the affidavit on the envelope due to blindness"), .no, "be assisted by a person he or she designates", [], (.fact "be assisted by a person he or she designates"), .review, 306669⟩,
  -- Such designated person shall add his or her name in the appropriate space on the affidavit envelope.
  ⟨.duty, "Such designated person", .yes, .no, "add his or her name in the appropriate space on the affidavit envelope", [], (.fact "add his or her name in the appropriate space on the affidavit envelope"), .review, 306670⟩,
  -- (4) Spoiled or Replacement Ballots.
  ⟨.statement, "", .yes, .no, "(4) Spoiled or Replacement Ballots.", [], (.fact "(4) Spoiled or Replacement Ballots."), .nonoperative, 306671⟩,
  -- (a) If an early voter who received his or her ballot by mail makes a mistake in marking his or her ballot, the voter shall return the ballot to the local election official and request a new ballot.
  ⟨.duty, "the voter", (.fact "If an early voter who received his or her ballot by mail makes a mistake in marking his or her ballot"), .no, "return the ballot to the local election official and request a new ballot", [], (.fact "return the ballot to the local election official and request a new ballot"), .review, 306672⟩,
  -- Voters shall be allowed up to a total of three ballots.
  ⟨.duty, "Voters", .yes, .no, "be allowed up to a total of three ballots", [], (.fact "be allowed up to a total of three ballots"), .review, 306673⟩,
  -- 1. Upon receipt of a spoiled ballot, the local election official shall mark it "spoiled" on both the ballot and affidavit envelope and shall enclose it in the spoiled ballot envelope.
  ⟨.duty, "1. the local election official", (.fact "Upon receipt of a spoiled ballot"), .no, "mark it \"spoiled\" on both the ballot and affidavit envelope and shall enclose it in the spoiled ballot envelope", [], (.both (.fact "mark it \"spoiled\" on both the ballot and affidavit envelope") (.fact "enclose it in the spoiled ballot envelope")), .review, 306674⟩,
  -- 2. No request for a substitute ballot from a voter who has received his or her ballot by mail shall be valid unless it is accompanied by the spoiled ballot and a request for a new ballot.
  ⟨.construction, "2. No request for a substitute ballot from a voter", (.fact "who has received his or her ballot by mail"), (.fact "unless it is accompanied by the spoiled ballot and a request for a new ballot"), "be valid", [], (.fact "be valid"), .review, 306675⟩,
  -- (b) If an early voter having requested an early voting ballot by mail fails to receive an early voting ballot the voter may notify the local election official in writing and request a replacement ballot.
  ⟨.permission, "", (.fact "If an early voter having requested an early voting ballot by mail fails to receive an early voting ballot the voter"), .no, "notify the local election official in writing and request a replacement ballot", [], (.fact "notify the local election official in writing and request a replacement ballot"), .review, 306676⟩,
  -- Upon receipt of written notice from an early voter that he or she did not receive the request early voting ballot, the local election official shall send a replacement ballot an accompanying paperwork to the voter.
  ⟨.duty, "the local election official", (.fact "Upon receipt of written notice from an early voter that he or she did not receive the request early voting ballot"), .no, "send a replacement ballot an accompanying paperwork to the voter", [], (.fact "send a replacement ballot an accompanying paperwork to the voter"), .review, 306677⟩,
  -- (5) Return of Early Voting Ballot.
  ⟨.statement, "", .yes, .no, "(5) Return of Early Voting Ballot.", [], (.fact "(5) Return of Early Voting Ballot."), .nonoperative, 306678⟩,
  -- A voter who receives the ballot by mail, as provided in this section, may return it by mail to the local election official in the envelope provided, or such voter may deliver it in person to the office of the local election official or to an early voting location during the prescribed early voting hours.
  ⟨.permission, "A voter", (.fact "who receives the ballot by mail, as provided in this section"), .no, "return it by mail to the local election official in the envelope provided, or such voter may deliver it in person to the office of the local election official or to an early voting location during the prescribed early voting hours", [], (.fact "return it by mail to the local election official in the envelope provided, or such voter may deliver it in person to the office of the local election official or to an early voting location during the prescribed early voting hours"), .review, 306679⟩,
  -- (a) The local election official, or a person designated by the local election official, shall open each outer envelope purporting to contain an official early voting ballot as soon as possible after receiving it, in the view of any persons who may be present.
  ⟨.duty, "The local election official, or a person designated by the local election official", .yes, .no, "open each outer envelope purporting to contain an official early voting ballot as soon as possible after receiving it, in the view of any persons who may be present", [], (.fact "open each outer envelope purporting to contain an official early voting ballot as soon as possible after receiving it, in the view of any persons who may be present"), .review, 306680⟩,
  -- The local election official shall remove therefrom the outer mailing envelope provided in 950 CMR 47.06(1)(b), without opening such affidavit envelope, and examine the affidavit on each such envelope.
  ⟨.duty, "The local election official", .yes, .no, "remove therefrom the outer mailing envelope provided in 950 CMR 47.06(1)(b), without opening such affidavit envelope, and examine the affidavit on each such envelope", [], (.fact "remove therefrom the outer mailing envelope provided in 950 CMR 47.06(1)(b), without opening such affidavit envelope, and examine the affidavit on each such envelope"), .review, 306681⟩,
  -- If the local election official finds that such affidavit has been improperly executed, or is incomplete, the local election official shall mark across the face thereof "Rejected as defective", and shall place on the early voting disposition list required by 950 CMR 47.08, as the case may be, opposite the name of the voter the capital letter R.
  ⟨.duty, "or is incomplete, the local election official", (.fact "If the local election official finds that such affidavit has been improperly executed"), .no, "mark across the face thereof \"Rejected as defective\", and shall place on the early voting disposition list required by 950 CMR 47.08, as the case may be, opposite the name of the voter the capital letter R", [], (.both (.fact "mark across the face thereof \"Rejected as defective\",") (.fact "place on the early voting disposition list required by 950 CMR 47.08, as the case may be, opposite the name of the voter the capital letter R")), .review, 306682⟩,
  -- (b) The local election official shall notify, as soon as possible, each voter whose early voting ballot was rejected that such ballot has been rejected.
  ⟨.duty, "The local election official", .yes, .no, "notify, as soon as possible, each voter whose early voting ballot was rejected that such ballot has been rejected", [], (.fact "notify, as soon as possible, each voter whose early voting ballot was rejected that such ballot has been rejected"), .draft, 306683⟩,
  -- Said notice shall be on a form prescribed by the Secretary and provided by the local election official.
  ⟨.duty, "Said notice", .yes, .no, "be on a form prescribed by the Secretary and provided by the local election official", [], (.fact "be on a form prescribed by the Secretary and provided by the local election official"), .review, 306684⟩,
  -- Unless the local election official determines that there is clearly insufficient time for the voter to return another ballot, the local election official shall then proceed as if the voter had requested a substitute ballot.
  ⟨.duty, "the local election official", (.fact "if the voter had requested a substitute ballot"), (.fact "Unless the local election official determines that there is clearly insufficient time for the voter to return another ballot"), "then proceed as", [], (.fact "then proceed as"), .draft, 306685⟩,
  -- If the local election official received the original ballot by mail, the local election official shall enclose the substitute ballot and other papers described in 950 CMR 47.06 with the mailed notice of rejection.
  ⟨.duty, "the local election official", (.fact "If the local election official received the original ballot by mail"), .no, "enclose the substitute ballot and other papers described in 950 CMR 47.06 with the mailed notice of rejection", [], (.fact "enclose the substitute ballot and other papers described in 950 CMR 47.06 with the mailed notice of rejection"), .review, 306686⟩
]
def art17424p1 : Array Rule := #[
  -- If the local election official timely receives an affidavit envelope purporting to contain such a substitute ballot, and does not mark it “Rejected as Defective” under 950 CMR 47.10(5)(b), the local election official shall strike the letter R from any list on which it has been placed under 950 CMR 47.10(5)(a).
  ⟨.duty, "and does not mark it “Rejected as Defective” under 950 CMR 47.10(5)(b), the local election official", (.fact "If the local election official timely receives an affidavit envelope purporting to contain such a substitute ballot"), .no, "strike the letter R from any list on which it has been placed under 950 CMR 47.10(5)(a)", [], (.fact "strike the letter R from any list on which it has been placed under 950 CMR 47.10(5)(a)"), .review, 306687⟩,
  -- (c) If the affidavit on the affidavit envelope appears to be complete, the local election official shall mark the early voting list that the early voting ballot has been received and accepted.
  ⟨.duty, "the local election official", (.fact "If the affidavit on the affidavit envelope appears to be complete"), .no, "mark the early voting list that the early voting ballot has been received and accepted", [], (.fact "mark the early voting list that the early voting ballot has been received and accepted"), .review, 306688⟩,
  -- (6) Deadline for Return. Early voting ballots returned by mail must be received by the local election official before the hour fixed for closing the polls.
  ⟨.duty, "Deadline for Return. Early voting ballots returned by mail", .yes, .no, "be received by the local election official before the hour fixed for closing the polls", [], (.fact "be received by the local election official before the hour fixed for closing the polls"), .review, 306689⟩,
  -- (7) Return of Early Voting Ballot;
  ⟨.statement, "", .yes, .no, "(7) Return of Early Voting Ballot;", [], (.fact "(7) Return of Early Voting Ballot;"), .nonoperative, 306690⟩,
  -- Ineligibility to Vote Again by Mail or in Person.
  ⟨.statement, "", .yes, .no, "Ineligibility to Vote Again by Mail or in Person.", [], (.fact "Ineligibility to Vote Again by Mail or in Person."), .nonoperative, 306691⟩,
  -- Upon acceptance of an envelope containing an early voting ballot, the ballot shall be considered cast and such voter shall not be eligible to vote by mail, in person at an early voting location, or at the polls on Election Day.
  ⟨.construction, "the ballot", (.fact "Upon acceptance of an envelope containing an early voting ballot"), .no, "be considered cast and such voter shall not be eligible to vote by mail, in person at an early voting location, or at the polls on Election Day", [], (.fact "be considered cast and such voter shall not be eligible to vote by mail, in person at an early voting location, or at the polls on Election Day"), .review, 306692⟩
]
def art17424 : Article := ⟨17424,"950 CMR 47.10",(art17424p0 ++ art17424p1)⟩

-- 950 CMR 47.11 https://www.mass.gov/regulations/950-CMR-4700-early-voting-procedures
def art17425p0 : Array Rule := #[
  -- The local election official, on the day of the election, but no later than one hour after the close of polls, shall transmit all envelopes purporting to contain official early voting ballots received on or before the applicable deadline before the election and which have not been marked “Rejected as Defective,” as provided in 950 CMR 47.09(5)(d) and 47.10(5)(a), or “spoiled,” as provided in 950 CMR 47.09(4) and 47.10(4), to the election officers in the several precincts where the voters whose names appear on such envelopes assert the right to vote or the central tabulation facility, if one is designated in accordance with 950 CMR 47.13.
  ⟨.duty, "The local election official, on the day of the election, but no later than one hour after the close of polls", (.fact "where the voters whose names appear on such envelopes assert the right to vote or the central tabulation facility, if one is designated in accordance with 950 CMR 47.13"), .no, "transmit all envelopes purporting to contain official early voting ballots received on or before the applicable deadline before the election and which have not been marked “Rejected as Defective,” as provided in 950 CMR 47.09(5)(d) and 47.10(5)(a), or “spoiled,” as provided in 950 CMR 47.09(4) and 47.10(4), to the election officers in the several precincts", [⟨"no later than one hour",.le,1,1,"hour"⟩], (.fact "transmit all envelopes purporting to contain official early voting ballots received on or before the applicable deadline before the election and which have not been marked “Rejected as Defective,” as provided in 950 CMR 47.09(5)(d) and 47.10(5)(a), or “spoiled,” as provided in 950 CMR 47.09(4) and 47.10(4), to the election officers in the several precincts"), .review, 306693⟩
]
def art17425 : Article := ⟨17425,"950 CMR 47.11",art17425p0⟩

-- 950 CMR 47.12 https://www.mass.gov/regulations/950-CMR-4700-early-voting-procedures
def art17426p0 : Array Rule := #[
  -- Early voting ballots may be processed at the polls or at centralized tabulation facilities as set forth in 950 CMR 47.13.
  ⟨.permission, "Early voting ballots", .yes, .no, "be processed at the polls or at centralized tabulation facilities as set forth in 950 CMR 47.13", [], (.fact "be processed at the polls or at centralized tabulation facilities as set forth in 950 CMR 47.13"), .review, 306694⟩
]
def art17426 : Article := ⟨17426,"950 CMR 47.12",art17426p0⟩

-- 950 CMR 47.13 https://www.mass.gov/regulations/950-CMR-4700-early-voting-procedures
def art17427p0 : Array Rule := #[
  -- (1) A city or town may determine to tally early voting ballots at a central tabulation facility.
  ⟨.permission, "A city or town", .yes, .no, "determine to tally early voting ballots at a central tabulation facility", [], (.fact "determine to tally early voting ballots at a central tabulation facility"), .draft, 306695⟩,
  -- (a) Determination to Use a Central Tabulation Facility.
  ⟨.statement, "", .yes, .no, "(a) Determination to Use a Central Tabulation Facility.", [], (.fact "(a) Determination to Use a Central Tabulation Facility."), .nonoperative, 306696⟩,
  -- The local election official shall designate any central tabulation facility at least 21 days before Election Day and notice of such determination must be sent within two business days to the Secretary.
  ⟨.duty, "The local election official", .yes, .no, "designate any central tabulation facility at least 21 days before Election Day and notice of such determination must be sent within two business days to the Secretary", [⟨"at least 21 days",.ge,21,1,"day"⟩, ⟨"within two business days",.le,2,1,"business day"⟩], (.fact "designate any central tabulation facility at least 21 days before Election Day and notice of such determination must be sent within two business days to the Secretary"), .review, 306697⟩,
  -- The central tabulation facility must be in compliance with accessibility regulations found at 950 CMR 51.00: Polling Place Accessibility for Elderly and Handicapped Voters.
  ⟨.duty, "The central tabulation facility", .yes, .no, "be in compliance with accessibility regulations found at 950 CMR 51.00: Polling Place Accessibility for Elderly and Handicapped Voters", [], (.fact "be in compliance with accessibility regulations found at 950 CMR 51.00: Polling Place Accessibility for Elderly and Handicapped Voters"), .review, 306698⟩,
  -- 1. The notice shall contain the name and address of the approved early central tabulation facility and the time that the facility will open.
  ⟨.duty, "1. The notice", .yes, .no, "contain the name and address of the approved early central tabulation facility and the time that the facility will open", [], (.fact "contain the name and address of the approved early central tabulation facility and the time that the facility will open"), .review, 306699⟩,
  -- 2. If the city or town uses electronic voting equipment, the notice shall also contain a certification from the local election official that he or she understands that if the tabulator or tabulators used at the central tabulation facility fail or become unusable, all early voting ballots must be counted by hand.
  ⟨.duty, "2. the notice", (.both (.fact "If the city or town uses electronic voting equipment") (.fact "if the tabulator or tabulators used at the central tabulation facility fail or become unusable, all early voting ballots must be counted by hand")), .no, "also contain a certification from the local election official that he or she understands that", [], (.fact "also contain a certification from the local election official that he or she understands that"), .review, 306700⟩,
  -- (b) There shall be at least one tabulator or counting unit at each such tabulation center, which must be tested in accordance with the provisions of 950 CMR 54.02: Testing.
  ⟨.duty, "There", .yes, .no, "be at least one tabulator or counting unit at each such tabulation center, which must be tested in accordance with the provisions of 950 CMR 54.02: Testing", [], (.fact "be at least one tabulator or counting unit at each such tabulation center, which must be tested in accordance with the provisions of 950 CMR 54.02: Testing"), .review, 306701⟩,
  -- (c) The local election official shall designate sufficient staffing of election officers at the central tabulation facility for the orderly processing of early voting ballots.
  ⟨.duty, "The local election official", .yes, .no, "designate sufficient staffing of election officers at the central tabulation facility for the orderly processing of early voting ballots", [], (.fact "designate sufficient staffing of election officers at the central tabulation facility for the orderly processing of early voting ballots"), .draft, 306702⟩,
  -- (d) The hours of operation of the central tabulation facility shall be set by the local election official.
  ⟨.duty, "The hours of operation of the central tabulation facility", .yes, .no, "be set by the local election official", [], (.fact "be set by the local election official"), .review, 306703⟩,
  -- Central tabulation facilities may open as early as the polling places, but once open must remain open until the closing of the polls.
  ⟨.permission, "Central tabulation facilities", .yes, .no, "open as early as the polling places, but once open must remain open until the closing of the polls", [], (.fact "open as early as the polling places, but once open must remain open until the closing of the polls"), .review, 306704⟩,
  -- (e) After the hour fixed for the closing of the polls, the central tabulation facility shall remain open for public viewing of the final tabulation of the early voting ballots.
  ⟨.duty, "the central tabulation facility", (.fact "After the hour fixed for the closing of the polls"), .no, "remain open for public viewing of the final tabulation of the early voting ballots", [], (.fact "remain open for public viewing of the final tabulation of the early voting ballots"), .review, 306705⟩,
  -- (f) Only early voting ballots received prior to Election Day can be processed at a central tabulation facility.
  ⟨.statement, "", .yes, .no, "(f) Only early voting ballots received prior to Election Day can be processed at a central tabulation facility.", [], (.fact "(f) Only early voting ballots received prior to Election Day can be processed at a central tabulation facility."), .nonoperative, 306706⟩,
  -- (g) Any early voting ballots received on the day of the election shall be processed at the polls.
  ⟨.duty, "Any early voting ballots received on the day of the election", .yes, .no, "be processed at the polls", [], (.fact "be processed at the polls"), .review, 306707⟩,
  -- (2) Each central tabulation facility must be open to the public for viewing the proceedings from behind a guard rail.
  ⟨.duty, "Each central tabulation facility", .yes, .no, "be open to the public for viewing the proceedings from behind a guard rail", [], (.fact "be open to the public for viewing the proceedings from behind a guard rail"), .review, 306708⟩
]
def art17427 : Article := ⟨17427,"950 CMR 47.13",art17427p0⟩

-- 950 CMR 47.14 https://www.mass.gov/regulations/950-CMR-4700-early-voting-procedures
def art17428p0 : Array Rule := #[
  -- (1) Deliver Early Voting Ballots. The early voting ballots shall be delivered to the polls during the day, not later than one hour after the polls close.
  ⟨.duty, "Deliver Early Voting Ballots. The early voting ballots", .yes, .no, "be delivered to the polls during the day, not later than one hour after the polls close", [⟨"not later than one hour",.le,1,1,"hour"⟩], (.both (.fact "be delivered to the polls during the day") (.quantity "elapsed | not later than one hour after the polls close" ⟨"not later than one hour",.le,1,1,"hour"⟩)), .review, 306709⟩,
  -- (2) Warden Shall Process Early Voting Ballots.
  ⟨.duty, "Warden", .yes, .no, "Process Early Voting Ballots", [], (.fact "Process Early Voting Ballots"), .draft, 306710⟩,
  -- The warden, or an election officer designated by the warden, may process early voting ballots whenever there is free time, from the time the polls open in the morning and throughout the day.
  ⟨.permission, "The warden, or an election officer designated by the warden", (.fact "whenever there is free time, from the time the polls open in the morning and throughout the day"), .no, "process early voting ballots", [], (.fact "process early voting ballots"), .review, 306711⟩,
  -- (3) Early Voting Ballots to be Processed.
  ⟨.statement, "", .yes, .no, "(3) Early Voting Ballots to be Processed.", [], (.fact "(3) Early Voting Ballots to be Processed."), .nonoperative, 306712⟩,
  -- Only the local election official shall determine whether to reject an early voting ballot as defective.
  ⟨.duty, "Only the local election official", .yes, .no, "determine whether to reject an early voting ballot as defective", [], (.fact "determine whether to reject an early voting ballot as defective"), .review, 306713⟩,
  -- The election officers at the polls may only reject early voting ballots as defective if, when opening the ballot envelope, more than one ballot is contained therein as set forth in 950 CMR 47.15(6).
  ⟨.permission, "The election officers at the polls", (.fact "if, when opening the ballot envelope, more than one ballot is contained therein as set forth in 950 CMR 47.15(6)"), .no, "only reject early voting ballots as defective", [], (.fact "only reject early voting ballots as defective"), .review, 306714⟩,
  -- If the ballot is transmitted to the polls, election officers shall process it unless the person's name has been marked on the voting list as having voted in person, or the name is not on the voting list.
  ⟨.duty, "election officers", (.fact "If the ballot is transmitted to the polls"), (.fact "unless the person's name has been marked on the voting list as having voted in person, or the name is not on the voting list"), "process it", [], (.fact "process it"), .review, 306715⟩,
  -- Election officers shall verify that the name of the person who signed the affidavit on the early voting ballot envelope is on the voting list.
  ⟨.duty, "Election officers", .yes, .no, "verify that the name of the person who signed the affidavit on the early voting ballot envelope is on the voting list", [], (.fact "verify that the name of the person who signed the affidavit on the early voting ballot envelope is on the voting list"), .draft, 306716⟩,
  -- Election officers must inform the local election official if the name does not appear on the voting list.
  ⟨.duty, "Election officers", (.fact "if the name does not appear on the voting list"), .no, "inform the local election official", [], (.fact "inform the local election official"), .draft, 306717⟩,
  -- (4) Mark the Voting List. The letters EV shall have already been written in front of the early voter's name and in the area used for marking a check on the voting list.
  ⟨.duty, "Mark the Voting List. The letters EV", .yes, .no, "have already been written in front of the early voter's name and in the area used for marking a check on the voting list", [], (.fact "have already been written in front of the early voter's name and in the area used for marking a check on the voting list"), .review, 306718⟩,
  -- A mark shall be made beside or through the name of the voter to indicate that the early voting ballot vote has been cast.
  ⟨.duty, "A mark", .yes, .no, "be made beside or through the name of the voter to indicate that the early voting ballot vote has been cast", [], (.fact "be made beside or through the name of the voter to indicate that the early voting ballot vote has been cast"), .review, 306719⟩,
  -- An election officer shall announce the name and address of each early voter.
  ⟨.duty, "An election officer", .yes, .no, "announce the name and address of each early voter", [], (.fact "announce the name and address of each early voter"), .review, 306720⟩,
  -- This same process shall occur at the check-out table.
  ⟨.duty, "This same process", .yes, .no, "occur at the check-out table", [], (.fact "occur at the check-out table"), .draft, 306721⟩,
  -- If early voting ballots are processed at the polls but after the close of polls, it is not required to announce the name and address of each early voter at the check-out table.
  ⟨.statement, "", .yes, .no, "If early voting ballots are processed at the polls but after the close of polls, it is not required to announce the name and address of each early voter at the check-out table.", [], (.fact "If early voting ballots are processed at the polls but after the close of polls, it is not required to announce the name and address of each early voter at the check-out table."), .nonoperative, 306722⟩,
  -- (5) Open Ballot Envelope. Election officers shall open the ballot envelope carefully so as not to deface, mark or tear the ballot or the ballot envelope.
  ⟨.duty, "Open Ballot Envelope. Election officers", .yes, .no, "open the ballot envelope carefully so as not to deface, mark or tear the ballot or the ballot envelope", [], (.fact "open the ballot envelope carefully so as not to deface, mark or tear the ballot or the ballot envelope"), .review, 306723⟩,
  -- Election officers shall place the ballot envelopes in the proper container.
  ⟨.duty, "Election officers", .yes, .no, "place the ballot envelopes in the proper container", [], (.fact "place the ballot envelopes in the proper container"), .draft, 306724⟩,
  -- (6) One Ballot Per Envelope. The ballot envelope must not contain more than one ballot.
  ⟨.ban, "One Ballot Per Envelope. The ballot envelope", .yes, .no, "contain more than one ballot", [], (.fact "contain more than one ballot"), .review, 306725⟩,
  -- If more than one ballot is in the envelope, neither ballot shall be counted and those ballots shall be placed in the ballot envelope which shall be marked "Rejected as Defective" and placed in the proper container.
  ⟨.duty, "neither ballot", (.fact "If more than one ballot is in the envelope"), .no, "be counted and those ballots shall be placed in the ballot envelope which shall be marked \"Rejected as Defective\" and placed in the proper container", [], (.fact "be counted and those ballots shall be placed in the ballot envelope which shall be marked \"Rejected as Defective\" and placed in the proper container"), .review, 306726⟩,
  -- (7) Challenging of Early Voting Ballots.
  ⟨.statement, "", .yes, .no, "(7) Challenging of Early Voting Ballots.", [], (.fact "(7) Challenging of Early Voting Ballots."), .nonoperative, 306727⟩,
  -- In the polling place, if an early voting ballot is challenged when opened at the polls, the name and address of the early voter shall be written on the ballot by the warden in accordance with the provisions set forth in 950 CMR 47.16.
  ⟨.duty, "In the polling place, the name and address of the early voter", (.fact "if an early voting ballot is challenged when opened at the polls"), .no, "be written on the ballot by the warden in accordance with the provisions set forth in 950 CMR 47.16", [], (.fact "be written on the ballot by the warden in accordance with the provisions set forth in 950 CMR 47.16"), .review, 306728⟩,
  -- The challenger's name and address shall be recorded and the event shall be noted in the local election official's Election Record, and the letters CV shall be placed on the voting list next to the name of the challenged voter.
  ⟨.duty, "The challenger's name and address", .yes, .no, "be recorded and the event shall be noted in the local election official's Election Record, and the letters CV shall be placed on the voting list next to the name of the challenged voter", [], (.fact "be recorded and the event shall be noted in the local election official's Election Record, and the letters CV shall be placed on the voting list next to the name of the challenged voter"), .review, 306729⟩,
  -- After this, the ballot shall be deposited in the ballot box.
  ⟨.duty, "the ballot", (.fact "After this"), .no, "be deposited in the ballot box", [], (.fact "be deposited in the ballot box"), .review, 306730⟩,
  -- (8) Remove Ballot and Place in Ballot Box.
  ⟨.statement, "", .yes, .no, "(8) Remove Ballot and Place in Ballot Box.", [], (.fact "(8) Remove Ballot and Place in Ballot Box."), .nonoperative, 306731⟩,
  -- The early voting ballot shall be removed from its envelope without examining it and in a manner that will ensure the privacy of the ballot and shall be fed through the vote tabulator, where voting systems are used, or wound into the ballot box where ballots are hand-counted.
  ⟨.duty, "The early voting ballot", (.fact "where voting systems are used, or wound into the ballot box where ballots are hand-counted"), .no, "be removed from its envelope without examining it and in a manner that will ensure the privacy of the ballot and shall be fed through the vote tabulator", [], (.both (.fact "be removed from its envelope without examining it and in a manner that will ensure the privacy of the ballot") (.fact "be fed through the vote tabulator")), .review, 306732⟩
]
def art17428p1 : Array Rule := #[
  -- The envelope shall be kept separate.
  ⟨.duty, "The envelope", .yes, .no, "be kept separate", [], (.fact "be kept separate"), .review, 306733⟩,
  -- (9) Retention. Early voting ballot envelopes shall be retained and returned to the local election official.
  ⟨.duty, "Retention. Early voting ballot envelopes", .yes, .no, "be retained and returned to the local election official", [], (.fact "be retained and returned to the local election official"), .review, 306734⟩
]
def art17428 : Article := ⟨17428,"950 CMR 47.14",(art17428p0 ++ art17428p1)⟩

-- 950 CMR 47.15 https://www.mass.gov/regulations/950-CMR-4700-early-voting-procedures
def art17429p0 : Array Rule := #[
  -- (1) Deliver Early Voting Ballots and Voting List.
  ⟨.statement, "", .yes, .no, "(1) Deliver Early Voting Ballots and Voting List.", [], (.fact "(1) Deliver Early Voting Ballots and Voting List."), .nonoperative, 306735⟩,
  -- Before the opening of the central tabulation facility, a list containing the names of all voters whose early voting ballots have been cast shall be delivered to the central tabulation facility.
  ⟨.duty, "a list containing the names of all voters", (.both (.fact "Before the opening of the central tabulation facility") (.fact "whose early voting ballots have been cast")), .no, "be delivered to the central tabulation facility", [], (.fact "be delivered to the central tabulation facility"), .review, 306736⟩,
  -- The early voting ballots shall be delivered during the day, not later than the close of polls.
  ⟨.duty, "The early voting ballots", .yes, .no, "be delivered during the day, not later than the close of polls", [], (.fact "be delivered during the day, not later than the close of polls"), .review, 306737⟩,
  -- The election officers assigned to the central tabulation facility, shall, as soon as early voting ballots are delivered, record the total number of ballots received, by precinct.
  ⟨.duty, "The election officers assigned to the central tabulation facility", .yes, .no, "as soon as early voting ballots are delivered, record the total number of ballots received, by precinct", [], (.fact "as soon as early voting ballots are delivered, record the total number of ballots received, by precinct"), .draft, 306738⟩,
  -- (2) Election Officers Shall Process Early Voting Ballots.
  ⟨.duty, "Election Officers", .yes, .no, "Process Early Voting Ballots", [], (.fact "Process Early Voting Ballots"), .draft, 306739⟩,
  -- The election officers at the central tabulation facility shall process early voting ballots from the time the central tabulation facility opens and throughout the day.
  ⟨.duty, "The election officers at the central tabulation facility", .yes, .no, "process early voting ballots from the time the central tabulation facility opens and throughout the day", [], (.fact "process early voting ballots from the time the central tabulation facility opens and throughout the day"), .review, 306740⟩,
  -- (a) Early voting ballots shall be processed one precinct at a time.
  ⟨.duty, "Early voting ballots", .yes, .no, "be processed one precinct at a time", [], (.fact "be processed one precinct at a time"), .review, 306741⟩,
  -- All early voting ballots from one precinct shall be processed before another precinct can be processed.
  ⟨.duty, "All early voting ballots from one precinct", .yes, .no, "be processed before another precinct can be processed", [], (.fact "be processed before another precinct can be processed"), .review, 306742⟩,
  -- (b) Once the tabulation of a precinct is complete, the tabulated ballots for the precinct may be removed from the ballot box and stored securely, but must remain in public view.
  ⟨.permission, "Once the tabulation of a precinct is complete, the tabulated ballots for the precinct", .yes, .no, "be removed from the ballot box and stored securely, but must remain in public view", [], (.fact "be removed from the ballot box and stored securely, but must remain in public view"), .review, 306743⟩,
  -- (3) Early Voting Ballots to be Processed.
  ⟨.statement, "", .yes, .no, "(3) Early Voting Ballots to be Processed.", [], (.fact "(3) Early Voting Ballots to be Processed."), .nonoperative, 306744⟩,
  -- Only the local election official shall determine whether to reject an early voting ballot as defective.
  ⟨.duty, "Only the local election official", .yes, .no, "determine whether to reject an early voting ballot as defective", [], (.fact "determine whether to reject an early voting ballot as defective"), .review, 306745⟩,
  -- The election officers at the central tabulation facility may only reject early voting ballots as defective if, when opening the ballot envelope, more than one ballot is contained therein as set forth in 950 CMR 47.15(6).
  ⟨.permission, "The election officers at the central tabulation facility", (.fact "if, when opening the ballot envelope, more than one ballot is contained therein as set forth in 950 CMR 47.15(6)"), .no, "only reject early voting ballots as defective", [], (.fact "only reject early voting ballots as defective"), .review, 306746⟩,
  -- If the early voting ballot is transmitted to the central tabulation facility, the election officers at the central tabulation facility shall process it unless the voter's name is not on the voting list.
  ⟨.duty, "the election officers at the central tabulation facility", (.fact "If the early voting ballot is transmitted to the central tabulation facility"), (.fact "unless the voter's name is not on the voting list"), "process it", [], (.fact "process it"), .draft, 306747⟩,
  -- Election officers shall verify that the name of the person who signed the affidavit on the early voting ballot envelope is on the voting list.
  ⟨.duty, "Election officers", .yes, .no, "verify that the name of the person who signed the affidavit on the early voting ballot envelope is on the voting list", [], (.fact "verify that the name of the person who signed the affidavit on the early voting ballot envelope is on the voting list"), .draft, 306748⟩,
  -- Election officers must inform the local election official if the name does not appear on the voting list.
  ⟨.duty, "Election officers", (.fact "if the name does not appear on the voting list"), .no, "inform the local election official", [], (.fact "inform the local election official"), .draft, 306749⟩,
  -- (4) Mark the Voting List. Reading the name and address of the voter from the affidavit envelope, the election officers shall find the voter's name on the voting list delivered to the central tabulation facility, which will have the letters EV already printed next to it.
  ⟨.duty, "Mark the Voting List. Reading the name and address of the voter from the affidavit envelope, the election officers", .yes, .no, "find the voter's name on the voting list delivered to the central tabulation facility, which will have the letters EV already printed next to it", [], (.fact "find the voter's name on the voting list delivered to the central tabulation facility, which will have the letters EV already printed next to it"), .review, 306750⟩,
  -- The election officer shall mark beside the name of the voter to indicate that the early voting ballot vote has been deposited into the tabulator.
  ⟨.duty, "The election officer", .yes, .no, "mark beside the name of the voter to indicate that the early voting ballot vote has been deposited into the tabulator", [], (.fact "mark beside the name of the voter to indicate that the early voting ballot vote has been deposited into the tabulator"), .draft, 306751⟩,
  -- (5) Open Ballot Envelope. Election officers shall open the ballot envelope carefully so as not to deface, mark or tear the ballot or the ballot envelope.
  ⟨.duty, "Open Ballot Envelope. Election officers", .yes, .no, "open the ballot envelope carefully so as not to deface, mark or tear the ballot or the ballot envelope", [], (.fact "open the ballot envelope carefully so as not to deface, mark or tear the ballot or the ballot envelope"), .review, 306752⟩,
  -- Election officers shall place the ballot envelopes in the proper container.
  ⟨.duty, "Election officers", .yes, .no, "place the ballot envelopes in the proper container", [], (.fact "place the ballot envelopes in the proper container"), .draft, 306753⟩,
  -- (6) One Ballot Per Envelope. The ballot envelope must not contain more than one ballot.
  ⟨.ban, "One Ballot Per Envelope. The ballot envelope", .yes, .no, "contain more than one ballot", [], (.fact "contain more than one ballot"), .review, 306754⟩,
  -- If more than one ballot is in the envelope, neither ballot shall be counted and those ballots shall be placed in the ballot envelope which shall be marked "Rejected as Defective" and placed in the proper container.
  ⟨.duty, "neither ballot", (.fact "If more than one ballot is in the envelope"), .no, "be counted and those ballots shall be placed in the ballot envelope which shall be marked \"Rejected as Defective\" and placed in the proper container", [], (.fact "be counted and those ballots shall be placed in the ballot envelope which shall be marked \"Rejected as Defective\" and placed in the proper container"), .review, 306755⟩,
  -- (7) Challenging of Early Voting Ballots.
  ⟨.statement, "", .yes, .no, "(7) Challenging of Early Voting Ballots.", [], (.fact "(7) Challenging of Early Voting Ballots."), .nonoperative, 306756⟩,
  -- If an early voting ballot is challenged when opened at the central tabulation facility, the name and address of the early voter shall be written on the ballot by the warden.
  ⟨.duty, "the name and address of the early voter", (.fact "If an early voting ballot is challenged when opened at the central tabulation facility"), .no, "be written on the ballot by the warden", [], (.fact "be written on the ballot by the warden"), .review, 306757⟩,
  -- The challenger's name and address shall be recorded and the event shall be noted in the local election official's Election Record, and the letters CV shall be placed on the voting list next to the name of the challenged voter.
  ⟨.duty, "The challenger's name and address", .yes, .no, "be recorded and the event shall be noted in the local election official's Election Record, and the letters CV shall be placed on the voting list next to the name of the challenged voter", [], (.fact "be recorded and the event shall be noted in the local election official's Election Record, and the letters CV shall be placed on the voting list next to the name of the challenged voter"), .review, 306758⟩
]
def art17429p1 : Array Rule := #[
  -- After this, the ballot shall be deposited in the ballot box.
  ⟨.duty, "the ballot", (.fact "After this"), .no, "be deposited in the ballot box", [], (.fact "be deposited in the ballot box"), .review, 306759⟩,
  -- (8) Remove Ballot and Place in Ballot Box.
  ⟨.statement, "", .yes, .no, "(8) Remove Ballot and Place in Ballot Box.", [], (.fact "(8) Remove Ballot and Place in Ballot Box."), .nonoperative, 306760⟩,
  -- The early voting ballot shall be removed from its envelope without examining it and in a manner that will ensure privacy of the ballot and shall be fed through the vote tabulator, where voting systems are used, or wound into the ballot box where ballots are hand-counted.
  ⟨.duty, "The early voting ballot", (.fact "where voting systems are used, or wound into the ballot box where ballots are hand-counted"), .no, "be removed from its envelope without examining it and in a manner that will ensure privacy of the ballot and shall be fed through the vote tabulator", [], (.both (.fact "be removed from its envelope without examining it and in a manner that will ensure privacy of the ballot") (.fact "be fed through the vote tabulator")), .review, 306761⟩,
  -- The envelope shall be kept separate.
  ⟨.duty, "The envelope", .yes, .no, "be kept separate", [], (.fact "be kept separate"), .review, 306762⟩,
  -- (9) Print Results. After the hour fixed for closing of the polls, the election officer shall cause the voter tabulator to print the results of the election and shall remove the results paper tape from the vote tabulator.
  ⟨.duty, "Print Results. After the hour fixed for closing of the polls, the election officer", .yes, .no, "cause the voter tabulator to print the results of the election and shall remove the results paper tape from the vote tabulator", [], (.both (.fact "cause the voter tabulator to print the results of the election") (.fact "remove the results paper tape from the vote tabulator")), .review, 306763⟩,
  -- (10) Inspection of Ballots. After all ballots have been tabulated, the early voting ballots shall be removed from the box and shall be inspected by teams of two election officers.
  ⟨.duty, "Inspection of Ballots. After all ballots have been tabulated, the early voting ballots", .yes, .no, "be removed from the box and shall be inspected by teams of two election officers", [], (.both (.fact "be removed from the box") (.fact "be inspected by teams of two election officers")), .review, 306764⟩,
  -- Such inspection shall include an examination for write-in or sticker votes.
  ⟨.inclusion, "Such inspection", .yes, .no, "an examination for write-in or sticker votes", [], (.fact "an examination for write-in or sticker votes"), .review, 306765⟩,
  -- If any such write-in or sticker votes are found, the ballot shall at once be examined, and shall be hand-counted and the precinct totals adjusted accordingly.
  ⟨.duty, "the ballot", (.fact "If any such write-in or sticker votes are found"), .no, "at once be examined, and shall be hand-counted and the precinct totals adjusted accordingly", [], (.both (.fact "at once be examined,") (.fact "be hand-counted and the precinct totals adjusted accordingly")), .review, 306766⟩,
  -- (11) Seal the Counted Ballots. The counted ballots shall be sealed in an envelope or container and shall be transmitted, in accordance with the provisions of M.G.L. c. 54, § 107, to the office of the local election official forthwith.
  ⟨.duty, "Seal the Counted Ballots. The counted ballots", .yes, .no, "be sealed in an envelope or container and shall be transmitted, in accordance with the provisions of M.G.L. c. 54, § 107, to the office of the local election official forthwith", [], (.both (.fact "be sealed in an envelope or container") (.fact "be transmitted, in accordance with the provisions of M.G.L. c. 54, § 107, to the office of the local election official forthwith")), .review, 306767⟩,
  -- The early voting lists shall also be sealed in separate envelopes and transmitted to the office of the local election official.
  ⟨.duty, "The early voting lists", .yes, .no, "also be sealed in separate envelopes and transmitted to the office of the local election official", [], (.fact "also be sealed in separate envelopes and transmitted to the office of the local election official"), .review, 306768⟩,
  -- (12) Retention. Early voting ballot envelopes shall be retained and returned to the local election official.
  ⟨.duty, "Retention. Early voting ballot envelopes", .yes, .no, "be retained and returned to the local election official", [], (.fact "be retained and returned to the local election official"), .review, 306769⟩
]
def art17429 : Article := ⟨17429,"950 CMR 47.15",(art17429p0 ++ art17429p1)⟩

-- 950 CMR 47.16 https://www.mass.gov/regulations/950-CMR-4700-early-voting-procedures
def art17430p0 : Array Rule := #[
  -- All ballots transmitted under any provision of 950 CMR 47.00 shall be subject to challenge.
  ⟨.status, "All ballots transmitted under any provision of 950 CMR 47.00", (.fact "subject to challenge"), .no, "shall be", [], (.fact "shall be"), .review, 306770⟩,
  -- Any challenge must be made when the affidavit envelope containing the early voting ballot is opened and the ballot is deposited into the ballot box for non-compliance with any provision of 950 CMR 47.08, 47.09(5), 47.10(5) or for any other reason allowed by law.
  ⟨.duty, "Any challenge", (.fact "when the affidavit envelope containing the early voting ballot is opened and the ballot is deposited into the ballot box for non-compliance with any provision of 950 CMR 47.08, 47.09(5), 47.10(5) or for any other reason allowed by law"), .no, "be made", [], (.fact "be made"), .review, 306771⟩,
  -- If an early voting ballot is challenged, it shall be processed in accordance with 950 CMR 52.03(23): Challenges and 54.04(23): Challenges, except that so much of said section as involves the administering of an oath shall not apply thereto, and the writing of the name and address of the voter on the ballot shall be performed by the officer charged with depositing the ballot in the ballot box.
  ⟨.duty, "it", (.fact "If an early voting ballot is challenged"), (.fact "except that so much of said section as involves the administering of an oath shall not apply thereto, and the writing of the name and address of the voter on the ballot shall be performed by the officer charged with depositing the ballot in the ballot box"), "be processed in accordance with 950 CMR 52.03(23): Challenges and 54.04(23): Challenges", [], (.fact "be processed in accordance with 950 CMR 52.03(23): Challenges and 54.04(23): Challenges"), .review, 306772⟩
]
def art17430 : Article := ⟨17430,"950 CMR 47.16",art17430p0⟩

-- 950 CMR 47.17 https://www.mass.gov/regulations/950-CMR-4700-early-voting-procedures
def art17431p0 : Array Rule := #[
  -- No ballot transmitted under any provision of 950 CMR 47.09 and 47.10, to the extent applicable, shall be rejected for any immaterial addition, omission or irregularity in the preparation or execution of any writing or affidavit required by said sections as determined by the election official.
  ⟨.ban, "ballot transmitted under any provision of 950 CMR 47.09 and 47.10, to the extent applicable", .yes, .no, "be rejected for any immaterial addition, omission or irregularity in the preparation or execution of any writing or affidavit required by said sections as determined by the election official", [], (.fact "be rejected for any immaterial addition, omission or irregularity in the preparation or execution of any writing or affidavit required by said sections as determined by the election official"), .review, 306773⟩
]
def art17431 : Article := ⟨17431,"950 CMR 47.17",art17431p0⟩

-- 950 CMR 47.18 https://www.mass.gov/regulations/950-CMR-4700-early-voting-procedures
def art17432p0 : Array Rule := #[
  -- All envelopes received by the local election officials after the close of polls shall be marked "Rejected: Received Too Late" and shall be retained by them unopened until the time set by law for the destruction of ballots cast, at which time the envelopes shall likewise be destroyed, unopened and unexamined.
  ⟨.duty, "All envelopes received by the local election officials after the close of polls", .yes, .no, "be marked \"Rejected: Received Too Late\" and shall be retained by them unopened until the time set by law for the destruction of ballots cast, at which time the envelopes shall likewise be destroyed, unopened and unexamined", [], (.fact "be marked \"Rejected: Received Too Late\" and shall be retained by them unopened until the time set by law for the destruction of ballots cast, at which time the envelopes shall likewise be destroyed, unopened and unexamined"), .review, 306774⟩
]
def art17432 : Article := ⟨17432,"950 CMR 47.18",art17432p0⟩

-- 950 CMR 47.19 https://www.mass.gov/regulations/950-CMR-4700-early-voting-procedures
def art17433p0 : Array Rule := #[
  -- Voter; Rejection of Certain Ballots
  ⟨.statement, "", .yes, .no, "Voter; Rejection of Certain Ballots", [], (.fact "Voter; Rejection of Certain Ballots"), .nonoperative, 306775⟩,
  -- (1) Except as provided in 950 CMR 47.19, no voter to whom an early voting ballot has been mailed or delivered and whose early voting envelope has been received and accepted by the local election official shall be permitted to vote in person.
  ⟨.ban, "voter to whom an early voting ballot has been mailed or delivered and", (.fact "whose early voting envelope has been received and accepted by the local election official"), (.fact "Except as provided in 950 CMR 47.19"), "be permitted to vote in person", [], (.fact "be permitted to vote in person"), .review, 306776⟩,
  -- (2) No ballot mailed or delivered under the provisions of 950 CMR 47.00, shall be counted if the officers charged with the duty of counting the same are cognizant of the fact that the voter has died prior to the opening of the polls on the day of the election.
  ⟨.ban, "ballot mailed or delivered under the provisions of 950 CMR 47.00", (.fact "if the officers charged with the duty of counting the same are cognizant of the fact that the voter has died prior to the opening of the polls on the day of the election"), .no, "be counted", [], (.fact "be counted"), .review, 306777⟩,
  -- (3) Notwithstanding the foregoing, the local election official shall, on the day of the election, at his or her request, give to any person whose name has not been checked as provided in 950 CMR 47.08(1), a certificate of his or her name and residence, as stated on the voter list, signed by such local election official, and such local election official shall then forthwith place on the list of early voters, opposite the name of the person to whom such certificate is furnished, the capital letter C. (a) On presentation of such certificate to the presiding election officer of the ward, voting precinct or town in which such voter is registered he shall, after his or her name has been checked on the voting list or on his or her certificate of supplementary registration, as the case may be, be allowed to vote.
  ⟨.duty, "the local election official", (.fact "Notwithstanding the foregoing"), .no, "on the day of the election, at his or her request, give to any person whose name has not been checked as provided in 950 CMR 47.08(1), a certificate of his or her name and residence, as stated on the voter list, signed by such local election official, and such local election official shall then forthwith place on the list of early voters, opposite the name of the person to whom such certificate is furnished, the capital letter C. (a) On presentation of such certificate to the presiding election officer of the ward, voting precinct or town in which such voter is registered he shall, after his or her name has been checked on the voting list or on his or her certificate of supplementary registration, as the case may be, be allowed to vote", [], (.fact "on the day of the election, at his or her request, give to any person whose name has not been checked as provided in 950 CMR 47.08(1), a certificate of his or her name and residence, as stated on the voter list, signed by such local election official, and such local election official shall then forthwith place on the list of early voters, opposite the name of the person to whom such certificate is furnished, the capital letter C. (a) On presentation of such certificate to the presiding election officer of the ward, voting precinct or town in which such voter is registered he shall, after his or her name has been checked on the voting list or on his or her certificate of supplementary registration, as the case may be, be allowed to vote"), .review, 306778⟩,
  -- (b) Such presiding officer shall preserve each certificate issued under 950 CMR 47.19 and return it to the local election official in the manner in which the voting lists are required by M.G.L. c. 54, § 107 to be enclosed.
  ⟨.duty, "Such presiding officer", .yes, .no, "preserve each certificate issued under 950 CMR 47.19 and return it to the local election official in the manner in which the voting lists are required by M.G.L. c. 54, § 107 to be enclosed", [], (.both (.fact "preserve each certificate issued under 950 CMR 47.19") (.fact "return it to the local election official in the manner in which the voting lists are required by M.G.L. c. 54, § 107 to be enclosed")), .review, 306779⟩,
  -- (c) The local election official shall by telephone authorize the presiding officer to issue such certificate if said local election official determines that a voter at the polling place is entitled to it, and said presiding officer shall then similarly sign and issue such certificate.
  ⟨.duty, "The local election official", (.fact "if said local election official determines that a voter at the polling place is entitled to it, and said presiding officer shall then similarly sign and issue such certificate"), .no, "by telephone authorize the presiding officer to issue such certificate", [], (.fact "by telephone authorize the presiding officer to issue such certificate"), .review, 306780⟩,
  -- (d) If, after a certificate is furnished under 950 CMR 47.19, an envelope purporting to contain an early voting ballot is received from a voter to whom such a certificate has been issued, and opposite whose name on the list of early voters the capital letter C has been placed as herein required, said local election official shall mark across the face of such envelope “Rejected as Voted in Person”, and such envelope shall be preserved and destroyed in the manner provided by law for the retention, preservation and destruction of official ballots.
  ⟨.duty, "after a certificate is furnished under 950 CMR 47.19, an envelope purporting to contain an early voting ballot is received from a voter to whom such a certificate has been issued, and opposite", (.both (.fact "If") (.fact "whose name on the list of early voters the capital letter C has been placed as herein required, said local election official")), .no, "mark across the face of such envelope “Rejected as Voted in Person”, and such envelope shall be preserved and destroyed in the manner provided by law for the retention, preservation and destruction of official ballots", [], (.fact "mark across the face of such envelope “Rejected as Voted in Person”, and such envelope shall be preserved and destroyed in the manner provided by law for the retention, preservation and destruction of official ballots"), .review, 306781⟩
]
def art17433 : Article := ⟨17433,"950 CMR 47.19",art17433p0⟩

-- 950 CMR 47.20 https://www.mass.gov/regulations/950-CMR-4700-early-voting-procedures
def art17434p0 : Array Rule := #[
  -- The Secretary shall prepare for the use of election officers, local election officials and registrars of voters such printed information and instructions as he may deem proper to facilitate the operation of 950 CMR 47.00.
  ⟨.duty, "The Secretary", .yes, .no, "prepare for the use of election officers, local election officials and registrars of voters such printed information and instructions as he may deem proper to facilitate the operation of 950 CMR 47.00", [], (.fact "prepare for the use of election officers, local election officials and registrars of voters such printed information and instructions as he may deem proper to facilitate the operation of 950 CMR 47.00"), .review, 306782⟩,
  -- Such printed matter shall be transmitted to said officials prior to each state election.
  ⟨.duty, "Such printed matter", .yes, .no, "be transmitted to said officials prior to each state election", [], (.fact "be transmitted to said officials prior to each state election"), .review, 306783⟩,
  -- The Secretary may prepare and distribute such general information relative to said sections as he may deem expedient.
  ⟨.permission, "The Secretary", .yes, .no, "prepare and distribute such general information relative to said sections as he may deem expedient", [], (.fact "prepare and distribute such general information relative to said sections as he may deem expedient"), .review, 306784⟩
]
def art17434 : Article := ⟨17434,"950 CMR 47.20",art17434p0⟩

-- 950 CMR 47.21 https://www.mass.gov/regulations/950-CMR-4700-early-voting-procedures
def art17435p0 : Array Rule := #[
  -- Each envelope, so marked, all applications for early voter ballots and all lists referred to in 950 CMR 47.21 shall be preserved and destroyed in the manner provided by law for the retention, preservation or destruction of official ballots.
  ⟨.duty, "Each envelope, so marked, all applications for early voter ballots and all lists referred to in 950 CMR 47.21", .yes, .no, "be preserved and destroyed in the manner provided by law for the retention, preservation or destruction of official ballots", [], (.fact "be preserved and destroyed in the manner provided by law for the retention, preservation or destruction of official ballots"), .review, 306785⟩,
  -- REGULATORY AUTHORITY 950 CMR 47.00: M.G.L. c. 54, § 25B.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 950 CMR 47.00: M.G.L. c. 54, § 25B.", [], (.fact "REGULATORY AUTHORITY 950 CMR 47.00: M.G.L. c. 54, § 25B."), .nonoperative, 306786⟩
]
def art17435 : Article := ⟨17435,"950 CMR 47.21",art17435p0⟩

-- 950 CMR 48.01 https://www.mass.gov/regulations/950-CMR-4800-state-ballot-question-petitions
def art17436p0 : Array Rule := #[
  -- 950 CMR 48.00 governs the format of original state ballot question petition blanks as prepared by the Secretary of the Commonwealth, and copies thereof as defined herein, for the gathering of signatures, as well as the filing of such petitions with the Registrars of Voters for the certification of signatures, and thereafter with the Secretary of the Commonwealth, under the authority of M.G.L. c. 53, § 7.
  ⟨.scope, "950 CMR 48.00", .yes, .no, "the format of original state ballot question petition blanks as prepared by the Secretary of the Commonwealth, and copies thereof as defined herein, for the gathering of signatures, as well as the filing of such petitions with the Registrars of Voters for the certification of signatures, and thereafter with the Secretary of the Commonwealth, under the authority of M.G.L. c. 53, § 7", [], (.fact "the format of original state ballot question petition blanks as prepared by the Secretary of the Commonwealth, and copies thereof as defined herein, for the gathering of signatures, as well as the filing of such petitions with the Registrars of Voters for the certification of signatures, and thereafter with the Secretary of the Commonwealth, under the authority of M.G.L. c. 53, § 7"), .review, 306787⟩,
  -- 950 CMR 48.00 shall be interpreted to achieve and maintain accuracy, uniformity and securityfromforgeryand fraud in the procedures for gathering signatures, and to promote the right of eligible voters to sign such petitions, for such signatures to be certified where appropriate, and thereafter be allowed by the Secretary of the Commonwealth, and to therefore facilitate the operation of the initiative and referenda processes.
  ⟨.duty, "950 CMR 48.00", (.fact "where appropriate, and thereafter be allowed by the Secretary of the Commonwealth, and to therefore facilitate the operation of the initiative and referenda processes"), .no, "be interpreted to achieve and maintain accuracy, uniformity and securityfromforgeryand fraud in the procedures for gathering signatures, and to promote the right of eligible voters to sign such petitions, for such signatures to be certified", [], (.fact "be interpreted to achieve and maintain accuracy, uniformity and securityfromforgeryand fraud in the procedures for gathering signatures, and to promote the right of eligible voters to sign such petitions, for such signatures to be certified"), .review, 306788⟩
]
def art17436 : Article := ⟨17436,"950 CMR 48.01",art17436p0⟩

-- 950 CMR 48.02 https://www.mass.gov/regulations/950-CMR-4800-state-ballot-question-petitions
def art17437p0 : Array Rule := #[
  -- Disallowed signatures are the number of certified signatures which are in excess of the maximum number of allowable signatures from any one county pursuant to Amended Article 48 of the Massachusetts Constitution.
  ⟨.statement, "", .yes, .no, "Disallowed signatures are the number of certified signatures which are in excess of the maximum number of allowable signatures from any one county pursuant to Amended Article 48 of the Massachusetts Constitution.", [], (.fact "Disallowed signatures are the number of certified signatures which are in excess of the maximum number of allowable signatures from any one county pursuant to Amended Article 48 of the Massachusetts Constitution."), .nonoperative, 306789⟩,
  -- Disqualified signatures are signatures appearing on state ballot question petitions which are not in compliance with 950 CMR 48.07(2).
  ⟨.statement, "", .yes, .no, "Disqualified signatures are signatures appearing on state ballot question petitions which are not in compliance with 950 CMR 48.07(2).", [], (.fact "Disqualified signatures are signatures appearing on state ballot question petitions which are not in compliance with 950 CMR 48.07(2)."), .nonoperative, 306790⟩,
  -- Exact copies shall include anycopies ofanoriginalstate ballot question petition blank as prepared by the Secretary of the Commonwealth for each particular state ballot question which contain exactly the text and format, and are printed on the same paper size and paper color, of the original prepared by the Secretaryofthe Commonwealthfor that particular question, and which do not contain extraneous markings.
  ⟨.inclusion, "Exact copies", .yes, .no, "anycopies ofanoriginalstate ballot question petition blank as prepared by the Secretary of the Commonwealth for each particular state ballot question which contain exactly the text and format, and are printed on the same paper size and paper color, of the original prepared by the Secretaryofthe Commonwealthfor that particular question, and which do not contain extraneous markings", [], (.fact "anycopies ofanoriginalstate ballot question petition blank as prepared by the Secretary of the Commonwealth for each particular state ballot question which contain exactly the text and format, and are printed on the same paper size and paper color, of the original prepared by the Secretaryofthe Commonwealthfor that particular question, and which do not contain extraneous markings"), .review, 306791⟩,
  -- Extraneous markings shall include any marking on a state ballot question petition, as defined herein, which was not on the original petition blank as provided by the Secretary of the Commonwealth, and which is not information requested on the petition blank placed in the proper location.
  ⟨.inclusion, "Extraneous markings", .yes, .no, "any marking on a state ballot question petition, as defined herein, which was not on the original petition blank as provided by the Secretary of the Commonwealth, and which is not information requested on the petition blank placed in the proper location", [], (.fact "any marking on a state ballot question petition, as defined herein, which was not on the original petition blank as provided by the Secretary of the Commonwealth, and which is not information requested on the petition blank placed in the proper location"), .review, 306792⟩,
  -- The names and addresses of persons signing in the designated signature box shall not be considered “extraneous markings.” State ballot question petitions shall include initiative petitions for laws, initiative petitions for constitutional amendments, and referenda petitions as set forth in the Massachusetts Constitution.
  ⟨.construction, "The names and addresses of persons signing in the designated signature box", .yes, .no, "be considered “extraneous markings.” State ballot question petitions shall include initiative petitions for laws, initiative petitions for constitutional amendments, and referenda petitions as set forth in the Massachusetts Constitution", [], (.fact "be considered “extraneous markings.” State ballot question petitions shall include initiative petitions for laws, initiative petitions for constitutional amendments, and referenda petitions as set forth in the Massachusetts Constitution"), .review, 306793⟩,
  -- Uncertified signatures are those signatures which are contained on state ballot question petitions which have not been certified by three or more registrars of voters.
  ⟨.statement, "", .yes, .no, "Uncertified signatures are those signatures which are contained on state ballot question petitions which have not been certified by three or more registrars of voters.", [], (.fact "Uncertified signatures are those signatures which are contained on state ballot question petitions which have not been certified by three or more registrars of voters."), .nonoperative, 306794⟩
]
def art17437 : Article := ⟨17437,"950 CMR 48.02",art17437p0⟩

-- 950 CMR 48.03 https://www.mass.gov/regulations/950-CMR-4800-state-ballot-question-petitions
def art17438p0 : Array Rule := #[
  -- Petition forms shall printed on white paper no larger than 8 ½ inches by 14 inches.
  ⟨.duty, "Petition forms", .yes, .no, "printed on white paper no larger than 8 ½ inches by 14 inches", [], (.fact "printed on white paper no larger than 8 ½ inches by 14 inches"), .draft, 306795⟩,
  -- The petition shall contain printing on both sides of the paper and such printing shall only be in black ink.
  ⟨.duty, "The petition", .yes, .no, "contain printing on both sides of the paper and such printing shall only be in black ink", [], (.fact "contain printing on both sides of the paper and such printing shall only be in black ink"), .review, 306796⟩
]
def art17438 : Article := ⟨17438,"950 CMR 48.03",art17438p0⟩

-- 950 CMR 48.04 https://www.mass.gov/regulations/950-CMR-4800-state-ballot-question-petitions
def art17439p0 : Array Rule := #[
  -- (1) Heading. The petition form prepared by the Secretary of the Commonwealth may contain a heading.
  ⟨.permission, "Heading. The petition form prepared by the Secretary of the Commonwealth", .yes, .no, "contain a heading", [], (.fact "contain a heading"), .review, 306797⟩,
  -- The heading may include, but is not limited to, the following:
  ⟨.permission, "The heading", .yes, .no, "include, but is not limited to, the following", [], (.fact "include, but is not limited to, the following"), .review, 306798⟩,
  -- (a) the words, “The Commonwealth of Massachusetts”;
  ⟨.statement, "", .yes, .no, "(a) the words, “The Commonwealth of Massachusetts”;", [], (.fact "(a) the words, “The Commonwealth of Massachusetts”;"), .nonoperative, 306799⟩,
  -- (b) identification of the type of state ballot question petition (i.e., initiative petition for a law);
  ⟨.statement, "", .yes, .no, "(b) identification of the type of state ballot question petition (i.e., initiative petition for a law);", [], (.fact "(b) identification of the type of state ballot question petition (i.e., initiative petition for a law);"), .nonoperative, 306800⟩,
  -- (c) language identifying the authority for the petition (i.e., “Under Article XLVIII of the Amendments to the Constitution of the Commonwealth”);
  ⟨.statement, "", .yes, .no, "(c) language identifying the authority for the petition (i.e., “Under Article XLVIII of the Amendments to the Constitution of the Commonwealth”);", [], (.fact "(c) language identifying the authority for the petition (i.e., “Under Article XLVIII of the Amendments to the Constitution of the Commonwealth”);"), .nonoperative, 306801⟩,
  -- (d) the State Coat of Arms. (2) Filing Deadlines Box.
  ⟨.statement, "", .yes, .no, "(d) the State Coat of Arms. (2) Filing Deadlines Box.", [], (.fact "(d) the State Coat of Arms. (2) Filing Deadlines Box."), .nonoperative, 306802⟩,
  -- The petition form prepared by the Secretary of the Commonwealth shall include a box containing the applicable filing deadlines, including both:
  ⟨.inclusion, "The petition form prepared by the Secretary of the Commonwealth", .yes, .no, "a box containing the applicable filing deadlines, including both", [], (.fact "a box containing the applicable filing deadlines, including both"), .review, 306803⟩,
  -- (a) the last day and hour for filing with the local election officials for certification;
  ⟨.statement, "", .yes, .no, "(a) the last day and hour for filing with the local election officials for certification;", [], (.fact "(a) the last day and hour for filing with the local election officials for certification;"), .nonoperative, 306804⟩,
  -- and (b) the last day and hour for filingwiththe Secretary of the Commonwealth’s Elections Division.
  ⟨.statement, "", .yes, .no, "and (b) the last day and hour for filingwiththe Secretary of the Commonwealth’s Elections Division.", [], (.fact "and (b) the last day and hour for filingwiththe Secretary of the Commonwealth’s Elections Division."), .nonoperative, 306805⟩,
  -- (3) Summary. The petition form shall include the summary of the proposed measure, as written by the Attorney General;
  ⟨.inclusion, "Summary. The petition form", .yes, .no, "the summary of the proposed measure, as written by the Attorney General", [], (.fact "the summary of the proposed measure, as written by the Attorney General"), .review, 306806⟩,
  -- the summary shall appear above the First Ten Signers and the Signature Gathering Box.
  ⟨.duty, "the summary", .yes, .no, "appear above the First Ten Signers and the Signature Gathering Box", [], (.fact "appear above the First Ten Signers and the Signature Gathering Box"), .review, 306807⟩,
  -- (4) First Ten Signers. (a) The petition form shall include a box containing the names and addresses of the first ten signers of the petition, as required by the Massachusetts Constitution, and the box shall be identified as such.
  ⟨.inclusion, "First Ten Signers. (a) The petition form", .yes, .no, "a box containing the names and addresses of the first ten signers of the petition, as required by the Massachusetts Constitution, and the box shall be identified as such", [], (.fact "a box containing the names and addresses of the first ten signers of the petition, as required by the Massachusetts Constitution, and the box shall be identified as such"), .review, 306808⟩,
  -- The names and addresses of the first ten signers, as designated in writing by the filer of the petition at the time of filing, shall appear as they are on the certificates of voter registration provided at the time of filing;
  ⟨.duty, "The names and addresses of the first ten signers, as designated in writing by the filer of the petition at the time of filing", .yes, .no, "appear as they are on the certificates of voter registration provided at the time of filing", [], (.fact "appear as they are on the certificates of voter registration provided at the time of filing"), .review, 306809⟩,
  -- however: 1. Abbreviations of street designations will not be used, i.e. street and road shall not be abbreviated.
  ⟨.ban, "however: 1. Abbreviations of street designations will not be used, i.e. street and road", .yes, .no, "be abbreviated", [], (.fact "be abbreviated"), .review, 306810⟩,
  -- 2. Where an apartment or unit number is given on the voter registration certificate, it will be included on the petition in the following format: Name XX Street Name, # X City or Town
  ⟨.procedure, "2. it", (.fact "Where an apartment or unit number is given on the voter registration certificate"), .no, "be included on the petition in the following format: Name XX Street Name, # X City or Town", [], (.fact "be included on the petition in the following format: Name XX Street Name, # X City or Town"), .review, 306811⟩,
  -- (b) Accompanying the names and addresses of the first ten signers shall be the following statement of certification: “These names have been certified as names of registered voters in their places of residence.
  ⟨.construction, "Accompanying the names and addresses of the first ten signers", .yes, .no, "be the following statement of certification: “These names have been certified as names of registered voters in their places of residence", [], (.fact "be the following statement of certification: “These names have been certified as names of registered voters in their places of residence"), .review, 306812⟩,
  -- Originalpetitionwas filed on (date).” Below such statement shall appear the signature of the Secretary of the Commonwealth of Massachusetts.
  ⟨.duty, "Originalpetitionwas filed on (date).” Below such statement", .yes, .no, "appear the signature of the Secretary of the Commonwealth of Massachusetts", [], (.fact "appear the signature of the Secretary of the Commonwealth of Massachusetts"), .draft, 306813⟩,
  -- (5) Registrar Use Only Box. The petition form prepared by the Secretary of the Commonwealth may include a box for registrar use only.
  ⟨.permission, "Registrar Use Only Box. The petition form prepared by the Secretary of the Commonwealth", .yes, .no, "include a box for registrar use only", [], (.fact "include a box for registrar use only"), .review, 306814⟩,
  -- If included on the petition form, Registrars of Voters must utilize this box to comply with 950 CMR 55.02(1), and must mark the date and time the petitions are received in this box.
  ⟨.duty, "Registrars of Voters", (.fact "If included on the petition form"), .no, "utilize this box to comply with 950 CMR 55.02(1), and must mark the date and time the petitions are received in this box", [], (.both (.fact "utilize this box to comply with 950 CMR 55.02(1),") (.fact "mark the date and time the petitions are received in this box")), .review, 306815⟩,
  -- Registrars of Voters may also place in this box information they deem necessary, including, but not limited to, the following:
  ⟨.permission, "Registrars of Voters", .yes, .no, "also place in this box information they deem necessary, including, but not limited to, the following", [], (.fact "also place in this box information they deem necessary, including, but not limited to, the following"), .review, 306816⟩,
  -- (a) the name of the person submitting petitions;
  ⟨.statement, "", .yes, .no, "(a) the name of the person submitting petitions;", [], (.fact "(a) the name of the person submitting petitions;"), .nonoperative, 306817⟩,
  -- (b) the telephone number of the person submitting petitions;
  ⟨.statement, "", .yes, .no, "(b) the telephone number of the person submitting petitions;", [], (.fact "(b) the telephone number of the person submitting petitions;"), .nonoperative, 306818⟩,
  -- and (c) the number of petitions received.
  ⟨.statement, "", .yes, .no, "and (c) the number of petitions received.", [], (.fact "and (c) the number of petitions received."), .nonoperative, 306819⟩,
  -- (6) Circulator Information Box. The petition form prepared by the Secretary of the Commonwealth may contain additional printed circulator information, upon written request of the first ten signers of the petition.
  ⟨.permission, "Circulator Information Box. The petition form prepared by the Secretary of the Commonwealth", (.fact "upon written request of the first ten signers of the petition"), .no, "contain additional printed circulator information", [], (.fact "contain additional printed circulator information"), .review, 306820⟩
]
def art17439p1 : Array Rule := #[
  -- (a) Such request must be in writing and received at the time the petition is filed with the Secretary of the Commonwealth, and: 1.
  ⟨.duty, "Such request", .yes, .no, "be in writing and received at the time the petition is filed with the Secretary of the Commonwealth, and: 1", [], (.fact "be in writing and received at the time the petition is filed with the Secretary of the Commonwealth, and: 1"), .review, 306821⟩,
  -- The first ten signers shall be designated as “SPONSORS OF THIS PETITION.” 2.
  ⟨.duty, "The first ten signers", .yes, .no, "be designated as “SPONSORS OF THIS PETITION.” 2", [], (.fact "be designated as “SPONSORS OF THIS PETITION.” 2"), .review, 306822⟩,
  -- The first ten signers may choose either of the following messages to accompany the above designation: a.
  ⟨.permission, "The first ten signers", .yes, .no, "choose either of the following messages to accompany the above designation: a", [], (.fact "choose either of the following messages to accompany the above designation: a"), .review, 306823⟩,
  -- MAY BE CONTACTED AT; or b. REQUEST THAT YOU RETURN THIS PETITION TO.
  ⟨.permission, "", .yes, .no, "BE CONTACTED AT; or b. REQUEST THAT YOU RETURN THIS PETITION TO", [], (.fact "BE CONTACTED AT; or b. REQUEST THAT YOU RETURN THIS PETITION TO"), .review, 306824⟩,
  -- 3. Such circulator information may include an address and telephone number.
  ⟨.permission, "3. Such circulator information", .yes, .no, "include an address and telephone number", [], (.fact "include an address and telephone number"), .review, 306825⟩,
  -- 4. The heading for such address and telephone number shall reflect the letter of the petition as assigned by the Secretary of the Commonwealth pursuant to 950 CMR 48.04(10) (i.e. “Petition X”).
  ⟨.duty, "4. The heading for such address and telephone number", .yes, .no, "reflect the letter of the petition as assigned by the Secretary of the Commonwealth pursuant to 950 CMR 48.04(10) (i.e. “Petition X”)", [], (.fact "reflect the letter of the petition as assigned by the Secretary of the Commonwealth pursuant to 950 CMR 48.04(10) (i.e. “Petition X”)"), .review, 306826⟩,
  -- 5. Sample of format for circulator information: SPONSORS OF THIS PETITION MAY BE CONTACTED AT PETITION X X STREET NAME CITY/TOWN, MA XXXXX
  ⟨.permission, "5. Sample of format for circulator information: SPONSORS OF THIS PETITION", .yes, .no, "BE CONTACTED AT PETITION X X STREET NAME CITY/TOWN, MA XXXXX", [], (.fact "BE CONTACTED AT PETITION X X STREET NAME CITY/TOWN, MA XXXXX"), .review, 306827⟩,
  -- (XXX) XXX-XXXX (7) Circulator and Signer Information Box.
  ⟨.statement, "", .yes, .no, "(XXX) XXX-XXXX (7) Circulator and Signer Information Box.", [], (.fact "(XXX) XXX-XXXX (7) Circulator and Signer Information Box."), .nonoperative, 306828⟩,
  -- The petition form prepared by the Secretary of the Commonwealth may include a box for instructions to circulators and signers.
  ⟨.permission, "The petition form prepared by the Secretary of the Commonwealth", .yes, .no, "include a box for instructions to circulators and signers", [], (.fact "include a box for instructions to circulators and signers"), .review, 306829⟩,
  -- These instructions given by the Secretary of the Commonwealth may include, but are not limited to, the following:
  ⟨.permission, "These instructions given by the Secretary of the Commonwealth", .yes, .no, "include, but are not limited to, the following", [], (.fact "include, but are not limited to, the following"), .review, 306830⟩,
  -- (a) DO NOT ALTER THIS PETITION IN ANY WAY.
  ⟨.statement, "", .yes, .no, "(a) DO NOT ALTER THIS PETITION IN ANY WAY.", [], (.fact "(a) DO NOT ALTER THIS PETITION IN ANY WAY."), .nonoperative, 306831⟩,
  -- Additional markings on this petition will disqualify any signatures on this petition.
  ⟨.procedure, "Additional markings on this petition", .yes, .no, "disqualify any signatures on this petition", [], (.fact "disqualify any signatures on this petition"), .review, 306832⟩,
  -- (b) For your signature to be valid, you must be a registered voter in the city or town named below and your signature should be written substantially as registered.
  ⟨.construction, "For your signature to be valid, you", .yes, .no, "be a registered voter in the city or town named below and your signature should be written substantially as registered", [], (.fact "be a registered voter in the city or town named below and your signature should be written substantially as registered"), .review, 306833⟩,
  -- Do not sign the same petition more than once.
  ⟨.statement, "", .yes, .no, "Do not sign the same petition more than once.", [], (.fact "Do not sign the same petition more than once."), .nonoperative, 306834⟩,
  -- (c) If you are prevented by physical disability from writing, you may authorize some person to write your name and residence in your presence.
  ⟨.permission, "you", (.fact "If you are prevented by physical disability from writing"), .no, "authorize some person to write your name and residence in your presence", [], (.fact "authorize some person to write your name and residence in your presence"), .review, 306835⟩,
  -- (8) Signature Gathering Box. (a) The petition form prepared by the Secretary of the Commonwealth shall include a box for gathering signatures.
  ⟨.inclusion, "Signature Gathering Box. (a) The petition form prepared by the Secretary of the Commonwealth", .yes, .no, "a box for gathering signatures", [], (.fact "a box for gathering signatures"), .draft, 306836⟩,
  -- 1. On the left side of the box shall be a consecutively numbered column.
  ⟨.construction, "1. On the left side of the box", .yes, .no, "be a consecutively numbered column", [], (.fact "be a consecutively numbered column"), .review, 306837⟩,
  -- At the top of the column shall be the words “REGISTRAR USE.” 2.
  ⟨.construction, "At the top of the column", .yes, .no, "be the words “REGISTRAR USE.” 2", [], (.fact "be the words “REGISTRAR USE.” 2"), .review, 306838⟩,
  -- The next column shall be designated for the signatures of registered voters, and shall be appropriately labeled.
  ⟨.duty, "The next column", .yes, .no, "be designated for the signatures of registered voters, and shall be appropriately labeled", [], (.both (.fact "be designated for the signatures of registered voters,") (.fact "be appropriately labeled")), .review, 306839⟩,
  -- 3. The next column shall be designated for the addresses of those registered voters who signed in the previous column, and shall be appropriately labeled.
  ⟨.duty, "3. The next column", .yes, .no, "be designated for the addresses of those registered voters who signed in the previous column, and shall be appropriately labeled", [], (.both (.fact "be designated for the addresses of those registered voters who signed in the previous column,") (.fact "be appropriately labeled")), .review, 306840⟩,
  -- 4. The last two columns shall be used for the ward and precinct of the registered voter, respectively, and such columns shall be appropriately labeled.
  ⟨.duty, "4. The last two columns", .yes, .no, "be used for the ward and precinct of the registered voter, respectively, and such columns shall be appropriately labeled", [], (.fact "be used for the ward and precinct of the registered voter, respectively, and such columns shall be appropriately labeled"), .review, 306841⟩,
  -- (b) The Signature Gathering Box shall continue on the back side of the petition form.
  ⟨.duty, "The Signature Gathering Box", .yes, .no, "continue on the back side of the petition form", [], (.fact "continue on the back side of the petition form"), .draft, 306842⟩,
  -- The numbering shall continue in consecutive order from the front side of the petition form.
  ⟨.duty, "The numbering", .yes, .no, "continue in consecutive order from the front side of the petition form", [], (.fact "continue in consecutive order from the front side of the petition form"), .draft, 306843⟩,
  -- (c) The number of signature lines contained on the petition form shall be determined by the length of the summary.
  ⟨.duty, "The number of signature lines contained on the petition form", .yes, .no, "be determined by the length of the summary", [], (.fact "be determined by the length of the summary"), .review, 306844⟩
]
def art17439p2 : Array Rule := #[
  -- (9) Name of City or Town Box. The petition form prepared by the Secretary of the Commonwealth may include boxes for persons soliciting signatures to insert the name of a city or town.
  ⟨.permission, "Name of City or Town Box. The petition form prepared by the Secretary of the Commonwealth", .yes, .no, "include boxes for persons soliciting signatures to insert the name of a city or town", [], (.fact "include boxes for persons soliciting signatures to insert the name of a city or town"), .review, 306845⟩,
  -- Such boxes shall be appropriatelylabeled, i.e. “ONLY REGISTERED VOTERS OF ________________ MAY SIGN THIS SHEET.”
  ⟨.duty, "Such boxes", .yes, .no, "be appropriatelylabeled, i.e. “ONLY REGISTERED VOTERS OF ________________ MAY SIGN THIS SHEET.”", [], (.fact "be appropriatelylabeled, i.e. “ONLY REGISTERED VOTERS OF ________________ MAY SIGN THIS SHEET.”"), .review, 306846⟩,
  -- (10) Petition Designation. Each petition filed with the Secretary of the Commonwealth shall be assigned a designation determined by order of submission and this designation may be placed on the petition form so as to allow for easy identification (e.g.
  ⟨.duty, "Petition Designation. Each petition filed with the Secretary of the Commonwealth", .yes, .no, "be assigned a designation determined by order of submission and this designation may be placed on the petition form so as to allow for easy identification (e.g", [], (.fact "be assigned a designation determined by order of submission and this designation may be placed on the petition form so as to allow for easy identification (e.g"), .review, 306847⟩,
  -- A, B, C). Petition forms for supplemental signatures prepared by the Secretary of the Commonwealth shall be assigned a designation based on the original order of submission (e.g.
  ⟨.duty, "A, B, C). Petition forms for supplemental signatures prepared by the Secretary of the Commonwealth", .yes, .no, "be assigned a designation based on the original order of submission (e.g", [], (.fact "be assigned a designation based on the original order of submission (e.g"), .review, 306848⟩,
  -- AA, BB, CC). (11) Circulator Petition Sheet Number Box.
  ⟨.statement, "", .yes, .no, "AA, BB, CC). (11) Circulator Petition Sheet Number Box.", [], (.fact "AA, BB, CC). (11) Circulator Petition Sheet Number Box."), .nonoperative, 306849⟩,
  -- The petition form prepared by the Secretary of the Commonwealth may include a CirculatorPetitionSheetNumberBoxto be printed on the petition itself, upon written request of the first ten signers of the petition.
  ⟨.permission, "The petition form prepared by the Secretary of the Commonwealth", (.fact "upon written request of the first ten signers of the petition"), .no, "include a CirculatorPetitionSheetNumberBoxto be printed on the petition itself", [], (.fact "include a CirculatorPetitionSheetNumberBoxto be printed on the petition itself"), .draft, 306850⟩,
  -- (a) Such request to have a Circulator Petition Sheet Number Box printed on the petition blank must be in writing and received at the time the petition is filed with the Secretary of the Commonwealth.
  ⟨.duty, "Such request to have a Circulator Petition Sheet Number Box printed on the petition blank", .yes, .no, "be in writing and received at the time the petition is filed with the Secretary of the Commonwealth", [], (.fact "be in writing and received at the time the petition is filed with the Secretary of the Commonwealth"), .review, 306851⟩,
  -- (b) The numbering placed in the Circulator Petition Sheet Number Box may contain only numbers and the use of a connector—for example: 1 of 20, or 1/20, or just consecutive numbers.
  ⟨.permission, "The numbering placed in the Circulator Petition Sheet Number Box", .yes, .no, "contain only numbers and the use of a connector—for example: 1 of 20, or 1/20, or just consecutive numbers", [], (.fact "contain only numbers and the use of a connector—for example: 1 of 20, or 1/20, or just consecutive numbers"), .review, 306852⟩,
  -- The Circulator Petition Sheet Number Box may not contain any letters other than those in the connector—for example, no initials may be used.
  ⟨.ban, "The Circulator Petition Sheet Number Box", .yes, (.fact "other than those in the connector—for example, no initials may be used"), "contain any letters", [], (.fact "contain any letters"), .review, 306853⟩
]
def art17439 : Article := ⟨17439,"950 CMR 48.04",(art17439p0 ++ (art17439p1 ++ art17439p2))⟩

-- 950 CMR 48.05 https://www.mass.gov/regulations/950-CMR-4800-state-ballot-question-petitions
def art17440p0 : Array Rule := #[
  -- (1) Attention Voters. Thepetition form prepared by the Secretary of the Commonwealth may include on the back of the petition form the following, or substantially similar, statement: “ATTENTION VOTERS: Before signing, read signer information on other side.”
  ⟨.permission, "Attention Voters. Thepetition form prepared by the Secretary of the Commonwealth", .yes, .no, "include on the back of the petition form the following, or substantially similar, statement: “ATTENTION VOTERS: Before signing, read signer information on other side.”", [], (.fact "include on the back of the petition form the following, or substantially similar, statement: “ATTENTION VOTERS: Before signing, read signer information on other side.”"), .review, 306854⟩,
  -- (2) Below the last line of the Signature Gathering Box shall appear a warning which shall read as follows: WARNING- criminal penalty for unlawfully signing, altering, defacing, mutilating, destroying, or suppressing this petition: fine of up to $1,000 or imprisonment for up to one year.
  ⟨.duty, "Below the last line of the Signature Gathering Box", .yes, .no, "appear a warning which shall read as follows: WARNING- criminal penalty for unlawfully signing, altering, defacing, mutilating, destroying, or suppressing this petition: fine of up to $1,000 or imprisonment for up to one year", [], (.fact "appear a warning which shall read as follows: WARNING- criminal penalty for unlawfully signing, altering, defacing, mutilating, destroying, or suppressing this petition: fine of up to $1,000 or imprisonment for up to one year"), .review, 306855⟩,
  -- The penalty contained in the warning shall be that found in M.G.L. c. 56, § 11.
  ⟨.duty, "The penalty contained in the warning", .yes, .no, "be that found in M.G.L. c. 56, § 11", [], (.fact "be that found in M.G.L. c. 56, § 11"), .review, 306856⟩,
  -- (3) Registrar Information Area. petition form prepared by the Secretary of the Commonwealth may include an area containing information and instructions to Registrars of Voters.
  ⟨.permission, "Registrar Information Area. petition form prepared by the Secretary of the Commonwealth", .yes, .no, "include an area containing information and instructions to Registrars of Voters", [], (.fact "include an area containing information and instructions to Registrars of Voters"), .review, 306857⟩,
  -- If such an area is included on a petition form, the codes used by the Registrars of Voters when certifying signatures, found at 950 CMR 55.00, et seq., shall be placed upon the petition form in this area.
  ⟨.duty, "the codes used by the Registrars of Voters found at 950 CMR 55.00, et seq", (.both (.fact "If such an area is included on a petition form") (.both (.fact "when certifying signatures") (.fact "upon the petition form in this area"))), .no, "be placed", [], (.fact "be placed"), .review, 306858⟩,
  -- Further, instructions to Registrars of Voters may include, but are not limited to, the following:
  ⟨.permission, "Further, instructions to Registrars of Voters", .yes, .no, "include, but are not limited to, the following", [], (.fact "include, but are not limited to, the following"), .review, 306859⟩,
  -- (a) You must time-stamp or write in date and time these papers are received;
  ⟨.duty, "You", .yes, .no, "time-stamp or write in date and time these papers are received", [], (.fact "time-stamp or write in date and time these papers are received"), .review, 306860⟩,
  -- (b) Check thus . against the name of each qualified voter to be certified;
  ⟨.statement, "", .yes, .no, "(b) Check thus . against the name of each qualified voter to be certified;", [], (.fact "(b) Check thus . against the name of each qualified voter to be certified;"), .nonoperative, 306861⟩,
  -- (c) For names not certified, use the code at the right;
  ⟨.statement, "", .yes, .no, "(c) For names not certified, use the code at the right;", [], (.fact "(c) For names not certified, use the code at the right;"), .nonoperative, 306862⟩,
  -- (d) Draw a line through any blank spaces not containing signatures;
  ⟨.statement, "", .yes, .no, "(d) Draw a line through any blank spaces not containing signatures;", [], (.fact "(d) Draw a line through any blank spaces not containing signatures;"), .nonoperative, 306863⟩,
  -- (e) Each sheet must be certified by at least three registrars;
  ⟨.duty, "Each sheet", .yes, .no, "be certified by at least three registrars", [], (.fact "be certified by at least three registrars"), .review, 306864⟩,
  -- (f) A facsimile stamp is acceptable;
  ⟨.statement, "", .yes, .no, "(f) A facsimile stamp is acceptable;", [], (.fact "(f) A facsimile stamp is acceptable;"), .nonoperative, 306865⟩,
  -- and (g) The date on which certification must be completed.
  ⟨.duty, "and (g) The date on", (.fact "which certification"), .no, "be completed", [], (.fact "be completed"), .review, 306866⟩,
  -- (4) Certification of Signatures Box.
  ⟨.statement, "", .yes, .no, "(4) Certification of Signatures Box.", [], (.fact "(4) Certification of Signatures Box."), .nonoperative, 306867⟩,
  -- The petition form prepared by the Secretary of the Commonwealth shall include a Certification of Signatures Box in which the Registrars of Voters of the certifying municipalityshallindicate the name of the city or town, the county in which it is located, and the month and date of certification.
  ⟨.inclusion, "The petition form prepared by the Secretary of the Commonwealth", .yes, .no, "a Certification of Signatures Box in which the Registrars of Voters of the certifying municipalityshallindicate the name of the city or town, the county in which it is located, and the month and date of certification", [], (.fact "a Certification of Signatures Box in which the Registrars of Voters of the certifying municipalityshallindicate the name of the city or town, the county in which it is located, and the month and date of certification"), .review, 306868⟩,
  -- Further, the box shall contain the statement “We certify that (number of names certified- use numbers and words) above signatures checked thus . are names of qualified voters from this city or town.”
  ⟨.duty, "Further, the box", .yes, .no, "contain the statement “We certify that (number of names certified- use numbers and words) above signatures checked thus . are names of qualified voters from this city or town.”", [], (.fact "contain the statement “We certify that (number of names certified- use numbers and words) above signatures checked thus . are names of qualified voters from this city or town.”"), .review, 306869⟩
]
def art17440 : Article := ⟨17440,"950 CMR 48.05",art17440p0⟩

-- 950 CMR 48.06 https://www.mass.gov/regulations/950-CMR-4800-state-ballot-question-petitions
def art17441p0 : Array Rule := #[
  -- (1) Registrars of Voters shall follow procedures for certifying signatures set forth at M.G.
  ⟨.duty, "Registrars of Voters", .yes, .no, "follow procedures for certifying signatures set forth at M.G", [], (.fact "follow procedures for certifying signatures set forth at M.G"), .draft, 306870⟩,
  -- L. c. 53, § 7 and 950 CMR 55.00 et seq., and shall not examine the petitions forms for extraneous markings nor determine whether the petition forms are exact copies.
  ⟨.ban, "L. c. 53, § 7 and 950 CMR 55.00 et seq., and", .yes, .no, "examine the petitions forms for extraneous markings nor determine whether the petition forms are exact copies", [], (.fact "examine the petitions forms for extraneous markings nor determine whether the petition forms are exact copies"), .review, 306871⟩,
  -- (2) Registrars of Voters must mark eachpetition form with the date and time the petitions are received as required by 950 CMR 55.02(1).
  ⟨.duty, "Registrars of Voters", .yes, .no, "mark eachpetition form with the date and time the petitions are received as required by 950 CMR 55.02(1)", [], (.fact "mark eachpetition form with the date and time the petitions are received as required by 950 CMR 55.02(1)"), .review, 306872⟩,
  -- If the Secretary of the Commonwealth includes a box for registrar use only, the Registrars of Voters must mark the date and time within that box.
  ⟨.duty, "the Registrars of Voters", (.fact "If the Secretary of the Commonwealth includes a box for registrar use only"), .no, "mark the date and time within that box", [], (.fact "mark the date and time within that box"), .review, 306873⟩,
  -- Registrars of Voters may also place in that box information they deem necessary, including, but not limited to, the following:
  ⟨.permission, "Registrars of Voters", .yes, .no, "also place in that box information they deem necessary, including, but not limited to, the following", [], (.fact "also place in that box information they deem necessary, including, but not limited to, the following"), .review, 306874⟩,
  -- (a) the name of the person submitting petitions;
  ⟨.statement, "", .yes, .no, "(a) the name of the person submitting petitions;", [], (.fact "(a) the name of the person submitting petitions;"), .nonoperative, 306875⟩,
  -- (b) the telephone number of the person submitting petitions;
  ⟨.statement, "", .yes, .no, "(b) the telephone number of the person submitting petitions;", [], (.fact "(b) the telephone number of the person submitting petitions;"), .nonoperative, 306876⟩,
  -- and (c) the number of petitions received.
  ⟨.statement, "", .yes, .no, "and (c) the number of petitions received.", [], (.fact "and (c) the number of petitions received."), .nonoperative, 306877⟩,
  -- (3) Registrars of Voters shall not mark the petition forms in any areas other than those in which they are authorized or required to write.
  ⟨.ban, "Registrars of Voters", .yes, (.fact "other than those in which they are authorized or required to write"), "mark the petition forms in any areas", [], (.fact "mark the petition forms in any areas"), .review, 306878⟩,
  -- (4) Registrars of Voters shall certify signatures pursuant to 950 CMR 55.00 et seq., on petition forms without regard to the presence of any extraneous markings.
  ⟨.duty, "Registrars of Voters", .yes, .no, "certify signatures pursuant to 950 CMR 55.00 et seq., on petition forms without regard to the presence of any extraneous markings", [], (.fact "certify signatures pursuant to 950 CMR 55.00 et seq., on petition forms without regard to the presence of any extraneous markings"), .review, 306879⟩,
  -- (5) Persons submitting petition forms shall be responsible for retrieving the petition forms from the Registrars of Voters upon completion of certification, and the Registrars of Voters shall not be responsible for forwarding any petition forms to the Secretary of the Commonwealth.
  ⟨.duty, "Persons submitting petition forms", (.fact "upon completion of certification, and the Registrars of Voters shall not be responsible for forwarding any petition forms to the Secretary of the Commonwealth"), .no, "be responsible for retrieving the petition forms from the Registrars of Voters", [], (.fact "be responsible for retrieving the petition forms from the Registrars of Voters"), .review, 306880⟩,
  -- (6) The Registrars of Voters failure to comply with any requirement of 950 CMR 48.06, and the requirements of 950 CMR 55.02 et seq. as referenced herein, except 950 CMR 55.02(7), shall not invalidate their certification.
  ⟨.ban, "The Registrars of Voters failure to comply with any requirement of 950 CMR 48.06, and the requirements of 950 CMR 55.02 et seq. as referenced herein", .yes, (.fact "except 950 CMR 55.02(7)"), "invalidate their certification", [], (.fact "invalidate their certification"), .review, 306881⟩
]
def art17441 : Article := ⟨17441,"950 CMR 48.06",art17441p0⟩

-- 950 CMR 48.07 https://www.mass.gov/regulations/950-CMR-4800-state-ballot-question-petitions
def art17442p0 : Array Rule := #[
  -- (1) The Secretary of the Commonwealth shall review all submitted petitions forms to ensure that each petition form contains the signatures of three or more Registrars of Voters.
  ⟨.duty, "The Secretary of the Commonwealth", .yes, .no, "review all submitted petitions forms to ensure that each petition form contains the signatures of three or more Registrars of Voters", [], (.fact "review all submitted petitions forms to ensure that each petition form contains the signatures of three or more Registrars of Voters"), .review, 306882⟩,
  -- Petition forms which fail to contain the signatures of three or more Registrars of Voters will not be counted towards the total number of required signatures.
  ⟨.ban, "Petition forms", (.fact "which fail to contain the signatures of three or more Registrars of Voters"), .no, "be counted towards the total number of required signatures", [], (.fact "be counted towards the total number of required signatures"), .review, 306883⟩,
  -- The signatures contained on such petition forms will be designated as “uncertified.”
  ⟨.procedure, "The signatures contained on such petition forms", .yes, .no, "be designated as “uncertified.”", [], (.fact "be designated as “uncertified.”"), .review, 306884⟩,
  -- (2) The Secretary of the Commonwealth shall review all submitted petition forms for extraneous markings and compliance with exact copy requirements.
  ⟨.duty, "The Secretary of the Commonwealth", .yes, .no, "review all submitted petition forms for extraneous markings and compliance with exact copy requirements", [], (.fact "review all submitted petition forms for extraneous markings and compliance with exact copy requirements"), .review, 306885⟩,
  -- Signatures contained on petition forms which have extraneous markings, or signatures contained on petition forms which are not exact copies, will not be counted towards the total number of required signatures.
  ⟨.procedure, "Signatures contained on petition forms", (.fact "which have extraneous markings, or signatures contained on petition forms which are not exact copies"), .no, "not be counted towards the total number of required signatures", [], (.fact "not be counted towards the total number of required signatures"), .review, 306886⟩,
  -- The signatures contained on such petition forms will be designated as “disqualified.”
  ⟨.procedure, "The signatures contained on such petition forms", .yes, .no, "be designated as “disqualified.”", [], (.fact "be designated as “disqualified.”"), .review, 306887⟩,
  -- (a) Examples of extraneous markings include, but are not limited to, the following: 1. highlighting;
  ⟨.inclusion, "Examples of extraneous markings", .yes, .no, "but are not limited to, the following: 1. highlighting", [], (.fact "but are not limited to, the following: 1. highlighting"), .review, 306888⟩,
  -- 2. underlining; 3. scribbles; 4. doodles;
  ⟨.statement, "", .yes, .no, "2. underlining; 3. scribbles; 4. doodles;", [], (.fact "2. underlining; 3. scribbles; 4. doodles;"), .nonoperative, 306889⟩,
  -- 5. instructional language (i.e. “over” or “see other side”);
  ⟨.statement, "", .yes, .no, "5. instructional language (i.e. “over” or “see other side”);", [], (.fact "5. instructional language (i.e. “over” or “see other side”);"), .nonoperative, 306890⟩,
  -- 6. the name or initials of the circulator;
  ⟨.statement, "", .yes, .no, "6. the name or initials of the circulator;", [], (.fact "6. the name or initials of the circulator;"), .nonoperative, 306891⟩,
  -- or 7. the telephone number of the circulator.
  ⟨.statement, "", .yes, .no, "or 7. the telephone number of the circulator.", [], (.fact "or 7. the telephone number of the circulator."), .nonoperative, 306892⟩,
  -- (b) Examples of petition forms which are not exact copies include, but are not limited to, the following: 1. the paper size or color is different than that prepared by the Secretary;
  ⟨.inclusion, "Examples of petition forms", (.fact "which are not exact copies"), .no, "but are not limited to, the following: 1. the paper size or color is different than that prepared by the Secretary", [], (.fact "but are not limited to, the following: 1. the paper size or color is different than that prepared by the Secretary"), .review, 306893⟩,
  -- 2. the original text is missing or altered;
  ⟨.statement, "", .yes, .no, "2. the original text is missing or altered;", [], (.fact "2. the original text is missing or altered;"), .nonoperative, 306894⟩,
  -- 3. the petition form is one which was sent by facsimile;
  ⟨.statement, "", .yes, .no, "3. the petition form is one which was sent by facsimile;", [], (.fact "3. the petition form is one which was sent by facsimile;"), .nonoperative, 306895⟩,
  -- 4. the petition form contains printing on only one side;
  ⟨.statement, "", .yes, .no, "4. the petition form contains printing on only one side;", [], (.fact "4. the petition form contains printing on only one side;"), .nonoperative, 306896⟩,
  -- 5. the petition form contains two front sides, and therefore there is no box for the Registrars of Voters to certify the number of signatures certified signatures contained thereon;
  ⟨.statement, "", .yes, .no, "5. the petition form contains two front sides, and therefore there is no box for the Registrars of Voters to certify the number of signatures certified signatures contained thereon;", [], (.fact "5. the petition form contains two front sides, and therefore there is no box for the Registrars of Voters to certify the number of signatures certified signatures contained thereon;"), .nonoperative, 306897⟩,
  -- or 6. the petition form contains a different number of signature lines than the number on the original petition form as prepared by the Secretary.
  ⟨.statement, "", .yes, .no, "or 6. the petition form contains a different number of signature lines than the number on the original petition form as prepared by the Secretary.", [], (.fact "or 6. the petition form contains a different number of signature lines than the number on the original petition form as prepared by the Secretary."), .nonoperative, 306898⟩,
  -- (3) The Secretary of the Commonwealth shall thereafter review all submitted petition forms to determine the total number of certified signatures.
  ⟨.duty, "The Secretary of the Commonwealth", .yes, .no, "thereafter review all submitted petition forms to determine the total number of certified signatures", [], (.fact "thereafter review all submitted petition forms to determine the total number of certified signatures"), .draft, 306899⟩,
  -- (4) The Secretary of the Commonwealth shall review all submitted petition forms to ensure that no more than ¼ of the total number of required signatures is from any one county.
  ⟨.duty, "The Secretary of the Commonwealth", .yes, .no, "review all submitted petition forms to ensure that no more than ¼ of the total number of required signatures is from any one county", [], (.fact "review all submitted petition forms to ensure that no more than ¼ of the total number of required signatures is from any one county"), .draft, 306900⟩,
  -- The number of certified signatures in excess in any one county shall be designated as “disallowed.”
  ⟨.duty, "The number of certified signatures in excess in any one county", .yes, .no, "be designated as “disallowed.”", [], (.fact "be designated as “disallowed.”"), .review, 306901⟩
]
def art17442 : Article := ⟨17442,"950 CMR 48.07",art17442p0⟩

-- 950 CMR 48.08 https://www.mass.gov/regulations/950-CMR-4800-state-ballot-question-petitions
def art17443p0 : Array Rule := #[
  -- To ensure the integrity of state ballot questionpetitionsinthe process of submission to local election officials and filing with the Secretary of the Commonwealth pursuant to Amended Article 48 of the Massachusetts Constitution, and with reference to the holdings in Hurst v.
  ⟨.statement, "", .yes, .no, "To ensure the integrity of state ballot questionpetitionsinthe process of submission to local election officials and filing with the Secretary of the Commonwealth pursuant to Amended Article 48 of the Massachusetts Constitution, and with reference to the holdings in Hurst v.", [], (.fact "To ensure the integrity of state ballot questionpetitionsinthe process of submission to local election officials and filing with the Secretary of the Commonwealth pursuant to Amended Article 48 of the Massachusetts Constitution, and with reference to the holdings in Hurst v."), .nonoperative, 306902⟩,
  -- State Ballot Commission, 427 Mass.
  ⟨.statement, "", .yes, .no, "State Ballot Commission, 427 Mass.", [], (.fact "State Ballot Commission, 427 Mass."), .nonoperative, 306903⟩,
  -- 825 (1998), and Walsh v. Secretary of the Commonwealth, 430 Mass.
  ⟨.statement, "", .yes, .no, "825 (1998), and Walsh v. Secretary of the Commonwealth, 430 Mass.", [], (.fact "825 (1998), and Walsh v. Secretary of the Commonwealth, 430 Mass."), .nonoperative, 306904⟩,
  -- 103 (1999), state ballot question petitions shall not be a public record in the possession of local election officials.
  ⟨.construction, "103 (1999), state ballot question petitions", .yes, .no, "be a public record in the possession of local election officials", [], (.fact "be a public record in the possession of local election officials"), .review, 306905⟩,
  -- Such petitions shall not beapublicrecordin the possession of the Secretary of the Commonwealth until after the filing deadline set forth in the Massachusetts Constitution and a reasonable time for processing by the Secretary of the Commonwealth.
  ⟨.ban, "Such petitions", .yes, .no, "beapublicrecordin the possession of the Secretary of the Commonwealth until after the filing deadline set forth in the Massachusetts Constitution and a reasonable time for processing by the Secretary of the Commonwealth", [], (.fact "beapublicrecordin the possession of the Secretary of the Commonwealth until after the filing deadline set forth in the Massachusetts Constitution and a reasonable time for processing by the Secretary of the Commonwealth"), .review, 306906⟩,
  -- Prior to the deadline for filing state ballot question petitions with the Secretary of the Commonwealth as set forth in the Massachusetts Constitution, the names and addresses of the additional signers shall not be disclosed by either local election officials or the Secretary of the Commonwealth.
  ⟨.ban, "Prior to the deadline for filing state ballot question petitions with the Secretary of the Commonwealth as set forth in the Massachusetts Constitution, the names and addresses of the additional signers", .yes, .no, "be disclosed by either local election officials or the Secretary of the Commonwealth", [], (.fact "be disclosed by either local election officials or the Secretary of the Commonwealth"), .review, 306907⟩,
  -- In no event shall the state ballot question petitions be open for public inspectionuntil the Secretary has provided the first ten signers with a final official count ofthe number of certified signatures.
  ⟨.duty, "In no event", .yes, .no, "the state ballot question petitions be open for public inspectionuntil the Secretary has provided the first ten signers with a final official count ofthe number of certified signatures", [], (.fact "the state ballot question petitions be open for public inspectionuntil the Secretary has provided the first ten signers with a final official count ofthe number of certified signatures"), .draft, 306908⟩,
  -- Processing by the Secretary of the Commonwealth includes determining the total number of certified signatures, disallowed signatures, and disqualified signatures, pursuant to 950 CMR 48.07 et seq.
  ⟨.inclusion, "Processing by the Secretary of the Commonwealth", .yes, .no, "determining the total number of certified signatures, disallowed signatures, and disqualified signatures, pursuant to 950 CMR 48.07 et seq", [], (.fact "determining the total number of certified signatures, disallowed signatures, and disqualified signatures, pursuant to 950 CMR 48.07 et seq"), .review, 306909⟩,
  -- REGULATORY AUTHORITY 950 CMR 48.00: M.G.L. c. 53, § 7.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 950 CMR 48.00: M.G.L. c. 53, § 7.", [], (.fact "REGULATORY AUTHORITY 950 CMR 48.00: M.G.L. c. 53, § 7."), .nonoperative, 306910⟩
]
def art17443 : Article := ⟨17443,"950 CMR 48.08",art17443p0⟩

-- 950 CMR 49.01 https://www.mass.gov/regulations/950-CMR-4900-confidential-voter-registration
def art17444p0 : Array Rule := #[
  -- 950 CMR 49.00 sets forth the procedures for implementing voter registration procedures for qualified confidentialvoters as set forthinM.G.L. c. 51, §§ 4, 21 and 44 as amended by St. 1998, c. 87.
  ⟨.purpose, "950 CMR 49.00", .yes, .no, "the procedures for implementing voter registration procedures for qualified confidentialvoters as set forthinM.G.L. c. 51, §§ 4, 21 and 44 as amended by St. 1998, c. 87", [], (.fact "the procedures for implementing voter registration procedures for qualified confidentialvoters as set forthinM.G.L. c. 51, §§ 4, 21 and 44 as amended by St. 1998, c. 87"), .review, 306911⟩
]
def art17444 : Article := ⟨17444,"950 CMR 49.01",art17444p0⟩

-- 950 CMR 49.02 https://www.mass.gov/regulations/950-CMR-4900-confidential-voter-registration
def art17445p0 : Array Rule := #[
  -- St. 1998, c. 87 amends M.G.L. c. 51, §§ 4, 21, and 44.
  ⟨.statement, "", .yes, .no, "St. 1998, c. 87 amends M.G.L. c. 51, §§ 4, 21, and 44.", [], (.fact "St. 1998, c. 87 amends M.G.L. c. 51, §§ 4, 21, and 44."), .nonoperative, 306912⟩,
  -- The purpose of 950 CMR 49.00 is to insure that the name and residence of those persons who provide the registrars with a court order grantingprotection, evidence of residence in a protective shelter, or an affidavit signed by the chiefof police or his designee permitting certain information to be withheld from the public under M.G.
  ⟨.purpose, "The", .yes, .no, "950 CMR 49.00 is to insure that the name and residence of those persons who provide the registrars with a court order grantingprotection, evidence of residence in a protective shelter, or an affidavit signed by the chiefof police or his designee permitting certain information to be withheld from the public under M.G", [], (.fact "950 CMR 49.00 is to insure that the name and residence of those persons who provide the registrars with a court order grantingprotection, evidence of residence in a protective shelter, or an affidavit signed by the chiefof police or his designee permitting certain information to be withheld from the public under M.G"), .review, 306913⟩,
  -- L. c. 265, § 24C, shall not appear on the street list or on the annual register and shall not be disclosed to any person.
  ⟨.ban, "L. c. 265, § 24C", .yes, .no, "appear on the street list or on the annual register and shall not be disclosed to any person", [], (.fact "appear on the street list or on the annual register and shall not be disclosed to any person"), .review, 306914⟩,
  -- Furthermore, the voter registration affidavit, as required by M.G.L. c. 51, § 44, of any person listed above shall not be a public record.
  ⟨.construction, "Furthermore, the voter registration affidavit, as required by M.G.L. c. 51, § 44, of any person listed above", .yes, .no, "be a public record", [], (.fact "be a public record"), .review, 306915⟩
]
def art17445 : Article := ⟨17445,"950 CMR 49.02",art17445p0⟩

-- 950 CMR 49.03 https://www.mass.gov/regulations/950-CMR-4900-confidential-voter-registration
def art17446p0 : Array Rule := #[
  -- For the purpose of 950 C.M.R. 49.00 et seq. the following words shall, unless the context otherwise indicates, have the following meanings: Secretary means the Secretary of the Commonwealth.
  ⟨.duty, "For the purpose of 950 C.M.R. 49.00 et seq. the following words", .yes, (.fact "unless the context otherwise indicates"), "have the following meanings: Secretary means the Secretary of the Commonwealth", [], (.fact "have the following meanings: Secretary means the Secretary of the Commonwealth"), .review, 306916⟩,
  -- Registrar means registrar, assistant registrar, clerk, assistant clerk, or boards having similar duties.
  ⟨.definition, "Registrar", .yes, .no, "registrar, assistant registrar, clerk, assistant clerk, or boards having similar duties", [], (.fact "registrar, assistant registrar, clerk, assistant clerk, or boards having similar duties"), .review, 306917⟩,
  -- Court Order means a certified copy of a court order.
  ⟨.definition, "Court Order", .yes, .no, "a certified copy of a court order", [], (.fact "a certified copy of a court order"), .draft, 306918⟩,
  -- Shelter means any refuge, shelter, safe home, institution or center designated for the purpose of providing residential placement for persons who are in crisis because they have suffered or are at a substantial risk of suffering serious physical or emotional injury as a result of abuse, neglect, or abandonment.
  ⟨.definition, "Shelter", .yes, .no, "any refuge, shelter, safe home, institution or center designated for the purpose of providing residential placement for persons who are in crisis because they have suffered or are at a substantial risk of suffering serious physical or emotional injury as a result of abuse, neglect, or abandonment", [], (.fact "any refuge, shelter, safe home, institution or center designated for the purpose of providing residential placement for persons who are in crisis because they have suffered or are at a substantial risk of suffering serious physical or emotional injury as a result of abuse, neglect, or abandonment"), .review, 306919⟩,
  -- Certificate of Confidential Registration means a certificateissuedbythelocal registrars to a person who has qualified as a confidential voter.
  ⟨.definition, "Certificate of Confidential Registration", .yes, .no, "a certificateissuedbythelocal registrars to a person who has qualified as a confidential voter", [], (.fact "a certificateissuedbythelocal registrars to a person who has qualified as a confidential voter"), .draft, 306920⟩
]
def art17446 : Article := ⟨17446,"950 CMR 49.03",art17446p0⟩

-- 950 CMR 49.04 https://www.mass.gov/regulations/950-CMR-4900-confidential-voter-registration
def art17447p0 : Array Rule := #[
  -- Registrars, assistant registrars, or boards having similar duties under any special or general law, shall not place on the street list or annualregister or disclose to any person the name and residence of a voter providing the registrars with a copy of a court order granting protection, evidence of residence in a protective shelter, or an affidavit signed by a chief of police or his designee that the voter is entitled to have certain information withheld from the public under M.G.L. c. 265, § 24C.
  ⟨.ban, "Registrars, assistant registrars, or boards having similar duties under any special or general law", .yes, .no, "place on the street list or annualregister or disclose to any person the name and residence of a voter providing the registrars with a copy of a court order granting protection, evidence of residence in a protective shelter, or an affidavit signed by a chief of police or his designee that the voter is entitled to have certain information withheld from the public under M.G.L. c. 265, § 24C", [], (.fact "place on the street list or annualregister or disclose to any person the name and residence of a voter providing the registrars with a copy of a court order granting protection, evidence of residence in a protective shelter, or an affidavit signed by a chief of police or his designee that the voter is entitled to have certain information withheld from the public under M.G.L. c. 265, § 24C"), .review, 306921⟩,
  -- The affidavit of voterregistrationof any person providing the registrars with a copy of a courtordergrantingprotection, evidence of residence in a protective shelter, or an affidavit signed by the chief of police or his designee that the voter is entitled to have certain information withheld under M.G.L. c. 265, § 24C, shall not be a public record.
  ⟨.right, "The affidavit of voterregistrationof any person providing the registrars with a copy of a courtordergrantingprotection, evidence of residence in a protective shelter, or an affidavit signed by the chief of police or his designee", (.fact "that the voter"), .no, "have certain information withheld under M.G.L. c. 265, § 24C, shall not be a public record", [], (.fact "have certain information withheld under M.G.L. c. 265, § 24C, shall not be a public record"), .review, 306922⟩
]
def art17447 : Article := ⟨17447,"950 CMR 49.04",art17447p0⟩

-- 950 CMR 49.05 https://www.mass.gov/regulations/950-CMR-4900-confidential-voter-registration
def art17448p0 : Array Rule := #[
  -- A voter with a court order granting protection must present the registrar with the order in order to qualify for confidential voter registration.
  ⟨.duty, "A voter with a court order granting protection", .yes, .no, "present the registrar with the order in order to qualify for confidential voter registration", [], (.fact "present the registrar with the order in order to qualify for confidential voter registration"), .draft, 306923⟩,
  -- The registrar must then maintain a copy of that order.
  ⟨.duty, "The registrar", .yes, .no, "then maintain a copy of that order", [], (.fact "then maintain a copy of that order"), .draft, 306924⟩,
  -- The copy of the order in the possession of the registrar shall not be a public record.
  ⟨.construction, "The copy of the order in the possession of the registrar", .yes, .no, "be a public record", [], (.fact "be a public record"), .review, 306925⟩,
  -- 60 days after the date the court order expires, unless proof that the court order has been extended is provided by the voter, the name and residence ofthe voter shallbecome a public record and shall be placed on the street list and the annualregister as required byM.G.L. c. 51, §§ 4, 37 and 58.
  ⟨.duty, "60 days after the date the court order expires, the name and residence ofthe voter shallbecome a public record and", .yes, (.fact "unless proof that the court order has been extended is provided by the voter"), "be placed on the street list and the annualregister as required byM.G.L. c. 51, §§ 4, 37 and 58", [], (.fact "be placed on the street list and the annualregister as required byM.G.L. c. 51, §§ 4, 37 and 58"), .review, 306926⟩,
  -- The court order and any proof that the order has been extended shall remain confidential and shall not become a public record.
  ⟨.duty, "The court order and any proof", (.fact "that the order has been extended"), .no, "remain confidential and shall not become a public record", [], (.fact "remain confidential and shall not become a public record"), .review, 306927⟩
]
def art17448 : Article := ⟨17448,"950 CMR 49.05",art17448p0⟩

-- 950 CMR 49.06 https://www.mass.gov/regulations/950-CMR-4900-confidential-voter-registration
def art17449p0 : Array Rule := #[
  -- A voter must provide a letter to the registrar from the director of the shelter stating that the voter is a resident in order to qualify for confidential registration.
  ⟨.duty, "A voter", .yes, .no, "provide a letter to the registrar from the director of the shelter stating that the voter is a resident in order to qualify for confidential registration", [], (.fact "provide a letter to the registrar from the director of the shelter stating that the voter is a resident in order to qualify for confidential registration"), .draft, 306928⟩,
  -- The confidential voter must thenannually (within one year and 60 days from the previous letter) provide a letter from the director of the shelter in order for his or her registration to remain confidential.
  ⟨.duty, "The confidential voter", .yes, .no, "thenannually (within one year and 60 days from the previous letter) provide a letter from the director of the shelter in order for his or her registration to remain confidential", [⟨"within one year",.le,1,1,"year"⟩], (.fact "thenannually (within one year and 60 days from the previous letter) provide a letter from the director of the shelter in order for his or her registration to remain confidential"), .review, 306929⟩,
  -- The letter from the director shall not be a public record.
  ⟨.construction, "The letter from the director", .yes, .no, "be a public record", [], (.fact "be a public record"), .review, 306930⟩,
  -- Should the voter choose to allow his or her confidentialregistrationto expire byfailing to provide evidence of residency in a shelter, the voter’s name only becomes a public record.
  ⟨.procedure, "", .yes, .no, "the voter choose to allow his or her confidentialregistrationto expire byfailing to provide evidence of residency in a shelter, the voter’s name only becomes a public record", [], (.fact "the voter choose to allow his or her confidentialregistrationto expire byfailing to provide evidence of residency in a shelter, the voter’s name only becomes a public record"), .review, 306931⟩,
  -- The address of the shelter does not become a public record at that time or any other.
  ⟨.statement, "", .yes, .no, "The address of the shelter does not become a public record at that time or any other.", [], (.fact "The address of the shelter does not become a public record at that time or any other."), .nonoperative, 306932⟩,
  -- Under no circumstances shall the address of a shelter be disclosed to any person.
  ⟨.duty, "Under no circumstances", .yes, .no, "the address of a shelter be disclosed to any person", [], (.fact "the address of a shelter be disclosed to any person"), .draft, 306933⟩
]
def art17449 : Article := ⟨17449,"950 CMR 49.06",art17449p0⟩

-- 950 CMR 49.07 https://www.mass.gov/regulations/950-CMR-4900-confidential-voter-registration
def art17450p0 : Array Rule := #[
  -- A voter must provide an affidavit from the police chief, or next in command as his designee, stating he or she is entitled to have certain information withheld from the public pursuant to M.G.L. c. 265, § 24C, in order to qualify for confidential voter registration.
  ⟨.duty, "A voter", .yes, .no, "provide an affidavit from the police chief, or next in command as his designee, stating he or she is entitled to have certain information withheld from the public pursuant to M.G.L. c. 265, § 24C, in order to qualify for confidential voter registration", [], (.fact "provide an affidavit from the police chief, or next in command as his designee, stating he or she is entitled to have certain information withheld from the public pursuant to M.G.L. c. 265, § 24C, in order to qualify for confidential voter registration"), .review, 306934⟩,
  -- The form of the affidavit obtained from the police chief or his designee shall be substantially as follows: I, (Chief or designee), (title), certify that (name of person) of (address of person) is entitled to have certain information withheld from the public under M.G.L. c. 265, § 24C.
  ⟨.duty, "The form of the affidavit obtained from the police chief or his designee", .yes, .no, "be substantially as follows: I, (Chief or designee), (title), certify that (name of person) of (address of person) is entitled to have certain information withheld from the public under M.G.L. c. 265, § 24C", [], (.fact "be substantially as follows: I, (Chief or designee), (title), certify that (name of person) of (address of person) is entitled to have certain information withheld from the public under M.G.L. c. 265, § 24C"), .review, 306935⟩,
  -- Signed under the pains and penalties of perjury. _____________________________________________ Name Title _________________ Date This affidavit shall not be a public record.
  ⟨.construction, "Signed under the pains and penalties of perjury. _____________________________________________ Name Title _________________ Date This affidavit", .yes, .no, "be a public record", [], (.fact "be a public record"), .review, 306936⟩,
  -- The voter registration of a person who qualifies for confidential voter registration because they are entitled to have certain information withheld from the public under M.G.L. c. 265, § 24C, shall remain confidential indefinitely.
  ⟨.right, "The voter registration of a person", (.fact "who qualifies for confidential voter registration because they"), .no, "have certain information withheld from the public under M.G.L. c. 265, § 24C, shall remain confidential indefinitely", [], (.fact "have certain information withheld from the public under M.G.L. c. 265, § 24C, shall remain confidential indefinitely"), .review, 306937⟩,
  -- Provided, however, that if the confidential voter signs a statement in the presence of the registrar that the voter no longer wants such informationwithheld, the voter’s name and address shall become a public record.
  ⟨.duty, "the voter’s name and address", (.fact "Provided, however, that if the confidential voter signs a statement in the presence of the registrar that the voter no longer wants such informationwithheld"), .no, "become a public record", [], (.fact "become a public record"), .review, 306938⟩,
  -- However, if the voter’s address ofrecord has been or is a shelter, the shelter’s address shall never become a public record.
  ⟨.duty, "However, the shelter’s address", (.fact "if the voter’s address ofrecord has been or is a shelter"), .no, "never become a public record", [], (.fact "never become a public record"), .review, 306939⟩
]
def art17450 : Article := ⟨17450,"950 CMR 49.07",art17450p0⟩

-- 950 CMR 49.08 https://www.mass.gov/regulations/950-CMR-4900-confidential-voter-registration
def art17451p0 : Array Rule := #[
  -- (1) Issuance of Confidential Voter Number and Certificate.
  ⟨.statement, "", .yes, .no, "(1) Issuance of Confidential Voter Number and Certificate.", [], (.fact "(1) Issuance of Confidential Voter Number and Certificate."), .nonoperative, 306940⟩,
  -- Once the person has provided either a court order granting protection, evidence of residence in a protective shelter, or an affidavit from the chief of police or his designee that the person is entitled to have certain information withheld from the public, the registrars shall provide the person with a confidential voter number and later, with a certificate of confidential registration bearing that number.
  ⟨.right, "Once the person has provided either a court order granting protection, evidence of residence in a protective shelter, or an affidavit from the chief of police or his designee", (.fact "that the person"), .no, "have certain information withheld from the public, the registrars shall provide the person with a confidential voter number and later, with a certificate of confidential registration bearing that number", [], (.fact "have certain information withheld from the public, the registrars shall provide the person with a confidential voter number and later, with a certificate of confidential registration bearing that number"), .review, 306941⟩,
  -- The certificate shall serve as proof that the person is a legally registered voter.
  ⟨.duty, "The certificate", .yes, .no, "serve as proof that the person is a legally registered voter", [], (.fact "serve as proof that the person is a legally registered voter"), .draft, 306942⟩,
  -- Neither the name nor residence of a person who has provided the registrars with such proof shall appear on the voting list.
  ⟨.duty, "Neither the name nor residence of a person", (.fact "who has provided the registrars with such proof"), .no, "appear on the voting list", [], (.fact "appear on the voting list"), .review, 306943⟩,
  -- Instead, the certificate number only will appear at the end of the appropriate voting list used at the polls.
  ⟨.procedure, "Instead, the certificate number only", .yes, .no, "appear at the end of the appropriate voting list used at the polls", [], (.fact "appear at the end of the appropriate voting list used at the polls"), .review, 306944⟩,
  -- (2) Mailing of Certificate. 28 days prior to any election or primary, the registrar shall send any person who is qualified for confidential registration one copy of such certificate for use at the upcoming election.
  ⟨.duty, "Mailing of Certificate. 28 days prior to any election or primary, the registrar", .yes, .no, "send any person who is qualified for confidential registration one copy of such certificate for use at the upcoming election", [], (.fact "send any person who is qualified for confidential registration one copy of such certificate for use at the upcoming election"), .review, 306945⟩,
  -- (3) Voting at the Office of the Registrars or by Absentee Ballot.
  ⟨.statement, "", .yes, .no, "(3) Voting at the Office of the Registrars or by Absentee Ballot.", [], (.fact "(3) Voting at the Office of the Registrars or by Absentee Ballot."), .nonoperative, 306946⟩,
  -- Nothing in 950 CMR 49.08 shall prevent such persons from personally appearing to vote at the office of the registrars or from voting by absentee ballot if legally qualified to do so.
  ⟨.duty, "Nothing in 950 CMR 49.08", (.fact "if legally qualified to do so"), .no, "prevent such persons from personally appearing to vote at the office of the registrars or from voting by absentee ballot", [], (.fact "prevent such persons from personally appearing to vote at the office of the registrars or from voting by absentee ballot"), .review, 306947⟩
]
def art17451 : Article := ⟨17451,"950 CMR 49.08",art17451p0⟩

-- 950 CMR 49.09 https://www.mass.gov/regulations/950-CMR-4900-confidential-voter-registration
def art17452p0 : Array Rule := #[
  -- The certificate of confidential registration must contain the signatures ofa majorityofthe board of registrars (a facsimile stamp may be used).
  ⟨.duty, "The certificate of confidential registration", .yes, .no, "contain the signatures ofa majorityofthe board of registrars (a facsimile stamp may be used)", [], (.fact "contain the signatures ofa majorityofthe board of registrars (a facsimile stamp may be used)"), .review, 306948⟩,
  -- Where applicable, the town seal shall also be affixed to the certificate.
  ⟨.duty, "the town seal", (.fact "Where applicable"), .no, "also be affixed to the certificate", [], (.fact "also be affixed to the certificate"), .draft, 306949⟩,
  -- The form of the certificate should be substantially as follows: CONFIDENTIAL REGISTRATION Name of City or Town Valid only for: Election Date Registration number Polling Location (Seal of Town) (if applicable) Signatures of Registrars Name Name Name This certificate must be brought with you to the polling location identified above whenyougo to vote.
  ⟨.duty, "The form of the certificate should be substantially as follows: CONFIDENTIAL REGISTRATION Name of City or Town Valid only for: Election Date Registration number Polling Location (Seal of Town) (", (.fact "if applicable) Signatures of Registrars Name Name Name This certificate"), .no, "be brought with you to the polling location identified above whenyougo to vote", [], (.fact "be brought with you to the polling location identified above whenyougo to vote"), .review, 306950⟩,
  -- NOTE TO CERTIFICATE HOLDER: Please be aware that your confidential voter registration may expire if certain conditions are not met.
  ⟨.permission, "NOTE TO CERTIFICATE HOLDER: Please be aware", (.both (.fact "if certain conditions are not met") (.fact "that your confidential voter registration")), .no, "expire", [], (.fact "expire"), .review, 306951⟩,
  -- If you have received confidential registration because: ° you have a court order granting protection, it will expire 60 days from the date when the court order expires, unless you provide the registrar with proof that the court order has been extended;
  ⟨.procedure, "it", (.both (.fact "If you have received confidential registration because: ° you have a court order granting protection") (.fact "when the court order expires, unless you provide the registrar with proof that the court order has been extended")), .no, "expire 60 days from the date", [], (.fact "expire 60 days from the date"), .review, 306952⟩,
  -- ° you are a resident in a shelter, it will expire one year and 60 days from the date on the shelter director’s letter confirming residency, unless you provide the registrar with a new letter from the director of the shelter.
  ⟨.procedure, "° you are a resident in a shelter, it", .yes, (.fact "unless you provide the registrar with a new letter from the director of the shelter"), "expire one year and 60 days from the date on the shelter director’s letter confirming residency", [], (.fact "expire one year and 60 days from the date on the shelter director’s letter confirming residency"), .review, 306953⟩,
  -- WARNING TO ELECTION OFFICERS: The name and address of this confidential voter are not a public record and should not be announced even if you recognize this person.
  ⟨.procedure, "WARNING TO ELECTION OFFICERS: The name and address of this confidential voter are not a public record and", (.fact "if you recognize this person"), .no, "be announced even", [], (.fact "be announced even"), .review, 306954⟩,
  -- A primary or election officer who makes any statement or gives any information in regard to a confidential registration certificate shallbe punished by a fine of not more than $500.00 or by imprisonment for not more than one year.
  ⟨.statement, "", .yes, .no, "A primary or election officer who makes any statement or gives any information in regard to a confidential registration certificate shallbe punished by a fine of not more than $500.00 or by imprisonment for not more than one year.", [⟨"not more than one year",.le,1,1,"year"⟩], (.fact "A primary or election officer who makes any statement or gives any information in regard to a confidential registration certificate shallbe punished by a fine of not more than $500.00 or by imprisonment for not more than one year."), .nonoperative, 306955⟩,
  -- M.G.L. c. 56, § 14.
  ⟨.statement, "", .yes, .no, "M.G.L. c. 56, § 14.", [], (.fact "M.G.L. c. 56, § 14."), .nonoperative, 306956⟩
]
def art17452 : Article := ⟨17452,"950 CMR 49.09",art17452p0⟩

-- 950 CMR 49.10 https://www.mass.gov/regulations/950-CMR-4900-confidential-voter-registration
def art17453p0 : Array Rule := #[
  -- The registrar, upon determination that the proof provided by the voter qualifies him or her for confidential registration, must complete a form of affirmation.
  ⟨.duty, "The registrar", (.fact "upon determination that the proof provided by the voter qualifies him or her for confidential registration"), .no, "complete a form of affirmation", [], (.fact "complete a form of affirmation"), .review, 306957⟩,
  -- The form of affirmation should be substantially as follows: CERTIFICATE OF AFFIRMATION City or Town I, name ofregistrar, do solemnly affirm, that the proof provided to me, state whichevidence youhave received, qualifies voter number ____ as a confidential voter.
  ⟨.procedure, "The form of affirmation", .yes, .no, "be substantially as follows: CERTIFICATE OF AFFIRMATION City or Town I, name ofregistrar, do solemnly affirm, that the proof provided to me, state whichevidence youhave received, qualifies voter number ____ as a confidential voter", [], (.fact "be substantially as follows: CERTIFICATE OF AFFIRMATION City or Town I, name ofregistrar, do solemnly affirm, that the proof provided to me, state whichevidence youhave received, qualifies voter number ____ as a confidential voter"), .review, 306958⟩,
  -- The proof provided to me complies with M.G.L. c. 51, § 51A, all other applicable statutes, and with 950 C.M.R.
  ⟨.statement, "", .yes, .no, "The proof provided to me complies with M.G.L. c. 51, § 51A, all other applicable statutes, and with 950 C.M.R.", [], (.fact "The proof provided to me complies with M.G.L. c. 51, § 51A, all other applicable statutes, and with 950 C.M.R."), .nonoperative, 306959⟩,
  -- 49.00. Accordingly, I hereby certify that the individual whose name and address correspond to confidential voter number is a legally qualified, registered voter. _____________________ Name Position __________ Date
  ⟨.statement, "", .yes, .no, "49.00. Accordingly, I hereby certify that the individual whose name and address correspond to confidential voter number is a legally qualified, registered voter. _____________________ Name Position __________ Date", [], (.fact "49.00. Accordingly, I hereby certify that the individual whose name and address correspond to confidential voter number is a legally qualified, registered voter. _____________________ Name Position __________ Date"), .nonoperative, 306960⟩
]
def art17453 : Article := ⟨17453,"950 CMR 49.10",art17453p0⟩

-- 950 CMR 49.11 https://www.mass.gov/regulations/950-CMR-4900-confidential-voter-registration
def art17454p0 : Array Rule := #[
  -- Upon completion of the Registrar’s Affirmation, the registrar shall issue a receipt to the voter confirming that the voter has qualified as a confidential voter.
  ⟨.duty, "the registrar", (.fact "Upon completion of the Registrar’s Affirmation"), .no, "issue a receipt to the voter confirming that the voter has qualified as a confidential voter", [], (.fact "issue a receipt to the voter confirming that the voter has qualified as a confidential voter"), .draft, 306961⟩,
  -- The registrar will also provide the individual a copy of 950 C.M.R.
  ⟨.procedure, "The registrar", .yes, .no, "also provide the individual a copy of 950 C.M.R", [], (.fact "also provide the individual a copy of 950 C.M.R"), .review, 306962⟩,
  -- 49.00. The receipt shall be substantially as follows: CONFIDENTIAL VOTER REGISTRATION RECEIPT City or Town Date You have provided the registrar with proof which qualifies you as a confidential voter.
  ⟨.duty, "49.00. The receipt", .yes, .no, "be substantially as follows: CONFIDENTIAL VOTER REGISTRATION RECEIPT City or Town Date You have provided the registrar with proof which qualifies you as a confidential voter", [], (.fact "be substantially as follows: CONFIDENTIAL VOTER REGISTRATION RECEIPT City or Town Date You have provided the registrar with proof which qualifies you as a confidential voter"), .review, 306963⟩,
  -- You have been assigned confidential voter number ______.
  ⟨.statement, "", .yes, .no, "You have been assigned confidential voter number ______.", [], (.fact "You have been assigned confidential voter number ______."), .nonoperative, 306964⟩,
  -- You will be sent a certificate of Confidential Registration prior to the next election.
  ⟨.procedure, "You", .yes, .no, "be sent a certificate of Confidential Registration prior to the next election", [], (.fact "be sent a certificate of Confidential Registration prior to the next election"), .review, 306965⟩,
  -- Please be aware that you must bring the certificate of Confidential Registration with you to the polls in order for you to vote. __________________ Registrar’s Signature NOTE TO CERTIFICATE HOLDER: Please be aware that your confidential voter registration may expire if certain conditions are not met.
  ⟨.duty, "Please be aware", (.both (.fact "if certain conditions are not met") (.fact "that you")), .no, "bring the certificate of Confidential Registration with you to the polls in order for you to vote. __________________ Registrar’s Signature NOTE TO CERTIFICATE HOLDER: Please be aware that your confidential voter registration may expire", [], (.fact "bring the certificate of Confidential Registration with you to the polls in order for you to vote. __________________ Registrar’s Signature NOTE TO CERTIFICATE HOLDER: Please be aware that your confidential voter registration may expire"), .review, 306966⟩,
  -- If you have received confidential registration because: ° you have a court order granting protection, it will expire 60 days from the date when the court order expires, unless you provide the registrar with proof that the court order has been extended;
  ⟨.procedure, "it", (.both (.fact "If you have received confidential registration because: ° you have a court order granting protection") (.fact "when the court order expires, unless you provide the registrar with proof that the court order has been extended")), .no, "expire 60 days from the date", [], (.fact "expire 60 days from the date"), .review, 306967⟩,
  -- ° you are a resident in a shelter, it will expire one year and 60 days from the date on the shelter director’s letter confirming residency, unless you provide the registrar with a new letter from the director of the shelter.
  ⟨.procedure, "° you are a resident in a shelter, it", .yes, (.fact "unless you provide the registrar with a new letter from the director of the shelter"), "expire one year and 60 days from the date on the shelter director’s letter confirming residency", [], (.fact "expire one year and 60 days from the date on the shelter director’s letter confirming residency"), .review, 306968⟩
]
def art17454 : Article := ⟨17454,"950 CMR 49.11",art17454p0⟩

-- 950 CMR 49.12 https://www.mass.gov/regulations/950-CMR-4900-confidential-voter-registration
def art17455p0 : Array Rule := #[
  -- All records relating to confidential voter registration must be maintained in a separate file labeled “Confidential Voter Registration – Not a Public Record.”
  ⟨.duty, "All records relating to confidential voter registration", .yes, .no, "be maintained in a separate file labeled “Confidential Voter Registration – Not a Public Record.”", [], (.fact "be maintained in a separate file labeled “Confidential Voter Registration – Not a Public Record.”"), .review, 306969⟩
]
def art17455 : Article := ⟨17455,"950 CMR 49.12",art17455p0⟩

-- 950 CMR 49.13 https://www.mass.gov/regulations/950-CMR-4900-confidential-voter-registration
def art17456p0 : Array Rule := #[
  -- (1) Appearance at the Polls. When a confidential voter appears at the polls with a certificate issued from the registrar, that person shall not be required to give their name or address.
  ⟨.ban, "Appearance at the Polls", (.both (.fact "When a confidential voter appears at the polls with a certificate issued from the registrar") (.fact "that person")), .no, "be required to give their name or address", [], (.fact "be required to give their name or address"), .review, 306970⟩,
  -- The name and address of the confidential voter are not public record and should not be announced even if the election official recognizes the voter.
  ⟨.procedure, "The name and address of the confidential voter are not public record and", (.fact "if the election official recognizes the voter"), .no, "be announced even", [], (.fact "be announced even"), .review, 306971⟩,
  -- (2) Voting Procedure: Confidential Voter Number on Voting List.
  ⟨.statement, "", .yes, .no, "(2) Voting Procedure: Confidential Voter Number on Voting List.", [], (.fact "(2) Voting Procedure: Confidential Voter Number on Voting List."), .nonoperative, 306972⟩,
  -- The voter will present their certificate of confidential registration to the election officer at the check-in.
  ⟨.procedure, "The voter", .yes, .no, "present their certificate of confidential registration to the election officer at the check-in", [], (.fact "present their certificate of confidential registration to the election officer at the check-in"), .review, 306973⟩,
  -- The election officer will look at the end of the active and inactive voting lists to find the number that corresponds to the certificate.
  ⟨.procedure, "The election officer", .yes, .no, "look at the end of the active and inactive voting lists to find the number that corresponds to the certificate", [], (.fact "look at the end of the active and inactive voting lists to find the number that corresponds to the certificate"), .review, 306974⟩,
  -- If such number is found onthe voting list, the election officer shall check it and shall admit the voter and provide such voter with a ballot.
  ⟨.duty, "the election officer", (.fact "If such number is found onthe voting list"), .no, "check it and shall admit the voter and provide such voter with a ballot", [], (.both (.fact "check it") (.fact "admit the voter and provide such voter with a ballot")), .review, 306975⟩,
  -- For those systems for which there is no check-out, the election officer shall retain the certificate.
  ⟨.duty, "For those systems for", (.fact "which there is no check-out, the election officer"), .no, "retain the certificate", [], (.fact "retain the certificate"), .review, 306976⟩,
  -- For those systems which utilize a check-out, when the voter has completed voting, the certificate must be presented to the exit checker, and attached to the voting list.
  ⟨.duty, "For those systems", (.both (.fact "when the voter has completed voting") (.fact "which utilize a check-out, the certificate")), .no, "be presented to the exit checker, and attached to the voting list", [], (.fact "be presented to the exit checker, and attached to the voting list"), .review, 306977⟩,
  -- The certificate shall not be a public record.
  ⟨.construction, "The certificate", .yes, .no, "be a public record", [], (.fact "be a public record"), .review, 306978⟩,
  -- (3) VotingProcedure: Confidential Voter Number Not on Voting List.
  ⟨.statement, "", .yes, .no, "(3) VotingProcedure: Confidential Voter Number Not on Voting List.", [], (.fact "(3) VotingProcedure: Confidential Voter Number Not on Voting List."), .nonoperative, 306979⟩,
  -- If the voter has presented a certificate for which no corresponding number is located on the active or inactive votinglist, the voter should bepermitted to vote using an escrow ballot, and the certificate of confidential registration should be enclosed in the ballot envelope.
  ⟨.procedure, "the voter", (.fact "If the voter has presented a certificate for which no corresponding number is located on the active or inactive votinglist"), .no, "bepermitted to vote using an escrow ballot, and the certificate of confidential registration should be enclosed in the ballot envelope", [], (.fact "bepermitted to vote using an escrow ballot, and the certificate of confidential registration should be enclosed in the ballot envelope"), .review, 306980⟩,
  -- Or in the alternative, the voter may proceed, with his or her confidential voter certificate, to the registrar’s office in order to determine whether a listing error has been made.
  ⟨.permission, "Or in the alternative, the voter", .yes, .no, "proceed, with his or her confidential voter certificate, to the registrar’s office in order to determine whether a listing error has been made", [], (.fact "proceed, with his or her confidential voter certificate, to the registrar’s office in order to determine whether a listing error has been made"), .review, 306981⟩,
  -- If it has been determined that a listing error has occurred, the registrars should issue an absentee ballot to the voter, who shall mark it and enclose it in an absentee ballot envelope, together with the certificate of confidential registration.
  ⟨.duty, "the registrars should issue an absentee ballot to the voter", (.both (.fact "If it has been determined that a listing error has occurred") (.fact "who")), .no, "mark it and enclose it in an absentee ballot envelope, together with the certificate of confidential registration", [], (.fact "mark it and enclose it in an absentee ballot envelope, together with the certificate of confidential registration"), .review, 306982⟩,
  -- The registrar should then mark on the envelope “Listing Error” and as soon as practicable shall transmit the envelope to the proper pollingplacewhere it should be counted as if the voter had appeared personally and the certificate should be should attached to the voting list.
  ⟨.duty, "The registrar should then mark on the envelope “Listing Error” and as soon as practicable", (.fact "if the voter had appeared personally and the certificate should be should attached to the voting list"), .no, "transmit the envelope to the proper pollingplacewhere it should be counted as", [], (.fact "transmit the envelope to the proper pollingplacewhere it should be counted as"), .review, 306983⟩
]
def art17456 : Article := ⟨17456,"950 CMR 49.13",art17456p0⟩

-- 950 CMR 49.14 https://www.mass.gov/regulations/950-CMR-4900-confidential-voter-registration
def art17457p0 : Array Rule := #[
  -- The name and residence of any person in 950 CMR 49.14 shall not be entered into the Central Registry of Voters.
  ⟨.ban, "The name and residence of any person in 950 CMR 49.14", .yes, .no, "be entered into the Central Registry of Voters", [], (.fact "be entered into the Central Registry of Voters"), .review, 306984⟩
]
def art17457 : Article := ⟨17457,"950 CMR 49.14",art17457p0⟩

-- 950 CMR 49.15 https://www.mass.gov/regulations/950-CMR-4900-confidential-voter-registration
def art17458p0 : Array Rule := #[
  -- (1) Procedure for Sending Absentee Ballots.
  ⟨.statement, "", .yes, .no, "(1) Procedure for Sending Absentee Ballots.", [], (.fact "(1) Procedure for Sending Absentee Ballots."), .nonoperative, 306985⟩,
  -- A duly registered, confidential voter, who qualifies to vote by absentee ballot, may do so.
  ⟨.permission, "A duly registered, confidential voter", (.fact "who qualifies to vote by absentee ballot"), .no, "do so", [], (.fact "do so"), .review, 306986⟩,
  -- The confidential voter’s application for an absentee ballot must be retained in the registrar’s confidential voter file and is not a public record.
  ⟨.duty, "The confidential voter’s application for an absentee ballot", .yes, .no, "be retained in the registrar’s confidential voter file and is not a public record", [], (.fact "be retained in the registrar’s confidential voter file and is not a public record"), .review, 306987⟩,
  -- The registrar should complete the outer envelope withthe voter’s confidential voter registration number.
  ⟨.procedure, "The registrar", .yes, .no, "complete the outer envelope withthe voter’s confidential voter registration number", [], (.fact "complete the outer envelope withthe voter’s confidential voter registration number"), .review, 306988⟩,
  -- If the application is received prior to the twenty-eighth day before the primary or election, the registrar should enclose the certificate of confidential registration with the absentee ballot, along with a letter directing the voter to enclose the certificate with the ballot.
  ⟨.procedure, "the registrar", (.fact "If the application is received prior to the twenty-eighth day before the primary or election"), .no, "enclose the certificate of confidential registration with the absentee ballot, along with a letter directing the voter to enclose the certificate with the ballot", [], (.fact "enclose the certificate of confidential registration with the absentee ballot, along with a letter directing the voter to enclose the certificate with the ballot"), .review, 306989⟩,
  -- If the application is received after the 28th day, the registrar should have already forwarded the certificate of confidential registration to the voter, however, the registrar should include a letter directing the voter to enclose the certificate with the ballot.
  ⟨.procedure, "the registrar", (.fact "If the application is received after the 28th day"), .no, "have already forwarded the certificate of confidential registration to the voter, however, the registrar should include a letter directing the voter to enclose the certificate with the ballot", [], (.fact "have already forwarded the certificate of confidential registration to the voter, however, the registrar should include a letter directing the voter to enclose the certificate with the ballot"), .review, 306990⟩,
  -- (2) Procedure for Entering the Voter’s Confidential Registration Number on List Absentee Voters.
  ⟨.statement, "", .yes, .no, "(2) Procedure for Entering the Voter’s Confidential Registration Number on List Absentee Voters.", [], (.fact "(2) Procedure for Entering the Voter’s Confidential Registration Number on List Absentee Voters."), .nonoperative, 306991⟩,
  -- The name and address of confidential voter shall not be entered on the list of those requesting absentee ballots.
  ⟨.ban, "The name and address of confidential voter", .yes, .no, "be entered on the list of those requesting absentee ballots", [], (.fact "be entered on the list of those requesting absentee ballots"), .review, 306992⟩,
  -- Instead, the voter’s confidential voter registration number should be placed on the list of those requesting absentee ballots and the letters AV should be placed next to their confidential voter registration number at the end of the appropriate voting list.
  ⟨.procedure, "Instead, the voter’s confidential voter registration number", .yes, .no, "be placed on the list of those requesting absentee ballots and the letters AV should be placed next to their confidential voter registration number at the end of the appropriate voting list", [], (.fact "be placed on the list of those requesting absentee ballots and the letters AV should be placed next to their confidential voter registration number at the end of the appropriate voting list"), .review, 306993⟩
]
def art17458 : Article := ⟨17458,"950 CMR 49.15",art17458p0⟩

-- 950 CMR 49.16 https://www.mass.gov/regulations/950-CMR-4900-confidential-voter-registration
def art17459p0 : Array Rule := #[
  -- A person challenging a confidential voter registration on the grounds that it is illegal or incorrect must proceed to superior court under M.G.L. c. 56, § 59.
  ⟨.duty, "A person challenging a confidential voter registration on the grounds", (.fact "that it is illegal or incorrect"), .no, "proceed to superior court under M.G.L. c. 56, § 59", [], (.fact "proceed to superior court under M.G.L. c. 56, § 59"), .review, 306994⟩,
  -- Given the special circumstances of confidential registration, a hearing pursuant to M.G.L. c. 51, §§ 48 and 49 cannot be held.
  ⟨.ban, "Given the special circumstances of confidential registration, a hearing pursuant to M.G.L. c. 51, §§ 48 and 49", .yes, .no, "be held", [], (.fact "be held"), .review, 306995⟩
]
def art17459 : Article := ⟨17459,"950 CMR 49.16",art17459p0⟩

-- 950 CMR 49.17 https://www.mass.gov/regulations/950-CMR-4900-confidential-voter-registration
def art17460p0 : Array Rule := #[
  -- Although the burden of proving that a challenged voter’s ballot should not be counted is usually on the candidate or individual challenging the voter, the special circumstances of confidential voters necessarily alters this burden.
  ⟨.procedure, "Although the burden of proving", (.fact "that a challenged voter’s ballot"), .no, "be counted is usually on the candidate or individual challenging the voter, the special circumstances of confidential voters necessarily alters this burden", [], (.fact "be counted is usually on the candidate or individual challenging the voter, the special circumstances of confidential voters necessarily alters this burden"), .review, 306996⟩,
  -- Therefore, when a confidential voter is challenged, the registrar must provide the affirmation described in 950 C.M.R.
  ⟨.duty, "Therefore, the registrar", (.fact "when a confidential voter is challenged"), .no, "provide the affirmation described in 950 C.M.R", [], (.fact "provide the affirmation described in 950 C.M.R"), .review, 306997⟩,
  -- 49.10. If a candidate or individual challenging the confidentialvoter is dissatisfied with the registrar’s decision to permit the confidentialvoter’s ballot to be counted, that individual may pursue that challenge in superior court.
  ⟨.permission, "49.10", (.both (.fact "If a candidate or individual challenging the confidentialvoter is dissatisfied with the registrar’s decision to permit the confidentialvoter’s ballot to be counted") (.fact "that individual")), .no, "pursue that challenge in superior court", [], (.fact "pursue that challenge in superior court"), .review, 306998⟩,
  -- REGULATORY AUTHORITY 950 CMR 49.00: M.G.L. c. 54, § 37.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 950 CMR 49.00: M.G.L. c. 54, § 37.", [], (.fact "REGULATORY AUTHORITY 950 CMR 49.00: M.G.L. c. 54, § 37."), .nonoperative, 306999⟩
]
def art17460 : Article := ⟨17460,"950 CMR 49.17",art17460p0⟩

-- 950 CMR 50.01 https://www.mass.gov/regulations/950-CMR-5000-voting-equipment
def art17461p0 : Array Rule := #[
  -- 950 CMR 50.01 applies to 950 CMR 50.00 through 54.00.
  ⟨.scope, "950 CMR 50.01", .yes, .no, "950 CMR 50.00 through 54.00", [], (.fact "950 CMR 50.00 through 54.00"), .review, 307000⟩,
  -- (1) Definitions. Terms shall have the meanings provided in M.G.L. c. 50, § 1.
  ⟨.duty, "Definitions. Terms", .yes, .no, "have the meanings provided in M.G.L. c. 50, § 1", [], (.fact "have the meanings provided in M.G.L. c. 50, § 1"), .review, 307001⟩,
  -- In addition: Electronic voting system means anysystemfor casting or counting ballots which uses electrical or electronic tabulating equipment, or which uses special marking inks or punch card devices in the marking of ballots.
  ⟨.definition, "In addition: Electronic voting system", .yes, .no, "anysystemfor casting or counting ballots which uses electrical or electronic tabulating equipment, or which uses special marking inks or punch card devices in the marking of ballots", [], (.fact "anysystemfor casting or counting ballots which uses electrical or electronic tabulating equipment, or which uses special marking inks or punch card devices in the marking of ballots"), .review, 307002⟩,
  -- Secretary means the state secretary.
  ⟨.definition, "Secretary", .yes, .no, "the state secretary", [], (.fact "the state secretary"), .draft, 307003⟩,
  -- Voting machine means any mechanical or automatic device for casting and counting votes which is not part of an electronic voting system.
  ⟨.definition, "Voting machine", .yes, .no, "any mechanical or automatic device for casting and counting votes which is not part of an electronic voting system", [], (.fact "any mechanical or automatic device for casting and counting votes which is not part of an electronic voting system"), .review, 307004⟩,
  -- (2) Application. 950 CMR 50.01 through 50.06 apply to all primaries, preliminary elections, and elections, referred to collectively as "elections", except to the extent provided otherwise.
  ⟨.scope, "Application. 950 CMR 50.01 through 50.06", .yes, (.fact "except to the extent provided otherwise"), "all primaries, preliminary elections, and elections, referred to collectively as \"elections\"", [], (.fact "all primaries, preliminary elections, and elections, referred to collectively as \"elections\""), .review, 307005⟩,
  -- 950 CMR 52.00 applies where paper ballots are used;
  ⟨.statement, "", .yes, .no, "950 CMR 52.00 applies where paper ballots are used;", [], (.fact "950 CMR 52.00 applies where paper ballots are used;"), .nonoperative, 307006⟩,
  -- 950 CMR 53.00 where voting machines are used;
  ⟨.statement, "", .yes, .no, "950 CMR 53.00 where voting machines are used;", [], (.fact "950 CMR 53.00 where voting machines are used;"), .nonoperative, 307007⟩,
  -- and 950 CMR 54.00 where electronic voting systems are used.
  ⟨.statement, "", .yes, .no, "and 950 CMR 54.00 where electronic voting systems are used.", [], (.fact "and 950 CMR 54.00 where electronic voting systems are used."), .nonoperative, 307008⟩,
  -- (3) Effective Date. 950 CMR 50.01 through 50.06 are effective as soon as publication occurs in the Massachusetts Register, under M.G.L. c. 30A, § 6.
  ⟨.commencement, "Effective Date. 950 CMR 50.01 through 50.06", .yes, .no, "as soon as publication occurs in the Massachusetts Register, under M.G.L. c. 30A, § 6", [], (.fact "as soon as publication occurs in the Massachusetts Register, under M.G.L. c. 30A, § 6"), .review, 307009⟩,
  -- (4) Amendment. These chapters may be amended at any time in the manner provided by law.
  ⟨.permission, "Amendment. These chapters", .yes, .no, "be amended at any time in the manner provided by law", [], (.fact "be amended at any time in the manner provided by law"), .review, 307010⟩,
  -- Any interested person may petition the Secretary requesting the adoption, amendment, or repeal of any regulation, under M.G.L. c. 30A, § 4.
  ⟨.permission, "Any interested person", .yes, .no, "petition the Secretary requesting the adoption, amendment, or repeal of any regulation, under M.G.L. c. 30A, § 4", [], (.fact "petition the Secretary requesting the adoption, amendment, or repeal of any regulation, under M.G.L. c. 30A, § 4"), .review, 307011⟩,
  -- This petition shall be considered by the Secretary within 30 days after filing.
  ⟨.construction, "This petition", .yes, .no, "be considered by the Secretary within 30 days after filing", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "be considered by the Secretary within 30 days after filing"), .review, 307012⟩,
  -- (5) Authority. These chapters are promulgated under authority of M.G.L. c. 54, § 37.
  ⟨.statement, "", .yes, .no, "(5) Authority. These chapters are promulgated under authority of M.G.L. c. 54, § 37.", [], (.fact "(5) Authority. These chapters are promulgated under authority of M.G.L. c. 54, § 37."), .nonoperative, 307013⟩
]
def art17461 : Article := ⟨17461,"950 CMR 50.01",art17461p0⟩

-- 950 CMR 50.02 https://www.mass.gov/regulations/950-CMR-5000-voting-equipment
def art17462p0 : Array Rule := #[
  -- The Secretary shall determine the approved types of voting equipment based on compliance with the minimum requirements for thisequipmentimposed by law and the ability of this equipment to further the efficient administration of elections.
  ⟨.duty, "The Secretary", .yes, .no, "determine the approved types of voting equipment based on compliance with the minimum requirements for thisequipmentimposed by law and the ability of this equipment to further the efficient administration of elections", [], (.fact "determine the approved types of voting equipment based on compliance with the minimum requirements for thisequipmentimposed by law and the ability of this equipment to further the efficient administration of elections"), .review, 307014⟩,
  -- Specifically: (1) Equipment actually used to vote shall be simple and convenient to use:
  ⟨.duty, "Specifically: (1) Equipment actually used to vote", .yes, .no, "be simple and convenient to use", [], (.fact "be simple and convenient to use"), .review, 307015⟩,
  -- (a) A reasonable and average person should be able to operate the equipment after a brief demonstration or explanation.
  ⟨.procedure, "A reasonable and average person", .yes, .no, "be able to operate the equipment after a brief demonstration or explanation", [], (.fact "be able to operate the equipment after a brief demonstration or explanation"), .review, 307016⟩,
  -- (b) Voting an average ballot on the equipment shall not take an undue length of time.
  ⟨.ban, "Voting an average ballot on the equipment", .yes, .no, "take an undue length of time", [], (.fact "take an undue length of time"), .draft, 307017⟩,
  -- (c) Safeguards suchas indicator devices or markings must be employed so as to allow the voter to examine the choices he has made and ensure that the correct choices have been indicated.
  ⟨.duty, "Safeguards suchas indicator devices or markings", .yes, .no, "be employed so as to allow the voter to examine the choices he has made and ensure that the correct choices have been indicated", [], (.fact "be employed so as to allow the voter to examine the choices he has made and ensure that the correct choices have been indicated"), .review, 307018⟩,
  -- The voter shall have the abilityto change a vote either by resetting the device or by obtaining as many as two new ballots until the time when the final vote has beenregistered either bypullinga lever or other device or by casting the ballot.
  ⟨.duty, "The voter", (.fact "when the final vote has beenregistered either bypullinga lever or other device or by casting the ballot"), .no, "have the abilityto change a vote either by resetting the device or by obtaining as many as two new ballots until the time", [], (.fact "have the abilityto change a vote either by resetting the device or by obtaining as many as two new ballots until the time"), .review, 307019⟩,
  -- (d) If ordinary lighting is inadequate, special lighting must be supplied.
  ⟨.duty, "special lighting", (.fact "If ordinary lighting is inadequate"), .no, "be supplied", [], (.fact "be supplied"), .review, 307020⟩,
  -- (e) Voting machines shall be equipped to permit the insertion of four-inch wide ballot labels for display of ballot questions.
  ⟨.duty, "Voting machines", .yes, .no, "be equipped to permit the insertion of four-inch wide ballot labels for display of ballot questions", [], (.fact "be equipped to permit the insertion of four-inch wide ballot labels for display of ballot questions"), .review, 307021⟩,
  -- (2) Equipment shall be designed so as to maximize accuracy and prevent fraud:
  ⟨.duty, "Equipment", .yes, .no, "be designed so as to maximize accuracy and prevent fraud", [], (.fact "be designed so as to maximize accuracy and prevent fraud"), .review, 307022⟩,
  -- (a) There shall be a sufficient number of locks and seals to prevent tampering with the counters or other mechanisms.
  ⟨.construction, "There", .yes, .no, "be a sufficient number of locks and seals to prevent tampering with the counters or other mechanisms", [], (.fact "be a sufficient number of locks and seals to prevent tampering with the counters or other mechanisms"), .review, 307023⟩,
  -- (b) Voting machines that do not containelectronic components shallhave the following counters: 1. public counter - the counter or other device that registers each time the machine is operated during the election and shows the numberofpersonswho have voted on that machine in that election.
  ⟨.statement, "", .yes, .no, "(b) Voting machines that do not containelectronic components shallhave the following counters: 1. public counter - the counter or other device that registers each time the machine is operated during the election and shows the numberofpersonswho have voted on that machine in that election.", [], (.fact "(b) Voting machines that do not containelectronic components shallhave the following counters: 1. public counter - the counter or other device that registers each time the machine is operated during the election and shows the numberofpersonswho have voted on that machine in that election."), .nonoperative, 307024⟩,
  -- 2. protective counter - the counter or other device which registers the total number of times the machine has been operated in its lifetime.
  ⟨.statement, "", .yes, .no, "2. protective counter - the counter or other device which registers the total number of times the machine has been operated in its lifetime.", [], (.fact "2. protective counter - the counter or other device which registers the total number of times the machine has been operated in its lifetime."), .nonoperative, 307025⟩,
  -- 3. vote counters - the counters which numerically register the votes cast for candidates and on questions to voters.
  ⟨.statement, "", .yes, .no, "3. vote counters - the counters which numerically register the votes cast for candidates and on questions to voters.", [], (.fact "3. vote counters - the counters which numerically register the votes cast for candidates and on questions to voters."), .nonoperative, 307026⟩,
  -- 4. vote indicators - the pointers or other devices by which are indicated the votes for candidates or on questions to voters.
  ⟨.statement, "", .yes, .no, "4. vote indicators - the pointers or other devices by which are indicated the votes for candidates or on questions to voters.", [], (.fact "4. vote indicators - the pointers or other devices by which are indicated the votes for candidates or on questions to voters."), .nonoperative, 307027⟩,
  -- Voting machines that contain electronic components need not be equipped with a protective counter, and, instead of candidate and question counters, may be equipped with internal components which register votes electronically.
  ⟨.permission, "Voting machines", (.fact "that contain electronic components need not be equipped with a protective counter, and, instead of candidate and question counters"), .no, "be equipped with internal components which register votes electronically", [], (.fact "be equipped with internal components which register votes electronically"), .review, 307028⟩,
  -- (c) Ballot boxes shall contain mechanical devices for receiving, registering, and canceling every ballot deposited in them, but no ballot box shall record any distinguishing number or mark on a ballot, other than the identity of the ward or precinct.
  ⟨.duty, "Ballot boxes", .yes, (.fact "other than the identity of the ward or precinct"), "contain mechanical devices for receiving, registering, and canceling every ballot deposited in them, but no ballot box shall record any distinguishing number or mark on a ballot", [], (.fact "contain mechanical devices for receiving, registering, and canceling every ballot deposited in them, but no ballot box shall record any distinguishing number or mark on a ballot"), .review, 307029⟩,
  -- Ballot boxes that contain electronic components may be equipped with internal components which register votes electronically.
  ⟨.permission, "Ballot boxes", (.fact "that contain electronic components"), .no, "be equipped with internal components which register votes electronically", [], (.fact "be equipped with internal components which register votes electronically"), .review, 307030⟩,
  -- (d) If a marking device used in a punch-card electronic system contains a mask and template, the mask and template must contain at least 235 positions.
  ⟨.duty, "the mask and template", (.fact "If a marking device used in a punch-card electronic system contains a mask and template"), .no, "contain at least 235 positions", [], (.fact "contain at least 235 positions"), .review, 307031⟩,
  -- (e) Devices shallbe present invotingmachines that can prevent the machines from being used to register votes before and after the election, or provide a means for detection of such use.
  ⟨.definition, "Devices shallbe present invotingmachines", (.fact "that can prevent the machines from being used to register votes before and after the election, or provide a"), .no, "for detection of such use", [], (.fact "for detection of such use"), .review, 307032⟩,
  -- (f) Special regard must be given to the prevention and detection of double voting.
  ⟨.duty, "Special regard", .yes, .no, "be given to the prevention and detection of double voting", [], (.fact "be given to the prevention and detection of double voting"), .review, 307033⟩,
  -- (g) Special regard must be given to the prevention and detection of voting for candidates of more than one political party at a primary election.
  ⟨.duty, "Special regard", .yes, .no, "be given to the prevention and detection of voting for candidates of more than one political party at a primary election", [], (.fact "be given to the prevention and detection of voting for candidates of more than one political party at a primary election"), .review, 307034⟩,
  -- All voting machines used in primary elections shall be equipped so that election officers can adjust the machines to prevent voters from voting for candidates of any party in which they are not enrolled.
  ⟨.duty, "All voting machines used in primary elections", .yes, .no, "be equipped so that election officers can adjust the machines to prevent voters from voting for candidates of any party in which they are not enrolled", [], (.fact "be equipped so that election officers can adjust the machines to prevent voters from voting for candidates of any party in which they are not enrolled"), .review, 307035⟩,
  -- Similar safeguards must be provided for electronic voting devices.
  ⟨.duty, "Similar safeguards", .yes, .no, "be provided for electronic voting devices", [], (.fact "be provided for electronic voting devices"), .review, 307036⟩,
  -- (3) The minimum standard for secrecy in voting shall be that afforded by the use of paper ballots.
  ⟨.duty, "The minimum standard for secrecy in voting", .yes, .no, "be that afforded by the use of paper ballots", [], (.fact "be that afforded by the use of paper ballots"), .review, 307037⟩
]
def art17462p1 : Array Rule := #[
  -- (4) Equipment must be adequate to the demands of an average election.
  ⟨.duty, "Equipment", .yes, .no, "be adequate to the demands of an average election", [], (.fact "be adequate to the demands of an average election"), .review, 307038⟩,
  -- (a) Equipment capacity must be such as to accommodate a reasonable number of candidates and offices on a ballot.
  ⟨.duty, "Equipment capacity", .yes, .no, "be such as to accommodate a reasonable number of candidates and offices on a ballot", [], (.fact "be such as to accommodate a reasonable number of candidates and offices on a ballot"), .review, 307039⟩,
  -- Voting machines not in use as of April 3, 1979 must contain spaces for at least 50 candidate names in a single row or column, unless: (i) machines are purchased solely for the purpose ofreplacing less than a majority of the machines in a cityor townwhichalreadyuses only the same type ofmachines containing fewer spaces, or (ii) the construction of the machine permits the names of candidates and questions to be arranged in the same format as on the official paper ballot.
  ⟨.duty, "Voting machines not in use as of April 3, 1979", .yes, (.fact "unless: (i) machines are purchased solely for the purpose ofreplacing less than a majority of the machines in a cityor townwhichalreadyuses only the same type ofmachines containing fewer spaces, or (ii) the construction of the machine permits the names of candidates and questions to be arranged in the same format as on the official paper ballot"), "contain spaces for at least 50 candidate names in a single row or column", [], (.fact "contain spaces for at least 50 candidate names in a single row or column"), .review, 307040⟩,
  -- (b) A recount of votes cast for each candidate and on each question shall be possible.
  ⟨.duty, "A recount of votes cast for each candidate and on each question", .yes, .no, "be possible", [], (.fact "be possible"), .review, 307041⟩,
  -- (c) Space must be provided where the voter may indicate a write-in or sticker vote if desired.
  ⟨.duty, "Space", (.fact "where the voter may indicate a write-in or sticker vote if desired"), .no, "be provided", [], (.fact "be provided"), .review, 307042⟩,
  -- (d) Punch cards used in an electronic voting systemmust meet Electronic Industries Association standard RS-292 and U.S.A. standard X3.21-1967.
  ⟨.statement, "", .yes, .no, "(d) Punch cards used in an electronic voting systemmust meet Electronic Industries Association standard RS-292 and U.S.A. standard X3.21-1967.", [], (.fact "(d) Punch cards used in an electronic voting systemmust meet Electronic Industries Association standard RS-292 and U.S.A. standard X3.21-1967."), .nonoperative, 307043⟩,
  -- (5) Absentee ballots used with punch-card systems shall be punch-card ballots.
  ⟨.duty, "Absentee ballots used with punch-card systems", .yes, .no, "be punch-card ballots", [], (.fact "be punch-card ballots"), .review, 307044⟩,
  -- Absentee ballots used with optical scanner systems shall be optical scanner ballots.
  ⟨.duty, "Absentee ballots used with optical scanner systems", .yes, .no, "be optical scanner ballots", [], (.fact "be optical scanner ballots"), .review, 307045⟩,
  -- (6) Equipment must be accompanied by availability of service by the manufacturer or other persons.
  ⟨.duty, "Equipment", .yes, .no, "be accompanied by availability of service by the manufacturer or other persons", [], (.fact "be accompanied by availability of service by the manufacturer or other persons"), .review, 307046⟩,
  -- (7) Equipment must be judged sturdy and reliable and able to withstand regular use at elections for at least a decade.
  ⟨.duty, "Equipment", .yes, .no, "be judged sturdy and reliable and able to withstand regular use at elections for at least a decade", [], (.fact "be judged sturdy and reliable and able to withstand regular use at elections for at least a decade"), .review, 307047⟩,
  -- (8) The Secretary may take into account any other factors which he considers relevant pursuant to statutory and regulatory mandates.
  ⟨.permission, "The Secretary", .yes, .no, "take into account any other factors which he considers relevant pursuant to statutory and regulatory mandates", [], (.fact "take into account any other factors which he considers relevant pursuant to statutory and regulatory mandates"), .review, 307048⟩,
  -- (9) Nothing in 950 CMR 50.00 shall be interpreted as removingfromthe cityor town the obligation to test individual pieces of approved types of voting equipment to ensure compliance with these standards.
  ⟨.duty, "Nothing in 950 CMR 50.00", .yes, .no, "be interpreted as removingfromthe cityor town the obligation to test individual pieces of approved types of voting equipment to ensure compliance with these standards", [], (.fact "be interpreted as removingfromthe cityor town the obligation to test individual pieces of approved types of voting equipment to ensure compliance with these standards"), .review, 307049⟩
]
def art17462 : Article := ⟨17462,"950 CMR 50.02",(art17462p0 ++ art17462p1)⟩

-- 950 CMR 50.03 https://www.mass.gov/regulations/950-CMR-5000-voting-equipment
def art17463p0 : Array Rule := #[
  -- The Secretary shall decide whether to approve all types of voting equipment according to the following schedule:
  ⟨.duty, "The Secretary", .yes, .no, "decide whether to approve all types of voting equipment according to the following schedule", [], (.fact "decide whether to approve all types of voting equipment according to the following schedule"), .review, 307050⟩,
  -- (1) Equipment must be approved by the Secretary before it may be used.
  ⟨.duty, "Equipment", .yes, .no, "be approved by the Secretary before it may be used", [], (.fact "be approved by the Secretary before it may be used"), .review, 307051⟩,
  -- (2) The Secretary shall make and file his report in his office, together with a written or printed description and drawings and photographs clearly identifying the equipment, within 30 days after the time of submission.
  ⟨.duty, "The Secretary", .yes, .no, "make and file his report in his office, together with a written or printed description and drawings and photographs clearly identifying the equipment, within 30 days after the time of submission", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "make and file his report in his office, together with a written or printed description and drawings and photographs clearly identifying the equipment, within 30 days after the time of submission"), .review, 307052⟩,
  -- (3) No electronic voting system and no direct electronic voting machine may be approved after January 1, 1992 that does not meet the voting system standards adopted by the Federal Election Commission on February 5, 1990, as they may be amended fromtime to time, and that has not been tested by an independent test authority to confirm compliance.
  ⟨.ban, "electronic voting system and no direct electronic voting machine", .yes, .no, "be approved after January 1, 1992 that does not meet the voting system standards adopted by the Federal Election Commission on February 5, 1990, as they may be amended fromtime to time, and that has not been tested by an independent test authority to confirm compliance", [], (.fact "be approved after January 1, 1992 that does not meet the voting system standards adopted by the Federal Election Commission on February 5, 1990, as they may be amended fromtime to time, and that has not been tested by an independent test authority to confirm compliance"), .review, 307053⟩,
  -- (4) Only voting equipment approved by the Secretary at least 180days before a state primary or state election shall be used at such primary or election, unless it is to be used in a field test (950 CMR 50.04(3)) before final approval of the equipment.
  ⟨.duty, "Only voting equipment approved by the Secretary at least 180days before a state primary or state election", .yes, (.fact "unless it is to be used in a field test (950 CMR 50.04(3)) before final approval of the equipment"), "be used at such primary or election", [], (.fact "be used at such primary or election"), .review, 307054⟩,
  -- (5) Any additional printing cost incurred by the Secretary as a result of finalapprovalor field testing of new voting equipment, after receipt by the State Purchasing Agent of the proposed state ballot printing contract, shall be the responsibility of the vendor.
  ⟨.construction, "Any additional printing cost incurred by the Secretary as a result of finalapprovalor field testing of new voting equipment, after receipt by the State Purchasing Agent of the proposed state ballot printing contract", .yes, .no, "be the responsibility of the vendor", [], (.fact "be the responsibility of the vendor"), .review, 307055⟩
]
def art17463 : Article := ⟨17463,"950 CMR 50.03",art17463p0⟩

-- 950 CMR 50.04 https://www.mass.gov/regulations/950-CMR-5000-voting-equipment
def art17464p0 : Array Rule := #[
  -- Submission of voting equipment to the Secretary consists of:
  ⟨.statement, "", .yes, .no, "Submission of voting equipment to the Secretary consists of:", [], (.fact "Submission of voting equipment to the Secretary consists of:"), .nonoperative, 307056⟩,
  -- (1) Submission of detailed specifications, including proof of compliance with 950 CMR 50.03(3).
  ⟨.statement, "", .yes, .no, "(1) Submission of detailed specifications, including proof of compliance with 950 CMR 50.03(3).", [], (.fact "(1) Submission of detailed specifications, including proof of compliance with 950 CMR 50.03(3)."), .nonoperative, 307057⟩,
  -- (2) Office demonstration of the equipment.
  ⟨.statement, "", .yes, .no, "(2) Office demonstration of the equipment.", [], (.fact "(2) Office demonstration of the equipment."), .nonoperative, 307058⟩,
  -- (3) Field test in at least two elections in one or more communities according to the discretion of the Secretary.
  ⟨.statement, "", .yes, .no, "(3) Field test in at least two elections in one or more communities according to the discretion of the Secretary.", [], (.fact "(3) Field test in at least two elections in one or more communities according to the discretion of the Secretary."), .nonoperative, 307059⟩,
  -- These requirements may be modified at the Secretary's discretion.
  ⟨.permission, "These requirements", .yes, .no, "be modified at the Secretary's discretion", [], (.fact "be modified at the Secretary's discretion"), .review, 307060⟩,
  -- In all of this procedure the Secretary shall determine whether the equipment meets the standards forvoting equipment as specified in 950 CMR 50.02.
  ⟨.duty, "In all of this procedure the Secretary", .yes, .no, "determine whether the equipment meets the standards forvoting equipment as specified in 950 CMR 50.02", [], (.fact "determine whether the equipment meets the standards forvoting equipment as specified in 950 CMR 50.02"), .review, 307061⟩,
  -- The Secretary subject to appropriation may employ not more than three individuals who are experts in one or more of the fields of data processing, mechanical engineering and public administration to help him make this determination.
  ⟨.permission, "The Secretary", (.fact "subject to appropriation"), .no, "employ not more than three individuals who are experts in one or more of the fields of data processing, mechanical engineering and public administration to help him make this determination", [], (.fact "employ not more than three individuals who are experts in one or more of the fields of data processing, mechanical engineering and public administration to help him make this determination"), .review, 307062⟩
]
def art17464 : Article := ⟨17464,"950 CMR 50.04",art17464p0⟩

-- 950 CMR 50.05 https://www.mass.gov/regulations/950-CMR-5000-voting-equipment
def art17465p0 : Array Rule := #[
  -- The Secretary shall monitor the performance of all approved voting equipment, and may for this purpose have representatives observe its use at elections in various cities and towns.
  ⟨.duty, "The Secretary", .yes, .no, "monitor the performance of all approved voting equipment, and may for this purpose have representatives observe its use at elections in various cities and towns", [], (.fact "monitor the performance of all approved voting equipment, and may for this purpose have representatives observe its use at elections in various cities and towns"), .review, 307063⟩,
  -- If at any time the Secretary decides after a public hearing that any equipment does not conform with the requirements of law and 950 CMR 50.00, he may revoke his approval of that equipment.
  ⟨.permission, "he", (.fact "If at any time the Secretary decides after a public hearing that any equipment does not conform with the requirements of law and 950 CMR 50.00"), .no, "revoke his approval of that equipment", [], (.fact "revoke his approval of that equipment"), .review, 307064⟩,
  -- He shall file a written report to that effect, and shall notify all interested city and town clerks.
  ⟨.duty, "He", .yes, .no, "file a written report to that effect, and shall notify all interested city and town clerks", [], (.both (.fact "file a written report to that effect,") (.fact "notify all interested city and town clerks")), .review, 307065⟩,
  -- Revocation shall prevent the continued use of previously approved equipment in cities and towns where it is then in use.
  ⟨.duty, "Revocation", (.fact "where it is then in use"), .no, "prevent the continued use of previously approved equipment in cities and towns", [], (.fact "prevent the continued use of previously approved equipment in cities and towns"), .review, 307066⟩
]
def art17465 : Article := ⟨17465,"950 CMR 50.05",art17465p0⟩

-- 950 CMR 50.06 https://www.mass.gov/regulations/950-CMR-5000-voting-equipment
def art17466p0 : Array Rule := #[
  -- Where punch cards on which are printed the candidates' names and other ballot information, or optical scanner ballots, are used, the Secretary's Director of Elections for state elections and the city or town clerk for city or town elections may determine in that officer's discretion that some or all ballot questions shall be printed on separate sheets of paper rather than on punch cards or optical scanner ballots.
  ⟨.permission, "or optical scanner ballots, are used, the Secretary's Director of Elections for state elections and the city or town clerk for city or town elections", (.fact "Where punch cards on which are printed the candidates' names and other ballot information"), .no, "determine in that officer's discretion that some or all ballot questions shall be printed on separate sheets of paper rather than on punch cards or optical scanner ballots", [], (.fact "determine in that officer's discretion that some or all ballot questions shall be printed on separate sheets of paper rather than on punch cards or optical scanner ballots"), .review, 307067⟩,
  -- Voters shall continue to vote on these questions by punching or marking the appropriate positions on the punch card or optical scanner ballot.
  ⟨.duty, "Voters", .yes, .no, "continue to vote on these questions by punching or marking the appropriate positions on the punch card or optical scanner ballot", [], (.fact "continue to vote on these questions by punching or marking the appropriate positions on the punch card or optical scanner ballot"), .review, 307068⟩,
  -- REGULATORY AUTHORITY 950 CMR 50.00: M.G.L. c. 54, § 37.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 950 CMR 50.00: M.G.L. c. 54, § 37.", [], (.fact "REGULATORY AUTHORITY 950 CMR 50.00: M.G.L. c. 54, § 37."), .nonoperative, 307069⟩
]
def art17466 : Article := ⟨17466,"950 CMR 50.06",art17466p0⟩

-- 950 CMR 51.01 https://www.mass.gov/regulations/950-CMR-5100-polling-place-accessibility-for-elderly-and-handicapped-voters
def art17467p0 : Array Rule := #[
  -- 950 CMR 51.00 implements the federal Voting Accessibility for the Elderly and Handicapped Act, 42 USC §§ 1973ee through 1973ee-6, and Amended Article 114 of the Massachusetts Constitution and applies to all Massachusetts elections.
  ⟨.scope, "950 CMR 51.00 implements the federal Voting Accessibility for the Elderly and Handicapped Act, 42 USC §§ 1973ee through 1973ee-6, and Amended Article 114 of the Massachusetts Constitution and", .yes, .no, "all Massachusetts elections", [], (.fact "all Massachusetts elections"), .review, 307070⟩,
  -- The purpose of 42 USC 42 USC §§ 1973ee through 1973ee-6, Amended Article 114 of the Massachusetts Constitution and 950 CMR 51.00 is to promote the fundamental right to vote by improving access for handicapped and elderly individuals to polling places and the voting process.
  ⟨.purpose, "The", .yes, .no, "42 USC 42 USC §§ 1973ee through 1973ee-6, Amended Article 114 of the Massachusetts Constitution and 950 CMR 51.00 is to promote the fundamental right to vote by improving access for handicapped and elderly individuals to polling places and the voting process", [], (.fact "42 USC 42 USC §§ 1973ee through 1973ee-6, Amended Article 114 of the Massachusetts Constitution and 950 CMR 51.00 is to promote the fundamental right to vote by improving access for handicapped and elderly individuals to polling places and the voting process"), .review, 307071⟩
]
def art17467 : Article := ⟨17467,"950 CMR 51.01",art17467p0⟩

-- 950 CMR 51.02 https://www.mass.gov/regulations/950-CMR-5100-polling-place-accessibility-for-elderly-and-handicapped-voters
def art17468p0 : Array Rule := #[
  -- Section 3(a) of the Act, 42 U.S.C. § 1973ee-1(a), requires every city and town to assure that all polling places for federal elections are accessible to handicapped and elderly voters, unless the Secretary exempts them.
  ⟨.statement, "", .yes, .no, "Section 3(a) of the Act, 42 U.S.C. § 1973ee-1(a), requires every city and town to assure that all polling places for federal elections are accessible to handicapped and elderly voters, unless the Secretary exempts them.", [], (.fact "Section 3(a) of the Act, 42 U.S.C. § 1973ee-1(a), requires every city and town to assure that all polling places for federal elections are accessible to handicapped and elderly voters, unless the Secretary exempts them."), .nonoperative, 307072⟩,
  -- A polling place is "accessible" to handicapped and elderly voters, for the purpose of sections 3(a) and 8(1) of the Act, 42 U.S.C. §§ 1973ee-1(a), 1973ee-6(1), only if all of the following requirements are met:
  ⟨.purpose, "A polling place is \"accessible\" to handicapped and elderly voters, for the", (.fact "only if all of the following requirements are met"), .no, "sections 3(a) and 8(1) of the Act, 42 U.S.C. §§ 1973ee-1(a), 1973ee-6(1)", [], (.fact "sections 3(a) and 8(1) of the Act, 42 U.S.C. §§ 1973ee-1(a), 1973ee-6(1)"), .review, 307073⟩,
  -- (1) Site Access. A clear, reasonably lit, unobstructed path of travel must be provided from the designated spaces in the parking lot, and from the street, to the accessible entrance to the building where the polling place is located.
  ⟨.duty, "Site Access. A clear, reasonably lit, unobstructed path of travel", (.fact "where the polling place is located"), .no, "be provided from the designated spaces in the parking lot, and from the street, to the accessible entrance to the building", [], (.fact "be provided from the designated spaces in the parking lot, and from the street, to the accessible entrance to the building"), .review, 307074⟩,
  -- Such path of travel shall have a continuous common surface, not interrupted by steps or abrupt changes in level greater than 1/2 inch.
  ⟨.duty, "Such path of travel", .yes, .no, "have a continuous common surface, not interrupted by steps or abrupt changes in level greater than 1/2 inch", [], (.fact "have a continuous common surface, not interrupted by steps or abrupt changes in level greater than 1/2 inch"), .review, 307075⟩,
  -- (2) Parking. If a parking lot is available on the premises of the polling place, then the following requirements apply:
  ⟨.statement, "", .yes, .no, "(2) Parking. If a parking lot is available on the premises of the polling place, then the following requirements apply:", [], (.fact "(2) Parking. If a parking lot is available on the premises of the polling place, then the following requirements apply:"), .nonoperative, 307076⟩,
  -- (a) Pursuant to the Americans With Disabilities Act (ADA) Accessibility Guidelines (4.1.2 (5)), the number of required handicapped parking spaces is: Total No. of Parking Spaces No. of Handicapped Required 1 - 25 1 26 - 50 2 51 - 75 3 76 - 100 4 101 - 150 5 151 - 200 6 201 - 300 7 301 - 400 8 401 - 500 9 510 - 1,000 2% of total 1,001 and over 20 plus 1 for each 100 over 1,000
  ⟨.statement, "", .yes, .no, "(a) Pursuant to the Americans With Disabilities Act (ADA) Accessibility Guidelines (4.1.2 (5)), the number of required handicapped parking spaces is: Total No. of Parking Spaces No. of Handicapped Required 1 - 25 1 26 - 50 2 51 - 75 3 76 - 100 4 101 - 150 5 151 - 200 6 201 - 300 7 301 - 400 8 401 - 500 9 510 - 1,000 2% of total 1,001 and over 20 plus 1 for each 100 over 1,000", [], (.fact "(a) Pursuant to the Americans With Disabilities Act (ADA) Accessibility Guidelines (4.1.2 (5)), the number of required handicapped parking spaces is: Total No. of Parking Spaces No. of Handicapped Required 1 - 25 1 26 - 50 2 51 - 75 3 76 - 100 4 101 - 150 5 151 - 200 6 201 - 300 7 301 - 400 8 401 - 500 9 510 - 1,000 2% of total 1,001 and over 20 plus 1 for each 100 over 1,000"), .nonoperative, 307077⟩,
  -- (b) For parking lots striped prior to September 1, 1996: 1.
  ⟨.statement, "", .yes, .no, "(b) For parking lots striped prior to September 1, 1996: 1.", [], (.fact "(b) For parking lots striped prior to September 1, 1996: 1."), .nonoperative, 307078⟩,
  -- The handicapped parking spaces shall be eight feet wide and have an adjacent four foot access aisle which is painted or striped yellow.
  ⟨.duty, "The handicapped parking spaces", .yes, .no, "be eight feet wide and have an adjacent four foot access aisle which is painted or striped yellow", [], (.fact "be eight feet wide and have an adjacent four foot access aisle which is painted or striped yellow"), .review, 307079⟩,
  -- The lot shall be reasonably lit. 2.
  ⟨.duty, "The lot", .yes, .no, "be reasonably lit. 2", [], (.fact "be reasonably lit. 2"), .review, 307080⟩,
  -- Identification of handicapped spaces shall be by a sign at each space or pair of spaces.
  ⟨.duty, "Identification of handicapped spaces", .yes, .no, "be by a sign at each space or pair of spaces", [], (.fact "be by a sign at each space or pair of spaces"), .review, 307081⟩,
  -- The signs shall be at a height of not less than five feet nor more than eight feet to the top of the sign.
  ⟨.duty, "The signs", .yes, .no, "be at a height of not less than five feet nor more than eight feet to the top of the sign", [⟨"not less than five feet",.ge,5,1,"feet"⟩, ⟨"nor more than eight feet",.le,8,1,"feet"⟩], (.fact "be at a height of not less than five feet nor more than eight feet to the top of the sign"), .review, 307082⟩,
  -- The sign shall also contain the International Symbol of Accessibility and may include wording identifying its use.
  ⟨.duty, "The sign", .yes, .no, "also contain the International Symbol of Accessibility and may include wording identifying its use", [], (.fact "also contain the International Symbol of Accessibility and may include wording identifying its use"), .review, 307083⟩,
  -- (c) For parking lots striped after September 1, 1996: 1.
  ⟨.statement, "", .yes, .no, "(c) For parking lots striped after September 1, 1996: 1.", [], (.fact "(c) For parking lots striped after September 1, 1996: 1."), .nonoperative, 307084⟩,
  -- The handicapped parking spaces shall be eight feet wide and have an adjacent five foot access aisle which is marked by high contrast painted lines or other high contrast delineation.
  ⟨.duty, "The handicapped parking spaces", .yes, .no, "be eight feet wide and have an adjacent five foot access aisle which is marked by high contrast painted lines or other high contrast delineation", [], (.fact "be eight feet wide and have an adjacent five foot access aisle which is marked by high contrast painted lines or other high contrast delineation"), .review, 307085⟩,
  -- The lot shall be reasonably lit. 4/3/09 (Effective 2/3/09) 950 CMR – 169 2.
  ⟨.duty, "The lot", .yes, .no, "be reasonably lit. 4/3/09 (Effective 2/3/09) 950 CMR – 169 2", [], (.fact "be reasonably lit. 4/3/09 (Effective 2/3/09) 950 CMR – 169 2"), .review, 307086⟩,
  -- There shall be at least one "van accessible" space, but not less than one, per eight accessible spaces.
  ⟨.duty, "There", .yes, .no, "be at least one \"van accessible\" space, but not less than one, per eight accessible spaces", [], (.fact "be at least one \"van accessible\" space, but not less than one, per eight accessible spaces"), .review, 307087⟩,
  -- The van accessible space shall be eight feet wide and have an adjacent eight foot wide access aisle which is marked by high contrast painted lines or other high contrast delineation.
  ⟨.duty, "The van accessible space", .yes, .no, "be eight feet wide and have an adjacent eight foot wide access aisle which is marked by high contrast painted lines or other high contrast delineation", [], (.fact "be eight feet wide and have an adjacent eight foot wide access aisle which is marked by high contrast painted lines or other high contrast delineation"), .review, 307088⟩,
  -- The lot shall be reasonably lit. 3.
  ⟨.duty, "The lot", .yes, .no, "be reasonably lit. 3", [], (.fact "be reasonably lit. 3"), .review, 307089⟩,
  -- Identification of handicapped spaces shall be by a sign at each space or pair of spaces.
  ⟨.duty, "Identification of handicapped spaces", .yes, .no, "be by a sign at each space or pair of spaces", [], (.fact "be by a sign at each space or pair of spaces"), .review, 307090⟩,
  -- The signs shall be at a height of not less than five feet nor more than eight feet to the top of the sign.
  ⟨.duty, "The signs", .yes, .no, "be at a height of not less than five feet nor more than eight feet to the top of the sign", [⟨"not less than five feet",.ge,5,1,"feet"⟩, ⟨"nor more than eight feet",.le,8,1,"feet"⟩], (.fact "be at a height of not less than five feet nor more than eight feet to the top of the sign"), .review, 307091⟩,
  -- The sign shall also contain the International Symbol of Accessibility and may include wording identifying its use.
  ⟨.duty, "The sign", .yes, .no, "also contain the International Symbol of Accessibility and may include wording identifying its use", [], (.fact "also contain the International Symbol of Accessibility and may include wording identifying its use"), .review, 307092⟩,
  -- Van accessible spaces shall include the words "Van Accessible."
  ⟨.inclusion, "Van accessible spaces", .yes, .no, "the words \"Van Accessible.\"", [], (.fact "the words \"Van Accessible.\""), .draft, 307093⟩,
  -- (d) If a sidewalk is provided at such parking spaces, a curb cut (sidewalk ramp) shall be installed at each space or pair of spaces.
  ⟨.duty, "a curb cut (sidewalk ramp)", (.fact "If a sidewalk is provided at such parking spaces"), .no, "be installed at each space or pair of spaces", [], (.fact "be installed at each space or pair of spaces"), .review, 307094⟩,
  -- The slope of the curb cut shall not exceed 1:12.
  ⟨.ban, "The slope of the curb cut", .yes, .no, "exceed 1:12", [], (.fact "exceed 1:12"), .draft, 307095⟩
]
def art17468p1 : Array Rule := #[
  -- (e) If no parking lot is available on the premises of the polling place, at least one on-street parking place in front of the polling place must be at least temporarily designated as a handicapped parking space.
  ⟨.duty, "at least one on-street parking place in front of the polling place", (.fact "If no parking lot is available on the premises of the polling place"), .no, "be at least temporarily designated as a handicapped parking space", [], (.fact "be at least temporarily designated as a handicapped parking space"), .review, 307096⟩,
  -- Identification of the handicapped space shall be by the sign provided in 950 CMR 51.02(2)(c)3.
  ⟨.duty, "Identification of the handicapped space", .yes, .no, "be by the sign provided in 950 CMR 51.02(2)(c)3", [], (.fact "be by the sign provided in 950 CMR 51.02(2)(c)3"), .review, 307097⟩,
  -- (3) Entrance. (a) At least one entrance to the building must be accessible to physically disabled persons.
  ⟨.duty, "Entrance. (a) At least one entrance to the building", .yes, .no, "be accessible to physically disabled persons", [], (.fact "be accessible to physically disabled persons"), .review, 307098⟩,
  -- If the main entrance to the building is not accessible, signs must be posted directing persons from the ordinary path of travel to the accessible entrance.
  ⟨.duty, "signs", (.fact "If the main entrance to the building is not accessible"), .no, "be posted directing persons from the ordinary path of travel to the accessible entrance", [], (.fact "be posted directing persons from the ordinary path of travel to the accessible entrance"), .review, 307099⟩,
  -- 1. If the main entrance to the building is not accessible, the path of travel to the accessible entrance shall be the same or a substantially similar distance as the path of travel to the main entrance.
  ⟨.construction, "1. the path of travel to the accessible entrance", (.fact "If the main entrance to the building is not accessible"), .no, "be the same or a substantially similar distance as the path of travel to the main entrance", [], (.fact "be the same or a substantially similar distance as the path of travel to the main entrance"), .review, 307100⟩,
  -- 2. If the main entrance is not the accessible entrance, the door to the accessible entrance shall be unlocked and capable of being operated without assistance during the hours the polling place is open and at the same hours as the main entrance.
  ⟨.duty, "2. the door to the accessible entrance", (.fact "If the main entrance is not the accessible entrance"), .no, "be unlocked and capable of being operated without assistance during the hours the polling place is open and at the same hours as the main entrance", [], (.fact "be unlocked and capable of being operated without assistance during the hours the polling place is open and at the same hours as the main entrance"), .review, 307101⟩,
  -- (b) The approach to the accessible entrance shall be a paved walk or ramp with a non-slip surface, uninterrupted by steps or abrupt changes in level greater than 1/2 inch.
  ⟨.construction, "The approach to the accessible entrance", .yes, .no, "be a paved walk or ramp with a non-slip surface, uninterrupted by steps or abrupt changes in level greater than 1/2 inch", [], (.fact "be a paved walk or ramp with a non-slip surface, uninterrupted by steps or abrupt changes in level greater than 1/2 inch"), .review, 307102⟩,
  -- Such entrance shall have a level space 60 inches from the door on the interior and exterior of the doors.
  ⟨.duty, "Such entrance", .yes, .no, "have a level space 60 inches from the door on the interior and exterior of the doors", [], (.fact "have a level space 60 inches from the door on the interior and exterior of the doors"), .review, 307103⟩,
  -- (c) Doors to such entrances shall be a minimum of 32 inches clear, measured at 90°.
  ⟨.construction, "Doors to such entrances", .yes, .no, "be a minimum of 32 inches clear, measured at 90°", [], (.fact "be a minimum of 32 inches clear, measured at 90°"), .review, 307104⟩,
  -- No door threshold shall be higher than 1/2 inch above the floor on either side.
  ⟨.ban, "door threshold", .yes, .no, "be higher than 1/2 inch above the floor on either side", [], (.fact "be higher than 1/2 inch above the floor on either side"), .review, 307105⟩,
  -- Lever handles or other accessible hardware must be provided on doors, so that they may be operated with a closed fist.
  ⟨.duty, "Lever handles or other accessible hardware", .yes, .no, "be provided on doors, so that they may be operated with a closed fist", [], (.fact "be provided on doors, so that they may be operated with a closed fist"), .review, 307106⟩,
  -- (4) Ramps. (a) If the entrance has stairs, a ramp must be provided.
  ⟨.duty, "Ramps. (a) a ramp", (.fact "If the entrance has stairs"), .no, "be provided", [], (.fact "be provided"), .review, 307107⟩,
  -- A permanent ramp must comply with the following: 1.
  ⟨.duty, "A permanent ramp", .yes, .no, "comply with the following: 1", [], (.fact "comply with the following: 1"), .review, 307108⟩,
  -- The slope of the ramp must be no steeper than 1:12.
  ⟨.duty, "The slope of the ramp", .yes, .no, "be no steeper than 1:12", [], (.fact "be no steeper than 1:12"), .review, 307109⟩,
  -- 2. The width of the ramp shall not be less than 48 inches.
  ⟨.ban, "2. The width of the ramp", .yes, .no, "be less than 48 inches", [⟨"less than 48 inches",.lt,48,1,"inch"⟩], (.fact "be less than 48 inches"), .review, 307110⟩,
  -- 3. Two pairs of handrails must be set on both sides of the ramp.
  ⟨.duty, "3. Two pairs of handrails", .yes, .no, "be set on both sides of the ramp", [], (.fact "be set on both sides of the ramp"), .review, 307111⟩,
  -- Such handrails must be round or oval in shape and set in pairs, one at a height between 34 and 38 inches and a lower rail set at a height between 18 and 20 inches.
  ⟨.duty, "Such handrails", .yes, .no, "be round or oval in shape and set in pairs, one at a height between 34 and 38 inches and a lower rail set at a height between 18 and 20 inches", [], (.fact "be round or oval in shape and set in pairs, one at a height between 34 and 38 inches and a lower rail set at a height between 18 and 20 inches"), .review, 307112⟩,
  -- (b) If it is impractical to install a permanent ramp, portable ramps shall be provided.
  ⟨.duty, "portable ramps", (.fact "If it is impractical to install a permanent ramp"), .no, "be provided", [], (.fact "be provided"), .review, 307113⟩,
  -- Portable ramps shall have a slope as close to 1:12 as possible, and if a portable ramp has no handrails or side walls, it must have wheel guards at least two inches high on both sides.
  ⟨.duty, "Portable ramps", (.fact "if a portable ramp has no handrails or side walls, it must have wheel guards at least two inches high on both sides"), .no, "have a slope as close to 1:12 as possible, and", [⟨"at least two inches",.ge,2,1,"inch"⟩], (.fact "have a slope as close to 1:12 as possible, and"), .review, 307114⟩,
  -- Portable ramps may be used to gain access from the parking lot or street to the sidewalk as well as at the entrance to a building.
  ⟨.permission, "Portable ramps", .yes, .no, "be used to gain access from the parking lot or street to the sidewalk as well as at the entrance to a building", [], (.fact "be used to gain access from the parking lot or street to the sidewalk as well as at the entrance to a building"), .review, 307115⟩,
  -- Portable ramps shall be securely anchored.
  ⟨.duty, "Portable ramps", .yes, .no, "be securely anchored", [], (.fact "be securely anchored"), .review, 307116⟩,
  -- (5) Building Interior. (a) All interior doors, approaches, and ramps necessary within the building to obtain access to the polling place must comply with 950 CMR 51.02(3) and (4).
  ⟨.duty, "Building Interior. (a) All interior doors, approaches, and ramps necessary within the building to obtain access to the polling place", .yes, .no, "comply with 950 CMR 51.02(3) and (4)", [], (.fact "comply with 950 CMR 51.02(3) and (4)"), .review, 307117⟩,
  -- (b) An accessible route which provides a continuous unobstructed path at least 36 inches wide shall be maintained inside the polling place and shall coincide with the route for the general public.
  ⟨.duty, "An accessible route", (.fact "which provides a continuous unobstructed path at least 36 inches wide"), .no, "be maintained inside the polling place and shall coincide with the route for the general public", [⟨"at least 36 inches",.ge,36,1,"inch"⟩], (.both (.fact "be maintained inside the polling place") (.fact "coincide with the route for the general public")), .review, 307118⟩,
  -- 4/3/09 (Effective 2/3/09) 950 CMR – 170
  ⟨.statement, "", .yes, .no, "4/3/09 (Effective 2/3/09) 950 CMR – 170", [], (.fact "4/3/09 (Effective 2/3/09) 950 CMR – 170"), .nonoperative, 307119⟩
]
def art17468p2 : Array Rule := #[
  -- (6) Voting Equipment. (a) For every state, federal, municipal election, preliminary or primary, either regular or special, each polling place shall have at least one accessible voting unit that is usable by people with disabilities.
  ⟨.duty, "Voting Equipment. (a) For every state, federal, municipal election, preliminary or primary, either regular or special, each polling place", .yes, .no, "have at least one accessible voting unit that is usable by people with disabilities", [], (.fact "have at least one accessible voting unit that is usable by people with disabilities"), .draft, 307120⟩,
  -- Any accessible voting unit must first be approved for use by the state secretary.
  ⟨.duty, "Any accessible voting unit", .yes, .no, "first be approved for use by the state secretary", [], (.fact "first be approved for use by the state secretary"), .draft, 307121⟩,
  -- Accessible voting units shall be located within a polling place so as to be readily available for use by voters during the voting hours.
  ⟨.duty, "Accessible voting units", .yes, .no, "be located within a polling place so as to be readily available for use by voters during the voting hours", [], (.fact "be located within a polling place so as to be readily available for use by voters during the voting hours"), .review, 307122⟩,
  -- (b) In every polling place, a specimen ballot must be posted at a height no greater than 48 inches.
  ⟨.duty, "In every polling place, a specimen ballot", .yes, .no, "be posted at a height no greater than 48 inches", [], (.fact "be posted at a height no greater than 48 inches"), .review, 307123⟩,
  -- (c) Where paper or punch-card ballots are used, at least one marking shelf at each polling place (at a primary where punch-card booklets are used, one for each party) must provide clear space under the shelf not less than 30 inches wide, at least 27 inches clear to the underside of the shelf, and not more than 32 inches in height to the top of the shelf, and must contain privacy barriers on both sides of the shelf.
  ⟨.duty, "at least one marking shelf at each polling place (at a primary one for each party)", (.both (.fact "Where paper or punch-card ballots are used") (.fact "where punch-card booklets are used")), .no, "provide clear space under the shelf not less than 30 inches wide, at least 27 inches clear to the underside of the shelf, and not more than 32 inches in height to the top of the shelf, and must contain privacy barriers on both sides of the shelf", [⟨"not less than 30 inches",.ge,30,1,"inch"⟩, ⟨"at least 27 inches",.ge,27,1,"inch"⟩], (.both (.fact "provide clear space under the shelf not less than 30 inches wide, at least 27 inches clear to the underside of the shelf, and not more than 32 inches in height to the top of the shelf,") (.fact "contain privacy barriers on both sides of the shelf")), .review, 307124⟩,
  -- For this special marking shelf, the handle of any stylus used for punching punch- card ballots shall be at least one inch thick and at least three inches long.
  ⟨.duty, "For this special marking shelf, the handle of any stylus used for punching punch- card ballots", .yes, .no, "be at least one inch thick and at least three inches long", [⟨"at least three inches",.ge,3,1,"inch"⟩], (.fact "be at least one inch thick and at least three inches long"), .review, 307125⟩,
  -- (d) Where voting machines are used, a specimen ballot must be placed in at least one machine at each polling place, at a height no greater than 48 inches.
  ⟨.duty, "a specimen ballot", (.fact "Where voting machines are used"), .no, "be placed in at least one machine at each polling place, at a height no greater than 48 inches", [], (.fact "be placed in at least one machine at each polling place, at a height no greater than 48 inches"), .review, 307126⟩,
  -- For voting machines which have any levers higher than 48 inches above the floor, a "reacher" must be made available to assist disabled persons in reaching the upper levers.
  ⟨.duty, "For voting machines", (.fact "which have any levers higher than 48 inches above the floor, a \"reacher\""), .no, "be made available to assist disabled persons in reaching the upper levers", [], (.fact "be made available to assist disabled persons in reaching the upper levers"), .review, 307127⟩,
  -- (7) Variances. A city or town may apply to the Architectural Access Board, under 521 CMR 3.00(4.1.1), for a variance from the accessibility requirements of 950 CMR 51.02 or, to the extent that they apply to any polling place, from the requirements of the Architectural Access Board's regulations in 521 CMR 3.00.
  ⟨.permission, "Variances. A city or town", .yes, .no, "apply to the Architectural Access Board, under 521 CMR 3.00(4.1.1), for a variance from the accessibility requirements of 950 CMR 51.02 or, to the extent that they apply to any polling place, from the requirements of the Architectural Access Board's regulations in 521 CMR 3.00", [], (.fact "apply to the Architectural Access Board, under 521 CMR 3.00(4.1.1), for a variance from the accessibility requirements of 950 CMR 51.02 or, to the extent that they apply to any polling place, from the requirements of the Architectural Access Board's regulations in 521 CMR 3.00"), .review, 307128⟩,
  -- Notice of an application for any such variance shall be given in the manner required by 950 CMR 51.03(4)(b), and shall also be given to the Director of Elections.
  ⟨.duty, "Notice of an application for any such variance", .yes, .no, "be given in the manner required by 950 CMR 51.03(4)(b), and shall also be given to the Director of Elections", [], (.both (.fact "be given in the manner required by 950 CMR 51.03(4)(b),") (.fact "also be given to the Director of Elections")), .review, 307129⟩,
  -- No such variance shall be allowed which substantially impairs the accessibility of a polling place to handicapped and elderly voters.
  ⟨.ban, "such variance", .yes, .no, "be allowed which substantially impairs the accessibility of a polling place to handicapped and elderly voters", [], (.fact "be allowed which substantially impairs the accessibility of a polling place to handicapped and elderly voters"), .review, 307130⟩,
  -- (8) Time Accessibility Required. All non-exempt polling places must be accessible no later than three weeks before the first federal election of an even-numbered year.
  ⟨.duty, "Time Accessibility Required. All non-exempt polling places", .yes, .no, "be accessible no later than three weeks before the first federal election of an even-numbered year", [⟨"no later than three weeks",.le,3,1,"week"⟩], (.fact "be accessible no later than three weeks before the first federal election of an even-numbered year"), .review, 307131⟩
]
def art17468 : Article := ⟨17468,"950 CMR 51.02",(art17468p0 ++ (art17468p1 ++ art17468p2))⟩

-- 950 CMR 51.03 https://www.mass.gov/regulations/950-CMR-5100-polling-place-accessibility-for-elderly-and-handicapped-voters
def art17469p0 : Array Rule := #[
  -- (1) Delegation to Director of Elections.
  ⟨.statement, "", .yes, .no, "(1) Delegation to Director of Elections.", [], (.fact "(1) Delegation to Director of Elections."), .nonoperative, 307132⟩,
  -- The Secretary delegates to the Director of Elections (the Director) the authority to determine whether a polling place is exempt from the accessibility requirements under 42 U.S.C. 1973ee-1(b), § 3(b), and under 950 CMR 51.03.
  ⟨.exceptionRule, "The Secretary delegates to the Director of Elections (the Director) the authority to determine whether a polling place", .yes, .no, "the accessibility requirements under 42 U.S.C. 1973ee-1(b), § 3(b), and under 950 CMR 51.03", [], (.fact "the accessibility requirements under 42 U.S.C. 1973ee-1(b), § 3(b), and under 950 CMR 51.03"), .review, 307133⟩,
  -- (2) Emergency Exemptions. In an emergency under 42 U.S.C. 1973ee-1(b)(1), § 3(b)(1), an exemption may be applied for and determined by telephone, but both the city or town and the Director shall confirm their communications in writing.
  ⟨.permission, "Emergency Exemptions. In an emergency under 42 U.S.C. 1973ee-1(b)(1), § 3(b)(1), an exemption", .yes, .no, "be applied for and determined by telephone, but both the city or town and the Director shall confirm their communications in writing", [], (.fact "be applied for and determined by telephone, but both the city or town and the Director shall confirm their communications in writing"), .review, 307134⟩,
  -- Mere failure of the city or town to make adequate and timely plans and arrangements does not constitute an emergency.
  ⟨.exclusion, "Mere failure of the city or town to make adequate and timely plans and arrangements", .yes, .no, "an emergency", [], (.fact "an emergency"), .review, 307135⟩,
  -- If an exemption is allowed, it applies only to one election, and the city or town must exercise its best efforts to find another accessible polling place, and if none is available, to provide whatever assistance is possible to handicapped and elderly voters.
  ⟨.duty, "it applies only to one election, and the city or town", (.both (.fact "If an exemption is allowed") (.fact "if none is available, to provide whatever assistance is possible to handicapped and elderly voters")), .no, "exercise its best efforts to find another accessible polling place, and", [], (.fact "exercise its best efforts to find another accessible polling place, and"), .review, 307136⟩,
  -- If an emergency exemption is allowed, handicapped or elderly voters assigned to such an emergency exempt polling place may vote by absentee ballot in the office of the city or town clerk or election commission without applying in advance.
  ⟨.permission, "handicapped or elderly voters assigned to such an emergency exempt polling place", (.fact "If an emergency exemption is allowed"), .no, "vote by absentee ballot in the office of the city or town clerk or election commission without applying in advance", [], (.fact "vote by absentee ballot in the office of the city or town clerk or election commission without applying in advance"), .review, 307137⟩,
  -- The procedures set forth in the second paragraph of M.G.L. c. 51, § 59 shall apply to such voters, except that the absentee ballot envelope shall be marked "Emergency Polling Place Exemption".
  ⟨.construction, "The procedures set forth in the second paragraph of M.G.L. c. 51, § 59", .yes, (.fact "except that the absentee ballot envelope shall be marked \"Emergency Polling Place Exemption\""), "apply to such voters", [], (.fact "apply to such voters"), .review, 307138⟩,
  -- (3) Non-availability Exemptions: Standards.
  ⟨.statement, "", .yes, .no, "(3) Non-availability Exemptions: Standards.", [], (.fact "(3) Non-availability Exemptions: Standards."), .nonoperative, 307139⟩,
  -- In determining under 42 U.S.C. 1973ee-1(b)(2)(A), § 3(b)(2)(A), that all potential places have been surveyed and that no accessible place is available, nor is the city or town able to make one temporarily accessible in the area involved, the Director shall consider the following factors:
  ⟨.duty, "In determining under 42 U.S.C. 1973ee-1(b)(2)(A), § 3(b)(2)(A)", (.fact "that all potential places have been surveyed and that no accessible place is available, nor is the city or town able to make one temporarily accessible in the area involved, the Director"), .no, "consider the following factors", [], (.fact "consider the following factors"), .review, 307140⟩,
  -- (a) Whether each location has been studied by a trained person to determine whether or not it is accessible.
  ⟨.statement, "", .yes, .no, "(a) Whether each location has been studied by a trained person to determine whether or not it is accessible.", [], (.fact "(a) Whether each location has been studied by a trained person to determine whether or not it is accessible."), .nonoperative, 307141⟩,
  -- 4/3/09 (Effective 2/3/09) 950 CMR – 171 1.
  ⟨.statement, "", .yes, .no, "4/3/09 (Effective 2/3/09) 950 CMR – 171 1.", [], (.fact "4/3/09 (Effective 2/3/09) 950 CMR – 171 1."), .nonoperative, 307142⟩,
  -- Polling places should not be presumed to be accessible simply because there are no obvious barriers, but 950 CMR 51.02 must be applied.
  ⟨.duty, "Polling places should not be presumed to be accessible simply because there are no obvious barriers, but 950 CMR 51.02", .yes, .no, "be applied", [], (.fact "be applied"), .review, 307143⟩,
  -- 2. A trained person is one with knowledge of what constitute structural barriers to handicapped individuals.
  ⟨.statement, "", .yes, .no, "2. A trained person is one with knowledge of what constitute structural barriers to handicapped individuals.", [], (.fact "2. A trained person is one with knowledge of what constitute structural barriers to handicapped individuals."), .nonoperative, 307144⟩,
  -- 3. Handicapped persons, representatives of handicap groups or professionals who work with handicapped individuals should be consulted.
  ⟨.procedure, "3. Handicapped persons, representatives of handicap groups or professionals", (.fact "who work with handicapped individuals"), .no, "be consulted", [], (.fact "be consulted"), .review, 307145⟩,
  -- 4. If a location is inaccessible, then the city or town should either seek an alternative accessible location or seek to have the barriers removed.
  ⟨.procedure, "4. then the city or town", (.fact "If a location is inaccessible"), .no, "either seek an alternative accessible location or seek to have the barriers removed", [], (.fact "either seek an alternative accessible location or seek to have the barriers removed"), .review, 307146⟩,
  -- (b) Whether the owners or proprietors of the building have been consulted regarding the modifications.
  ⟨.statement, "", .yes, .no, "(b) Whether the owners or proprietors of the building have been consulted regarding the modifications.", [], (.fact "(b) Whether the owners or proprietors of the building have been consulted regarding the modifications."), .nonoperative, 307147⟩,
  -- If the owners or proprietors are unwilling to make the modifications, then an alternative location should be sought.
  ⟨.procedure, "then an alternative location", (.fact "If the owners or proprietors are unwilling to make the modifications"), .no, "be sought", [], (.fact "be sought"), .review, 307148⟩,
  -- Possible locations include those which are currently accessible and those where the owners or proprietors are willing to make necessary modifications.
  ⟨.inclusion, "Possible locations", (.fact "where the owners or proprietors are willing to make necessary modifications"), .no, "those which are currently accessible and those", [], (.fact "those which are currently accessible and those"), .review, 307149⟩,
  -- (c) Whether an estimate of the cost to make the modifications has been obtained from a qualified person (construction contractor, carpenter), and whether different options for removing the barriers have been explored (e.g., temporary ramps).
  ⟨.statement, "", .yes, .no, "(c) Whether an estimate of the cost to make the modifications has been obtained from a qualified person (construction contractor, carpenter), and whether different options for removing the barriers have been explored (e.g., temporary ramps).", [], (.fact "(c) Whether an estimate of the cost to make the modifications has been obtained from a qualified person (construction contractor, carpenter), and whether different options for removing the barriers have been explored (e.g., temporary ramps)."), .nonoperative, 307150⟩,
  -- (d) With respect to polling places in inaccessible government buildings, whether the city or town has urged government officials to make the modifications necessary for the buildings to be accessible.
  ⟨.statement, "", .yes, .no, "(d) With respect to polling places in inaccessible government buildings, whether the city or town has urged government officials to make the modifications necessary for the buildings to be accessible.", [], (.fact "(d) With respect to polling places in inaccessible government buildings, whether the city or town has urged government officials to make the modifications necessary for the buildings to be accessible."), .nonoperative, 307151⟩,
  -- (e) The record of the city or town's percentage of polling places in compliance in the past.
  ⟨.statement, "", .yes, .no, "(e) The record of the city or town's percentage of polling places in compliance in the past.", [], (.fact "(e) The record of the city or town's percentage of polling places in compliance in the past."), .nonoperative, 307152⟩,
  -- (f) The city or town's expressed plans for providing an accessible polling place in the future.
  ⟨.statement, "", .yes, .no, "(f) The city or town's expressed plans for providing an accessible polling place in the future.", [], (.fact "(f) The city or town's expressed plans for providing an accessible polling place in the future."), .nonoperative, 307153⟩,
  -- (4) Non-availability Exemptions: Procedure.
  ⟨.statement, "", .yes, .no, "(4) Non-availability Exemptions: Procedure.", [], (.fact "(4) Non-availability Exemptions: Procedure."), .nonoperative, 307154⟩,
  -- (a) The city or town body responsible for selecting polling places under M.G.L. c. 54, § 24 (city council, board of selectmen, or election commission) must apply in writing for any exemption under section 3(b)(2) of the Act, 42 U.S.C. § 1973ee-1(b)(2).
  ⟨.construction, "The city or town body responsible for selecting polling places under M.G.L. c. 54, § 24 (city council, board of selectmen, or election commission)", .yes, .no, "apply in writing for any exemption under section 3(b)(2) of the Act, 42 U.S.C. § 1973ee-1(b)(2)", [], (.fact "apply in writing for any exemption under section 3(b)(2) of the Act, 42 U.S.C. § 1973ee-1(b)(2)"), .review, 307155⟩
]
def art17469p1 : Array Rule := #[
  -- The application must be filed with the Director of Elections, under the penalties of perjury and in a form prescribed by him, not later than 180 days before the first federal election of an even-numbered year.
  ⟨.duty, "The application", .yes, .no, "be filed with the Director of Elections, under the penalties of perjury and in a form prescribed by him, not later than 180 days before the first federal election of an even-numbered year", [⟨"not later than 180 days",.le,180,1,"day"⟩], (.fact "be filed with the Director of Elections, under the penalties of perjury and in a form prescribed by him, not later than 180 days before the first federal election of an even-numbered year"), .review, 307156⟩,
  -- (b) Not later than the application deadline, the city or town must give notice that it has applied for the exemption, by posting notice on the principal bulletin board, sending copies to all local news media, and mailing copies to the local council on aging, to any municipal handicapped office or commission, to the state Office of Handicapped Affairs (One Ashburton Place, Room 1305, Boston, MA 02108), and to any additional organizations which the Director may prescribe.
  ⟨.duty, "Not later than the application deadline, the city or town", .yes, .no, "give notice that it has applied for the exemption, by posting notice on the principal bulletin board, sending copies to all local news media, and mailing copies to the local council on aging, to any municipal handicapped office or commission, to the state Office of Handicapped Affairs (One Ashburton Place, Room 1305, Boston, MA 02108), and to any additional organizations which the Director may prescribe", [], (.fact "give notice that it has applied for the exemption, by posting notice on the principal bulletin board, sending copies to all local news media, and mailing copies to the local council on aging, to any municipal handicapped office or commission, to the state Office of Handicapped Affairs (One Ashburton Place, Room 1305, Boston, MA 02108), and to any additional organizations which the Director may prescribe"), .review, 307157⟩,
  -- The notice shall state the designation and address of the polling place or places for which exemption is sought, the reasons for the application, the location at which a copy of the application may be inspected, and the fact that any person may file a written response within 30 days with the state Director of Elections, One Ashburton Place, Room 1705, Boston, MA 02108, telephone (617) 727- 2828 or (800) 462-8683.
  ⟨.duty, "The notice", .yes, .no, "state the designation and address of the polling place or places for which exemption is sought, the reasons for the application, the location at which a copy of the application may be inspected, and the fact that any person may file a written response within 30 days with the state Director of Elections, One Ashburton Place, Room 1705, Boston, MA 02108, telephone (617) 727- 2828 or (800) 462-8683", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "state the designation and address of the polling place or places for which exemption is sought, the reasons for the application, the location at which a copy of the application may be inspected, and the fact that any person may file a written response within 30 days with the state Director of Elections, One Ashburton Place, Room 1705, Boston, MA 02108, telephone (617) 727- 2828 or (800) 462-8683"), .review, 307158⟩,
  -- (c) Any person may file with the Director a written response to an exemption application within 30 days after it is filed.
  ⟨.permission, "Any person", .yes, .no, "file with the Director a written response to an exemption application within 30 days after it is filed", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "file with the Director a written response to an exemption application within 30 days after it is filed"), .review, 307159⟩,
  -- (d) The Director may, in his discretion, seek further information from the city or town or hold an informal hearing before himself or his designee.
  ⟨.permission, "The Director", .yes, .no, "in his discretion, seek further information from the city or town or hold an informal hearing before himself or his designee", [], (.fact "in his discretion, seek further information from the city or town or hold an informal hearing before himself or his designee"), .review, 307160⟩,
  -- (e) Not later than 90 days before the first federal election of an even-numbered year, the Director shall notify the city or town in writing whether an exemption is allowed and of the reasons for the decision.
  ⟨.duty, "Not later than 90 days before the first federal election of an even-numbered year, the Director", .yes, .no, "notify the city or town in writing whether an exemption is allowed and of the reasons for the decision", [⟨"Not later than 90 days",.le,90,1,"day"⟩], (.fact "notify the city or town in writing whether an exemption is allowed and of the reasons for the decision"), .review, 307161⟩,
  -- The period of an exemption shall be two calendar years, beginning with an even- numbered year.
  ⟨.duty, "The period of an exemption", .yes, .no, "be two calendar years, beginning with an even- numbered year", [], (.fact "be two calendar years, beginning with an even- numbered year"), .review, 307162⟩,
  -- Renewal of the exemption requires a new application.
  ⟨.statement, "", .yes, .no, "Renewal of the exemption requires a new application.", [], (.fact "Renewal of the exemption requires a new application."), .nonoperative, 307163⟩,
  -- (5) Alternative Voting Methods. As required by section 3(b)(2)(B) of the Act, 42 U.S.C. § 1973ee-1(b)(2)(B), handicapped or elderly voters assigned to an exempt polling place may vote by absentee ballot, either by mail or in the office of the city or town clerk or election commission, if they previously apply in writing, under M.G.L. c. 54, §§ 86 through 103Q.
  ⟨.permission, "Alternative Voting Methods. As required by section 3(b)(2)(B) of the Act, 42 U.S.C. § 1973ee-1(b)(2)(B), handicapped or elderly voters assigned to an exempt polling place", (.fact "if they previously apply in writing, under M.G.L. c. 54, §§ 86 through 103Q"), .no, "vote by absentee ballot, either by mail or in the office of the city or town clerk or election commission", [], (.fact "vote by absentee ballot, either by mail or in the office of the city or town clerk or election commission"), .review, 307164⟩,
  -- Current state law prevents assigning such voters to another polling place, as well as "curbside voting" outside the polling place on election day.
  ⟨.statement, "", .yes, .no, "Current state law prevents assigning such voters to another polling place, as well as \"curbside voting\" outside the polling place on election day.", [], (.fact "Current state law prevents assigning such voters to another polling place, as well as \"curbside voting\" outside the polling place on election day."), .nonoperative, 307165⟩,
  -- REGULATORY AUTHORITY 950 CMR 51.00: 42 USC §§ 1973ee to 1973ee-6;
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 950 CMR 51.00: 42 USC §§ 1973ee to 1973ee-6;", [], (.fact "REGULATORY AUTHORITY 950 CMR 51.00: 42 USC §§ 1973ee to 1973ee-6;"), .nonoperative, 307166⟩,
  -- c.54, § 37. 4/3/09 (Effective 2/3/09) 950 CMR - 172
  ⟨.statement, "", .yes, .no, "c.54, § 37. 4/3/09 (Effective 2/3/09) 950 CMR - 172", [], (.fact "c.54, § 37. 4/3/09 (Effective 2/3/09) 950 CMR - 172"), .nonoperative, 307167⟩
]
def art17469 : Article := ⟨17469,"950 CMR 51.03",(art17469p0 ++ art17469p1)⟩

-- 950 CMR 52.01 https://www.mass.gov/regulations/950-CMR-5200-voting-and-counting-procedures-for-paper-ballots
def art17470p0 : Array Rule := #[
  -- (1) Election Officers Assigned to Each Polling Place.
  ⟨.statement, "", .yes, .no, "(1) Election Officers Assigned to Each Polling Place.", [], (.fact "(1) Election Officers Assigned to Each Polling Place."), .nonoperative, 307168⟩,
  -- Each precinct must have assigned to it a warden, clerk, and at least two inspectors (four in cities), unless in a town where five or fewer precincts vote in the same building the selectmen decide otherwise under M.G.L. c. 54, § 24.
  ⟨.duty, "Each precinct", .yes, (.fact "unless in a town where five or fewer precincts vote in the same building the selectmen decide otherwise under M.G.L. c. 54, § 24"), "have assigned to it a warden, clerk, and at least two inspectors (four in cities)", [], (.fact "have assigned to it a warden, clerk, and at least two inspectors (four in cities)"), .review, 307169⟩,
  -- In addition, precincts may have a deputy clerk, deputy warden, additional inspectors as are needed to run the election, and as many tellers as are necessary to count the votes after the election.
  ⟨.permission, "In addition, precincts", .yes, .no, "have a deputy clerk, deputy warden, additional inspectors as are needed to run the election, and as many tellers as are necessary to count the votes after the election", [], (.fact "have a deputy clerk, deputy warden, additional inspectors as are needed to run the election, and as many tellers as are necessary to count the votes after the election"), .review, 307170⟩,
  -- (2) Election Officers Must Represent Political Parties.
  ⟨.duty, "Election Officers", .yes, .no, "Represent Political Parties", [], (.fact "Represent Political Parties"), .draft, 307171⟩,
  -- Within each precinct, the election officers must equally represent the two leading political parties.
  ⟨.duty, "the election officers", (.fact "Within each precinct"), .no, "equally represent the two leading political parties", [], (.fact "equally represent the two leading political parties"), .review, 307172⟩,
  -- Two of the officers in each precinct may be unenrolled.
  ⟨.permission, "Two of the officers in each precinct", .yes, .no, "be unenrolled", [], (.fact "be unenrolled"), .review, 307173⟩,
  -- The warden and deputy warden must be from the same party and different from that of the clerk and deputy clerk.
  ⟨.duty, "The warden and deputy warden", .yes, .no, "be from the same party and different from that of the clerk and deputy clerk", [], (.fact "be from the same party and different from that of the clerk and deputy clerk"), .review, 307174⟩,
  -- No more than half the inspectors may be from the same party.
  ⟨.ban, "more than half the inspectors", .yes, .no, "be from the same party", [], (.fact "be from the same party"), .review, 307175⟩,
  -- Party representation requirements apply only if the chairman of the city or town committee of each political party or the chairman of the state committee of such party files with the registrars lists of enrolled members of the party who desire appointment as election officers under M.G.L. c. 54, §§ 11B, 12 and 13.
  ⟨.statement, "", .yes, .no, "Party representation requirements apply only if the chairman of the city or town committee of each political party or the chairman of the state committee of such party files with the registrars lists of enrolled members of the party who desire appointment as election officers under M.G.L. c. 54, §§ 11B, 12 and 13.", [], (.fact "Party representation requirements apply only if the chairman of the city or town committee of each political party or the chairman of the state committee of such party files with the registrars lists of enrolled members of the party who desire appointment as election officers under M.G.L. c. 54, §§ 11B, 12 and 13."), .nonoperative, 307176⟩,
  -- (3) Warden: General Duties and Authority.
  ⟨.statement, "", .yes, .no, "(3) Warden: General Duties and Authority.", [], (.fact "(3) Warden: General Duties and Authority."), .nonoperative, 307177⟩,
  -- The warden shall be the chief election officer at the polling place.
  ⟨.construction, "The warden", .yes, .no, "be the chief election officer at the polling place", [], (.fact "be the chief election officer at the polling place"), .review, 307178⟩,
  -- The warden shall supervise the other precinct election officers before the polls open, during the election, and during the vote count.
  ⟨.duty, "The warden", .yes, .no, "supervise the other precinct election officers before the polls open, during the election, and during the vote count", [], (.fact "supervise the other precinct election officers before the polls open, during the election, and during the vote count"), .review, 307179⟩,
  -- The warden is responsible for maintaining order and handling violations of election law by election officers or others.
  ⟨.statement, "", .yes, .no, "The warden is responsible for maintaining order and handling violations of election law by election officers or others.", [], (.fact "The warden is responsible for maintaining order and handling violations of election law by election officers or others."), .nonoperative, 307180⟩,
  -- The warden may use police assistance when necessary.
  ⟨.permission, "The warden", (.fact "when necessary"), .no, "use police assistance", [], (.fact "use police assistance"), .draft, 307181⟩,
  -- If the warden leaves, his deputy shall be in charge, but if there is no deputy, he may designate a qualified election officer to be in charge.
  ⟨.duty, "his deputy", (.both (.fact "If the warden leaves") (.fact "if there is no deputy, he may designate a qualified election officer to be in charge")), .no, "be in charge, but", [], (.fact "be in charge, but"), .review, 307182⟩,
  -- (4) Clerk: General Duties. The election clerk shall keep a record of all facts relating to the proceedings of the election required by law to be recorded.
  ⟨.duty, "Clerk: General Duties. The election clerk", .yes, .no, "keep a record of all facts relating to the proceedings of the election required by law to be recorded", [], (.fact "keep a record of all facts relating to the proceedings of the election required by law to be recorded"), .review, 307183⟩,
  -- The clerk shall note any unusual happenings during the conduct of the election.
  ⟨.duty, "The clerk", .yes, .no, "note any unusual happenings during the conduct of the election", [], (.fact "note any unusual happenings during the conduct of the election"), .draft, 307184⟩,
  -- The clerk is responsible for maintaining the Election Record, filling out forms and adding vote totals for each candidate on the total tally sheet.
  ⟨.statement, "", .yes, .no, "The clerk is responsible for maintaining the Election Record, filling out forms and adding vote totals for each candidate on the total tally sheet.", [], (.fact "The clerk is responsible for maintaining the Election Record, filling out forms and adding vote totals for each candidate on the total tally sheet."), .nonoperative, 307185⟩,
  -- The clerk shall read and record the ballot box register before and after the election.
  ⟨.duty, "The clerk", .yes, .no, "read and record the ballot box register before and after the election", [], (.fact "read and record the ballot box register before and after the election"), .review, 307186⟩,
  -- (5) Inspectors: General Duties. Inspectors shall be assigned to duties by the warden.
  ⟨.duty, "Inspectors: General Duties. Inspectors", .yes, .no, "be assigned to duties by the warden", [], (.fact "be assigned to duties by the warden"), .review, 307187⟩,
  -- Two election officers of different political parties shall be assigned to the check-in area at the entrance to the voting area.
  ⟨.duty, "Two election officers of different political parties", .yes, .no, "be assigned to the check-in area at the entrance to the voting area", [], (.fact "be assigned to the check-in area at the entrance to the voting area"), .review, 307188⟩,
  -- Two other election officers of different political parties shall be stationed at the voting area exit.
  ⟨.duty, "Two other election officers of different political parties", .yes, .no, "be stationed at the voting area exit", [], (.fact "be stationed at the voting area exit"), .review, 307189⟩,
  -- Party representation requirements may not apply under 950 CMR 52.01(2).
  ⟨.construction, "Party representation requirements", .yes, .no, "apply under 950 CMR 52.01(2)", [], (.fact "apply under 950 CMR 52.01(2)"), .review, 307190⟩,
  -- (6) Tellers: General Duties. Tellers shall work after the polls close.
  ⟨.duty, "Tellers: General Duties. Tellers", .yes, .no, "work after the polls close", [], (.fact "work after the polls close"), .review, 307191⟩
]
def art17470p1 : Array Rule := #[
  -- They shall be assigned to count votes and shall be instructed in that duty.
  ⟨.duty, "They", .yes, .no, "be assigned to count votes and shall be instructed in that duty", [], (.both (.fact "be assigned to count votes") (.fact "be instructed in that duty")), .review, 307192⟩
]
def art17470 : Article := ⟨17470,"950 CMR 52.01",(art17470p0 ++ art17470p1)⟩

-- 950 CMR 52.02 https://www.mass.gov/regulations/950-CMR-5200-voting-and-counting-procedures-for-paper-ballots
def art17471p0 : Array Rule := #[
  -- (1) Election Officers Report To Polling Place.
  ⟨.statement, "", .yes, .no, "(1) Election Officers Report To Polling Place.", [], (.fact "(1) Election Officers Report To Polling Place."), .nonoperative, 307193⟩,
  -- All election officers must report to work at the polling place at a time to be determined by the city or town clerk, so as to be able to complete all preliminary work and to allow the polls to open on time.
  ⟨.duty, "All election officers", .yes, .no, "report to work at the polling place at a time to be determined by the city or town clerk, so as to be able to complete all preliminary work and to allow the polls to open on time", [], (.fact "report to work at the polling place at a time to be determined by the city or town clerk, so as to be able to complete all preliminary work and to allow the polls to open on time"), .review, 307194⟩,
  -- They must be sworn in before beginning to work.
  ⟨.duty, "They", .yes, .no, "be sworn in before beginning to work", [], (.fact "be sworn in before beginning to work"), .review, 307195⟩,
  -- They shall open the polling place on time.
  ⟨.duty, "They", .yes, .no, "open the polling place on time", [], (.fact "open the polling place on time"), .review, 307196⟩,
  -- (2) Replacement Of Election Officers.
  ⟨.statement, "", .yes, .no, "(2) Replacement Of Election Officers.", [], (.fact "(2) Replacement Of Election Officers."), .nonoperative, 307197⟩,
  -- If an election officer assigned to a polling place fails to appear or leaves, the city or town clerk shall be notified.
  ⟨.duty, "the city or town clerk", (.fact "If an election officer assigned to a polling place fails to appear or leaves"), .no, "be notified", [], (.fact "be notified"), .review, 307198⟩,
  -- Replacements shall be sent, or the corresponding deputy election officer shall be designated as the replacement.
  ⟨.duty, "Replacements", .yes, .no, "be sent, or the corresponding deputy election officer shall be designated as the replacement", [], (.fact "be sent, or the corresponding deputy election officer shall be designated as the replacement"), .review, 307199⟩,
  -- (3) Arrange The Polling Place. The voting booths, ballot boxes and fiberboard boxes with ballots must be in full view at all times.
  ⟨.duty, "Arrange The Polling Place. The voting booths, ballot boxes and fiberboard boxes with ballots", .yes, .no, "be in full view at all times", [], (.fact "be in full view at all times"), .review, 307200⟩,
  -- A guard rail shall be established to prevent unauthorized people from interfering with or observing people who are voting.
  ⟨.duty, "A guard rail", .yes, .no, "be established to prevent unauthorized people from interfering with or observing people who are voting", [], (.fact "be established to prevent unauthorized people from interfering with or observing people who are voting"), .review, 307201⟩,
  -- (4) Signs To Be Posted. The following items shall be posted in a conspicuous place inside the polls but outside the guard rail:
  ⟨.duty, "Signs To Be Posted. The following items", .yes, .no, "be posted in a conspicuous place inside the polls but outside the guard rail", [], (.fact "be posted in a conspicuous place inside the polls but outside the guard rail"), .review, 307202⟩,
  -- (a) Three specimen ballots (for each party in primaries).
  ⟨.statement, "", .yes, .no, "(a) Three specimen ballots (for each party in primaries).", [], (.fact "(a) Three specimen ballots (for each party in primaries)."), .nonoperative, 307203⟩,
  -- (b) Three "Instructions to Voters" cards.
  ⟨.statement, "", .yes, .no, "(b) Three \"Instructions to Voters\" cards.", [], (.fact "(b) Three \"Instructions to Voters\" cards."), .nonoperative, 307204⟩,
  -- (c) Three "Penalties Upon Voter" cards.
  ⟨.statement, "", .yes, .no, "(c) Three \"Penalties Upon Voter\" cards.", [], (.fact "(c) Three \"Penalties Upon Voter\" cards."), .nonoperative, 307205⟩,
  -- (5) Ballots Correct. Election officers shall check the ballots against a specimen ballot to see that the correct ballots have been delivered to the polling place.
  ⟨.duty, "Ballots Correct. Election officers", .yes, .no, "check the ballots against a specimen ballot to see that the correct ballots have been delivered to the polling place", [], (.fact "check the ballots against a specimen ballot to see that the correct ballots have been delivered to the polling place"), .review, 307206⟩,
  -- If the ballots are incorrect, the warden shall call the city or town clerk.
  ⟨.duty, "the warden", (.fact "If the ballots are incorrect"), .no, "call the city or town clerk", [], (.fact "call the city or town clerk"), .review, 307207⟩,
  -- (6) Count And Record The Number Of Ballots.
  ⟨.statement, "", .yes, .no, "(6) Count And Record The Number Of Ballots.", [], (.fact "(6) Count And Record The Number Of Ballots."), .nonoperative, 307208⟩,
  -- Election officers shall count all packages of paper ballots.
  ⟨.duty, "Election officers", .yes, .no, "count all packages of paper ballots", [], (.fact "count all packages of paper ballots"), .draft, 307209⟩,
  -- They shall record the actual number of ballots received in the polling place.
  ⟨.duty, "They", .yes, .no, "record the actual number of ballots received in the polling place", [], (.fact "record the actual number of ballots received in the polling place"), .review, 307210⟩,
  -- (7) Set Up Check-In And Check-Out Tables.
  ⟨.statement, "", .yes, .no, "(7) Set Up Check-In And Check-Out Tables.", [], (.fact "(7) Set Up Check-In And Check-Out Tables."), .nonoperative, 307211⟩,
  -- An election officer shall lay out the voting list and ballots on the check-in table at the entrance.
  ⟨.duty, "An election officer", .yes, .no, "lay out the voting list and ballots on the check-in table at the entrance", [], (.fact "lay out the voting list and ballots on the check-in table at the entrance"), .review, 307212⟩,
  -- At the biennial state election, copies of the official information for voters pamphlet, at least one for every hundred registered voters in the precinct, shall be available to voters at the check-in area.
  ⟨.duty, "At the biennial state election, copies of the official information for voters pamphlet, at least one for every hundred registered voters in the precinct", .yes, .no, "be available to voters at the check-in area", [], (.fact "be available to voters at the check-in area"), .review, 307213⟩,
  -- An election officer shall set up the voting list on the check-out table near the ballot box.
  ⟨.duty, "An election officer", .yes, .no, "set up the voting list on the check-out table near the ballot box", [], (.fact "set up the voting list on the check-out table near the ballot box"), .draft, 307214⟩,
  -- (8) Ballot Box. The ballot box shall be placed away from the door, inside the rail, next to the check-out table so it is available to the voters as they leave the polling place.
  ⟨.duty, "Ballot Box. The ballot box", .yes, .no, "be placed away from the door, inside the rail, next to the check-out table so it is available to the voters as they leave the polling place", [], (.fact "be placed away from the door, inside the rail, next to the check-out table so it is available to the voters as they leave the polling place"), .review, 307215⟩,
  -- (9) Ballot Clerks. The warden shall appoint two election officers of different political parties to be stationed at the entrance to the voting area.
  ⟨.duty, "Ballot Clerks. The warden", .yes, .no, "appoint two election officers of different political parties to be stationed at the entrance to the voting area", [], (.fact "appoint two election officers of different political parties to be stationed at the entrance to the voting area"), .review, 307216⟩
]
def art17471p1 : Array Rule := #[
  -- Two other election officers of different parties shall be stationed at the exit from the voting area.
  ⟨.duty, "Two other election officers of different parties", .yes, .no, "be stationed at the exit from the voting area", [], (.fact "be stationed at the exit from the voting area"), .review, 307217⟩,
  -- (10) Ballot Box Empty. The warden shall publicly open the ballot box and examine it.
  ⟨.duty, "Ballot Box Empty. The warden", .yes, .no, "publicly open the ballot box and examine it", [], (.fact "publicly open the ballot box and examine it"), .review, 307218⟩,
  -- It shall be shown to be empty and the register set at zero to the satisfaction of all election officers and other persons present.
  ⟨.duty, "It", .yes, .no, "be shown to be empty and the register set at zero to the satisfaction of all election officers and other persons present", [], (.fact "be shown to be empty and the register set at zero to the satisfaction of all election officers and other persons present"), .review, 307219⟩,
  -- The warden shall close and lock the ballot box.
  ⟨.duty, "The warden", .yes, .no, "close and lock the ballot box", [], (.fact "close and lock the ballot box"), .review, 307220⟩,
  -- (11) Election Record. The clerk shall record in the election record:
  ⟨.duty, "Election Record. The clerk", .yes, .no, "record in the election record", [], (.fact "record in the election record"), .review, 307221⟩,
  -- (a) the examination and condition of the ballot box,
  ⟨.statement, "", .yes, .no, "(a) the examination and condition of the ballot box,", [], (.fact "(a) the examination and condition of the ballot box,"), .nonoperative, 307222⟩,
  -- (b) the register number on the ballot box before any ballots are cast, and
  ⟨.statement, "", .yes, .no, "(b) the register number on the ballot box before any ballots are cast, and", [], (.fact "(b) the register number on the ballot box before any ballots are cast, and"), .nonoperative, 307223⟩,
  -- (c) the actual count of the ballots received.
  ⟨.statement, "", .yes, .no, "(c) the actual count of the ballots received.", [], (.fact "(c) the actual count of the ballots received."), .nonoperative, 307224⟩,
  -- (12) Ballot Box Key. The warden shall lock the box and give the ballot box key to the police officer.
  ⟨.duty, "Ballot Box Key. The warden", .yes, .no, "lock the box and give the ballot box key to the police officer", [], (.fact "lock the box and give the ballot box key to the police officer"), .review, 307225⟩,
  -- The officer shall keep the key until the polls close.
  ⟨.duty, "The officer", .yes, .no, "keep the key until the polls close", [], (.fact "keep the key until the polls close"), .draft, 307226⟩,
  -- (13) Ballot Box Locked. The ballot box must remain locked or sealed throughout the day, unless the box becomes too full to operate.
  ⟨.duty, "Ballot Box Locked. The ballot box", .yes, (.fact "unless the box becomes too full to operate"), "remain locked or sealed throughout the day", [], (.fact "remain locked or sealed throughout the day"), .review, 307227⟩,
  -- (14) Open on Time. The warden shall open the polls on time if necessary materials are available, even if some things usually done beforehand must be done after the polls open.
  ⟨.duty, "Open on Time. The warden", (.fact "if necessary materials are available, even if some things usually done beforehand must be done after the polls open"), .no, "open the polls on time", [], (.fact "open the polls on time"), .review, 307228⟩
]
def art17471 : Article := ⟨17471,"950 CMR 52.02",(art17471p0 ++ art17471p1)⟩

-- 950 CMR 52.03 https://www.mass.gov/regulations/950-CMR-5200-voting-and-counting-procedures-for-paper-ballots
def art17472p0 : Array Rule := #[
  -- (1) Declare Polls Open. The warden shall declare that the polls are open.
  ⟨.duty, "Declare Polls Open. The warden", .yes, .no, "declare that the polls are open", [], (.fact "declare that the polls are open"), .review, 307229⟩,
  -- (2) Who May Vote. Anyone whose name appears on the voting list shall be eligible to vote.
  ⟨.permission, "Who", .yes, .no, "Vote. Anyone whose name appears on the voting list shall be eligible to vote", [], (.fact "Vote. Anyone whose name appears on the voting list shall be eligible to vote"), .review, 307230⟩,
  -- The election officer shall check the supplementary voting list.
  ⟨.duty, "The election officer", .yes, .no, "check the supplementary voting list", [], (.fact "check the supplementary voting list"), .draft, 307231⟩,
  -- (3) Voter States Name and Address.
  ⟨.statement, "", .yes, .no, "(3) Voter States Name and Address.", [], (.fact "(3) Voter States Name and Address."), .nonoperative, 307232⟩,
  -- The voter must announce his address and name to the election officer in charge of the check-in voting list.
  ⟨.duty, "The voter", .yes, .no, "announce his address and name to the election officer in charge of the check-in voting list", [], (.fact "announce his address and name to the election officer in charge of the check-in voting list"), .review, 307233⟩,
  -- (4) Look for the Name on the Voting List.
  ⟨.statement, "", .yes, .no, "(4) Look for the Name on the Voting List.", [], (.fact "(4) Look for the Name on the Voting List."), .nonoperative, 307234⟩,
  -- The election officer shall find the name on the list and shall repeat it loudly and clearly.
  ⟨.duty, "The election officer", .yes, .no, "find the name on the list and shall repeat it loudly and clearly", [], (.both (.fact "find the name on the list") (.fact "repeat it loudly and clearly")), .review, 307235⟩,
  -- If it is a primary, the election officer shall announce the party as well.
  ⟨.duty, "the election officer", (.fact "If it is a primary"), .no, "announce the party as well", [], (.fact "announce the party as well"), .draft, 307236⟩,
  -- (5) Name Dropped or Listed Incorrectly.
  ⟨.statement, "", .yes, .no, "(5) Name Dropped or Listed Incorrectly.", [], (.fact "(5) Name Dropped or Listed Incorrectly."), .nonoperative, 307237⟩,
  -- (a) Procedure. If the name, address, or party enrollment of a person claiming the right to vote does not appear on the voting list or is listed incorrectly, the presiding officer must communicate with the office of the registrars of voters to ascertain whether the person is entitled to vote.
  ⟨.duty, "Procedure. address, or party enrollment of a person claiming the right to vote does not appear on the voting list or is listed incorrectly, the presiding officer", (.fact "If the name"), .no, "communicate with the office of the registrars of voters to ascertain whether the person is entitled to vote", [], (.fact "communicate with the office of the registrars of voters to ascertain whether the person is entitled to vote"), .review, 307238⟩,
  -- If the presiding officer or the registrars determine that the person is entitled to vote, the presiding officer shall complete the proper certificate, attach it to the voting list, and allow the voter to vote.
  ⟨.right, "", (.fact "If the presiding officer or the registrars determine that the person"), .no, "vote, the presiding officer shall complete the proper certificate, attach it to the voting list, and allow the voter to vote", [], (.fact "vote, the presiding officer shall complete the proper certificate, attach it to the voting list, and allow the voter to vote"), .review, 307239⟩,
  -- If the presiding officer or the registrars are unable to make this determination, the presiding officer shall direct the person to the registrars' office.
  ⟨.duty, "the presiding officer", (.fact "If the presiding officer or the registrars are unable to make this determination"), .no, "direct the person to the registrars' office", [], (.fact "direct the person to the registrars' office"), .review, 307240⟩,
  -- If the registrars then determine that the person is entitled to vote, the person may vote there immediately by absentee ballot, or may return with the certificate to vote at the polling place.
  ⟨.right, "", (.fact "If the registrars then determine that the person"), .no, "vote, the person may vote there immediately by absentee ballot, or may return with the certificate to vote at the polling place", [], (.fact "vote, the person may vote there immediately by absentee ballot, or may return with the certificate to vote at the polling place"), .review, 307241⟩,
  -- The registrars or their agents shall orally inform each such person at their office of the opportunity to vote there.
  ⟨.duty, "The registrars or their agents", .yes, .no, "orally inform each such person at their office of the opportunity to vote there", [], (.fact "orally inform each such person at their office of the opportunity to vote there"), .draft, 307242⟩,
  -- If a voter at a primary proves under 950 CMR 52.03 that his or her party enrollment is listed incorrectly, the voter shall be allowed to vote in the correct party's primary.
  ⟨.duty, "the voter", (.fact "If a voter at a primary proves under 950 CMR 52.03 that his or her party enrollment is listed incorrectly"), .no, "be allowed to vote in the correct party's primary", [], (.fact "be allowed to vote in the correct party's primary"), .review, 307243⟩,
  -- Whenever a person is allowed to vote under 950 CMR 52.03(5) and M.G.L. c. 51, § 59, the registrars shall add the current name, address and previously established party enrollment of that person to the register of voters, without requiring further action by the person.
  ⟨.duty, "§ 59, the registrars", (.fact "Whenever a person is allowed to vote under 950 CMR 52.03(5) and M.G.L. c. 51"), .no, "add the current name, address and previously established party enrollment of that person to the register of voters, without requiring further action by the person", [], (.fact "add the current name, address and previously established party enrollment of that person to the register of voters, without requiring further action by the person"), .review, 307244⟩,
  -- If the name, address, or party enrollment of a person claiming the right to vote appears on the voting list as an inactive voter, the presiding officer shall allow such inactive voter to vote upon written affirmation by the inactive voter of his current and continuous residence in the municipality, (or, at a state primary or state election, residence in the municipality within the previous six months,) signed under the penalties of perjury.
  ⟨.duty, "address, or party enrollment of a person claiming the right to vote appears on the voting list as an inactive voter, the presiding officer", (.both (.fact "If the name") (.fact "upon written affirmation by the inactive voter of his current and continuous residence in the municipality, (or, at a state primary or state election, residence in the municipality within the previous six months,) signed under the penalties of perjury")), .no, "allow such inactive voter to vote", [], (.fact "allow such inactive voter to vote"), .review, 307245⟩,
  -- Such written affirmation shall be attached to and be considered part of the voting list, returned and preserved therewith, and such inactive voter shall be restored to the active voting list at his current residence, without requiring further action by the person.
  ⟨.duty, "Such written affirmation", .yes, .no, "be attached to and be considered part of the voting list, returned and preserved therewith, and such inactive voter shall be restored to the active voting list at his current residence, without requiring further action by the person", [], (.fact "be attached to and be considered part of the voting list, returned and preserved therewith, and such inactive voter shall be restored to the active voting list at his current residence, without requiring further action by the person"), .review, 307246⟩,
  -- (b) Standard. The registrars must determine persons to be entitled to vote under 950 CMR 52.03 and M.G.L. c. 51, § 59 whenever such persons have registered to vote in that city or town in the past and affirm in writing, signed under the penalties of perjury, that they have continuously resided in the city or town (or, at a state primary or election, resided in the community within the past six months), unless the registrars affirmatively establish, by evidence other than failure to respond to the street listing under M.G.L. c. 51, § 4, or failure to respond to a notice under M.G.L. c. 51, § 37, that the person has not in fact continuously resided in that city or town, (or, at a state primary or election, resided in the city or town within the past six months).
  ⟨.duty, "Standard. The registrars", (.fact "whenever such persons have registered to vote in that city or town in the past and affirm in writing, signed under the penalties of perjury, that they have continuously resided in the city or town (or, at a state primary or election, resided in the community within the past six months), unless the registrars affirmatively establish, by evidence other than failure to respond to the street listing under M.G.L. c. 51, § 4, or failure to respond to a notice under M.G.L. c. 51, § 37, that the person has not in fact continuously resided in that city or town, (or, at a state primary or election, resided in the city or town within the past six months)"), .no, "determine persons to be entitled to vote under 950 CMR 52.03 and M.G.L. c. 51, § 59", [], (.fact "determine persons to be entitled to vote under 950 CMR 52.03 and M.G.L. c. 51, § 59"), .review, 307247⟩,
  -- The written affirmation shall be on a form which must be available at the polling place stating: "I am currently a legal resident of (city or town), and have continuously been a legal resident here since (last date of ascertained registration).
  ⟨.duty, "The written affirmation", .yes, .no, "be on a form which must be available at the polling place stating: \"I am currently a legal resident of (city or town), and have continuously been a legal resident here since (last date of ascertained registration)", [], (.fact "be on a form which must be available at the polling place stating: \"I am currently a legal resident of (city or town), and have continuously been a legal resident here since (last date of ascertained registration)"), .review, 307248⟩,
  -- Signed under the penalties of perjury." For the purpose of ascertaining past registration, the registrars must check all available records for at least the previous three years.
  ⟨.duty, "Signed under the penalties of perjury.\" For the purpose of ascertaining past registration, the registrars", .yes, .no, "check all available records for at least the previous three years", [], (.fact "check all available records for at least the previous three years"), .draft, 307249⟩,
  -- If the inactive voter has moved within the city or town, the voter will write the address at which he or she last registered to vote, as well as his or her current address.
  ⟨.procedure, "the voter", (.fact "If the inactive voter has moved within the city or town"), .no, "write the address at which he or she last registered to vote, as well as his or her current address", [], (.fact "write the address at which he or she last registered to vote, as well as his or her current address"), .review, 307250⟩,
  -- The inactive voter will vote at the polling place which corresponds to his or her address as it appears on the inactive voting list.
  ⟨.procedure, "The inactive voter", .yes, .no, "vote at the polling place which corresponds to his or her address as it appears on the inactive voting list", [], (.fact "vote at the polling place which corresponds to his or her address as it appears on the inactive voting list"), .review, 307251⟩,
  -- After the election, if the voter has moved within the city or town, the voter shall be restored to the active voting list at his or her current address, without requiring further action by the person.
  ⟨.duty, "the voter", (.both (.fact "After the election") (.fact "if the voter has moved within the city or town")), .no, "be restored to the active voting list at his or her current address, without requiring further action by the person", [], (.fact "be restored to the active voting list at his or her current address, without requiring further action by the person"), .review, 307252⟩
]
def art17472p1 : Array Rule := #[
  -- All inactive voters shall be asked to show suitable identification showing their name and current address.
  ⟨.duty, "All inactive voters", .yes, .no, "be asked to show suitable identification showing their name and current address", [], (.fact "be asked to show suitable identification showing their name and current address"), .review, 307253⟩,
  -- Inactive voters who fail to show suitable identification must be allowed to vote.
  ⟨.duty, "Inactive voters", (.fact "who fail to show suitable identification"), .no, "be allowed to vote", [], (.fact "be allowed to vote"), .review, 307254⟩,
  -- However, an election officer shall, and any other person may, challenge their right to vote under M.G.L. c. 54, § 85 and 950 CMR 52.03(23).
  ⟨.duty, "However, an election officer", .yes, .no, "and any other person may, challenge their right to vote under M.G.L. c. 54, § 85 and 950 CMR 52.03(23)", [], (.fact "and any other person may, challenge their right to vote under M.G.L. c. 54, § 85 and 950 CMR 52.03(23)"), .review, 307255⟩,
  -- For the purpose of 950 CMR 52.03(5)(b) suitable identification shall be defined in 950 CMR 52.03(5B).
  ⟨.duty, "For the purpose of 950 CMR 52.03(5)(b) suitable identification", .yes, .no, "be defined in 950 CMR 52.03(5B)", [], (.fact "be defined in 950 CMR 52.03(5B)"), .review, 307256⟩,
  -- (c) Communications. To carry out the communications required by 950 CMR 52.03 and M.G.L. c. 51, § 59, a properly functioning telephone or other equivalent communications, and a sufficient supply of blank certificate forms, must be immediately available to the presiding officer at every polling place.
  ⟨.duty, "Communications. To carry out the communications required by 950 CMR 52.03 and M.G.L. c. 51, § 59, a properly functioning telephone or other equivalent communications, and a sufficient supply of blank certificate forms", .yes, .no, "be immediately available to the presiding officer at every polling place", [], (.fact "be immediately available to the presiding officer at every polling place"), .review, 307257⟩,
  -- At the registrars' office, at least one properly functioning telephone line for every 10,000 registered voters or fraction thereof in the city or town (including lines entering a main city or town switchboard and connecting to the required number of lines in the registrars' office),or other equivalent communications, and sufficient personnel available to staff them continuously, must be available for incoming calls throughout the time when polls are open.
  ⟨.duty, "At the registrars' office, at least one properly functioning telephone line for every 10,000 registered voters or fraction thereof in the city or town (including lines entering a main city or town switchboard and connecting to the required number of lines in the registrars' office),or other equivalent communications, and sufficient personnel available to staff them continuously", (.fact "when polls are open"), .no, "be available for incoming calls throughout the time", [], (.fact "be available for incoming calls throughout the time"), .review, 307258⟩,
  -- (5A) Escrow ballots. A person claiming the right to vote in a precinct, but who is not allowed to vote for any reason, must be allowed to mark an escrow ballot.
  ⟨.duty, "Escrow ballots. A person claiming the right to vote in a precinct, but", (.fact "who is not allowed to vote for any reason"), .no, "be allowed to mark an escrow ballot", [], (.fact "be allowed to mark an escrow ballot"), .review, 307259⟩,
  -- Such persons include, but are not limited to, persons who are determined not to be entitled to vote under the certificate procedure of M.G.L. c. 51, § 59 and 950 CMR 52.03(5), voters whose names are already checked on the voting list as having voted, and voters who claim their recorded party enrollment is incorrect, thereby preventing their voting in a party primary.
  ⟨.inclusion, "Such persons", .yes, .no, "but are not limited to, persons who are determined not to be entitled to vote under the certificate procedure of M.G.L. c. 51, § 59 and 950 CMR 52.03(5), voters whose names are already checked on the voting list as having voted, and voters who claim their recorded party enrollment is incorrect, thereby preventing their voting in a party primary", [], (.fact "but are not limited to, persons who are determined not to be entitled to vote under the certificate procedure of M.G.L. c. 51, § 59 and 950 CMR 52.03(5), voters whose names are already checked on the voting list as having voted, and voters who claim their recorded party enrollment is incorrect, thereby preventing their voting in a party primary"), .review, 307260⟩,
  -- An election officer shall orally inform every such person of his right to mark an escrow ballot, of the procedure for doing so, and of the fact that the escrow ballot will not be counted unless the outcome is sufficiently close and the person is later determined to be entitled to vote;
  ⟨.duty, "An election officer", .yes, (.fact "unless the outcome is sufficiently close and the person is later determined to be entitled to vote"), "orally inform every such person of his right to mark an escrow ballot, of the procedure for doing so, and of the fact that the escrow ballot will not be counted", [], (.fact "orally inform every such person of his right to mark an escrow ballot, of the procedure for doing so, and of the fact that the escrow ballot will not be counted"), .review, 307261⟩,
  -- in the case of such persons determined at the polling place not to be entitled to vote under the certificate procedure, the election officer shall also inform such persons of their option to go to the registrars' office and to vote there under the certificate procedure if determined to be entitled to vote, otherwise to mark an escrow ballot there.
  ⟨.duty, "the election officer", (.both (.fact "in the case of such persons determined at the polling place not to be entitled to vote under the certificate procedure") (.fact "if determined to be entitled to vote, otherwise to mark an escrow ballot there")), .no, "also inform such persons of their option to go to the registrars' office and to vote there under the certificate procedure", [], (.fact "also inform such persons of their option to go to the registrars' office and to vote there under the certificate procedure"), .review, 307262⟩,
  -- In all cases, escrow ballots shall be marked according to the following procedure.
  ⟨.duty, "In all cases, escrow ballots", .yes, .no, "be marked according to the following procedure", [], (.fact "be marked according to the following procedure"), .review, 307263⟩,
  -- An election officer shall write the word "escrow" on the back of a ballot, and the person shall add his or her name and address.
  ⟨.duty, "An election officer", .yes, .no, "write the word \"escrow\" on the back of a ballot, and the person shall add his or her name and address", [], (.fact "write the word \"escrow\" on the back of a ballot, and the person shall add his or her name and address"), .review, 307264⟩,
  -- The election officer shall administer to the person the challenged voter's oath in 950 CMR 52.03(23)(c).
  ⟨.duty, "The election officer", .yes, .no, "administer to the person the challenged voter's oath in 950 CMR 52.03(23)(c)", [], (.fact "administer to the person the challenged voter's oath in 950 CMR 52.03(23)(c)"), .review, 307265⟩,
  -- The person shall mark the ballot as usual, but it shall not be cast in the ballot box.
  ⟨.duty, "The person", .yes, .no, "mark the ballot as usual, but it shall not be cast in the ballot box", [], (.fact "mark the ballot as usual, but it shall not be cast in the ballot box"), .review, 307266⟩,
  -- An election officer shall instead place it in an envelope marked "escrow ballots," and shall note the event in the clerk's election record.
  ⟨.duty, "An election officer", .yes, .no, "instead place it in an envelope marked \"escrow ballots,\" and shall note the event in the clerk's election record", [], (.both (.fact "instead place it in an envelope marked \"escrow ballots,\"") (.fact "note the event in the clerk's election record")), .review, 307267⟩,
  -- (5B) Identification. If so authorized by the city or town clerk or registrars of voters, an election officer may request any voter to present written identification.
  ⟨.permission, "Identification. an election officer", (.fact "If so authorized by the city or town clerk or registrars of voters"), .no, "request any voter to present written identification", [], (.fact "request any voter to present written identification"), .review, 307268⟩,
  -- Such requests shall not discriminate in any way, but shall be entirely random, consistent, or based on reasonable suspicion.
  ⟨.ban, "Such requests", .yes, .no, "discriminate in any way, but shall be entirely random, consistent, or based on reasonable suspicion", [], (.fact "discriminate in any way, but shall be entirely random, consistent, or based on reasonable suspicion"), .review, 307269⟩,
  -- For the purpose of 950 CMR 52.03(5B), of M.G.L. c. 54, § 76B, and of 950 CMR 52.03(5)(b), suitable written identification includes a driver's license, recent utility bill, rent receipt on a landlord's printed letterhead, lease, duplicate copy of a voter registration affidavit, or any other printed identification which contains the voter's name and address.
  ⟨.purpose, "For the", .yes, .no, "950 CMR 52.03(5B), of M.G.L. c. 54, § 76B, and of 950 CMR 52.03(5)(b), suitable written identification includes a driver's license, recent utility bill, rent receipt on a landlord's printed letterhead, lease, duplicate copy of a voter registration affidavit, or any other printed identification which contains the voter's name and address", [], (.fact "950 CMR 52.03(5B), of M.G.L. c. 54, § 76B, and of 950 CMR 52.03(5)(b), suitable written identification includes a driver's license, recent utility bill, rent receipt on a landlord's printed letterhead, lease, duplicate copy of a voter registration affidavit, or any other printed identification which contains the voter's name and address"), .review, 307270⟩,
  -- If voters fail to present suitable written identification when so requested, they must still be allowed to vote, but an election officer or any other person may challenge their right to vote under M.G.L. c. 54, § 85 and 950 CMR 52.03(23).
  ⟨.duty, "they", (.fact "If voters fail to present suitable written identification when so requested"), .no, "still be allowed to vote, but an election officer or any other person may challenge their right to vote under M.G.L. c. 54, § 85 and 950 CMR 52.03(23)", [], (.fact "still be allowed to vote, but an election officer or any other person may challenge their right to vote under M.G.L. c. 54, § 85 and 950 CMR 52.03(23)"), .review, 307271⟩,
  -- (6) Mark the Voting List. The election officer shall check the voter's name by marking it on the voting list.
  ⟨.duty, "Mark the Voting List. The election officer", .yes, .no, "check the voter's name by marking it on the voting list", [], (.fact "check the voter's name by marking it on the voting list"), .review, 307272⟩,
  -- In a primary, the voter shall vote the ballot of the party in which he is enrolled.
  ⟨.duty, "In a primary, the voter", .yes, .no, "vote the ballot of the party in which he is enrolled", [], (.fact "vote the ballot of the party in which he is enrolled"), .draft, 307273⟩,
  -- The officer shall ask unenrolled voters which party's ballot they choose.
  ⟨.duty, "The officer", .yes, .no, "ask unenrolled voters which party's ballot they choose", [], (.fact "ask unenrolled voters which party's ballot they choose"), .draft, 307274⟩,
  -- The officer shall mark a D (Democratic) or an R (Republican) next to the names of unenrolled voters when they choose a party ballot.
  ⟨.duty, "The officer", (.fact "when they choose a party ballot"), .no, "mark a D (Democratic) or an R (Republican) next to the names of unenrolled voters", [], (.fact "mark a D (Democratic) or an R (Republican) next to the names of unenrolled voters"), .review, 307275⟩,
  -- At a presidential primary, election officers shall explain to voters who inquire that they may change their enrollment after voting by filling out a card available at the polls, which must be transmitted to the city or town clerk.
  ⟨.duty, "At a presidential primary, election officers", .yes, .no, "explain to voters who inquire that they may change their enrollment after voting by filling out a card available at the polls, which must be transmitted to the city or town clerk", [], (.fact "explain to voters who inquire that they may change their enrollment after voting by filling out a card available at the polls, which must be transmitted to the city or town clerk"), .review, 307276⟩
]
def art17472p2 : Array Rule := #[
  -- (7) An Election Officer Shall Hand the Voter a Ballot.
  ⟨.duty, "An Election Officer", .yes, .no, "Hand the Voter a Ballot", [], (.fact "Hand the Voter a Ballot"), .draft, 307277⟩,
  -- (8) Instruction and Assistance to Voters.
  ⟨.statement, "", .yes, .no, "(8) Instruction and Assistance to Voters.", [], (.fact "(8) Instruction and Assistance to Voters."), .nonoperative, 307278⟩,
  -- (a) Instruct Voters. An election official may answer questions and instruct the voter on the proper method of marking and folding the ballot outside the voting booth using specimen ballots.
  ⟨.permission, "Instruct Voters. An election official", .yes, .no, "answer questions and instruct the voter on the proper method of marking and folding the ballot outside the voting booth using specimen ballots", [], (.fact "answer questions and instruct the voter on the proper method of marking and folding the ballot outside the voting booth using specimen ballots"), .review, 307279⟩,
  -- (b) Instruction is Different from Assistance.
  ⟨.statement, "", .yes, .no, "(b) Instruction is Different from Assistance.", [], (.fact "(b) Instruction is Different from Assistance."), .nonoperative, 307280⟩,
  -- Instruction shall consist of informing the voter of the proper methods of marking a ballot;
  ⟨.construction, "Instruction", .yes, .no, "consist of informing the voter of the proper methods of marking a ballot", [], (.fact "consist of informing the voter of the proper methods of marking a ballot"), .review, 307281⟩,
  -- assistance shall consist of actually voting for the voter.
  ⟨.construction, "assistance", .yes, .no, "consist of actually voting for the voter", [], (.fact "consist of actually voting for the voter"), .review, 307282⟩,
  -- Except as the law permits, a voter must mark his or her ballot in secret.
  ⟨.duty, "a voter", .yes, (.fact "Except as the law permits"), "mark his or her ballot in secret", [], (.fact "mark his or her ballot in secret"), .review, 307283⟩,
  -- (c) Assistance to Voter. If a voter asks for assistance in casting his ballot due to blindness, physical disability or inability to read or to read English, he may be assisted by a person of his own choice or if he desires instead by two election officers of different parties.
  ⟨.permission, "Assistance to Voter. physical disability or inability to read or to read English, he", (.both (.fact "If a voter asks for assistance in casting his ballot due to blindness") (.fact "if he desires instead by two election officers of different parties")), .no, "be assisted by a person of his own choice or", [], (.fact "be assisted by a person of his own choice or"), .review, 307284⟩,
  -- (d) Do Not Influence Voter. Election officers shall not in any manner request or seek to persuade or influence any voter to vote for or against any person or political party or ballot question.
  ⟨.ban, "Do Not Influence Voter. Election officers", .yes, .no, "in any manner request or seek to persuade or influence any voter to vote for or against any person or political party or ballot question", [], (.fact "in any manner request or seek to persuade or influence any voter to vote for or against any person or political party or ballot question"), .review, 307285⟩,
  -- (9) Vote Designated by Cross. A vote should be designated by a cross ("X") in the appropriate space or circle, although any other mark evidencing the voter's intention is permissible.
  ⟨.procedure, "Vote Designated by Cross. A vote", .yes, .no, "be designated by a cross (\"X\") in the appropriate space or circle, although any other mark evidencing the voter's intention is permissible", [], (.fact "be designated by a cross (\"X\") in the appropriate space or circle, although any other mark evidencing the voter's intention is permissible"), .review, 307286⟩,
  -- (10) Write-Ins. A voter may cast a write-in or sticker vote for a candidate whose name does not appear on the ballot for that office.
  ⟨.permission, "Write-Ins. A voter", .yes, .no, "cast a write-in or sticker vote for a candidate whose name does not appear on the ballot for that office", [], (.fact "cast a write-in or sticker vote for a candidate whose name does not appear on the ballot for that office"), .review, 307287⟩,
  -- The voter is not required to mark an "X" beside the name.
  ⟨.statement, "", .yes, .no, "The voter is not required to mark an \"X\" beside the name.", [], (.fact "The voter is not required to mark an \"X\" beside the name."), .nonoperative, 307288⟩,
  -- (11) Spoiled Ballots. If the voter spoils a ballot, the voter may return it and ask for another ballot.
  ⟨.permission, "Spoiled Ballots. the voter", (.fact "If the voter spoils a ballot"), .no, "return it and ask for another ballot", [], (.fact "return it and ask for another ballot"), .review, 307289⟩,
  -- Voters shall be allowed up to a total of three ballots.
  ⟨.duty, "Voters", .yes, .no, "be allowed up to a total of three ballots", [], (.fact "be allowed up to a total of three ballots"), .review, 307290⟩,
  -- (12) Spoiled Ballot Envelope. The voter shall return each spoiled ballot to the ballot officer who shall mark it "spoiled" and place it in the spoiled ballot envelope.
  ⟨.duty, "Spoiled Ballot Envelope. The voter", .yes, .no, "return each spoiled ballot to the ballot officer who shall mark it \"spoiled\" and place it in the spoiled ballot envelope", [], (.fact "return each spoiled ballot to the ballot officer who shall mark it \"spoiled\" and place it in the spoiled ballot envelope"), .review, 307291⟩,
  -- A spoiled ballot shall not be placed in the ballot box.
  ⟨.ban, "A spoiled ballot", .yes, .no, "be placed in the ballot box", [], (.fact "be placed in the ballot box"), .review, 307292⟩,
  -- (13) Voter Folds Ballot. The voter shall fold the ballot so that only the face of the ballot bearing the official endorsement signature can be seen.
  ⟨.duty, "Voter Folds Ballot. The voter", .yes, .no, "fold the ballot so that only the face of the ballot bearing the official endorsement signature can be seen", [], (.fact "fold the ballot so that only the face of the ballot bearing the official endorsement signature can be seen"), .review, 307293⟩,
  -- (14) Voter Goes to Check-Out Table.
  ⟨.statement, "", .yes, .no, "(14) Voter Goes to Check-Out Table.", [], (.fact "(14) Voter Goes to Check-Out Table."), .nonoperative, 307294⟩,
  -- Election officers in charge of maintaining the check-out voting list shall ask for the voter's name and address.
  ⟨.duty, "Election officers in charge of maintaining the check-out voting list", .yes, .no, "ask for the voter's name and address", [], (.fact "ask for the voter's name and address"), .review, 307295⟩,
  -- (15) Look for Name on List. The election officer shall find the name on the list and shall repeat it loudly and clearly.
  ⟨.duty, "Look for Name on List. The election officer", .yes, .no, "find the name on the list and shall repeat it loudly and clearly", [], (.both (.fact "find the name on the list") (.fact "repeat it loudly and clearly")), .review, 307296⟩,
  -- If it is a primary, the election officer shall announce the party as well.
  ⟨.duty, "the election officer", (.fact "If it is a primary"), .no, "announce the party as well", [], (.fact "announce the party as well"), .draft, 307297⟩,
  -- (16) Mark Name on Voting List. The election officer shall check the voter's name by marking it on the voting list.
  ⟨.duty, "Mark Name on Voting List. The election officer", .yes, .no, "check the voter's name by marking it on the voting list", [], (.fact "check the voter's name by marking it on the voting list"), .review, 307298⟩,
  -- In a primary, the officer shall mark a D or an R next to the name of unenrolled voters, corresponding to the party ballot chosen by the voter.
  ⟨.duty, "In a primary, the officer", .yes, .no, "mark a D or an R next to the name of unenrolled voters, corresponding to the party ballot chosen by the voter", [], (.fact "mark a D or an R next to the name of unenrolled voters, corresponding to the party ballot chosen by the voter"), .review, 307299⟩,
  -- (17) Placing Ballots in Ballot Box.
  ⟨.statement, "", .yes, .no, "(17) Placing Ballots in Ballot Box.", [], (.fact "(17) Placing Ballots in Ballot Box."), .nonoperative, 307300⟩
]
def art17472p3 : Array Rule := #[
  -- The election officers shall ensure that the voter places the ballot face up into the opening of the ballot box.
  ⟨.duty, "The election officers", .yes, .no, "ensure that the voter places the ballot face up into the opening of the ballot box", [], (.fact "ensure that the voter places the ballot face up into the opening of the ballot box"), .draft, 307301⟩,
  -- The ballot box clerk shall wind the ballot into the ballot box.
  ⟨.duty, "The ballot box clerk", .yes, .no, "wind the ballot into the ballot box", [], (.fact "wind the ballot into the ballot box"), .draft, 307302⟩,
  -- (18) No One May Take a Ballot from the Voting Place.
  ⟨.ban, "One", .yes, .no, "Take a Ballot from the Voting Place", [], (.fact "Take a Ballot from the Voting Place"), .draft, 307303⟩,
  -- (19) One Person per Voting Booth. Only one person shall be allowed in a voting booth except in cases of assistance provided to a physically disabled or blind person or a person who cannot read or who cannot read English.
  ⟨.duty, "One Person per Voting Booth. Only one person", .yes, (.fact "except in cases of assistance provided to a physically disabled or blind person or a person who cannot read or who cannot read English"), "be allowed in a voting booth", [], (.fact "be allowed in a voting booth"), .review, 307304⟩,
  -- (20) Time Allowed. Voters shall be allowed five minutes to vote if others are in line and ten minutes if there are no voters waiting.
  ⟨.duty, "Time Allowed. Voters", (.fact "if others are in line and ten minutes if there are no voters waiting"), .no, "be allowed five minutes to vote", [], (.fact "be allowed five minutes to vote"), .review, 307305⟩,
  -- If a line of voters forms, this rule should be enforced equally.
  ⟨.procedure, "this rule", (.fact "If a line of voters forms"), .no, "be enforced equally", [], (.fact "be enforced equally"), .review, 307306⟩,
  -- If there is no line, election officers may be more lenient.
  ⟨.permission, "election officers", (.fact "If there is no line"), .no, "be more lenient", [], (.fact "be more lenient"), .review, 307307⟩,
  -- (21) Number of Voters Allowed. If all the voting booths are filled, no more than four waiting voters shall be permitted inside the guard rail.
  ⟨.duty, "Number of Voters Allowed. no more than four waiting voters", (.fact "If all the voting booths are filled"), .no, "be permitted inside the guard rail", [], (.fact "be permitted inside the guard rail"), .review, 307308⟩,
  -- (22) Candidates' and their Workers' Rights and Restrictions.
  ⟨.statement, "", .yes, .no, "(22) Candidates' and their Workers' Rights and Restrictions.", [], (.fact "(22) Candidates' and their Workers' Rights and Restrictions."), .nonoperative, 307309⟩,
  -- (a) Observers. To achieve the legal requirement that the election be held in public view, observers shall be allowed inside the polling place, outside the guard rail, unless they are disorderly or obstruct the access of voters.
  ⟨.duty, "Observers. To achieve the legal requirement", (.fact "that the election be held in public view, observers"), (.fact "unless they are disorderly or obstruct the access of voters"), "be allowed inside the polling place, outside the guard rail", [], (.fact "be allowed inside the polling place, outside the guard rail"), .review, 307310⟩,
  -- They may keep notes including marked voting lists.
  ⟨.permission, "They", .yes, .no, "keep notes including marked voting lists", [], (.fact "keep notes including marked voting lists"), .review, 307311⟩,
  -- If there are so many observers in the polling place that they obstruct voters, they may be asked to cooperate in collecting information.
  ⟨.permission, "they", (.fact "If there are so many observers in the polling place that they obstruct voters"), .no, "be asked to cooperate in collecting information", [], (.fact "be asked to cooperate in collecting information"), .review, 307312⟩,
  -- The warden may exclude from the polling place any person who is disorderly or who obstructs the access of voters.
  ⟨.permission, "The warden", .yes, .no, "exclude from the polling place any person who is disorderly or who obstructs the access of voters", [], (.fact "exclude from the polling place any person who is disorderly or who obstructs the access of voters"), .review, 307313⟩,
  -- (b) Voting booths clear of campaign literature.
  ⟨.statement, "", .yes, .no, "(b) Voting booths clear of campaign literature.", [], (.fact "(b) Voting booths clear of campaign literature."), .nonoperative, 307314⟩,
  -- Election officers shall check the voting booths regularly to see that no one has left any literature.
  ⟨.duty, "Election officers", .yes, .no, "check the voting booths regularly to see that no one has left any literature", [], (.fact "check the voting booths regularly to see that no one has left any literature"), .draft, 307315⟩,
  -- The polling place must be kept clear of any campaign material.
  ⟨.duty, "The polling place", .yes, .no, "be kept clear of any campaign material", [], (.fact "be kept clear of any campaign material"), .review, 307316⟩,
  -- (c) Campaign material. No campaign material intended to influence the vote of a voter in the ongoing election, including campaign literature, buttons, signs, and ballot stickers, may be posted, exhibited, circulated, or distributed in the polling place, in the building where it is located, on the building walls, on the premise where the building stands, or within 150 feet of an entrance door to a building.
  ⟨.permission, "Campaign material. No campaign material intended to influence the vote of a voter in the ongoing election, including campaign literature, buttons, signs, and ballot stickers", (.fact "where it is located, on the building walls, on the premise where the building stands, or within 150 feet of an entrance door to a building"), .no, "be posted, exhibited, circulated, or distributed in the polling place, in the building", [], (.fact "be posted, exhibited, circulated, or distributed in the polling place, in the building"), .review, 307317⟩,
  -- As used in 950 CMR 52.03(22)(c) and M.G.L. c. 54, § 65, the "premises" where or on which the building stands means only the grounds in the immediate vicinity of the building, and does not include the entirety of a large parcel of real property.
  ⟨.definition, "As used in 950 CMR 52.03(22)(c) and M.G.L. c. 54, § 65, the \"premises\"", (.fact "where or on which the building stands"), .no, "only the grounds in the immediate vicinity of the building, and does not include the entirety of a large parcel of real property", [], (.fact "only the grounds in the immediate vicinity of the building, and does not include the entirety of a large parcel of real property"), .review, 307318⟩,
  -- No person shall collect or solicit signatures on nomination papers or petitions of any kind within 150 feet of an entrance door to the building.
  ⟨.ban, "person", .yes, .no, "collect or solicit signatures on nomination papers or petitions of any kind within 150 feet of an entrance door to the building", [], (.fact "collect or solicit signatures on nomination papers or petitions of any kind within 150 feet of an entrance door to the building"), .review, 307319⟩,
  -- The police officer shall enforce this rule as directed by the warden.
  ⟨.duty, "The police officer", .yes, .no, "enforce this rule as directed by the warden", [], (.fact "enforce this rule as directed by the warden"), .draft, 307320⟩,
  -- Access to the polling place must be open and unobstructed and the voters may not be hindered.
  ⟨.duty, "Access to the polling place", .yes, .no, "be open and unobstructed and the voters may not be hindered", [], (.fact "be open and unobstructed and the voters may not be hindered"), .review, 307321⟩,
  -- (d) Activities at Polling Place. Within 150 feet of a polling place as defined in 950 CMR 52.03(22)(c), no person shall solicit votes for or against, or otherwise promote or oppose, any person or political party or position on a ballot question, to be voted on at the current election.
  ⟨.duty, "Activities at Polling Place. Within 150 feet of a polling place as defined in 950 CMR 52.03(22)(c), no person", .yes, .no, "solicit votes for or against, or otherwise promote or oppose, any person or political party or position on a ballot question, to be voted on at the current election", [], (.fact "solicit votes for or against, or otherwise promote or oppose, any person or political party or position on a ballot question, to be voted on at the current election"), .review, 307322⟩,
  -- (23) Challenges. (a) Challenges of the Right to Vote.
  ⟨.statement, "", .yes, .no, "(23) Challenges. (a) Challenges of the Right to Vote.", [], (.fact "(23) Challenges. (a) Challenges of the Right to Vote."), .nonoperative, 307323⟩,
  -- Any election officer or other person may challenge a person's right to vote for any legal cause.
  ⟨.permission, "Any election officer or other person", .yes, .no, "challenge a person's right to vote for any legal cause", [], (.fact "challenge a person's right to vote for any legal cause"), .draft, 307324⟩
]
def art17472p4 : Array Rule := #[
  -- The challenger may challenge an absentee ballot as well for reasons allowed by law.
  ⟨.permission, "The challenger", .yes, .no, "challenge an absentee ballot as well for reasons allowed by law", [], (.fact "challenge an absentee ballot as well for reasons allowed by law"), .draft, 307325⟩,
  -- The challenger must state, based upon information particular to that voter, the reason for challenging the right of a person to vote, for example: this person is not old enough to vote;
  ⟨.duty, "The challenger", (.fact "upon information particular to that voter, the reason for challenging the right of a person to vote, for example: this person is not old enough to vote"), .no, "state, based", [], (.fact "state, based"), .review, 307326⟩,
  -- this person is not a citizen; this person should have been removed from the voting list;
  ⟨.procedure, "this person is not a citizen; this person", .yes, .no, "have been removed from the voting list", [], (.fact "have been removed from the voting list"), .review, 307327⟩,
  -- this person has already voted; this person is not the person he claims to be.
  ⟨.statement, "", .yes, .no, "this person has already voted; this person is not the person he claims to be.", [], (.fact "this person has already voted; this person is not the person he claims to be."), .nonoperative, 307328⟩,
  -- When asked by an election officer, the challenger shall be required to briefly set forth factual information specific and personal to the challenged voter as to the reasons that voter is not qualified to vote in the election at that precinct.
  ⟨.duty, "the challenger", (.fact "When asked by an election officer"), .no, "be required to briefly set forth factual information specific and personal to the challenged voter as to the reasons that voter is not qualified to vote in the election at that precinct", [], (.fact "be required to briefly set forth factual information specific and personal to the challenged voter as to the reasons that voter is not qualified to vote in the election at that precinct"), .review, 307329⟩,
  -- If the election officer determines that the challenger has not provided sufficient factual information specific and personal to that voter demonstrating that the voter is not qualified to vote at that precinct, then the election officer shall reject the challenge on the grounds that the challenge was not based upon a legal cause.
  ⟨.duty, "then the election officer", (.both (.fact "If the election officer determines that the challenger has not provided sufficient factual information specific and personal to that voter demonstrating that the voter is not qualified to vote at that precinct") (.fact "upon a legal cause")), .no, "reject the challenge on the grounds that the challenge was not based", [], (.fact "reject the challenge on the grounds that the challenge was not based"), .review, 307330⟩,
  -- (b) Observers Who May Act as Challengers.
  ⟨.permission, "Observers", (.fact "Who"), .no, "Act as Challengers", [], (.fact "Act as Challengers"), .review, 307331⟩,
  -- An observer-challenger shall remain at a fixed location in the polling place designated by the election officer near enough to the check-in table but behind the guard rail so as to hear and see a voter checking in to cast a ballot.
  ⟨.duty, "An observer-challenger", .yes, .no, "remain at a fixed location in the polling place designated by the election officer near enough to the check-in table but behind the guard rail so as to hear and see a voter checking in to cast a ballot", [], (.fact "remain at a fixed location in the polling place designated by the election officer near enough to the check-in table but behind the guard rail so as to hear and see a voter checking in to cast a ballot"), .review, 307332⟩,
  -- If the polling place is not large enough to accommodate all observer-challengers, to the extent possible, priority shall be given to individuals representing candidates and questions appearing on that election’s ballot and to those who provided written notice to the local election official prior to the election.
  ⟨.duty, "to the extent possible, priority", (.fact "If the polling place is not large enough to accommodate all observer-challengers"), .no, "be given to individuals representing candidates and questions appearing on that election’s ballot and to those who provided written notice to the local election official prior to the election", [], (.fact "be given to individuals representing candidates and questions appearing on that election’s ballot and to those who provided written notice to the local election official prior to the election"), .review, 307333⟩,
  -- An observer-challenger may observe and keep notes but shall not converse with others or talk on a mobile phone.
  ⟨.permission, "An observer-challenger", .yes, .no, "observe and keep notes but shall not converse with others or talk on a mobile phone", [], (.fact "observe and keep notes but shall not converse with others or talk on a mobile phone"), .review, 307334⟩,
  -- All challenges shall be directed to the election officer and observer-challengers shall not speak directly to the voter.
  ⟨.duty, "All challenges", .yes, .no, "be directed to the election officer and observer-challengers shall not speak directly to the voter", [], (.fact "be directed to the election officer and observer-challengers shall not speak directly to the voter"), .review, 307335⟩,
  -- A challenger must be prepared to exercise his or her challenge at the time the voter’s name is announced at the check-in table in a manner so as not to cause delay and interference in the voting process.
  ⟨.duty, "A challenger", .yes, .no, "be prepared to exercise his or her challenge at the time the voter’s name is announced at the check-in table in a manner so as not to cause delay and interference in the voting process", [], (.fact "be prepared to exercise his or her challenge at the time the voter’s name is announced at the check-in table in a manner so as not to cause delay and interference in the voting process"), .review, 307336⟩,
  -- (c) Illegal Challenges. A challenger should be aware that any person unlawfully using the challenge procedure for improper purposes, including but not limited to, the intimidation of a voter or to ascertain how he or she voted, may be fined up to $100 and or be subject to other available legal penalties and/or remedies.
  ⟨.permission, "Illegal Challenges. A challenger should be aware", (.both (.fact "subject to other available legal penalties and/or remedies") (.fact "that any person unlawfully using the challenge procedure for improper purposes, including but not limited to, the intimidation of a voter or to ascertain how he or she voted")), .no, "be fined up to $100 and or be", [], (.fact "be fined up to $100 and or be"), .review, 307337⟩,
  -- (d) Challenge Procedure. If a voter is challenged, the warden shall ask the challenger to briefly set forth factual information specific and personal to the challenged voter as to the reasons that voter is not qualified to vote in the election in that precinct.
  ⟨.duty, "Challenge Procedure. the warden", (.fact "If a voter is challenged"), .no, "ask the challenger to briefly set forth factual information specific and personal to the challenged voter as to the reasons that voter is not qualified to vote in the election in that precinct", [], (.fact "ask the challenger to briefly set forth factual information specific and personal to the challenged voter as to the reasons that voter is not qualified to vote in the election in that precinct"), .review, 307338⟩,
  -- If the election officer determines that the challenge is valid the warden shall administer the following oath to the challenged person: “You do solemnly swear (or affirm) that you are the identical person whom you represent yourself to be, that you are registered in this precinct, and that you have not voted in this primary (or election).” The warden shall require the challenged person to write his name and present residence on the outside of the ballot.
  ⟨.duty, "", (.fact "If the election officer determines that the challenge is valid the warden"), .no, "administer the following oath to the challenged person: “You do solemnly swear (or affirm) that you are the identical person whom you represent yourself to be, that you are registered in this precinct, and that you have not voted in this primary (or election).” The warden shall require the challenged person to write his name and present residence on the outside of the ballot", [], (.fact "administer the following oath to the challenged person: “You do solemnly swear (or affirm) that you are the identical person whom you represent yourself to be, that you are registered in this precinct, and that you have not voted in this primary (or election).” The warden shall require the challenged person to write his name and present residence on the outside of the ballot"), .review, 307339⟩,
  -- (If it is an absentee ballot, the warden shall insert this information.) The warden shall add the name and address of the challenger and the stated reason for the challenge, and the voter may cast the ballot in the ballot box.
  ⟨.duty, "( the warden", (.fact "If it is an absentee ballot"), .no, "insert this information.) The warden shall add the name and address of the challenger and the stated reason for the challenge, and the voter may cast the ballot in the ballot box", [], (.fact "insert this information.) The warden shall add the name and address of the challenger and the stated reason for the challenge, and the voter may cast the ballot in the ballot box"), .review, 307340⟩,
  -- No statement shall be made or information given by any person as to how the person voted.
  ⟨.ban, "statement", .yes, .no, "be made or information given by any person as to how the person voted", [], (.fact "be made or information given by any person as to how the person voted"), .review, 307341⟩,
  -- The clerk of the precinct shall record in the clerk's election record the name and residence of every person who is challenged and has voted.
  ⟨.duty, "The clerk of the precinct", .yes, .no, "record in the clerk's election record the name and residence of every person who is challenged and has voted", [], (.fact "record in the clerk's election record the name and residence of every person who is challenged and has voted"), .review, 307342⟩,
  -- The election officers in charge of the voting list shall mark the letters "CV" next to the challenged voter's name on the voting list.
  ⟨.duty, "The election officers in charge of the voting list", .yes, .no, "mark the letters \"CV\" next to the challenged voter's name on the voting list", [], (.fact "mark the letters \"CV\" next to the challenged voter's name on the voting list"), .draft, 307343⟩,
  -- If the election officer determines that the challenger has not provided factual information specific and personal to that voter demonstrating that the voter is not qualified to vote at that precinct, the election officer shall reject the challenge on the grounds that the challenge was not based upon a legal cause.
  ⟨.duty, "the election officer", (.both (.fact "If the election officer determines that the challenger has not provided factual information specific and personal to that voter demonstrating that the voter is not qualified to vote at that precinct") (.fact "upon a legal cause")), .no, "reject the challenge on the grounds that the challenge was not based", [], (.fact "reject the challenge on the grounds that the challenge was not based"), .review, 307344⟩,
  -- The election officer shall note in the clerk’s election record the name of the challenged voter, the name of the challenger, the factual basis for the challenge and the reason why the challenge was rejected.
  ⟨.duty, "The election officer", .yes, .no, "note in the clerk’s election record the name of the challenged voter, the name of the challenger, the factual basis for the challenge and the reason why the challenge was rejected", [], (.fact "note in the clerk’s election record the name of the challenged voter, the name of the challenger, the factual basis for the challenge and the reason why the challenge was rejected"), .review, 307345⟩,
  -- (24) Only the Following Personnel Are Permitted Within Guard Rail:
  ⟨.statement, "", .yes, .no, "(24) Only the Following Personnel Are Permitted Within Guard Rail:", [], (.fact "(24) Only the Following Personnel Are Permitted Within Guard Rail:"), .nonoperative, 307346⟩,
  -- (a) Election officials (b) Voters in the process of voting
  ⟨.statement, "", .yes, .no, "(a) Election officials (b) Voters in the process of voting", [], (.fact "(a) Election officials (b) Voters in the process of voting"), .nonoperative, 307347⟩,
  -- (c) Police officers with the permission of the warden
  ⟨.statement, "", .yes, .no, "(c) Police officers with the permission of the warden", [], (.fact "(c) Police officers with the permission of the warden"), .nonoperative, 307348⟩
]
def art17472p5 : Array Rule := #[
  -- (d) Representatives of the Clerk's Office
  ⟨.statement, "", .yes, .no, "(d) Representatives of the Clerk's Office", [], (.fact "(d) Representatives of the Clerk's Office"), .nonoperative, 307349⟩,
  -- (e) Children may accompany a voter within the guardrail, unless the warden decides that it would disrupt good order.
  ⟨.permission, "Children", .yes, (.fact "unless the warden decides that it would disrupt good order"), "accompany a voter within the guardrail", [], (.fact "accompany a voter within the guardrail"), .draft, 307350⟩,
  -- (25) Information by Election Officers Prohibited.
  ⟨.statement, "", .yes, .no, "(25) Information by Election Officers Prohibited.", [], (.fact "(25) Information by Election Officers Prohibited."), .nonoperative, 307351⟩,
  -- Before the public declaration of the vote, no election officer shall make any statement regarding the number of ballots cast, the number of votes given to any person, the name of any person who has voted or whose name has not been checked, or of any other fact tending to show the state of the polls.
  ⟨.ban, "election officer", (.fact "Before the public declaration of the vote"), .no, "make any statement regarding the number of ballots cast, the number of votes given to any person, the name of any person who has voted or whose name has not been checked, or of any other fact tending to show the state of the polls", [], (.fact "make any statement regarding the number of ballots cast, the number of votes given to any person, the name of any person who has voted or whose name has not been checked, or of any other fact tending to show the state of the polls"), .review, 307352⟩,
  -- But, if requested, the officer shall make a statement of the figures on the ballot box register.
  ⟨.duty, "But, the officer", (.fact "if requested"), .no, "make a statement of the figures on the ballot box register", [], (.fact "make a statement of the figures on the ballot box register"), .review, 307353⟩,
  -- That statement shall not be considered an official declaration as to the state of the polls or of the number of ballots cast.
  ⟨.construction, "That statement", .yes, .no, "be considered an official declaration as to the state of the polls or of the number of ballots cast", [], (.fact "be considered an official declaration as to the state of the polls or of the number of ballots cast"), .review, 307354⟩,
  -- (26) Opening of the Ballot Box. The ballot box shall not be opened nor any ballot removed until the polls are closed;
  ⟨.ban, "Opening of the Ballot Box. The ballot box", .yes, .no, "be opened nor any ballot removed until the polls are closed", [], (.fact "be opened nor any ballot removed until the polls are closed"), .review, 307355⟩,
  -- but in order to make room for more ballots, the warden may, in the presence of all the election officers, open the box and press down on the ballots in it.
  ⟨.permission, "but in order to make room for more ballots, the warden", .yes, .no, "in the presence of all the election officers, open the box and press down on the ballots in it", [], (.fact "in the presence of all the election officers, open the box and press down on the ballots in it"), .review, 307356⟩,
  -- If the ballot box is too full to operate, the warden may, in the presence of a police officer, remove the ballots from the ballot box in convenient packages and place them in the fiberboard or other container which shall then be securely locked and kept in public view.
  ⟨.permission, "the warden", (.fact "If the ballot box is too full to operate"), .no, "in the presence of a police officer, remove the ballots from the ballot box in convenient packages and place them in the fiberboard or other container which shall then be securely locked and kept in public view", [], (.fact "in the presence of a police officer, remove the ballots from the ballot box in convenient packages and place them in the fiberboard or other container which shall then be securely locked and kept in public view"), .review, 307357⟩,
  -- No ballots may be counted until the polls close.
  ⟨.ban, "ballots", .yes, .no, "be counted until the polls close", [], (.fact "be counted until the polls close"), .review, 307358⟩,
  -- If the ballot box becomes impossible to use, the warden shall establish a substitute box, which shall be kept in public view under the same security as the original ballot box;
  ⟨.duty, "the warden", (.fact "If the ballot box becomes impossible to use"), .no, "establish a substitute box, which shall be kept in public view under the same security as the original ballot box", [], (.fact "establish a substitute box, which shall be kept in public view under the same security as the original ballot box"), .review, 307359⟩,
  -- the clerk shall record a statement of the event and of the reason in the election record, and shall also include this statement in the envelope with the ballots cast.
  ⟨.duty, "the clerk", .yes, .no, "record a statement of the event and of the reason in the election record, and shall also include this statement in the envelope with the ballots cast", [], (.both (.fact "record a statement of the event and of the reason in the election record,") (.fact "also include this statement in the envelope with the ballots cast")), .review, 307360⟩,
  -- (27) Processing Absentee Ballots.
  ⟨.statement, "", .yes, .no, "(27) Processing Absentee Ballots.", [], (.fact "(27) Processing Absentee Ballots."), .nonoperative, 307361⟩,
  -- (a) Deliver Absentee Ballots. The absentee ballots shall be delivered during the day, not later than one hour after the polls close.
  ⟨.duty, "Deliver Absentee Ballots. The absentee ballots", .yes, .no, "be delivered during the day, not later than one hour after the polls close", [⟨"not later than one hour",.le,1,1,"hour"⟩], (.both (.fact "be delivered during the day") (.quantity "elapsed | not later than one hour after the polls close" ⟨"not later than one hour",.le,1,1,"hour"⟩)), .review, 307362⟩,
  -- (b) Warden Shall Process Absentees.
  ⟨.duty, "Warden", .yes, .no, "Process Absentees", [], (.fact "Process Absentees"), .draft, 307363⟩,
  -- The warden may process absentee ballots whenever there is free time, from the time the polls open in the morning and throughout the day.
  ⟨.permission, "The warden", (.fact "whenever there is free time, from the time the polls open in the morning and throughout the day"), .no, "process absentee ballots", [], (.fact "process absentee ballots"), .review, 307364⟩,
  -- (c) Absentee Ballots to be Processed.
  ⟨.statement, "", .yes, .no, "(c) Absentee Ballots to be Processed.", [], (.fact "(c) Absentee Ballots to be Processed."), .nonoperative, 307365⟩,
  -- The city or town clerk and not the election officers shall determine whether to reject an absentee ballot as defective.
  ⟨.duty, "The city or town clerk and not the election officers", .yes, .no, "determine whether to reject an absentee ballot as defective", [], (.fact "determine whether to reject an absentee ballot as defective"), .draft, 307366⟩,
  -- If the ballot is transmitted to the polls, election officers shall process it through unless the person's name has been marked on the voting list as having voted in person, or the name is not on the voting list.
  ⟨.duty, "election officers", (.fact "If the ballot is transmitted to the polls"), (.fact "unless the person's name has been marked on the voting list as having voted in person, or the name is not on the voting list"), "process it through", [], (.fact "process it through"), .review, 307367⟩,
  -- Election officers shall verify that the name of the person who signed the absentee ballot envelope is on the voting list.
  ⟨.duty, "Election officers", .yes, .no, "verify that the name of the person who signed the absentee ballot envelope is on the voting list", [], (.fact "verify that the name of the person who signed the absentee ballot envelope is on the voting list"), .draft, 307368⟩,
  -- Election officers must inform the city or town clerk if the name does not appear on the voting list.
  ⟨.duty, "Election officers", (.fact "if the name does not appear on the voting list"), .no, "inform the city or town clerk", [], (.fact "inform the city or town clerk"), .review, 307369⟩,
  -- (d) Mark the Voting List. The letters AV or SAV shall have already been written in front of the absent voter's name.
  ⟨.duty, "Mark the Voting List. The letters AV or SAV", .yes, .no, "have already been written in front of the absent voter's name", [], (.fact "have already been written in front of the absent voter's name"), .review, 307370⟩,
  -- A mark shall be made beside the name of the voter to indicate that the vote has been cast.
  ⟨.duty, "A mark", .yes, .no, "be made beside the name of the voter to indicate that the vote has been cast", [], (.fact "be made beside the name of the voter to indicate that the vote has been cast"), .review, 307371⟩,
  -- An election officer shall announce the name and address, and party in a primary, of each absentee voter.
  ⟨.duty, "An election officer", .yes, .no, "announce the name and address, and party in a primary, of each absentee voter", [], (.fact "announce the name and address, and party in a primary, of each absentee voter"), .review, 307372⟩
]
def art17472p6 : Array Rule := #[
  -- (e) Open Ballot Envelope. Election officers shall open the ballot envelope carefully so as not to deface, mark or tear the ballot or the ballot envelope.
  ⟨.duty, "Open Ballot Envelope. Election officers", .yes, .no, "open the ballot envelope carefully so as not to deface, mark or tear the ballot or the ballot envelope", [], (.fact "open the ballot envelope carefully so as not to deface, mark or tear the ballot or the ballot envelope"), .review, 307373⟩,
  -- Election officers shall place the ballot envelopes in the proper container.
  ⟨.duty, "Election officers", .yes, .no, "place the ballot envelopes in the proper container", [], (.fact "place the ballot envelopes in the proper container"), .draft, 307374⟩,
  -- (f) One Ballot Per Envelope. The ballot envelope must not contain more than one ballot.
  ⟨.ban, "One Ballot Per Envelope. The ballot envelope", .yes, .no, "contain more than one ballot", [], (.fact "contain more than one ballot"), .review, 307375⟩,
  -- If more than one ballot is in the envelope, neither ballot shall be counted and those ballots shall be placed in the ballot envelope which shall be marked "Rejected as Defective" and placed in the proper container.
  ⟨.duty, "neither ballot", (.fact "If more than one ballot is in the envelope"), .no, "be counted and those ballots shall be placed in the ballot envelope which shall be marked \"Rejected as Defective\" and placed in the proper container", [], (.fact "be counted and those ballots shall be placed in the ballot envelope which shall be marked \"Rejected as Defective\" and placed in the proper container"), .review, 307376⟩,
  -- (g) Challenging of Absentee Ballots.
  ⟨.statement, "", .yes, .no, "(g) Challenging of Absentee Ballots.", [], (.fact "(g) Challenging of Absentee Ballots."), .nonoperative, 307377⟩,
  -- In the polling place, if an absentee ballot is challenged when cast, the name and address of the absent voter shall be written on the ballot by the warden.
  ⟨.duty, "In the polling place, the name and address of the absent voter", (.fact "if an absentee ballot is challenged when cast"), .no, "be written on the ballot by the warden", [], (.fact "be written on the ballot by the warden"), .review, 307378⟩,
  -- The challenger's name and address shall be recorded and the event shall be noted in the clerk's Election Record, and the letters CV shall be placed on the voting list next to the name of the challenged voter.
  ⟨.duty, "The challenger's name and address", .yes, .no, "be recorded and the event shall be noted in the clerk's Election Record, and the letters CV shall be placed on the voting list next to the name of the challenged voter", [], (.fact "be recorded and the event shall be noted in the clerk's Election Record, and the letters CV shall be placed on the voting list next to the name of the challenged voter"), .review, 307379⟩,
  -- After this, the ballot shall be deposited in the ballot box.
  ⟨.duty, "the ballot", (.fact "After this"), .no, "be deposited in the ballot box", [], (.fact "be deposited in the ballot box"), .review, 307380⟩,
  -- (h) Remove Ballot and Place in Ballot Box.
  ⟨.statement, "", .yes, .no, "(h) Remove Ballot and Place in Ballot Box.", [], (.fact "(h) Remove Ballot and Place in Ballot Box."), .nonoperative, 307381⟩,
  -- The warden shall remove each ballot from its envelope without unfolding or examining it.
  ⟨.duty, "The warden", .yes, .no, "remove each ballot from its envelope without unfolding or examining it", [], (.fact "remove each ballot from its envelope without unfolding or examining it"), .review, 307382⟩,
  -- The warden shall present the ballot to the ballot box officer who shall wind it into the ballot box face-up with the name of the community, ward and precinct showing.
  ⟨.duty, "The warden", .yes, .no, "present the ballot to the ballot box officer who shall wind it into the ballot box face-up with the name of the community, ward and precinct showing", [], (.fact "present the ballot to the ballot box officer who shall wind it into the ballot box face-up with the name of the community, ward and precinct showing"), .review, 307383⟩,
  -- The envelope shall be kept separate.
  ⟨.duty, "The envelope", .yes, .no, "be kept separate", [], (.fact "be kept separate"), .review, 307384⟩,
  -- (i) Absentee Ballot Envelopes Shall Be Returned to the Election Authority.
  ⟨.duty, "Absentee Ballot Envelopes", .yes, .no, "Be Returned to the Election Authority", [], (.fact "Be Returned to the Election Authority"), .review, 307385⟩,
  -- (28) Absentee Voters Who Seek to Vote in Person.
  ⟨.statement, "", .yes, .no, "(28) Absentee Voters Who Seek to Vote in Person.", [], (.fact "(28) Absentee Voters Who Seek to Vote in Person."), .nonoperative, 307386⟩,
  -- If any person who has been sent an absentee ballot tries to vote in person at the election, election officers should see the letters AV or SAV opposite his name on the voting list.
  ⟨.procedure, "election officers", (.fact "If any person who has been sent an absentee ballot tries to vote in person at the election"), .no, "see the letters AV or SAV opposite his name on the voting list", [], (.fact "see the letters AV or SAV opposite his name on the voting list"), .review, 307387⟩,
  -- This person must present a certificate obtained from the city or town clerk authorizing him to vote in person.
  ⟨.duty, "This person", .yes, .no, "present a certificate obtained from the city or town clerk authorizing him to vote in person", [], (.fact "present a certificate obtained from the city or town clerk authorizing him to vote in person"), .review, 307388⟩,
  -- The city or town clerk shall by telephone authorize the presiding officer to issue such certificate if the clerk determines that a voter at the polling place is entitled to it, and the presiding officer shall then sign and issue the certificate.
  ⟨.duty, "The city or town clerk", (.fact "if the clerk determines that a voter at the polling place is entitled to it, and the presiding officer shall then sign and issue the certificate"), .no, "by telephone authorize the presiding officer to issue such certificate", [], (.fact "by telephone authorize the presiding officer to issue such certificate"), .review, 307389⟩,
  -- The presiding officer shall securely attach the certificate to the voting list and shall duly note that the voter in fact voted in person.
  ⟨.duty, "The presiding officer", .yes, .no, "securely attach the certificate to the voting list and shall duly note that the voter in fact voted in person", [], (.both (.fact "securely attach the certificate to the voting list") (.fact "duly note that the voter in fact voted in person")), .review, 307390⟩,
  -- If no certificate is authorized, election officers must refuse to let him vote and they shall refer him to the city or town clerk.
  ⟨.duty, "election officers", (.fact "If no certificate is authorized"), .no, "refuse to let him vote and they shall refer him to the city or town clerk", [], (.fact "refuse to let him vote and they shall refer him to the city or town clerk"), .review, 307391⟩,
  -- (29) "Specially Qualified Voters" and New Citizens Who Register Late. "Specially qualified voters" and legal residents of the commonwealth who become citizens and register to vote after the regular registration deadline under M.G.L. c. 51, §§ 50-51 shall present their certificate of supplementary registration to the warden at the polling place, and these certificates shall be attached to the voting list.
  ⟨.duty, "\"Specially Qualified Voters\" and New Citizens", (.fact "Who Register Late. \"Specially qualified voters\" and legal residents of the commonwealth who become citizens and register to vote after the regular registration deadline under M.G.L. c. 51, §§ 50-51"), .no, "present their certificate of supplementary registration to the warden at the polling place, and these certificates shall be attached to the voting list", [], (.fact "present their certificate of supplementary registration to the warden at the polling place, and these certificates shall be attached to the voting list"), .review, 307392⟩,
  -- If the specially qualified voters or new citizens are applying for absentee ballots, the certificate shall be attached to the voting list before it goes to the polling place, and the procedure on election day shall be the same as for a regular absentee voter.
  ⟨.duty, "the certificate", (.fact "If the specially qualified voters or new citizens are applying for absentee ballots"), .no, "be attached to the voting list before it goes to the polling place, and the procedure on election day shall be the same as for a regular absentee voter", [], (.fact "be attached to the voting list before it goes to the polling place, and the procedure on election day shall be the same as for a regular absentee voter"), .review, 307393⟩,
  -- (30) Announce the Polls Closed. An election officer shall announce that the polls are closed at the designated time.
  ⟨.duty, "Announce the Polls Closed. An election officer", .yes, .no, "announce that the polls are closed at the designated time", [], (.fact "announce that the polls are closed at the designated time"), .review, 307394⟩,
  -- Each person in line when the polls close must be allowed to vote.
  ⟨.duty, "Each person in line", (.fact "when the polls close"), .no, "be allowed to vote", [], (.fact "be allowed to vote"), .review, 307395⟩,
  -- If possible, all waiting voters shall be inside the polling place.
  ⟨.duty, "all waiting voters", (.fact "If possible"), .no, "be inside the polling place", [], (.fact "be inside the polling place"), .review, 307396⟩
]
def art17472p7 : Array Rule := #[
  -- The police officer shall be directed either to stand at the end of the line and move along toward the inspector until the last person eligible has voted, or to hand out certificates stating that the person was in line when the polls closed.
  ⟨.duty, "The police officer", (.fact "when the polls closed"), .no, "be directed either to stand at the end of the line and move along toward the inspector until the last person eligible has voted, or to hand out certificates stating that the person was in line", [], (.fact "be directed either to stand at the end of the line and move along toward the inspector until the last person eligible has voted, or to hand out certificates stating that the person was in line"), .review, 307397⟩
]
def art17472 : Article := ⟨17472,"950 CMR 52.03",(((art17472p0 ++ art17472p1) ++ (art17472p2 ++ art17472p3)) ++ ((art17472p4 ++ art17472p5) ++ (art17472p6 ++ art17472p7)))⟩

-- 950 CMR 52.04 https://www.mass.gov/regulations/950-CMR-5200-voting-and-counting-procedures-for-paper-ballots
def art17473p0 : Array Rule := #[
  -- (1) Votes Counted Continuously. The counting of votes takes place in the polling place.
  ⟨.statement, "", .yes, .no, "(1) Votes Counted Continuously. The counting of votes takes place in the polling place.", [], (.fact "(1) Votes Counted Continuously. The counting of votes takes place in the polling place."), .nonoperative, 307398⟩,
  -- The counting shall continue without interruption until all the votes are counted and the results are announced.
  ⟨.duty, "The counting", .yes, .no, "continue without interruption until all the votes are counted and the results are announced", [], (.fact "continue without interruption until all the votes are counted and the results are announced"), .review, 307399⟩,
  -- (2) Public May Observe Counting. The general public must be allowed inside the polling place after the polls close.
  ⟨.permission, "Public", .yes, .no, "Observe Counting. The general public must be allowed inside the polling place after the polls close", [], (.fact "Observe Counting. The general public must be allowed inside the polling place after the polls close"), .review, 307400⟩,
  -- The public must observe from outside the guard rail.
  ⟨.duty, "The public", .yes, .no, "observe from outside the guard rail", [], (.fact "observe from outside the guard rail"), .draft, 307401⟩,
  -- Only election officers may handle ballots.
  ⟨.permission, "Only election officers", .yes, .no, "handle ballots", [], (.fact "handle ballots"), .review, 307402⟩,
  -- All ballots cast must be kept in full view of the public while the counting is going on and until they are sealed in the box provided.
  ⟨.duty, "All ballots cast", .yes, .no, "be kept in full view of the public while the counting is going on and until they are sealed in the box provided", [], (.fact "be kept in full view of the public while the counting is going on and until they are sealed in the box provided"), .review, 307403⟩,
  -- (3) The Clerk Shall Record the Final Ballot Box Register Number in the Election Record.
  ⟨.duty, "The Clerk", .yes, .no, "Record the Final Ballot Box Register Number in the Election Record", [], (.fact "Record the Final Ballot Box Register Number in the Election Record"), .draft, 307404⟩,
  -- (4) Take Count of Voters on Both Voting Lists.
  ⟨.statement, "", .yes, .no, "(4) Take Count of Voters on Both Voting Lists.", [], (.fact "(4) Take Count of Voters on Both Voting Lists."), .nonoperative, 307405⟩,
  -- The election officers in charge of each of the two voting lists shall count audibly and distinctly the number of names checked and shall announce the total number.
  ⟨.duty, "The election officers in charge of each of the two voting lists", .yes, .no, "count audibly and distinctly the number of names checked and shall announce the total number", [], (.both (.fact "count audibly and distinctly the number of names checked") (.fact "announce the total number")), .review, 307406⟩,
  -- The clerk shall record the numbers in the election record.
  ⟨.duty, "The clerk", .yes, .no, "record the numbers in the election record", [], (.fact "record the numbers in the election record"), .draft, 307407⟩,
  -- (5) Seal Checked Voting Lists in Envelope.
  ⟨.statement, "", .yes, .no, "(5) Seal Checked Voting Lists in Envelope.", [], (.fact "(5) Seal Checked Voting Lists in Envelope."), .nonoperative, 307408⟩,
  -- After tallying the voting lists, an election officer shall place the tallied voting lists in the envelope provided for that purpose.
  ⟨.duty, "an election officer", (.fact "After tallying the voting lists"), .no, "place the tallied voting lists in the envelope provided for that purpose", [], (.fact "place the tallied voting lists in the envelope provided for that purpose"), .review, 307409⟩,
  -- The election officer shall seal the envelope.
  ⟨.duty, "The election officer", .yes, .no, "seal the envelope", [], (.fact "seal the envelope"), .draft, 307410⟩,
  -- The warden and clerk shall sign the certificate.
  ⟨.duty, "The warden and clerk", .yes, .no, "sign the certificate", [], (.fact "sign the certificate"), .draft, 307411⟩,
  -- This envelope shall be kept separate.
  ⟨.duty, "This envelope", .yes, .no, "be kept separate", [], (.fact "be kept separate"), .review, 307412⟩,
  -- (5A) Escrow ballot envelope. Two election officers shall count the number of escrow ballots contained in the escrow ballot envelope, and write this number on the outside of the envelope.
  ⟨.duty, "Escrow ballot envelope. Two election officers", .yes, .no, "count the number of escrow ballots contained in the escrow ballot envelope, and write this number on the outside of the envelope", [], (.fact "count the number of escrow ballots contained in the escrow ballot envelope, and write this number on the outside of the envelope"), .review, 307413⟩,
  -- They shall not count the votes on any escrow ballots.
  ⟨.ban, "They", .yes, .no, "count the votes on any escrow ballots", [], (.fact "count the votes on any escrow ballots"), .review, 307414⟩,
  -- They shall then seal the escrow ballot envelope.
  ⟨.duty, "They", .yes, .no, "then seal the escrow ballot envelope", [], (.fact "then seal the escrow ballot envelope"), .review, 307415⟩,
  -- (6) Open Ballot Box and Remove Ballots.
  ⟨.statement, "", .yes, .no, "(6) Open Ballot Box and Remove Ballots.", [], (.fact "(6) Open Ballot Box and Remove Ballots."), .nonoperative, 307416⟩,
  -- The warden shall unlock the ballot box with a key received from the police officer.
  ⟨.duty, "The warden", .yes, .no, "unlock the ballot box with a key received from the police officer", [], (.fact "unlock the ballot box with a key received from the police officer"), .draft, 307417⟩,
  -- The warden shall remove all cast ballots in the presence of other election officers.
  ⟨.duty, "The warden", .yes, .no, "remove all cast ballots in the presence of other election officers", [], (.fact "remove all cast ballots in the presence of other election officers"), .draft, 307418⟩,
  -- (7) Election Officers Shall Separate the Ballots into Convenient Blocks.
  ⟨.duty, "Election Officers", .yes, .no, "Separate the Ballots into Convenient Blocks", [], (.fact "Separate the Ballots into Convenient Blocks"), .draft, 307419⟩,
  -- In a primary, election officers shall first divide the ballots by party, and then shall separate each party's ballots into convenient blocks, as designated by the city or town clerk.
  ⟨.duty, "In a primary, election officers", .yes, .no, "first divide the ballots by party, and then shall separate each party's ballots into convenient blocks, as designated by the city or town clerk", [], (.fact "first divide the ballots by party, and then shall separate each party's ballots into convenient blocks, as designated by the city or town clerk"), .review, 307420⟩,
  -- They shall not open the ballots while separating them.
  ⟨.ban, "They", .yes, .no, "open the ballots while separating them", [], (.fact "open the ballots while separating them"), .review, 307421⟩
]
def art17473p1 : Array Rule := #[
  -- (8) Count by Teams. Two tellers of different parties shall make a team;
  ⟨.duty, "Count by Teams. Two tellers of different parties", .yes, .no, "make a team", [], (.fact "make a team"), .review, 307422⟩,
  -- both shall view each ballot. One person shall read the vote, and the other shall record the tally.
  ⟨.duty, "both", .yes, .no, "view each ballot. One person shall read the vote, and the other shall record the tally", [], (.fact "view each ballot. One person shall read the vote, and the other shall record the tally"), .review, 307423⟩,
  -- Only the teller actually marking the tally sheet shall have any marking device which must be a red pencil or red pen.
  ⟨.duty, "Only the teller actually marking the tally sheet", .yes, .no, "have any marking device which must be a red pencil or red pen", [], (.fact "have any marking device which must be a red pencil or red pen"), .review, 307424⟩,
  -- (9) Blocks of Ballots. Each team shall receive a block of ballots, the corresponding block tally sheet, and a long manila envelope.
  ⟨.duty, "Blocks of Ballots. Each team", .yes, .no, "receive a block of ballots, the corresponding block tally sheet, and a long manila envelope", [], (.fact "receive a block of ballots, the corresponding block tally sheet, and a long manila envelope"), .review, 307425⟩,
  -- The block tally sheet and the envelope shall have a block number, and D or R on the front if it is a primary.
  ⟨.duty, "The block tally sheet and the envelope", (.fact "if it is a primary"), .no, "have a block number, and D or R on the front", [], (.fact "have a block number, and D or R on the front"), .review, 307426⟩,
  -- (10) One Teller Reads Ballots Aloud.
  ⟨.statement, "", .yes, .no, "(10) One Teller Reads Ballots Aloud.", [], (.fact "(10) One Teller Reads Ballots Aloud."), .nonoperative, 307427⟩,
  -- Tellers shall count each ballot in its entirety before proceeding to the next ballot.
  ⟨.duty, "Tellers", .yes, .no, "count each ballot in its entirety before proceeding to the next ballot", [], (.fact "count each ballot in its entirety before proceeding to the next ballot"), .draft, 307428⟩,
  -- They shall begin with the office at the top of the ballot, reading aloud the names of the candidates selected by the voter.
  ⟨.duty, "They", .yes, .no, "begin with the office at the top of the ballot, reading aloud the names of the candidates selected by the voter", [], (.fact "begin with the office at the top of the ballot, reading aloud the names of the candidates selected by the voter"), .review, 307429⟩,
  -- They shall continue reading each office aloud in turn.
  ⟨.duty, "They", .yes, .no, "continue reading each office aloud in turn", [], (.fact "continue reading each office aloud in turn"), .review, 307430⟩,
  -- They shall count all offices on one ballot, and then proceed to the next.
  ⟨.duty, "They", .yes, .no, "count all offices on one ballot, and then proceed to the next", [], (.fact "count all offices on one ballot, and then proceed to the next"), .review, 307431⟩,
  -- They shall keep the ballots in the order counted.
  ⟨.duty, "They", .yes, .no, "keep the ballots in the order counted", [], (.fact "keep the ballots in the order counted"), .review, 307432⟩,
  -- (11) Acceptable Method of Recording Votes.
  ⟨.statement, "", .yes, .no, "(11) Acceptable Method of Recording Votes.", [], (.fact "(11) Acceptable Method of Recording Votes."), .nonoperative, 307433⟩,
  -- Tellers shall use red pencil or red pen.
  ⟨.duty, "Tellers", .yes, .no, "use red pencil or red pen", [], (.fact "use red pencil or red pen"), .review, 307434⟩,
  -- A teller shall read ballot #1 and a marker shall record all votes for selected candidates or blanks in column #1.
  ⟨.duty, "A teller", .yes, .no, "read ballot #1 and a marker shall record all votes for selected candidates or blanks in column #1", [], (.fact "read ballot #1 and a marker shall record all votes for selected candidates or blanks in column #1"), .review, 307435⟩,
  -- A teller shall read ballot #2 and a marker record the vote in first vacant consecutive space on the tally sheet for that candidate.
  ⟨.duty, "A teller", .yes, .no, "read ballot #2 and a marker record the vote in first vacant consecutive space on the tally sheet for that candidate", [], (.fact "read ballot #2 and a marker record the vote in first vacant consecutive space on the tally sheet for that candidate"), .review, 307436⟩,
  -- Counting shall continue one ballot at a time working to the right using consecutive boxes as selected candidates are called until the entire stack of ballots is completely tallied.
  ⟨.duty, "Counting", .yes, .no, "continue one ballot at a time working to the right using consecutive boxes as selected candidates are called until the entire stack of ballots is completely tallied", [], (.fact "continue one ballot at a time working to the right using consecutive boxes as selected candidates are called until the entire stack of ballots is completely tallied"), .draft, 307437⟩,
  -- (12) Alternate Method of Recording Votes.
  ⟨.statement, "", .yes, .no, "(12) Alternate Method of Recording Votes.", [], (.fact "(12) Alternate Method of Recording Votes."), .nonoperative, 307438⟩,
  -- Tellers shall use red pencil or red pen.
  ⟨.duty, "Tellers", .yes, .no, "use red pencil or red pen", [], (.fact "use red pencil or red pen"), .review, 307439⟩,
  -- A teller shall record votes in the space corresponding to the order in which the ballot appears in the block.
  ⟨.duty, "A teller", .yes, .no, "record votes in the space corresponding to the order in which the ballot appears in the block", [], (.fact "record votes in the space corresponding to the order in which the ballot appears in the block"), .draft, 307440⟩,
  -- A teller shall read ballot #1 and a marker shall record all votes for selected candidates or blanks in column #1.
  ⟨.duty, "A teller", .yes, .no, "read ballot #1 and a marker shall record all votes for selected candidates or blanks in column #1", [], (.fact "read ballot #1 and a marker shall record all votes for selected candidates or blanks in column #1"), .review, 307441⟩,
  -- Teller shall read ballot #2 and a marker shall record all votes for selected candidates or blanks in column #2.
  ⟨.duty, "Teller", .yes, .no, "read ballot #2 and a marker shall record all votes for selected candidates or blanks in column #2", [], (.fact "read ballot #2 and a marker shall record all votes for selected candidates or blanks in column #2"), .review, 307442⟩,
  -- Counting shall continue one ballot at a time working to the right using the box corresponding to the order of the ballot within the block.
  ⟨.duty, "Counting", .yes, .no, "continue one ballot at a time working to the right using the box corresponding to the order of the ballot within the block", [], (.fact "continue one ballot at a time working to the right using the box corresponding to the order of the ballot within the block"), .draft, 307443⟩,
  -- (13) Tally Blank Votes. If a voter does not cast a vote for a candidate, that vote for that office is tallied as a blank.
  ⟨.statement, "", .yes, .no, "(13) Tally Blank Votes. If a voter does not cast a vote for a candidate, that vote for that office is tallied as a blank.", [], (.fact "(13) Tally Blank Votes. If a voter does not cast a vote for a candidate, that vote for that office is tallied as a blank."), .nonoperative, 307444⟩,
  -- If there is more than one position to be filled, there must be a vote tallied for a candidate or for a blank so that the total tally for that office shall equal the number of positions to be filled.
  ⟨.construction, "there", (.fact "If there is more than one position to be filled"), .no, "be a vote tallied for a candidate or for a blank so that the total tally for that office shall equal the number of positions to be filled", [], (.fact "be a vote tallied for a candidate or for a blank so that the total tally for that office shall equal the number of positions to be filled"), .review, 307445⟩
]
def art17473p2 : Array Rule := #[
  -- If a vote for an office is spoiled or defective, it also shall be tallied as a blank.
  ⟨.duty, "it also", (.fact "If a vote for an office is spoiled or defective"), .no, "be tallied as a blank", [], (.fact "be tallied as a blank"), .review, 307446⟩,
  -- Each vote shall be recorded either in a candidate space or in a space for blanks on the tally sheet.
  ⟨.duty, "Each vote", .yes, .no, "be recorded either in a candidate space or in a space for blanks on the tally sheet", [], (.fact "be recorded either in a candidate space or in a space for blanks on the tally sheet"), .review, 307447⟩,
  -- (14) Total the Tally Marks for Each Office.
  ⟨.statement, "", .yes, .no, "(14) Total the Tally Marks for Each Office.", [], (.fact "(14) Total the Tally Marks for Each Office."), .nonoperative, 307448⟩,
  -- The tellers shall record the total number of tally marks in each line for each candidate for each office.
  ⟨.duty, "The tellers", .yes, .no, "record the total number of tally marks in each line for each candidate for each office", [], (.fact "record the total number of tally marks in each line for each candidate for each office"), .draft, 307449⟩,
  -- They shall total all candidates' votes and blank votes in each office.
  ⟨.duty, "They", .yes, .no, "total all candidates' votes and blank votes in each office", [], (.fact "total all candidates' votes and blank votes in each office"), .review, 307450⟩,
  -- For example, if one person is to be elected, the sum of the votes for the candidates plus the blanks should equal 50 when counting a block of 50 ballots.
  ⟨.procedure, "For example, the sum of the votes for the candidates plus the blanks", (.both (.fact "if one person is to be elected") (.fact "when counting a block of 50 ballots")), .no, "equal 50", [], (.fact "equal 50"), .review, 307451⟩,
  -- If two persons are to be elected to an office then all the votes plus the blanks should equal 100 in blocks of 50 ballots.
  ⟨.procedure, "", (.fact "If two persons are to be elected to an office then all the votes plus the blanks"), .no, "equal 100 in blocks of 50 ballots", [], (.fact "equal 100 in blocks of 50 ballots"), .review, 307452⟩,
  -- The last block counted may be incomplete and so may contain fewer votes.
  ⟨.permission, "The last block counted", .yes, .no, "be incomplete and so may contain fewer votes", [], (.fact "be incomplete and so may contain fewer votes"), .review, 307453⟩,
  -- (15) Tellers Sign Blocks. After completing and agreeing to the totals, both tellers shall sign their block tally sheet and block envelope.
  ⟨.duty, "Tellers Sign Blocks. After completing and agreeing to the totals, both tellers", .yes, .no, "sign their block tally sheet and block envelope", [], (.fact "sign their block tally sheet and block envelope"), .review, 307454⟩,
  -- They shall place the ballots and the tally sheet in the manila ballot envelope and shall return it to the clerk.
  ⟨.duty, "They", .yes, .no, "place the ballots and the tally sheet in the manila ballot envelope and shall return it to the clerk", [], (.both (.fact "place the ballots and the tally sheet in the manila ballot envelope") (.fact "return it to the clerk")), .review, 307455⟩,
  -- (16) Count All Valid Ballots. All ballots shall be counted accurately as marked.
  ⟨.duty, "Count All Valid Ballots. All ballots", .yes, .no, "be counted accurately as marked", [], (.fact "be counted accurately as marked"), .review, 307456⟩,
  -- A ballot may not be rejected for any technical error if it is possible to determine the voter's choice.
  ⟨.ban, "A ballot", (.fact "if it is possible to determine the voter's choice"), .no, "be rejected for any technical error", [], (.fact "be rejected for any technical error"), .review, 307457⟩,
  -- All votes should be counted for the persons for whom they were intended, so far as the intent can be clearly ascertained from the ballots themselves.
  ⟨.procedure, "All votes", .yes, .no, "be counted for the persons for whom they were intended, so far as the intent can be clearly ascertained from the ballots themselves", [], (.fact "be counted for the persons for whom they were intended, so far as the intent can be clearly ascertained from the ballots themselves"), .review, 307458⟩,
  -- (17) Invalidating Marks. Election officers shall not count a ballot containing any mark clearly designed to let election officers know that a certain person voted in a certain way.
  ⟨.ban, "Invalidating Marks. Election officers", .yes, .no, "count a ballot containing any mark clearly designed to let election officers know that a certain person voted in a certain way", [], (.fact "count a ballot containing any mark clearly designed to let election officers know that a certain person voted in a certain way"), .review, 307459⟩,
  -- If a voter writes his name or marks his ballot with the letters of his name, these are distinguishing marks which identify a voter.
  ⟨.statement, "", .yes, .no, "If a voter writes his name or marks his ballot with the letters of his name, these are distinguishing marks which identify a voter.", [], (.fact "If a voter writes his name or marks his ballot with the letters of his name, these are distinguishing marks which identify a voter."), .nonoperative, 307460⟩,
  -- In that case, the tellers shall count a blank vote for every office and question on such a ballot.
  ⟨.duty, "In", (.fact "that case, the tellers"), .no, "count a blank vote for every office and question on such a ballot", [], (.fact "count a blank vote for every office and question on such a ballot"), .review, 307461⟩,
  -- (18) Over-Voted Offices. No votes shall be counted for an office if a voter marks more candidates than are to be elected.
  ⟨.duty, "Over-Voted Offices. No votes", (.fact "if a voter marks more candidates than are to be elected"), .no, "be counted for an office", [], (.fact "be counted for an office"), .review, 307462⟩,
  -- An over-vote shall be tallied as a blank vote, but the remaining valid votes for other offices on the ballot shall be counted.
  ⟨.duty, "An over-vote", .yes, .no, "be tallied as a blank vote, but the remaining valid votes for other offices on the ballot shall be counted", [], (.fact "be tallied as a blank vote, but the remaining valid votes for other offices on the ballot shall be counted"), .review, 307463⟩,
  -- (19) Write Ins. A write-in or sticker vote shall be counted whenever the intent of the voter can reasonably be determined, whether or not the voter has omitted the address or has made a mistake in the name or address of the candidate.
  ⟨.duty, "Write Ins. A write-in or sticker vote", (.fact "whenever the intent of the voter can reasonably be determined, whether or not the voter has omitted the address or has made a mistake in the name or address of the candidate"), .no, "be counted", [], (.fact "be counted"), .review, 307464⟩,
  -- The voter is not required to mark an "X" beside the name.
  ⟨.statement, "", .yes, .no, "The voter is not required to mark an \"X\" beside the name.", [], (.fact "The voter is not required to mark an \"X\" beside the name."), .nonoperative, 307465⟩,
  -- At a presidential primary, a vote both for "no preference" and for a write-in or sticker candidate for president shall be counted as a vote for that write-in or sticker candidate.
  ⟨.duty, "At a presidential primary, a vote both for \"no preference\" and for a write-in or sticker candidate for president", .yes, .no, "be counted as a vote for that write-in or sticker candidate", [], (.fact "be counted as a vote for that write-in or sticker candidate"), .review, 307466⟩,
  -- (20) Completing the Tallies. The clerk and warden shall have the results of each block of ballots entered on the total tally sheet.
  ⟨.duty, "Completing the Tallies. The clerk and warden", .yes, .no, "have the results of each block of ballots entered on the total tally sheet", [], (.fact "have the results of each block of ballots entered on the total tally sheet"), .review, 307467⟩,
  -- (21) Add Total Tally Sheet. The clerk and warden shall have the columns on the total tally sheet added to ascertain each candidate's total vote.
  ⟨.duty, "Add Total Tally Sheet. The clerk and warden", .yes, .no, "have the columns on the total tally sheet added to ascertain each candidate's total vote", [], (.fact "have the columns on the total tally sheet added to ascertain each candidate's total vote"), .review, 307468⟩,
  -- (22) Warden and Clerk Sign Total Tally Sheet.
  ⟨.statement, "", .yes, .no, "(22) Warden and Clerk Sign Total Tally Sheet.", [], (.fact "(22) Warden and Clerk Sign Total Tally Sheet."), .nonoperative, 307469⟩
]
def art17473p3 : Array Rule := #[
  -- After the total tally sheet is correct, the warden and clerk shall write the date, ward and precinct and city or town on the tally sheet.
  ⟨.duty, "the warden and clerk", (.fact "After the total tally sheet is correct"), .no, "write the date, ward and precinct and city or town on the tally sheet", [], (.fact "write the date, ward and precinct and city or town on the tally sheet"), .review, 307470⟩,
  -- (23) Clerk Shall Complete Election Record.
  ⟨.duty, "Clerk", .yes, .no, "Complete Election Record", [], (.fact "Complete Election Record"), .draft, 307471⟩,
  -- (24) Announce Final Returns. Officials shall wait until tally sheets balance before announcing any vote totals.
  ⟨.duty, "Announce Final Returns. Officials", .yes, .no, "wait until tally sheets balance before announcing any vote totals", [], (.fact "wait until tally sheets balance before announcing any vote totals"), .review, 307472⟩,
  -- The warden or the clerk shall announce the final returns.
  ⟨.duty, "The warden or the clerk", .yes, .no, "announce the final returns", [], (.fact "announce the final returns"), .draft, 307473⟩,
  -- (24A) Reporting Results to Central Reporting Service.
  ⟨.statement, "", .yes, .no, "(24A) Reporting Results to Central Reporting Service.", [], (.fact "(24A) Reporting Results to Central Reporting Service."), .nonoperative, 307474⟩,
  -- The clerk may report by telephone the results of final precinct tallies for any presidential preference primary, state primary or general election to a central media reporting service in consideration for a contribution, in an amount approved by the state secretary, to the respective state-wide municipal clerks association to be used for continuing education programs for municipal clerks.
  ⟨.permission, "The clerk", .yes, .no, "report by telephone the results of final precinct tallies for any presidential preference primary, state primary or general election to a central media reporting service in consideration for a contribution, in an amount approved by the state secretary, to the respective state-wide municipal clerks association to be used for continuing education programs for municipal clerks", [], (.fact "report by telephone the results of final precinct tallies for any presidential preference primary, state primary or general election to a central media reporting service in consideration for a contribution, in an amount approved by the state secretary, to the respective state-wide municipal clerks association to be used for continuing education programs for municipal clerks"), .review, 307475⟩,
  -- (25) Count Spoiled Ballots. The number of ballots spoiled by voters and returned during the day shall be noted in the clerk's Election Record.
  ⟨.duty, "Count Spoiled Ballots. The number of ballots spoiled by voters and returned during the day", .yes, .no, "be noted in the clerk's Election Record", [], (.fact "be noted in the clerk's Election Record"), .review, 307476⟩,
  -- (26) Count Unused Ballots. Election officers shall count all unused ballots.
  ⟨.duty, "Count Unused Ballots. Election officers", .yes, .no, "count all unused ballots", [], (.fact "count all unused ballots"), .review, 307477⟩,
  -- The clerk shall note in the Election Record the number and party of unused ballots.
  ⟨.duty, "The clerk", .yes, .no, "note in the Election Record the number and party of unused ballots", [], (.fact "note in the Election Record the number and party of unused ballots"), .review, 307478⟩,
  -- (27) Spoiled and Unused Ballots. Election officers shall place the spoiled and unused ballots in the container provided under seal.
  ⟨.duty, "Spoiled and Unused Ballots. Election officers", .yes, .no, "place the spoiled and unused ballots in the container provided under seal", [], (.fact "place the spoiled and unused ballots in the container provided under seal"), .review, 307479⟩,
  -- (28) Gather All Counted Ballots. Election officers shall put all cast ballots in their block envelopes.
  ⟨.duty, "Gather All Counted Ballots. Election officers", .yes, .no, "put all cast ballots in their block envelopes", [], (.fact "put all cast ballots in their block envelopes"), .review, 307480⟩,
  -- They shall place all block envelopes in the containers provided for the cast ballots.
  ⟨.duty, "They", .yes, .no, "place all block envelopes in the containers provided for the cast ballots", [], (.fact "place all block envelopes in the containers provided for the cast ballots"), .review, 307481⟩,
  -- (29) Seal Container. The warden shall seal the container with the seal provided and shall attach the proper tag for cast ballots only.
  ⟨.duty, "Seal Container. The warden", .yes, .no, "seal the container with the seal provided and shall attach the proper tag for cast ballots only", [], (.both (.fact "seal the container with the seal provided") (.fact "attach the proper tag for cast ballots only")), .review, 307482⟩,
  -- In addition, an election officer may affix a private seal.
  ⟨.permission, "In addition, an election officer", .yes, .no, "affix a private seal", [], (.fact "affix a private seal"), .draft, 307483⟩,
  -- (30) Sign Cast Ballot Container. The warden and clerk shall sign the container and shall enter the election and the date.
  ⟨.duty, "Sign Cast Ballot Container. The warden and clerk", .yes, .no, "sign the container and shall enter the election and the date", [], (.both (.fact "sign the container") (.fact "enter the election and the date")), .review, 307484⟩,
  -- They also shall fill out and sign a certificate stating that all ballots cast are contained therein.
  ⟨.duty, "They also", .yes, .no, "fill out and sign a certificate stating that all ballots cast are contained therein", [], (.fact "fill out and sign a certificate stating that all ballots cast are contained therein"), .review, 307485⟩,
  -- (31) Total Tally Sheets. The warden and clerk shall place the total tally sheet in an envelope, seal it and sign the outside of the envelope.
  ⟨.duty, "Total Tally Sheets. The warden and clerk", .yes, .no, "place the total tally sheet in an envelope, seal it and sign the outside of the envelope", [], (.fact "place the total tally sheet in an envelope, seal it and sign the outside of the envelope"), .review, 307486⟩,
  -- This envelope shall be kept separate.
  ⟨.duty, "This envelope", .yes, .no, "be kept separate", [], (.fact "be kept separate"), .review, 307487⟩,
  -- (32) Return All Election Materials.
  ⟨.statement, "", .yes, .no, "(32) Return All Election Materials.", [], (.fact "(32) Return All Election Materials."), .nonoperative, 307488⟩,
  -- The election officers shall have all election materials returned to the city or town clerk, as follows:
  ⟨.duty, "The election officers", .yes, .no, "have all election materials returned to the city or town clerk, as follows", [], (.fact "have all election materials returned to the city or town clerk, as follows"), .review, 307489⟩,
  -- (a) the counted ballots and the spoiled and unused ballots sealed in the proper containers;
  ⟨.statement, "", .yes, .no, "(a) the counted ballots and the spoiled and unused ballots sealed in the proper containers;", [], (.fact "(a) the counted ballots and the spoiled and unused ballots sealed in the proper containers;"), .nonoperative, 307490⟩,
  -- (b) the marked voting lists and the total tally sheet and the escrow ballots, in separate envelopes;
  ⟨.statement, "", .yes, .no, "(b) the marked voting lists and the total tally sheet and the escrow ballots, in separate envelopes;", [], (.fact "(b) the marked voting lists and the total tally sheet and the escrow ballots, in separate envelopes;"), .nonoperative, 307491⟩,
  -- (c) all other election supplies. The election officers shall not throw anything away.
  ⟨.ban, "all other election supplies. The election officers", .yes, .no, "throw anything away", [], (.fact "throw anything away"), .review, 307492⟩,
  -- REGULATORY AUTHORITY 950 CMR 52.00: M.G.L. c. 54, § 37.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 950 CMR 52.00: M.G.L. c. 54, § 37.", [], (.fact "REGULATORY AUTHORITY 950 CMR 52.00: M.G.L. c. 54, § 37."), .nonoperative, 307493⟩
]
def art17473 : Article := ⟨17473,"950 CMR 52.04",((art17473p0 ++ art17473p1) ++ (art17473p2 ++ art17473p3))⟩

-- 950 CMR 53.01 https://www.mass.gov/regulations/950-CMR-5300-voting-and-counting-procedures-for-voting-machines
def art17474p0 : Array Rule := #[
  -- (1) Election Officers Assigned to Each Polling Place.
  ⟨.statement, "", .yes, .no, "(1) Election Officers Assigned to Each Polling Place.", [], (.fact "(1) Election Officers Assigned to Each Polling Place."), .nonoperative, 307494⟩,
  -- Each precinct must have assigned to it a warden, clerk and at least two inspectors (four in cities unless the clerk determines that fewer inspectors are needed), unless in a town where five or fewer precincts vote in the same building the selectmen decide otherwise under M.G.L. c. 54, § 24.
  ⟨.duty, "Each precinct", .yes, (.fact "unless the clerk determines that fewer inspectors are needed), unless in a town where five or fewer precincts vote in the same building the selectmen decide otherwise under M.G.L. c. 54, § 24"), "have assigned to it a warden, clerk and at least two inspectors (four in cities", [], (.fact "have assigned to it a warden, clerk and at least two inspectors (four in cities"), .review, 307495⟩,
  -- In addition, precincts may have a deputy clerk, deputy warden, additional inspectors as are needed to run the election, and as many tellers as are necessary to count the votes after the election.
  ⟨.permission, "In addition, precincts", .yes, .no, "have a deputy clerk, deputy warden, additional inspectors as are needed to run the election, and as many tellers as are necessary to count the votes after the election", [], (.fact "have a deputy clerk, deputy warden, additional inspectors as are needed to run the election, and as many tellers as are necessary to count the votes after the election"), .review, 307496⟩,
  -- (2) Election Officers Must Represent Political Parties.
  ⟨.duty, "Election Officers", .yes, .no, "Represent Political Parties", [], (.fact "Represent Political Parties"), .draft, 307497⟩,
  -- Withineach precinct, the election officers must equally represent the two leading political parties.
  ⟨.duty, "Withineach precinct, the election officers", .yes, .no, "equally represent the two leading political parties", [], (.fact "equally represent the two leading political parties"), .draft, 307498⟩,
  -- However, two of the officers ineachprecinct may be unenrolled.
  ⟨.permission, "However, two of the officers ineachprecinct", .yes, .no, "be unenrolled", [], (.fact "be unenrolled"), .review, 307499⟩,
  -- The warden and deputy warden must be from the same party and different from that of the clerk and deputy clerk.
  ⟨.duty, "The warden and deputy warden", .yes, .no, "be from the same party and different from that of the clerk and deputy clerk", [], (.fact "be from the same party and different from that of the clerk and deputy clerk"), .review, 307500⟩,
  -- No more than half the inspectors may be from the same party.
  ⟨.ban, "more than half the inspectors", .yes, .no, "be from the same party", [], (.fact "be from the same party"), .review, 307501⟩,
  -- Party representation requirements apply only if the chairman of the city or town committee of each political party or the chairman of the state committee of such party files with the registrars lists of enrolled members of the party who desire appointment as election officers under M.G.L. c. 54, §§ 11B, 12 and 13.
  ⟨.statement, "", .yes, .no, "Party representation requirements apply only if the chairman of the city or town committee of each political party or the chairman of the state committee of such party files with the registrars lists of enrolled members of the party who desire appointment as election officers under M.G.L. c. 54, §§ 11B, 12 and 13.", [], (.fact "Party representation requirements apply only if the chairman of the city or town committee of each political party or the chairman of the state committee of such party files with the registrars lists of enrolled members of the party who desire appointment as election officers under M.G.L. c. 54, §§ 11B, 12 and 13."), .nonoperative, 307502⟩,
  -- (3) Warden: General Duties and Authority.
  ⟨.statement, "", .yes, .no, "(3) Warden: General Duties and Authority.", [], (.fact "(3) Warden: General Duties and Authority."), .nonoperative, 307503⟩,
  -- The warden shall be the chief election officer at the polling place.
  ⟨.construction, "The warden", .yes, .no, "be the chief election officer at the polling place", [], (.fact "be the chief election officer at the polling place"), .review, 307504⟩,
  -- The warden shall supervise the other precinct election officers before the polls open, during the election, and during the vote count.
  ⟨.duty, "The warden", .yes, .no, "supervise the other precinct election officers before the polls open, during the election, and during the vote count", [], (.fact "supervise the other precinct election officers before the polls open, during the election, and during the vote count"), .review, 307505⟩,
  -- The warden is responsible for maintaining order and handling violations of election law by election officers or others.
  ⟨.statement, "", .yes, .no, "The warden is responsible for maintaining order and handling violations of election law by election officers or others.", [], (.fact "The warden is responsible for maintaining order and handling violations of election law by election officers or others."), .nonoperative, 307506⟩,
  -- The warden may use police assistance when necessary.
  ⟨.permission, "The warden", (.fact "when necessary"), .no, "use police assistance", [], (.fact "use police assistance"), .draft, 307507⟩,
  -- If the warden leaves, his deputy shall be in charge, but if there is no deputy, he may designate a qualified election officer to be in charge.
  ⟨.duty, "his deputy", (.both (.fact "If the warden leaves") (.fact "if there is no deputy, he may designate a qualified election officer to be in charge")), .no, "be in charge, but", [], (.fact "be in charge, but"), .review, 307508⟩,
  -- (4) Clerk: General Duties. The election clerk shall keep a record of all facts relating to the proceedings of the election required by law to be recorded.
  ⟨.duty, "Clerk: General Duties. The election clerk", .yes, .no, "keep a record of all facts relating to the proceedings of the election required by law to be recorded", [], (.fact "keep a record of all facts relating to the proceedings of the election required by law to be recorded"), .review, 307509⟩,
  -- The clerk shall note any unusual happenings such as challenged votes or ballots and inoperative machines during the conduct of the election.
  ⟨.duty, "The clerk", .yes, .no, "note any unusual happenings such as challenged votes or ballots and inoperative machines during the conduct of the election", [], (.fact "note any unusual happenings such as challenged votes or ballots and inoperative machines during the conduct of the election"), .review, 307510⟩,
  -- The clerk is responsible for maintaining the Election Record, filling out forms and adding vote totals for each candidate on the total tally sheet.
  ⟨.statement, "", .yes, .no, "The clerk is responsible for maintaining the Election Record, filling out forms and adding vote totals for each candidate on the total tally sheet.", [], (.fact "The clerk is responsible for maintaining the Election Record, filling out forms and adding vote totals for each candidate on the total tally sheet."), .nonoperative, 307511⟩,
  -- The clerk shall read and record the voting machine protective counter, and check the public counter, before and after the election.
  ⟨.duty, "The clerk", .yes, .no, "read and record the voting machine protective counter, and check the public counter, before and after the election", [], (.fact "read and record the voting machine protective counter, and check the public counter, before and after the election"), .review, 307512⟩,
  -- (5) Inspectors: General Duties. Inspectors shallbe assigned to duties by the warden.
  ⟨.statement, "", .yes, .no, "(5) Inspectors: General Duties. Inspectors shallbe assigned to duties by the warden.", [], (.fact "(5) Inspectors: General Duties. Inspectors shallbe assigned to duties by the warden."), .nonoperative, 307513⟩,
  -- Two election officers ofdifferent politicalparties shallbe assigned to the check-in area at the entrance to the voting area.
  ⟨.statement, "", .yes, .no, "Two election officers ofdifferent politicalparties shallbe assigned to the check-in area at the entrance to the voting area.", [], (.fact "Two election officers ofdifferent politicalparties shallbe assigned to the check-in area at the entrance to the voting area."), .nonoperative, 307514⟩,
  -- Party representation requirements may not apply under 950 CMR 53.01(2).
  ⟨.construction, "Party representation requirements", .yes, .no, "apply under 950 CMR 53.01(2)", [], (.fact "apply under 950 CMR 53.01(2)"), .review, 307515⟩,
  -- (6) Voting Machine Custodians. Voting machine custodians shall be in charge of the preparation and upkeep of voting machines.
  ⟨.duty, "Voting Machine Custodians. Voting machine custodians", .yes, .no, "be in charge of the preparation and upkeep of voting machines", [], (.fact "be in charge of the preparation and upkeep of voting machines"), .review, 307516⟩,
  -- They shall be in charge of setting up the voting machine prior to the opening of the polls.
  ⟨.duty, "They", .yes, .no, "be in charge of setting up the voting machine prior to the opening of the polls", [], (.fact "be in charge of setting up the voting machine prior to the opening of the polls"), .review, 307517⟩
]
def art17474p1 : Array Rule := #[
  -- If they are requested by the warden to make repairs or adjustments during the election they must make the repair in the presence of at least two election officers.
  ⟨.duty, "", (.fact "If they are requested by the warden to make repairs or adjustments during the election they"), .no, "make the repair in the presence of at least two election officers", [], (.fact "make the repair in the presence of at least two election officers"), .review, 307518⟩
]
def art17474 : Article := ⟨17474,"950 CMR 53.01",(art17474p0 ++ art17474p1)⟩

-- Check artificial fact patterns against the actual declarations above.
#eval Bench.checkAll #[art17370, art17371, art17372, art17373, art17374, art17375, art17376, art17377, art17378, art17379, art17380, art17381, art17382, art17383, art17384, art17385, art17386, art17387, art17388, art17389, art17390, art17391, art17392, art17393, art17394, art17395, art17396, art17397, art17398, art17399, art17400, art17401, art17402, art17403, art17404, art17405, art17406, art17407, art17408, art17409, art17410, art17411, art17412, art17413, art17414, art17415, art17416, art17417, art17418, art17419, art17420, art17421, art17422, art17423, art17424, art17425, art17426, art17427, art17428, art17429, art17430, art17431, art17432, art17433, art17434, art17435, art17436, art17437, art17438, art17439, art17440, art17441, art17442, art17443, art17444, art17445, art17446, art17447, art17448, art17449, art17450, art17451, art17452, art17453, art17454, art17455, art17456, art17457, art17458, art17459, art17460, art17461, art17462, art17463, art17464, art17465, art17466, art17467, art17468, art17469, art17470, art17471, art17472, art17473, art17474]
